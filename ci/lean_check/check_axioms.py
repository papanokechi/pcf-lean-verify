#!/usr/bin/env python3
"""Check the output of a Lean file that prints `#print axioms` lines against an expected table.

  python3 check_axioms.py --expected TABLE.tsv --output OUT.txt --rc RC.txt

TABLE.tsv has the header `name<TAB>axioms` and one row per declaration, the axioms comma-separated.
RC.txt holds one line `lean_exit N`, as written by the workflow.
Exit 0 only if all of the following hold:
  1. the expected table is well formed, with every axiom set inside {propext, Classical.choice, Quot.sound};
  2. the Lean exit status is 0;
  3. the output has no error line;
  4. the output has no `declaration uses 'sorry'` warning;
  5. every expected name occurs in the output (none missing);
  6. no expected name occurs twice;
  7. each occurrence of an expected name has exactly the axiom set of the table;
  8. every axiom set printed in the output, for any name, is inside {propext, Classical.choice, Quot.sound}.
Prints one ROW line per expected name, then `items checked` and RESULT: PASS or RESULT: FAIL.
Python standard library only.
"""
import argparse
import hashlib
import re
import sys

ALLOWED = frozenset({"propext", "Classical.choice", "Quot.sound"})
ENTRY = re.compile(r"^'(?P<name>.+)' (?:depends on axioms: \[(?P<axioms>[^\]]*)\]|does not depend on any axioms)\s*$")
ERROR_LINE = re.compile(r"^\s*(?:.*?:\d+(?::\d+)?:\s*)?error\b", re.I)
SORRY = re.compile(r"declaration uses ['`]sorry['`]")


def sha256_file(path):
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def axiom_set(text):
    return frozenset(a.strip() for a in (text or "").split(",") if a.strip())


def load_expected(path):
    with open(path, "rb") as f:
        raw = f.read().decode("utf-8")
    if "\r" in raw:
        raise ValueError("carriage return in the expected table")
    lines = raw.split("\n")
    if lines[0] != "name\taxioms":
        raise ValueError("unexpected header in the expected table")
    rows = []
    for ln in lines[1:]:
        if ln == "":
            continue
        parts = ln.split("\t")
        if len(parts) != 2 or parts[0] == "":
            raise ValueError("malformed row %r" % ln)
        rows.append((parts[0], axiom_set(parts[1])))
    if not rows:
        raise ValueError("the expected table has no rows")
    return rows


def table_problem(rows):
    names = [n for n, _ in rows]
    if len(names) != len(set(names)):
        return "repeated name in the expected table"
    outside = [n for n, s in rows if not s <= ALLOWED]
    if outside:
        return "axioms outside the allowed three for %s" % outside
    return None


def parse_entries(lines):
    """Return (name, axiom set) for every `depends on axioms` entry; an entry that wraps onto
    further lines before its closing bracket is joined before it is parsed."""
    entries = []
    i = 0
    while i < len(lines):
        ln = lines[i]
        if ln.startswith("'") and ("depends on axioms:" in ln or "does not depend on any axioms" in ln):
            joined = ln
            while "depends on axioms:" in joined and "]" not in joined and i + 1 < len(lines):
                i += 1
                joined += " " + lines[i].strip()
            m = ENTRY.match(joined)
            if m:
                entries.append((m.group("name"), axiom_set(m.group("axioms"))))
        i += 1
    return entries


def check_rc(rc_text):
    lines = [l.strip() for l in rc_text.splitlines() if l.strip()]
    if len(lines) != 1:
        return False, "rc file must hold exactly one line, has %d" % len(lines)
    m = re.fullmatch(r"lean_exit (\d+)", lines[0])
    if not m:
        return False, "rc line not of the form 'lean_exit N': %r" % lines[0]
    return int(m.group(1)) == 0, "lean exit status %s" % m.group(1)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--expected", required=True)
    ap.add_argument("--output", required=True)
    ap.add_argument("--rc", required=True)
    args = ap.parse_args()
    try:
        sys.stdout.reconfigure(encoding="utf-8")
    except Exception:
        pass

    print("check_axioms.py")
    try:
        print("script sha256:", sha256_file(__file__))
        print("expected sha256:", sha256_file(args.expected), args.expected.split("/")[-1].split("\\")[-1])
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
        except Exception as e:  # an exception is a failed check
            ok, detail = False, "exception %r" % (e,)
        results.append(ok)
        print("CHECK %s %s: %s" % ("PASS" if ok else "FAIL", label, detail))

    expected = []
    try:
        expected = load_expected(args.expected)
        table_ok, table_detail = table_problem(expected) is None, table_problem(expected) or "%d rows" % len(expected)
    except Exception as e:
        table_ok, table_detail = False, "exception %r" % (e,)
    try:
        with open(args.output, "rb") as f:
            lines = f.read().decode("utf-8", errors="replace").splitlines()
        with open(args.rc, "rb") as f:
            rc_text = f.read().decode("utf-8")
    except Exception as e:
        print("CHECK FAIL could not decode inputs: %r" % (e,))
        print("items checked: 0")
        print("RESULT: FAIL")
        return 1

    entries = parse_entries(lines)
    occ = {}
    for n, s in entries:
        occ.setdefault(n, []).append(s)
    exp_names = [n for n, _ in expected]

    error_lines = [l for l in lines if ERROR_LINE.match(l)]
    sorry_lines = [l for l in lines if SORRY.search(l)]
    missing = [n for n in exp_names if n not in occ]
    repeated = [n for n in exp_names if len(occ.get(n, [])) > 1]
    different = [n for n, s in expected if any(o != s for o in occ.get(n, []))]
    outside = sorted(set(n for n, s in entries if not s <= ALLOWED))

    run("expected table is well formed", lambda: (table_ok, table_detail))
    run("lean exit status is 0", lambda: check_rc(rc_text))
    run("no error line", lambda: (not error_lines, "%d error line(s)" % len(error_lines)))
    run("no declaration-uses-sorry warning", lambda: (not sorry_lines, "%d sorry warning(s)" % len(sorry_lines)))
    run("every expected name occurs", lambda: (not missing, ("missing %s" % missing) if missing else "%d names" % len(exp_names)))
    run("no expected name occurs twice", lambda: (not repeated, ("repeated %s" % repeated) if repeated else "none repeated"))
    run("each occurrence has the expected axiom set", lambda: (not different, ("different %s" % different) if different else "all equal"))
    run("every printed axiom set is inside the allowed three", lambda: (not outside, ("outside %s" % outside) if outside else "%d entries" % len(entries)))

    for n, s in expected:
        o = occ.get(n)
        status = "MISSING" if not o else ("OK" if len(o) == 1 and o[0] == s else "DIFFERENT")
        print("ROW\t%s\t%s\t%s" % (n, ",".join(sorted(o[0])) if o else "-", status))
    extra_names = sorted(n for n in occ if n not in exp_names)
    print("NOTE %d printed name(s) are not in the expected table%s" % (len(extra_names), (": " + ", ".join(extra_names)) if extra_names else ""))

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
