#!/usr/bin/env python3
"""Fetch euler_fr_lean.zip from Zenodo record 25113318, check it, and unpack it safely.

Zenodo is the source of truth: the repository holds no copy of the archive.
Python 3 standard library only. Exit status 0 only if every check passes.

  python3 fetch_euler_fr.py --work work              download from Zenodo
  python3 fetch_euler_fr.py --work work --stub F     offline test: use the local file F, no network

The archive is unpacked into <work>/unpacked; the zip itself is kept in <work>/download.
"""
import argparse
import hashlib
import json
import os
import re
import stat
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
import zipfile

RECORD = "25113318"
API_URL = "https://zenodo.org/api/records/" + RECORD
FILENAME = "euler_fr_lean.zip"
EXPECT_SIZE = 30015
EXPECT_MD5 = "af5f4c37ccff44255e6133bc8da02bbb"
EXPECT_SHA256 = "e3da5eb441262388ba4dec7999eec7e19137646dfc1e4de1a156ff3893d69452"
ALLOWED_HOSTS = ("zenodo.org",)
MAX_MEMBERS = 200
MAX_UNPACKED = 20 * 1024 * 1024
PROJECT_FILES = ("lakefile.toml", "lean-toolchain", "Axioms.lean", "EulerFR.lean")

ITEMS = 0


class FetchError(Exception):
    pass


def say(msg):
    print(msg, flush=True)


def require(label, cond, detail=""):
    """Every check goes through here: a failed check raises and the run ends on RESULT: FAIL."""
    global ITEMS
    ITEMS += 1
    if not cond:
        raise FetchError(f"{label}: {detail}")
    say(f"CHECK {label}: ok {detail}".rstrip())


def check_url(url):
    p = urllib.parse.urlparse(url)
    require("url host", p.scheme == "https" and p.hostname in ALLOWED_HOSTS, url)


class _HostCheckedRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        check_url(newurl)
        return super().redirect_request(req, fp, code, msg, headers, newurl)


def http_get(url, tries=3):
    check_url(url)
    opener = urllib.request.build_opener(_HostCheckedRedirect)
    last = None
    for i in range(tries):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "euler-fr-ci-pilot"})
            with opener.open(req, timeout=60) as r:
                return r.read()
        except urllib.error.HTTPError as e:
            if e.code < 500 and e.code != 429:
                raise FetchError(f"HTTP {e.code} for {url}")
            last = e
        except (urllib.error.URLError, TimeoutError) as e:
            last = e
        time.sleep(3 * (i + 1))
    raise FetchError(f"GET failed after {tries} tries for {url}: {last!r}")


def find_entry(record):
    require("record id", str(record.get("id")) == RECORD, str(record.get("id")))
    files = record.get("files")
    if isinstance(files, dict):
        files = files.get("entries", [])
        if isinstance(files, dict):
            files = list(files.values())
    require("record has a file list", isinstance(files, list))
    hits = [f for f in files if (f.get("key") or f.get("filename")) == FILENAME]
    require("exactly one file named " + FILENAME, len(hits) == 1, f"found {len(hits)}")
    return hits[0]


def entry_md5(entry):
    c = str(entry.get("checksum", ""))
    return c.split(":", 1)[1] if c.startswith("md5:") else c


def entry_url(entry):
    links = entry.get("links") or {}
    return links.get("self") or links.get("content") or f"{API_URL}/files/{FILENAME}/content"


def verify_bytes(data, api_size=None, api_md5=None):
    require("size", len(data) == EXPECT_SIZE, f"{len(data)} expected {EXPECT_SIZE}")
    md5 = hashlib.md5(data).hexdigest()
    require("md5", md5 == EXPECT_MD5, f"{md5} expected {EXPECT_MD5}")
    if api_size is not None:
        require("size equals the API value", len(data) == int(api_size), f"{len(data)} vs {api_size}")
        require("md5 equals the API value", md5 == api_md5, f"{md5} vs {api_md5}")
    sha = hashlib.sha256(data).hexdigest()
    require("sha256", sha == EXPECT_SHA256, f"{sha} expected {EXPECT_SHA256}")
    return sha


def member_problem(name):
    if not name:
        return "empty name"
    if "\x00" in name or "\\" in name:
        return "NUL or backslash in name"
    if name.startswith("/") or re.match(r"^[A-Za-z]:", name):
        return "absolute path"
    if any(part == ".." for part in name.split("/")):
        return "parent-directory component"
    return None


def safe_extract(zip_path, dest):
    """Validate every member before writing; nothing is written if any member is unsafe."""
    root = os.path.realpath(dest)
    if os.path.isdir(dest) and os.listdir(dest):
        raise FetchError(f"unpack folder is not empty: {dest}")
    with zipfile.ZipFile(zip_path) as z:
        infos = z.infolist()
        if len(infos) > MAX_MEMBERS:
            raise FetchError(f"too many members: {len(infos)}")
        if sum(i.file_size for i in infos) > MAX_UNPACKED:
            raise FetchError("unpacked size over the limit")
        seen = set()
        plan = []
        for i in infos:
            problem = member_problem(i.filename)
            if problem:
                raise FetchError(f"unsafe member {i.filename!r}: {problem}")
            if stat.S_ISLNK(i.external_attr >> 16):
                raise FetchError(f"unsafe member {i.filename!r}: symbolic link")
            if i.filename in seen:
                raise FetchError(f"unsafe member {i.filename!r}: duplicate name")
            seen.add(i.filename)
            target = os.path.realpath(os.path.join(dest, i.filename))
            if os.path.commonpath([root, target]) != root:
                raise FetchError(f"unsafe member {i.filename!r}: resolves outside the unpack folder")
            plan.append((i, target))
        bad = z.testzip()
        if bad is not None:
            raise FetchError(f"zip CRC error in {bad}")
        os.makedirs(root, exist_ok=True)
        for i, target in plan:
            if i.is_dir():
                os.makedirs(target, exist_ok=True)
                continue
            os.makedirs(os.path.dirname(target), exist_ok=True)
            with open(target, "wb") as f:
                f.write(z.read(i))
    return [i.filename for i in infos]


def run(args):
    say(f"script sha256 {hashlib.sha256(open(__file__, 'rb').read()).hexdigest()}")
    entry = None
    if args.stub:
        say(f"STUB MODE: the Zenodo API is not consulted; local file {os.path.basename(args.stub)}")
        data = open(args.stub, "rb").read()
        api_size = api_md5 = None
    else:
        say(f"GET {API_URL}")
        record = json.loads(http_get(API_URL).decode("utf-8"))
        entry = find_entry(record)
        api_size, api_md5 = entry.get("size"), entry_md5(entry)
        require("API size equals the constant", int(api_size) == EXPECT_SIZE, f"{api_size}")
        require("API md5 equals the constant", api_md5 == EXPECT_MD5, f"{api_md5}")
        url = entry_url(entry)
        say(f"GET {url}")
        data = http_get(url)
    say(f"input sha256 {hashlib.sha256(data).hexdigest()}")
    verify_bytes(data, api_size, api_md5)

    dl = os.path.join(args.work, "download")
    os.makedirs(dl, exist_ok=True)
    zip_path = os.path.join(dl, FILENAME)
    with open(zip_path, "wb") as f:
        f.write(data)
    dest = os.path.join(args.work, "unpacked")
    names = safe_extract(zip_path, dest)
    require("members unpacked", len(names) > 0, str(len(names)))
    project = os.path.join(dest, "euler_fr_lean")
    for fn in PROJECT_FILES:
        require("project file " + fn, os.path.isfile(os.path.join(project, fn)))
    say(f"PROJECT_DIR {project}")


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--work", required=True, help="work folder; download/ and unpacked/ are made inside it")
    ap.add_argument("--stub", help="local zip to use instead of Zenodo (offline tests)")
    args = ap.parse_args()
    try:
        run(args)
    except Exception as e:  # any exception is a failed check
        say(f"FAIL REASON {type(e).__name__}: {e}")
        say(f"items checked {ITEMS}")
        say("RESULT: FAIL")
        return 1
    say(f"items checked {ITEMS}")
    say("RESULT: PASS")
    return 0


if __name__ == "__main__":
    sys.exit(main())
