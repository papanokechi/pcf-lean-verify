# ci/lean_check: Lean checks for Zenodo deposits

`.github/workflows/lean_checks.yml` runs one job per file `ci/targets/<name>.json`. Each job
fetches the deposit from Zenodo, rebuilds the Lean project on a GitHub-hosted runner, and
compares the printed axioms with a table kept in this repository.

## Adding a target
1. Put the deposit zip on Zenodo and note its record number, size, md5 and sha256.
2. Write `ci/targets/<name>.json` with the fields below. `<name>` is also the `name` field.
3. Write the expected-axioms table (a `.tsv`, header `name<TAB>axioms`, one row per declaration,
   axioms comma-separated, only propext, Classical.choice, Quot.sound allowed).
4. Push. The job `list targets` validates every target file; an invalid file fails that job.

## Fields of a target file
| field | meaning |
|---|---|
| `name` | job name and artifact name; letters, digits, `_`, `-` |
| `record` | Zenodo record number (integer) |
| `file` | file name of the zip inside the record |
| `size`, `md5`, `sha256` | expected size in bytes and digests of the zip |
| `project_dir` | folder of the Lean project inside the zip |
| `build_target` | argument of `lake build`; the project needs a root file `<build_target>.lean` |
| `axioms_file` | Lean file in the project that prints `#print axioms` lines |
| `expected` | table for the axioms file, relative to the repository root |
| `extra` | list of `{file, expected}`: Lean files from this repository compiled against the built project, each with its own table |

## What each job checks
- `fetch.py`: the record API lists the file with the expected size and md5; the download has the
  expected size, md5 and sha256; the zip has no unsafe member name, at most 5000 members and
  at most 500 MiB unpacked; the project has `lean-toolchain`, a lakefile, the axioms file and
  `<build_target>.lean`.
- `lake build <build_target>` succeeds (wall time and peak memory are logged).
- `check_axioms.py` on the axioms file: exit status 0, no error line, no `sorry` warning, every
  expected name printed exactly once with exactly the expected axioms, and no printed axiom
  outside the allowed three.
- Negative control: `NegControl.lean` has a `sorry`; `check_negcontrol.py` requires that the
  output shows `sorryAx`, so a checker that cannot see `sorry` fails the job.
- Each `extra` file goes through the same `check_axioms.py` checks.

## Reading the result
The job summary of each run shows an outcome table, wall times, resources, one row per
declaration (axioms and status), the negative control and one section per extra file. The
logs are in the artifact `lean-check-<name>-logs` (30 days). A green job means the claim
"closed in Lean (axioms: ...)" for that deposit, for the Lean and Mathlib versions it pins.
It is an AI check; no human referee has read the proofs.
