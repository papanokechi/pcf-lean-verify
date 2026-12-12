#!/usr/bin/env python3
"""Fetch the Zenodo file named in a target file, check it, and unpack it safely.

Zenodo is the source of truth: the repository holds no copy of the archive.
Python 3 standard library only. Exit status 0 only if every check passes.

  python3 fetch.py --target ci/targets/NAME.json --work work             download from Zenodo
  python3 fetch.py --target ci/targets/NAME.json --work work --stub F    offline test: use the local file F, no network

The target file gives record, file, size, md5, sha256, project_dir, build_target and axioms_file.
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

ALLOWED_HOSTS = ("zenodo.org",)
MAX_MEMBERS = 5000
MAX_UNPACKED = 500 * 1024 * 1024
MAX_API_BYTES = 8 * 1024 * 1024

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


def load_target(path):
    with open(path, "rb") as f:
        t = json.loads(f.read().decode("utf-8"))
    require("target is an object", isinstance(t, dict))
    for k in ("record", "size"):
        require("target field " + k + " is an integer", isinstance(t.get(k), int) and not isinstance(t.get(k), bool) and t[k] > 0, repr(t.get(k)))
    for k in ("file", "md5", "sha256", "project_dir", "build_target", "axioms_file"):
        require("target field " + k + " is a string", isinstance(t.get(k), str) and t[k] != "", repr(t.get(k)))
    require("target md5 form", re.fullmatch(r"[0-9a-f]{32}", t["md5"]) is not None, t["md5"])
    require("target sha256 form", re.fullmatch(r"[0-9a-f]{64}", t["sha256"]) is not None, t["sha256"])
    require("target file name form", re.fullmatch(r"[A-Za-z0-9_][A-Za-z0-9_.-]*", t["file"]) is not None, t["file"])
    require("target project_dir is one path segment", re.fullmatch(r"[A-Za-z0-9_][A-Za-z0-9_.-]*", t["project_dir"]) is not None, t["project_dir"])
    require("target axioms_file is a bare file name", re.fullmatch(r"[A-Za-z0-9_][A-Za-z0-9_-]*\.lean", t["axioms_file"]) is not None, t["axioms_file"])
    return t


def check_url(url):
    p = urllib.parse.urlparse(url)
    require("url host", p.scheme == "https" and p.hostname in ALLOWED_HOSTS, url)


class _HostCheckedRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        check_url(newurl)
        return super().redirect_request(req, fp, code, msg, headers, newurl)


def http_get(url, limit, tries=3):
    """Read at most limit bytes (one more is read, so that an over-long body is seen as over-long)."""
    check_url(url)
    opener = urllib.request.build_opener(_HostCheckedRedirect)
    last = None
    for i in range(tries):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "lean-check-ci"})
            with opener.open(req, timeout=60) as r:
                return r.read(limit + 1)
        except urllib.error.HTTPError as e:
            if e.code < 500 and e.code != 429:
                raise FetchError(f"HTTP {e.code} for {url}")
            last = e
        except (urllib.error.URLError, TimeoutError) as e:
            last = e
        time.sleep(3 * (i + 1))
    raise FetchError(f"GET failed after {tries} tries for {url}: {last!r}")


def find_entry(record, t):
    require("record id", str(record.get("id")) == str(t["record"]), str(record.get("id")))
    files = record.get("files")
    if isinstance(files, dict):
        files = files.get("entries", [])
        if isinstance(files, dict):
            files = list(files.values())
    require("record has a file list", isinstance(files, list))
    hits = [f for f in files if (f.get("key") or f.get("filename")) == t["file"]]
    require("exactly one file named " + t["file"], len(hits) == 1, f"found {len(hits)}")
    return hits[0]


def entry_md5(entry):
    c = str(entry.get("checksum", ""))
    return c.split(":", 1)[1] if c.startswith("md5:") else c


def entry_url(entry, api_url, t):
    links = entry.get("links") or {}
    return links.get("self") or links.get("content") or f"{api_url}/files/{t['file']}/content"


def verify_bytes(data, t, api_size=None, api_md5=None):
    require("size", len(data) == t["size"], f"{len(data)} expected {t['size']}")
    md5 = hashlib.md5(data).hexdigest()
    require("md5", md5 == t["md5"], f"{md5} expected {t['md5']}")
    if api_size is not None:
        require("size equals the API value", len(data) == int(api_size), f"{len(data)} vs {api_size}")
        require("md5 equals the API value", md5 == api_md5, f"{md5} vs {api_md5}")
    sha = hashlib.sha256(data).hexdigest()
    require("sha256", sha == t["sha256"], f"{sha} expected {t['sha256']}")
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
    say(f"target sha256 {hashlib.sha256(open(args.target, 'rb').read()).hexdigest()}")
    t = load_target(args.target)
    api_url = "https://zenodo.org/api/records/" + str(t["record"])
    if args.stub:
        say(f"STUB MODE: the Zenodo API is not consulted; local file {os.path.basename(args.stub)}")
        data = open(args.stub, "rb").read()
        api_size = api_md5 = None
    else:
        say(f"GET {api_url}")
        record = json.loads(http_get(api_url, MAX_API_BYTES).decode("utf-8"))
        entry = find_entry(record, t)
        api_size, api_md5 = entry.get("size"), entry_md5(entry)
        require("API size equals the target", int(api_size) == t["size"], f"{api_size}")
        require("API md5 equals the target", api_md5 == t["md5"], f"{api_md5}")
        url = entry_url(entry, api_url, t)
        say(f"GET {url}")
        data = http_get(url, t["size"])
    say(f"input sha256 {hashlib.sha256(data).hexdigest()}")
    verify_bytes(data, t, api_size, api_md5)

    dl = os.path.join(args.work, "download")
    os.makedirs(dl, exist_ok=True)
    zip_path = os.path.join(dl, t["file"])
    with open(zip_path, "wb") as f:
        f.write(data)
    dest = os.path.join(args.work, "unpacked")
    names = safe_extract(zip_path, dest)
    require("members unpacked", len(names) > 0, str(len(names)))
    project = os.path.join(dest, t["project_dir"])
    require("project file lean-toolchain", os.path.isfile(os.path.join(project, "lean-toolchain")))
    require("project file lakefile.toml or lakefile.lean",
            os.path.isfile(os.path.join(project, "lakefile.toml")) or os.path.isfile(os.path.join(project, "lakefile.lean")))
    require("project file " + t["axioms_file"], os.path.isfile(os.path.join(project, t["axioms_file"])))
    require("project file " + t["build_target"] + ".lean", os.path.isfile(os.path.join(project, t["build_target"] + ".lean")))
    say(f"PROJECT_DIR {project}")


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--target", required=True, help="target file ci/targets/NAME.json")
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
