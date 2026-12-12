#!/usr/bin/env python3
"""Check the output of `lake env lean Counterexample.lean` (formal-conjectures issue #8194).

Exit 0 only if all of the following hold:
  1. the Lean exit status recorded by the workflow is 0;
  2. the output has no line with `error`;
  3. the output has no `declaration uses 'sorry'` warning;
  4. exactly one `depends on axioms` line names Arxiv.«2111.04468».not_onlyIf and exactly
     one names Arxiv.«2111.04468».not_iff;
  5. each of those two lists is exactly {propext, Classical.choice, Quot.sound}.

Usage: check_counterexample.py --output OUT.txt --rc RC.txt
RC.txt holds one line `lean_exit N`, as written by the workflow.
Python standard library only.
"""
import argparse
import hashlib
import re
import sys

NAMES = ["Arxiv.«2111.04468».not_onlyIf", "Arxiv.«2111.04468».not_iff"]
STANDARD = {"propext", "Classical.choice", "Quot.sound"}
AXLINE = re.compile(r"^'(?P<name>[^']+)' depends on axioms: \[(?P<axioms>[^\]]*)\]\s*$")
SORRY = re.compile(r"declaration uses ['`]sorry['`]")


def sha256_file(path):
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def read_text(path):
    with open(path, "rb") as f:
        return f.read().decode("utf-8")


def check_rc(rc_text):
    lines = [l.strip() for l in rc_text.splitlines() if l.strip()]
    if len(lines) != 1:
        return False, "rc file must hold exactly one line, has %d" % len(lines)
    m = re.fullmatch(r"lean_exit (\d+)", lines[0])
    if not m:
        return False, "rc line not of the form 'lean_exit N': %r" % lines[0]
    return int(m.group(1)) == 0, "lean exit status %s" % m.group(1)


def check_no_error(lines):
    hits = [l for l in lines if "error" in l]
    return not hits, "%d line(s) with 'error'" % len(hits)


def check_no_sorry(lines):
    hits = [l for l in lines if SORRY.search(l)]
    return not hits, "%d sorry warning(s)" % len(hits)


def parse_axioms(lines):
    found = {}
    for l in lines:
        m = AXLINE.match(l)
        if m:
            axioms = [a.strip() for a in m.group("axioms").split(",") if a.strip()]
            found.setdefault(m.group("name"), []).append(axioms)
    return found


def check_axioms(lines):
    found = parse_axioms(lines)
    results = []
    for name in NAMES:
        occ = found.get(name, [])
        if len(occ) != 1:
            results.append((False, "%s: %d 'depends on axioms' line(s), need exactly 1" % (name, len(occ))))
            continue
        axs = occ[0]
        ok = len(axs) == len(set(axs)) and set(axs) == STANDARD
        results.append((ok, "%s: [%s]" % (name, ", ".join(axs))))
    return results


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--output", required=True)
    ap.add_argument("--rc", required=True)
    args = ap.parse_args()
    sys.stdout.reconfigure(encoding="utf-8")

    print("check_counterexample.py")
    try:
        print("script sha256:", sha256_file(__file__))
        print("output sha256:", sha256_file(args.output), args.output.split("/")[-1].split("\\")[-1])
        print("rc sha256:", sha256_file(args.rc), args.rc.split("/")[-1].split("\\")[-1])
    except Exception as e:
        print("CHECK FAIL could not read inputs: %r" % (e,))
        print("items checked: 0")
        print("RESULT: FAIL")
        return 1

    results = []

    def run(label, fn):
        try:
            ok, detail = fn()
        except Exception as e:
            ok, detail = False, "exception %r" % (e,)
        results.append(ok)
        print("CHECK %s %s: %s" % ("PASS" if ok else "FAIL", label, detail))

    try:
        out_text = read_text(args.output)
        rc_text = read_text(args.rc)
        lines = out_text.splitlines()
    except Exception as e:
        print("CHECK FAIL could not decode inputs: %r" % (e,))
        print("items checked: 0")
        print("RESULT: FAIL")
        return 1

    run("lean exit status is 0", lambda: check_rc(rc_text))
    run("no line with 'error'", lambda: check_no_error(lines))
    run("no declaration-uses-sorry warning", lambda: check_no_sorry(lines))
    for i, name in enumerate(NAMES):
        run("exactly the standard axioms for " + name,
            lambda i=i: check_axioms(lines)[i])

    for l in lines:
        m = AXLINE.match(l)
        if m and m.group("name") in NAMES:
            print("AXIOMS\t%s\t%s" % (m.group("name"), m.group("axioms")))

    print("items checked: %d" % len(results))
    ok = bool(results) and all(results)
    print("RESULT: %s" % ("PASS" if ok else "FAIL"))
    return 0 if ok else 1


if __name__ == "__main__":
    try:
        sys.exit(main())
    except SystemExit:
        raise
    except BaseException as e:
        print("CHECK FAIL unexpected exception %r" % (e,))
        print("RESULT: FAIL")
        sys.exit(1)
