# SPDX-License-Identifier: MIT
"""Expected-results mechanism for the verify bundle. Standard library only; no Lean, nanoda or network needed to import or test it.

EXPECTED.tsv has one row per (toolchain, artifact, root, checker) with the expected outcome:
  PASS              the checker must accept the module
  FAIL              the checker must reject the module (no such row exists today; the value is accepted so a mistyped expectation is caught by comparison, not by the loader)
  EXPECTED-FINDING  the checker must reject the module for the documented reason in the `finding` column (today: A5 QEkr under nanoda, sorryAx)
Observed outcome classes: PASS | FAIL | FINDING:<cause> | TIMEOUT | ERROR. A row matches when expected PASS sees PASS, expected FAIL sees FAIL, or expected EXPECTED-FINDING sees FINDING:<finding>.
TIMEOUT (the check hit its time limit) and ERROR (the row raised an exception) are not verdicts: they never match an expected row, so the overall RESULT is FAIL, and the report lists them
with their elapsed time.
The overall RESULT is PASS only if every expected row in scope matches, nothing was observed without an expected row, and no unkeyed item
(build, control) failed. Otherwise it is FAIL and a diff is printed. EXPECTED-FINDING rows are printed as documented gaps, not as failures.
Rows that were not run (a --skip-* option) are a FAIL unless --partial is given; with --partial the result line says PARTIAL RUN."""
import hashlib

HEADER = ["toolchain", "artifact", "root", "checker", "expected", "finding", "note"]
VALID = ("PASS", "FAIL", "EXPECTED-FINDING")
CHECKERS = ("leanchecker-default", "leanchecker-fresh", "nanoda")
ALL_MODULES = "(all modules)"
NO_VERDICT = ("TIMEOUT", "ERROR")


def classify(passed, cause=None, outcome=None):
    """Outcome class of one item. `outcome` (TIMEOUT or ERROR) overrides: such an item has no verdict."""
    if outcome:
        if outcome not in NO_VERDICT:
            raise ValueError("outcome override must be one of %s, got %r" % (NO_VERDICT, outcome))
        return outcome
    if passed:
        return "PASS"
    return "FINDING:" + cause if cause else "FAIL"


def sha256_of(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def load_expected(path):
    """Return a list of dict rows. Raises ValueError on a malformed file (wrong header, bad value, duplicate key, finding/expected mismatch)."""
    text = open(path, encoding="utf-8", newline="").read()
    lines = [l.rstrip("\r") for l in text.split("\n") if l.rstrip("\r") != ""]
    if not lines or lines[0].split("\t") != HEADER:
        raise ValueError("EXPECTED.tsv: header must be " + "\t".join(HEADER))
    rows, seen = [], set()
    for n, l in enumerate(lines[1:], start=2):
        f = l.split("\t")
        if len(f) != len(HEADER):
            raise ValueError("EXPECTED.tsv line %d: %d columns, need %d" % (n, len(f), len(HEADER)))
        r = dict(zip(HEADER, f))
        if r["expected"] not in VALID:
            raise ValueError("EXPECTED.tsv line %d: expected must be one of %s" % (n, VALID))
        if r["checker"] not in CHECKERS:
            raise ValueError("EXPECTED.tsv line %d: unknown checker %r" % (n, r["checker"]))
        if (r["expected"] == "EXPECTED-FINDING") != bool(r["finding"]):
            raise ValueError("EXPECTED.tsv line %d: `finding` must be set exactly when expected is EXPECTED-FINDING" % n)
        if r["expected"] == "EXPECTED-FINDING" and not r["note"]:
            raise ValueError("EXPECTED.tsv line %d: an EXPECTED-FINDING row needs a note (the documented gap)" % n)
        k = (r["toolchain"], r["artifact"], r["root"], r["checker"])
        if k in seen:
            raise ValueError("EXPECTED.tsv line %d: duplicate row %s" % (n, k))
        seen.add(k)
        rows.append(r)
    return rows


def compare(rows, tc, artifacts, observed, unkeyed_failures, partial=False):
    """Pure comparison. observed: dict key -> class (key = (artifact, root, checker)). Returns (ok, table, gaps, diffs, not_run)."""
    scope = [r for r in rows if r["toolchain"] == tc and r["artifact"] in artifacts]
    table, gaps, diffs, not_run = [], [], [], []
    want = set()
    for r in scope:
        k = (r["artifact"], r["root"], r["checker"])
        want.add(k)
        exp = r["expected"]
        exp_class = {"PASS": "PASS", "FAIL": "FAIL", "EXPECTED-FINDING": "FINDING:" + r["finding"]}[exp]
        if k not in observed:
            not_run.append(k)
            table.append((k, exp, "NOT RUN", "NOT RUN"))
            continue
        got = observed[k]
        if got == exp_class:
            table.append((k, exp, got, "OK"))
            if exp == "EXPECTED-FINDING":
                gaps.append((k, r["finding"], r["note"]))
        else:
            table.append((k, exp, got, "DIFF"))
            why = " (no verdict: the check did not finish)" if got in NO_VERDICT else ""
            diffs.append("%s %s %s: expected %s (%s), observed %s%s" % (k[0], k[1], k[2], exp, exp_class, got, why))
    for k, got in sorted(observed.items()):
        if k not in want:
            diffs.append("%s %s %s: observed %s but EXPECTED.tsv has no row for it" % (k[0], k[1], k[2], got))
    for name in unkeyed_failures:
        diffs.append("unexpected failure with no expectation row: %s" % name)
    if not_run and not partial:
        for k in not_run:
            diffs.append("%s %s %s: expected row was not run (use --partial only for a deliberately partial run)" % k)
    ok = not diffs
    return ok, table, gaps, diffs, not_run


def report(items, tc, artifacts, expected_path, partial, log):
    """Print the comparison and the RESULT line. items: list of dicts from Ctx.record. Returns True for PASS."""
    log("EXPECTED.tsv: %s ; sha256 %s" % (expected_path, sha256_of(expected_path)))
    try:
        rows = load_expected(expected_path)
    except (ValueError, OSError) as e:
        log("DIFF: cannot use the expected-results file: %s" % e)
        print("RESULT: FAIL")
        return False
    observed, unkeyed, dup = {}, [], []
    for i in items:
        if i.get("key"):
            k = tuple(i["key"])
            if k in observed:
                dup.append(k)
            observed[k] = i["outcome"]
        elif not i["passed"]:
            unkeyed.append(i["item"])
    ok, table, gaps, diffs, not_run = compare(rows, tc, artifacts, observed, unkeyed, partial)
    for k in dup:
        diffs.append("%s %s %s: observed more than once in one run" % k)
        ok = False
    log("expected-results comparison, toolchain %s, artifacts %s: %d rows in scope" % (tc, ",".join(artifacts), len(table)))
    for k, exp, got, v in table:
        log("  %-3s %-22s %-20s expected %-16s observed %-18s %s" % (k[0], k[1], k[2], exp, got, v))
    for k, finding, note in gaps:
        log("DOCUMENTED GAP (not a failure): %s %s %s: %s. %s" % (k[0], k[1], k[2], finding, note))
    nv = [i for i in items if i.get("outcome") in NO_VERDICT]
    if nv:
        log("%d item(s) without a verdict (TIMEOUT or ERROR):" % len(nv))
        for i in nv:
            extra = ("after %.0f s" % i["seconds"]) if isinstance(i.get("seconds"), (int, float)) else "no elapsed time recorded"
            log("  %s: %s %s%s" % (i["item"], i["outcome"], extra, (" ; " + str(i["error"])) if i.get("error") else ""))
    for d in diffs:
        log("DIFF: " + d)
    if ok and partial and not_run:
        print("RESULT: PASS (PARTIAL RUN: %d expected rows not run: %s)" % (len(not_run), "; ".join("%s %s %s" % k for k in not_run)))
        return True
    print("RESULT: %s" % ("PASS" if ok else "FAIL"))
    return ok
