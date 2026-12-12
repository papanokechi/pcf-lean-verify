# euler_fr pilot (Lean checks on GitHub Actions)

This folder holds a pilot: the Lean project `euler_fr_lean.zip` is rebuilt on a
GitHub-hosted runner instead of a local machine. It is a pilot and nothing more.

## Source
Zenodo record 25113318, file `euler_fr_lean.zip` (30015 bytes). Zenodo is the source of
truth; this repository holds no copy of the archive. `fetch_euler_fr.py` reads the record
through the Zenodo API and stops unless size, md5 and sha256 match the constants in the script.

## What the workflow checks (`.github/workflows/euler_fr_pilot.yml`)
1. fetch and verify the archive, then unpack it with a path-safe extractor;
2. Lean setup and Mathlib cache (`leanprover/lean-action`, pinned to a commit SHA);
3. `lake build EulerFR`, timed with `/usr/bin/time -v`;
4. `lake env lean Axioms.lean`, compared by `check_axioms.py` with `EXPECTED_axioms.tsv`
   (18 declarations; each axiom set inside propext, Classical.choice, Quot.sound);
5. negative control: `NegControl.lean` uses `sorry`; `check_negcontrol.py` passes only if
   `sorryAx` is flagged;
6. measurements and job summary; logs are kept as an artifact for 30 days.

## Reading the job summary
Open the run on the Actions page, then the summary of the job `euler-fr`. A green run shows
every outcome `success`, 18 rows with status OK, the negative control flagged, and the figures
(wall time per step, peak memory of the build, disk and memory before and after).

## Scope
Triggers: pushes to the `ci-pilot` branch and manual dispatch. Permissions: `contents: read`.
No secrets. `lake update` and `lake clean` are never run.
