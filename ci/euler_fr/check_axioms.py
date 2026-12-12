#!/usr/bin/env python3
"""Compare the output of `lake env lean Axioms.lean` with EXPECTED_axioms.tsv.

  python3 check_axioms.py --expected EXPECTED_axioms.tsv --output axioms_out.txt

Requires exactly the 18 expected names, each once; every axiom set inside
{propext, Classical.choice, Quot.sound} and equal to the expected set; no error text.
Prints one ROW line per expected name, then RESULT: PASS or RESULT: FAIL (exit 0 / 1).
"""
import argparse
import hashlib
import re
import sys
from collections import Counter

ALLOWED = frozenset({"propext", "Classical.choice", "Quot.sound"})
EXPECTED_ROWS = 18
LINE = re.compile(r"'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)")


def sha(path):
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def axiom_set(text):
    return frozenset(a.strip() for a in (text or "").split(",") if a.strip())


def load_expected(path):
    with open(path, "rb") as f:
        lines = f.read().decode("utf-8").split("\n")
    if lines[0] != "name\taxioms":
        raise ValueError("unexpected header in expected table")
    rows = []
    for ln in lines[1:]:
        if ln.strip() == "":
            continue
        name, ax = ln.split("\t")
        rows.append((name, axiom_set(ax)))
    return rows


def parse_output(text):
    flat = re.sub(r"\s+", " ", text)
    return [(m.group(1), axiom_set(m.group(2))) for m in LINE.finditer(flat)]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--expected", required=True)
    ap.add_argument("--output", required=True)
    args = ap.parse_args()
    print(f"script sha256 {sha(__file__)}")
    failures = []
    items = 0

    def check(label, fn):
        nonlocal items
        items += 1
        try:
            detail = fn()
            if detail:
                failures.append(f"{label}: {detail}")
                print(f"CHECK {label}: FAIL {detail}")
            else:
                print(f"CHECK {label}: ok")
        except Exception as e:  # an exception is a failed check
            failures.append(f"{label}: raised {e!r}")
            print(f"CHECK {label}: FAIL raised {e!r}")

    try:
        print(f"input sha256 expected {sha(args.expected)}")
        print(f"input sha256 output {sha(args.output)}")
        expected = load_expected(args.expected)
        with open(args.output, encoding="utf-8", errors="replace") as f:
            text = f.read()
        got = parse_output(text)
    except Exception as e:
        print(f"FAIL REASON could not read inputs: {e!r}")
        print("RESULT: FAIL")
        return 1

    exp_names = [n for n, _ in expected]
    got_counts = Counter(n for n, _ in got)
    by_name = {}
    for n, s in got:
        by_name.setdefault(n, s)

    check("expected table has 18 distinct names",
          lambda: None if len(exp_names) == EXPECTED_ROWS == len(set(exp_names)) else f"{len(exp_names)} rows")
    check("output has exactly 18 axiom lines",
          lambda: None if len(got) == EXPECTED_ROWS else f"{len(got)} lines")
    check("no name occurs twice",
          lambda: None if all(c == 1 for c in got_counts.values()) else
          f"repeated {sorted(n for n, c in got_counts.items() if c > 1)}")
    check("no expected name is missing",
          lambda: None if not [n for n in exp_names if n not in got_counts] else
          f"missing {[n for n in exp_names if n not in got_counts]}")
    check("no unexpected name",
          lambda: None if not [n for n in got_counts if n not in exp_names] else
          f"unexpected {[n for n in got_counts if n not in exp_names]}")
    check("every axiom set inside the allowed three",
          lambda: None if all(s <= ALLOWED for s in by_name.values()) else
          f"outside: {sorted(n for n, s in by_name.items() if not s <= ALLOWED)}")
    check("every axiom set equals the expected one",
          lambda: None if all(by_name.get(n) == s for n, s in expected) else
          f"different: {[n for n, s in expected if by_name.get(n) != s]}")
    check("no error text and no sorry warning",
          lambda: None if not re.search(r"\berror\b|uses 'sorry'|sorryAx", text, re.I) else "error or sorry text present")

    for n, s in expected:
        g = by_name.get(n)
        status = "MISSING" if g is None else ("OK" if g == s else "DIFFERENT")
        print("ROW\t" + n + "\t" + (",".join(sorted(g)) if g is not None else "-") + "\t" + status)

    print(f"items checked {items}")
    if failures:
        print("RESULT: FAIL")
        return 1
    print("RESULT: PASS")
    return 0


if __name__ == "__main__":
    sys.exit(main())
