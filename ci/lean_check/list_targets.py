#!/usr/bin/env python3
"""List the targets of the Lean-check workflow: read ci/targets/*.json, validate each one,
and print the job matrix as one line of JSON on standard output.

  python3 ci/lean_check/list_targets.py [--root DIR]

DIR is the repository root (default: the current folder). Every problem is printed on standard
error as `ERROR <file> [<check>]: <detail>`; with any problem nothing is printed on standard
output and the exit status is 1. The proof-of-execution lines go to standard error as well.
Python standard library only.
"""
import argparse
import glob
import hashlib
import json
import os
import re
import sys

ALLOWED = frozenset({"propext", "Classical.choice", "Quot.sound"})
FIELDS = ("name", "record", "file", "size", "md5", "sha256", "project_dir", "build_target",
          "axioms_file", "expected", "extra")
MAX_SIZE = 200 * 1000 * 1000
MAX_EXTRA = 9
REL_PATH = re.compile(r"ci/targets/[A-Za-z0-9_][A-Za-z0-9_./-]*")
EXTRA_KEYS = ("file", "expected")

ITEMS = 0


def is_int(v):
    return isinstance(v, int) and not isinstance(v, bool)


def rel_path_problem(p, suffix):
    if not isinstance(p, str) or REL_PATH.fullmatch(p) is None:
        return "not a path of the form ci/targets/... with letters, digits, _ . - /"
    if any(part in ("", ".", "..") for part in p.split("/")):
        return "empty or dot component"
    if not p.endswith(suffix):
        return "does not end with " + suffix
    return None


def table_problem(path):
    with open(path, "rb") as f:
        raw = f.read().decode("utf-8")
    if "\r" in raw:
        return "carriage return in the table"
    lines = raw.split("\n")
    if lines[0] != "name\taxioms":
        return "header is not name<TAB>axioms"
    names = []
    for ln in lines[1:]:
        if ln == "":
            continue
        parts = ln.split("\t")
        if len(parts) != 2 or parts[0] == "":
            return "malformed row %r" % ln
        axs = [a.strip() for a in parts[1].split(",") if a.strip()]
        if not set(axs) <= ALLOWED:
            return "axioms outside the allowed three in row %r" % ln
        names.append(parts[0])
    if not names:
        return "no rows"
    if len(names) != len(set(names)):
        return "repeated name"
    return None


def validate(path, root, stem):
    """Return a list of (check id, detail) problems for one target file."""
    global ITEMS
    problems = []

    def bad(cid, detail):
        problems.append((cid, detail))

    def count():
        global ITEMS
        ITEMS += 1

    try:
        with open(path, "rb") as f:
            t = json.loads(f.read().decode("utf-8"))
    except Exception as e:
        return [("json", "cannot read as JSON: %r" % (e,))]
    count()
    if not isinstance(t, dict):
        return [("json", "top level is not an object")]
    missing = [k for k in FIELDS if k not in t]
    unknown = [k for k in t if k not in FIELDS]
    count()
    if missing:
        bad("fields-present", "missing %s" % missing)
    if unknown:
        bad("fields-known", "unknown %s" % unknown)

    def str_field(k, pattern, cid):
        count()
        if k in t and not (isinstance(t[k], str) and re.fullmatch(pattern, t[k])):
            bad(cid, "%s=%r does not match %s" % (k, t[k], pattern))

    str_field("name", r"[A-Za-z0-9_-]{1,40}", "name-format")
    count()
    if isinstance(t.get("name"), str) and t["name"] != stem:
        bad("name-matches-file", "name %r but the file is %s.json" % (t["name"], stem))
    count()
    if "record" in t and not (is_int(t["record"]) and t["record"] > 0):
        bad("record-format", "record=%r" % (t["record"],))
    str_field("file", r"[A-Za-z0-9_][A-Za-z0-9_.-]*\.zip", "file-format")
    count()
    if "size" in t and not (is_int(t["size"]) and 0 < t["size"] <= MAX_SIZE):
        bad("size-format", "size=%r" % (t["size"],))
    str_field("md5", r"[0-9a-f]{32}", "md5-format")
    str_field("sha256", r"[0-9a-f]{64}", "sha256-format")
    str_field("project_dir", r"[A-Za-z0-9_][A-Za-z0-9_.-]*", "project-dir-format")
    str_field("build_target", r"[A-Za-z_][A-Za-z0-9_.]*", "build-target-format")
    str_field("axioms_file", r"[A-Za-z0-9_][A-Za-z0-9_-]*\.lean", "axioms-file-format")

    def tsv_field(label, p, cid):
        count()
        pp = rel_path_problem(p, ".tsv")
        if pp:
            bad(cid + "-path", "%s %r: %s" % (label, p, pp))
            return
        full = os.path.join(root, *p.split("/"))
        if not os.path.isfile(full):
            bad(cid + "-exists", "%s %r does not exist" % (label, p))
            return
        tp = table_problem(full)
        if tp:
            bad(cid + "-table", "%s %r: %s" % (label, p, tp))

    if "expected" in t:
        tsv_field("expected", t["expected"], "expected")
    count()
    if "extra" in t:
        ex = t["extra"]
        if not isinstance(ex, list) or len(ex) > MAX_EXTRA:
            bad("extra-format", "extra must be a list of at most %d entries" % MAX_EXTRA)
        else:
            for i, e in enumerate(ex):
                count()
                if not isinstance(e, dict) or sorted(e.keys()) != sorted(EXTRA_KEYS):
                    bad("extra-format", "entry %d must have exactly the keys %s" % (i, list(EXTRA_KEYS)))
                    continue
                pp = rel_path_problem(e["file"], ".lean")
                if pp:
                    bad("extra-file-path", "entry %d file %r: %s" % (i, e["file"], pp))
                elif not os.path.isfile(os.path.join(root, *e["file"].split("/"))):
                    bad("extra-file-exists", "entry %d file %r does not exist" % (i, e["file"]))
                tsv_field("extra %d expected" % i, e["expected"], "extra-expected")
    return problems


def matrix_item(t, stem):
    return {
        "name": t["name"],
        "target": "ci/targets/%s.json" % stem,
        "record": t["record"],
        "file": t["file"],
        "project_dir": t["project_dir"],
        "build_target": t["build_target"],
        "axioms_file": t["axioms_file"],
        "expected": t["expected"],
        "extra": " ".join("%s,%s" % (e["file"], e["expected"]) for e in t["extra"]),
    }


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--root", default=".")
    args = ap.parse_args()
    err = sys.stderr
    print("list_targets.py", file=err)
    print("script sha256:", hashlib.sha256(open(__file__, "rb").read()).hexdigest(), file=err)
    files = sorted(glob.glob(os.path.join(args.root, "ci", "targets", "*.json")))
    all_problems = []
    matrix = []
    for p in files:
        stem = os.path.splitext(os.path.basename(p))[0]
        rel = "ci/targets/" + os.path.basename(p)
        with open(p, "rb") as f:
            print("target sha256:", hashlib.sha256(f.read()).hexdigest(), rel, file=err)
        probs = validate(p, args.root, stem)
        for cid, detail in probs:
            all_problems.append((rel, cid, detail))
            print("ERROR %s [%s]: %s" % (rel, cid, detail), file=err)
        if not probs:
            with open(p, "rb") as f:
                matrix.append(matrix_item(json.loads(f.read().decode("utf-8")), stem))
    if not files:
        print("ERROR ci/targets [no-targets]: no target file found", file=err)
        all_problems.append(("ci/targets", "no-targets", "none"))
    print("targets: %d valid of %d; items checked: %d" % (len(matrix), len(files), ITEMS), file=err)
    if all_problems:
        print("RESULT: FAIL", file=err)
        return 1
    print(json.dumps({"include": matrix}, separators=(",", ":"), ensure_ascii=True))
    print("RESULT: PASS", file=err)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except SystemExit:
        raise
    except BaseException as e:
        print("ERROR unexpected exception %r" % (e,), file=sys.stderr)
        print("RESULT: FAIL", file=sys.stderr)
        sys.exit(1)
