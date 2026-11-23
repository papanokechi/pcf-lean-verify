# CLEAN_RUN - one clean-machine run of this bundle (2026-11-23)

This file summarises one run of this bundle from an empty Linux environment. It is written for readers who were not there. It holds summary figures only; the raw logs of the run are not part of this folder.

**What kind of evidence this is.** One run, on one machine, made by the team that wrote the scripts. Nobody else has repeated it and nothing in it has been refereed. The outcomes below are the bundle's own (`PASS`, `FINDING:<cause>`) compared with `EXPECTED.tsv`. Each figure is **measured** (read from a log of the run), **derived** (arithmetic on measured figures) or **estimate**.

## 1. Result

- All three toolchain groups ended `RESULT: PASS` with a check exit code of 0 (table in section 3).
- 25 of 25 rows of `EXPECTED.tsv` matched: 24 `PASS` and the documented A5 `QEkr` nanoda finding `FINDING:sorryAx` (nanoda rejects the module because the proof contains `sorry`; see `KNOWN_ISSUES.md` item 1). A5 is formalized with documented gaps; it is not a proved theorem.
- No row ended `TIMEOUT` or `ERROR` (every row is `PASS` or the A5 finding), `--resume` was not used, and no job stopped.
- **Not a clean-machine result in one respect:** the operator removed the three Lean v4.29.0 build trees between the v4.29.0 and v4.30.0 groups, after that group's results were saved. The 25-row comparison used the saved results files; the v4.29.0 artifacts were not rebuilt for it (section 8).
- `EXPECTED.tsv` used: sha256 `afd2cb3d3a381c457d7314cd745516d392ebc6072f25564022a6ee3422efa11c`.
- The group results files the final comparison used (sha256 of each, equal in the distro and on the host copy):
  - `results_v4.29.0.jsonl`: `aa1d3f421388d0cc3f19b639611650049b65cecef405c4140a2bb0a9ad5b83f7`
  - `results_v4.30.0.jsonl`: `e5c94ef49a82b81555da3ae945195804c3991dc4f2a2098c573ad6239ca38948`
  - `results_v4.34.1.jsonl`: `f45ae8ae5897ef7c074bd249b44e82aac7aa65f55bf231ce63f75674684d6dac`

## 2. Environment

| Item | Value | Where it comes from |
|---|---|---|
| Date | 2026-11-23 (all times below are UTC) | logs of the run |
| Host | Windows, about 16 GB of RAM (reported 15.92 GB) | operator-side run report (secondary source) |
| Virtualisation | WSL 2, a freshly created Ubuntu 24.04 distro (24.04.5) | operator-side run report (secondary source); WSL 2 as stated for the run |
| `.wslconfig` | `memory=12GB`, `swap=16GB` | as configured for the run |
| Memory seen in the distro (`free -g`) | 11 GB of RAM, 16 GB of swap | job logs |
| C compiler | gcc (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0 | prerequisite log |
| Python | Python 3.12.3 | prerequisite log |
| elan | elan 4.4.0 (3cc76985a 2026-11-18) | prerequisite log |
| Rust | rustc 1.100.0 (0ef1bc386 2026-11-09); cargo 1.100.0 (3acc79c0c 2026-11-05) | prerequisite log |

The prerequisite step ended at 00:59:53Z and `fetch.py` ended at 01:02:06Z (14 files checked, 0 bad, `RESULT: PASS`). The three groups were run one after another with `--cleanup-exports`.

## 3. Wall time per group

| Group | Start | End | Wall time (derived: End - Start) | Result | Check exit |
|---|---|---|---|---|---|
| v4.29.0 | 2026-11-23T01:03:14Z | 2026-11-23T07:58:27Z | 24913 s (6.9 h) | RESULT: PASS | 0 |
| v4.30.0 | 2026-11-23T08:21:22Z | 2026-11-23T12:17:07Z | 14145 s (3.9 h) | RESULT: PASS | 0 |
| v4.34.1 | 2026-11-23T12:25:36Z | 2026-11-23T13:24:55Z | 3559 s (1.0 h) | RESULT: PASS | 0 |

The three groups together took 42617 s (11.8 h; derived), builds, cache downloads, controls, checks and nanoda exports included. The table in the README's "Expected run times" (39767 s) leaves out builds and downloads. The v4.29.0 group took longer than its derived figure there (A4 nanoda alone, export plus check: 10111.8 s); the other two took less.

## 4. The 25 rows against `EXPECTED.tsv`

Seconds are as recorded in each group's results file; for `nanoda` they are export plus check. `Declarations` is the count nanoda printed (`Checked N declarations with no typechecker errors`). Every row's observed outcome equals the expected outcome.

| Toolchain | Artifact | Root | Checker | Expected | Observed | Seconds | Declarations |
|---|---|---|---|---|---|---|---|
| v4.29.0 | A1 | (all modules) | leanchecker-default | PASS | PASS | 197.9 |  |
| v4.29.0 | A1 | Casoratian | leanchecker-fresh | PASS | PASS | 2141.6 |  |
| v4.29.0 | A1 | CasoratianConcrete | leanchecker-fresh | PASS | PASS | 1366.2 |  |
| v4.29.0 | A1 | Casoratian | nanoda | PASS | PASS | 2378.4 | 417,941 |
| v4.29.0 | A1 | CasoratianConcrete | nanoda | PASS | PASS | 1143.0 | 417,961 |
| v4.29.0 | A4 | (all modules) | leanchecker-default | PASS | PASS | 406.4 |  |
| v4.29.0 | A4 | EBR_uplift | leanchecker-fresh | PASS | PASS | 4017.9 |  |
| v4.29.0 | A4 | EBR_uplift | nanoda | PASS | PASS | 10111.8 | 670,670 |
| v4.29.0 | A5 | (all modules) | leanchecker-default | PASS | PASS | 133.9 |  |
| v4.29.0 | A5 | QEkr | leanchecker-fresh | PASS | PASS | 536.7 |  |
| v4.29.0 | A5 | QEkr | nanoda | EXPECTED-FINDING sorryAx | FINDING:sorryAx | 322.2 |  |
| v4.30.0 | A3 | (all modules) | leanchecker-default | PASS | PASS | 1808.8 |  |
| v4.30.0 | A3 | PcfContinuant | leanchecker-fresh | PASS | PASS | 625.4 |  |
| v4.30.0 | A3 | PcfContinuant | nanoda | PASS | PASS | 876.8 | 337,144 |
| v4.30.0 | A6 | (all modules) | leanchecker-default | PASS | PASS | 1548.0 |  |
| v4.30.0 | A6 | PcfC6 | leanchecker-fresh | PASS | PASS | 979.7 |  |
| v4.30.0 | A6 | PcfC6 | nanoda | PASS | PASS | 1242.5 | 409,226 |
| v4.30.0 | A7 | (all modules) | leanchecker-default | PASS | PASS | 2534.1 |  |
| v4.30.0 | A7 | PcfC7.Axioms3 | leanchecker-fresh | PASS | PASS | 1279.8 |  |
| v4.30.0 | A7 | PcfC7.Axioms3 | nanoda | PASS | PASS | 1182.7 | 387,204 |
| v4.34.1 | A2 | (all modules) | leanchecker-default | PASS | PASS | 236.3 |  |
| v4.34.1 | A2 | EvenQuadCFAnalytic | leanchecker-fresh | PASS | PASS | 733.8 |  |
| v4.34.1 | A2 | EvenQuadCF | leanchecker-fresh | PASS | PASS | 535.6 |  |
| v4.34.1 | A2 | EvenQuadCFAnalytic | nanoda | PASS | PASS | 453.1 | 293,328 |
| v4.34.1 | A2 | EvenQuadCF | nanoda | PASS | PASS | 403.9 | 289,519 |

## 5. Disk, memory and swap

Disk, inside the distro (`df -h /`, as printed) and on the Windows drive C: (free space as read from Windows):

| Group | Distro used at start | Distro used at end | Highest distro used seen (every 120 s) | Drive C: free at launch | Drive C: free after the group |
|---|---|---|---|---|---|
| v4.29.0 | 3.5G | 29G | 35G | 85.47 GB | 50.34 GB |
| v4.30.0 | 7.1G | 33G | 35G | 50.71 GB | 49.92 GB |
| v4.34.1 | 33G | 44G | 46G | 49.92 GB | 40.17 GB |

- Lowest drive C: free space read over the whole run: **33.99 GB** (141 reads, about one every 10 minutes; during the v4.30.0 group). Highest read: 85.63 GB, before the run. A peak between two reads would not show.
- Fall of drive C: free space, launch of the v4.29.0 group to the lowest read: **51.48 GB** (derived: 85.47 - 33.99). The read was 15.9 GB below the value after the group (derived: 49.92 - 33.99); the cause was not examined (the 16 GB swap file, which lives on the same drive, is a candidate).
- The virtual disk of the distro did not shrink when space was freed inside it: the free space of drive C: was 50.34 GB after the v4.29.0 group and 50.71 GB at the v4.30.0 launch, although the distro's used space fell from 29G to 7.1G in between (section 8).
- Without the removal described in section 8, the fall would have been larger by the three builds that were removed, about 22.2 GB (derived: 3 x 7.4 GB), so about 74 GB (**estimate**, not measured).

RAM and swap, from samples taken every 120 s inside the distro:

| Group | Samples | Lowest available RAM | Highest swap used |
|---|---|---|---|
| v4.29.0 | 208 | 4644 MB | 465 MB |
| v4.30.0 | 118 | 806 MB | 16382 MB |
| v4.34.1 | 30 | 8528 MB | 12 MB |

The v4.30.0 group used the whole 16 GB of swap (16382 MB of 16384 MB) with only 806 MB of RAM available at the lowest sample, and it still finished with `RESULT: PASS` and no timeout.

## 6. Cache origins

The line `lake exe cache get` printed for each artifact (one per artifact, as printed):

| Artifact | Line |
|---|---|
| A1 | `Using cache (Azure) from origin: leanprover-community/mathlib4` |
| A2 | `Using cache from origin: (some leanprover-community/mathlib4)` |
| A3 | `Using cache (Azure) from origin: (some leanprover-community/mathlib4)` |
| A4 | `Using cache (Azure) from origin: leanprover-community/mathlib4` |
| A5 | `Using cache (Azure) from origin: leanprover-community/mathlib4` |
| A6 | `Using cache (Azure) from origin: (some leanprover-community/mathlib4)` |
| A7 | `Using cache (Azure) from origin: (some leanprover-community/mathlib4)` |

Six artifacts print `(Azure)`; the A2 line (Lean v4.34.1) does not. The A2 log names `https://cache.mathlib.org/mathlib4-master` as the place it downloads 8908 files from. The origin is recorded as printed; no per-request network logging was done, so nothing is claimed about which host served each file.

## 7. WSL errors

While a group was running, calls to `wsl.exe` from Windows (the status polls) failed intermittently with the error code `0x8007274c`. Counted as log lines that contain the code, over the 164 files of the run's record (two independent readers gave the same counts): **12 lines**. 11 are in the status-poll log, all in the v4.29.0 group (1 while the A1 `Casoratian` nanoda row ran and 10 while the A4 `EBR_uplift` nanoda row, export and check, ran); 1 is in the watcher log of the v4.30.0 group (while the A3 `(all modules)` default check ran); none are from v4.34.1. **4 further lines** in the status-poll log read `unexpected EOF` (a shell quoting message from the poll command, not a `wsl.exe` code; its cause was not examined); all 4 fall in the A4 `EBR_uplift` nanoda row. That is 16 failed status calls in all. **All recovered; no row outcome affected:** each of the 15 failed polls in the poll log was followed by a successful poll 251 to 948 s later, the failed call in the watcher log was followed by a successful one, and every error falls inside the time span of a row that ended as expected (all 25 rows matched `EXPECTED.tsv`). No group died, `--resume` was not used, and no `wsl --shutdown` or `.wslconfig` change was made. A failed poll was not a failed job.

## 8. What the operator did between groups

At 08:19:05Z, after the v4.29.0 group had ended and its results had been written to `work/logs/results_v4.29.0.jsonl` (11 lines), the operator removed the three v4.29.0 build trees `work/projects/A1`, `A4` and `A5` (7.4 GB each) by hand. The bundle does not do this itself. The v4.29.0 group had already printed its own `RESULT: PASS` before the removal. The comparison of all 25 rows with `EXPECTED.tsv` used the three saved results files, not a rebuild of the v4.29.0 artifacts; this is within the bundle's `--resume` design, which keeps every finished row in `work/logs/results_<toolchain>.jsonl`. The disk figures in section 5 are with this removal.

## 9. What this run does not show

- It is one run by the team that wrote the scripts. It is not an independent replication.
- After the run the scripts were changed in three ways and in no other: line 1 of every `.py` file is now the licence header `# SPDX-License-Identifier: MIT`; `BUNDLE_VERSION` in `common.py` is now `"1.0.0"` (the results files of the run carry an earlier version string, so `--resume` run against those files would ignore their rows); the module docstring and one comment block of `common.py` were reworded. The code paths of the run are otherwise unchanged. That the scripts of this folder are the scripts the run used, apart from these three changes, rests on this folder's own change history, not on a hash comparison with the distro's copy (see the previous bullet).
- The records read for this summary do not include a hash comparison of the distro's copy of the bundle with this folder. The three results files do match the hashes recorded at the end of the run (section 1).
- The Windows commands of the README were not run. The Linux prerequisite commands were run by the operator's own step scripts on a clean distro; they were not compared line by line with the README text.
- Paths that did not occur were not exercised: no `TIMEOUT` or `ERROR` row, no `--resume`, no repair of a package clone without `HEAD` (that line was looked for in the v4.30.0 and v4.34.1 logs only).
- The disk peak is only as good as the sampling: drive C: was read about every 10 minutes and the distro every 120 s.
- A5 `QEkr` stays a documented gap: nanoda rejects it for `sorryAx`. The A5 statements have no paper statement (`STATEMENTS.md`).
- Nothing about the mathematics of the deposits was refereed by this run; it re-checks that the deposited Lean files compile and pass the kernel checkers listed in `CHECKERS.md`.
