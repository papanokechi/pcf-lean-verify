#!/usr/bin/env python3
"""Negative control: succeed only if sorryAx appears in the output of NegControl.lean.

  python3 check_negcontrol.py --output negcontrol_out.txt

Exit 0 and RESULT: PASS mean the control was flagged (the output names sorryAx).
Exit 1 and RESULT: FAIL mean it was not.
"""
import argparse
import hashlib
import sys


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--output", required=True)
    args = ap.parse_args()
    try:
        print(f"script sha256 {hashlib.sha256(open(__file__, 'rb').read()).hexdigest()}")
        data = open(args.output, "rb").read()
        print(f"input sha256 {hashlib.sha256(data).hexdigest()}")
        flagged = "sorryAx" in data.decode("utf-8", errors="replace")
    except Exception as e:  # an exception is a failed check
        print(f"FAIL REASON {e!r}")
        print("RESULT: FAIL")
        return 1
    print(f"CHECK sorryAx appears in the output: {flagged}")
    print("items checked 1")
    print("RESULT: PASS" if flagged else "RESULT: FAIL")
    return 0 if flagged else 1


if __name__ == "__main__":
    sys.exit(main())
