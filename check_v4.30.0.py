# SPDX-License-Identifier: MIT
"""Build and check A3, A6, A7 (Lean v4.30.0). usage: python3 check_v4.30.0.py [--work DIR] [--only A3,A6] [--skip-fresh] [--skip-nanoda] [--skip-default] [--cleanup-exports] [--resume] [--timeout-NAME S]
(Windows: python check_v4.30.0.py ...)  NAME = leanchecker, fresh, lean4export, nanoda, lake, cargo, git; the environment variable VB_TIMEOUT_<NAME> does the same; the older --timeout S sets leanchecker and fresh.
See group_runner.py for the steps."""
import os, sys
sys.dont_write_bytecode = True  # keep the bundle folder free of __pycache__
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from group_runner import run_group

if __name__ == "__main__":
    sys.exit(run_group("v4.30.0", sys.argv[1:], os.path.abspath(__file__)))
