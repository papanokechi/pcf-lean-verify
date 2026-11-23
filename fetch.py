# SPDX-License-Identifier: MIT
"""Download the seven Zenodo deposits (A1-A7) and verify every file against the md5 checksum and size in the Zenodo API record.
Aborts (non-zero exit, "RESULT: FAIL") on the first mismatch. Read-only GET requests only; nothing is uploaded or modified.
A file that fails verification is kept as <name>.BAD (never deleted) and is not used by any other script.

usage: python3 fetch.py [--work DIR] [--verify-only] [A1 A2 ...]   (Windows: python fetch.py ...)
  --work DIR     default: work/ next to this script; a relative DIR is resolved against the bundle root, not the current directory
  --verify-only  do not touch the network; re-check the files already in DIR/downloads against DIR/downloads/<record>/_api_record.json
Writes DIR/downloads/<record>/_api_record.json (the API response, kept) and DIR/downloads/MANIFEST.tsv (path, size, md5, sha256)."""
import hashlib, json, os, sys, time, urllib.request

sys.dont_write_bytecode = True  # keep the bundle folder free of __pycache__
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import RECORDS, sha256_file, print_header, fresh_name, write_text, work_dir

API = "https://zenodo.org/api/records/%s"
UA = {"User-Agent": "verify-bundle-fetch/1.0 (read-only)"}


def md5_file(path):
    h = hashlib.md5()
    with open(path, "rb") as f:
        for b in iter(lambda: f.read(1 << 22), b""):
            h.update(b)
    return h.hexdigest()


def get(url, retries=3):
    last = None
    for i in range(retries):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=120) as r:
                return r.read()
        except Exception as e:  # network errors are retried, then reported
            last = e
            time.sleep(5 * (i + 1))
    raise SystemExit("GET %s failed after %d attempts: %s\nRESULT: FAIL" % (url, retries, last))


def verify(path, f):
    """Return (ok, why) comparing a file with its API file entry (checksum 'md5:<hex>' and size)."""
    algo, _, want = f["checksum"].partition(":")
    if algo != "md5" or not want:
        return False, "unexpected checksum format %r" % f["checksum"]
    if os.path.getsize(path) != f["size"]:
        return False, "size %d != API size %d" % (os.path.getsize(path), f["size"])
    got = md5_file(path)
    return got == want, "md5 %s != API md5 %s" % (got, want) if got != want else "md5 ok"


def main(argv):
    work = work_dir(argv)
    vonly = "--verify-only" in argv
    keys = [a for i, a in enumerate(argv) if a in RECORDS] or list(RECORDS)
    dl = os.path.join(work, "downloads")
    os.makedirs(dl, exist_ok=True)
    rows, nfiles, bad = [], 0, 0
    for k in keys:
        rid = RECORDS[k]
        d = os.path.join(dl, rid)
        os.makedirs(d, exist_ok=True)
        apip = os.path.join(d, "_api_record.json")
        if vonly:
            raw = open(apip, "rb").read()
        else:
            raw = get(API % rid)
            if os.path.exists(apip):
                apip = fresh_name(apip)
            open(apip, "wb").write(raw)
        rec = json.loads(raw)
        if str(rec.get("id")) != rid:
            raise SystemExit("%s: API record id %r != %s\nRESULT: FAIL" % (k, rec.get("id"), rid))
        print("%s record %s version %s doi %s licence %s" % (k, rid, rec["metadata"].get("version"), rec.get("doi"), rec["metadata"].get("license")))
        for f in rec["files"]:
            p = os.path.join(d, f["key"])
            if not vonly and not os.path.exists(p):
                tmp = p + ".part"
                open(tmp, "wb").write(get(f["links"]["self"]))
                os.replace(tmp, p)
            if not os.path.exists(p):
                print("  MISSING", f["key"]); bad += 1; nfiles += 1
                continue
            ok, why = verify(p, f)
            nfiles += 1
            print("  %s %s %d bytes (%s)" % ("OK " if ok else "BAD", f["key"], f["size"], why))
            if not ok:
                bad += 1
                os.replace(p, fresh_name(p + ".BAD"))
                print("RESULT: FAIL (checksum mismatch; aborting)")
                return 1
            rows.append("%s/%s\t%d\t%s\t%s" % (rid, f["key"], f["size"], f["checksum"].split(":")[1], sha256_file(p)))
    write_text(os.path.join(dl, "MANIFEST.tsv"), "path\tsize\tmd5\tsha256\n" + "\n".join(rows) + "\n")
    print("files checked: %d ; bad: %d" % (nfiles, bad))
    print("RESULT: %s" % ("PASS" if bad == 0 and nfiles > 0 else "FAIL"))
    return 0 if bad == 0 and nfiles > 0 else 1


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    print_header(os.path.abspath(__file__))
    sys.exit(main(sys.argv[1:]))
