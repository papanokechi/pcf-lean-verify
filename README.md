# verify_bundle - re-check the Lean deposits A1-A7 from the Zenodo records

This repository (`papanokechi/pcf-lean-verify`, release `v1.0.0`) is a verification bundle. It lets someone with a Linux machine (Ubuntu 24.04, including WSL) or a Windows machine fetch the seven Lean deposits from Zenodo, rebuild them, and run two kernel checkers over them. It contains scripts, an expected-results file (`EXPECTED.tsv`) and four reports; it contains **no copy of any artifact**. A clean-machine run of this bundle, with its measured times and disk and memory use, is summarised in `CLEAN_RUN.md`. To get it: `git clone https://github.com/papanokechi/pcf-lean-verify verify_bundle`; the commands below assume that the folder is called `verify_bundle`.

**Status of this bundle: one full `fetch -> build -> check` run from an empty machine has been completed with these scripts (clean-machine run, 2026-11-23, WSL 2, Ubuntu 24.04; the changes made to the scripts after the run are named below). All three Lean groups ended `RESULT: PASS` and all 25 rows matched `EXPECTED.tsv` (24 PASS and the documented A5 `QEkr` nanoda finding). It was one run on one machine, made by the team that wrote the scripts; nobody else has repeated it, nothing in it has been refereed, and the Windows commands were not run. The operator removed the three Lean v4.29.0 build trees by hand between groups, after their results were saved, so the comparison of all 25 rows used the saved results files. `CLEAN_RUN.md` has the summary.** Two earlier clean-machine runs on Ubuntu 24.04 under WSL preceded this version. Earlier run A ran `fetch.py` to a `RESULT: PASS` and then stopped at the check script for Lean v4.29.0, because that README gave no way to install `elan`, Rust or a C compiler. Earlier run B (a clean WSL distro, with the README of that time) reproduced 9 of the 25 `EXPECTED.tsv` rows and produced no overall result: the Lean v4.29.0 group stopped when the A4 export reached a fixed 7200 s limit (the runner reported 7.2 GB of available RAM; the exception was not caught); the Lean v4.30.0 session ended without an end line (cause not found); and in the Lean v4.34.1 group `lake exe cache get` and `lake build` failed with "could not resolve 'HEAD' to a commit" on the Mathlib clone. This version answers those findings: timeouts that can be set by flag or environment variable, a row outcome `TIMEOUT` or `ERROR` instead of a crash, `--resume`, repair of a package clone that has no `HEAD`, README commands that work in a non-login shell, corrected disk figures, a memory section and long-run guidance. Unit tests with mutant controls cover this version's code with stub programs (processes that really sleep, raising stubs, a results file deleted during a run, a real `git` repository without `HEAD`), and earlier tests cover download verification, the zip extractor, the verdict logic and the comparison with `EXPECTED.tsv`. The run of 2026-11-23 did not exercise every code path of this version: no row ended `TIMEOUT` or `ERROR`, `--resume` was not used, and the repair of a package clone without `HEAD` was not triggered (looked for in the v4.30.0 and v4.34.1 logs only); those paths, and the part of the process-kill code that runs on Linux, rest on the stub tests only. After that run this README was edited to record the measured disk, memory and time figures. The scripts then received the licence header (line 1 of each `.py` file) and a new `BUNDLE_VERSION` string in `common.py` (`1.0.0`; the results files of the run carry the earlier string), and the module docstring and one comment block in `common.py` were reworded; no other change was made to any script (`CLEAN_RUN.md`, section 9). Treat your run as a further test. The results in `CHECKERS.md` come from the audit's own earlier runs, not from these scripts.

## Source of truth

The Zenodo deposits are the source of truth. `fetch.py` downloads each record's files through the Zenodo API and refuses to continue unless every file's size and md5 match the checksums the API publishes. Nothing in this folder replaces or edits a deposit.

| Key | Zenodo record | Version | Concept DOI | Toolchain group |
|---|---|---|---|---|
| A1 | 23073027 | v1.0.1 | 10.5281/zenodo.20500490 | Lean v4.29.0 |
| A2 | 23309312 | v1.1 | 10.5281/zenodo.20507295 | Lean v4.34.1 |
| A3 | 23072950 | v1.5 | 10.5281/zenodo.20578400 | Lean v4.30.0 |
| A4 | 23073057 | v1.0 | 10.5281/zenodo.23073056 | Lean v4.29.0 |
| A5 | 23073077 | v1.1 | 10.5281/zenodo.20575744 | Lean v4.29.0 |
| A6 | 23581163 | v1.0 | 10.5281/zenodo.23581162 | Lean v4.30.0 |
| A7 | 23596311 | v1.1.0 | 10.5281/zenodo.23181477 | Lean v4.30.0 |

## What is in this folder

| File | Purpose |
|---|---|
| `fetch.py` | Download and verify the seven records. `--verify-only` re-checks files already on disk without using the network. Writes `MANIFEST.tsv` (path, size, md5, sha256). |
| `check_v4.29.0.py`, `check_v4.30.0.py`, `check_v4.34.1.py` | One script per toolchain group: build the artifacts, run the checkers, write a result file. Every row ends as `PASS`, `FAIL`, `FINDING:<cause>`, `TIMEOUT` or `ERROR`, and is appended to `work/logs/results_<toolchain>.jsonl` as it finishes. `--resume` continues a stopped run; `--timeout-NAME` sets a time limit; `--cleanup-exports` deletes each nanoda export after its check. See "Run it". |
| `group_runner.py`, `common.py`, `expected.py` | Shared code used by the three `check_*` scripts. `expected.py` loads `EXPECTED.tsv` and compares it with what the run observed. `common.py` holds the time limits, the kill of a timed-out process and everything it started, the results file, and the repair of a package clone that has no `HEAD`. |
| `EXPECTED.tsv` | The expected outcome of every (toolchain, artifact, root, checker) item: 25 rows, 24 PASS and one documented finding (A5 `QEkr` under nanoda). |
| `AXIOMS.md` | Axiom sets of every declaration in the rebuilt artifacts. |
| `CHECKERS.md` | Checker results, controls, revisions, timings. |
| `STATEMENTS.md` | Statement fidelity: Lean statements against the papers, two sequential reading passes by the same agent, reconciled (31 rows; 3 NO PAPER STATEMENT). |
| `KNOWN_ISSUES.md` | Things to know before trusting a result. Read it. |
| `CLEAN_RUN.md` | Summary of one clean-machine run of this bundle (2026-11-23): environment, wall times, the 25 rows against `EXPECTED.tsv`, disk, memory and swap use, cache origins, the WSL errors, and what the operator did between groups. Summary figures only. |
| `LICENSE` | MIT licence text for the files of this repository (see "Licences"). |
| `CITATION.cff` | Citation metadata (GitHub "Cite this repository"). |
| `.gitignore` | Ignores the `work/` folder that the scripts create. |
| `README.md` | This file. |

## Prerequisites

This section lists every command a verifier must run on a clean machine, in the order in which to run them: choose the Linux block (Ubuntu 24.04, including WSL) or the Windows block, run its steps top to bottom, then go to "Run it". The commands were written from the installers' own documentation and from the installer scripts as downloaded (the options used exist in them); an equivalent set of Linux commands (`build-essential`, `git`, `curl`, `elan`, Rust) was run on a clean WSL distro on 2026-11-23 (`CLEAN_RUN.md`); the Windows commands have not been run on a clean machine (see the status above).

What the scripts need on the PATH:

- Python 3 (the scripts were tested with 3.12): the command is `python3` on Linux and `python` on Windows. The scripts never call `python` themselves.
- `git`, and `curl` on Linux.
- **A C compiler and linker.** `cargo` links the nanoda build through the system's C toolchain: on Linux this is `gcc`/`cc` and `make`, supplied by the `build-essential` package; on Windows it is the MSVC build tools (the "Desktop development with C++" workload). Without it the nanoda step stops at `cargo build`.
- `elan` (provides `lake`, and fetches the Lean toolchain each deposit pins) and a Rust toolchain (`cargo`). `cargo` is only checked when the nanoda step starts, after the builds; install it before you start, to avoid a late stop. The scripts check for the tools they need and stop if one is missing, and the message points here.
- `nanoda_lib` and `lean4export` need no manual build: at the nanoda step the scripts clone them into `<work>/tools/` at the pinned revisions (below) and build them with `cargo` and `lake`.
- Memory: the A4 export needs about 8 GB, and a machine with less available RAM is much slower; earlier run B (7.2 GB available) did not finish it in 7200 s. 16 GB RAM was enough on the audit machine (8 logical cores). On WSL see "Memory" below, because a WSL virtual machine gets only part of the host's RAM by default.
- On Linux, a shell that is not a login shell (`bash -c '...'`, a script, `ssh host 'command'`) has not read the setup files of `elan` and `cargo`. Start every block that runs these tools with `. "$HOME/.elan/env"; . "$HOME/.cargo/env"`, as the Linux blocks below do; the scripts' "missing required tools" message repeats this.
- Network access to `zenodo.org`, to fetch Mathlib's cache (`lake exe cache get`), to clone `nanoda_lib` and `lean4export`, and to the installer addresses below.
- Free disk: see "Disk space" below. Each group run refuses to start below 40 GB free, which is a floor and not the space the run needs.

### Linux (Ubuntu 24.04, including WSL)

On WSL, do step 0 before the others. On other Linux machines skip it.

**Step 0 (WSL only; recommended): a clean environment.** The bundle should be the only thing from Windows that the run can see. `appendWindowsPath=false` keeps Windows programs (a Windows `python.exe`, `git.exe`, `cargo.exe` or `lake.exe`) off the Linux PATH, where they could hide a missing Linux tool; `enabled=false` under `[automount]` stops the Windows drives from being mounted under `/mnt`. Apply both **after copying the bundle in**, because once the drives are not mounted the bundle cannot be copied from `/mnt`:

```bash
# inside the distro: copy the bundle in while the Windows drives are still mounted
cp -r /mnt/c/PATH/TO/verify_bundle ~/verify_bundle
# then add the two settings to /etc/wsl.conf
printf '\n[interop]\nappendWindowsPath=false\n\n[automount]\nenabled=false\n' | sudo tee -a /etc/wsl.conf
```

If `/etc/wsl.conf` already has an `[interop]` or `[automount]` section, edit that section instead of appending a second one. Restart the distro so the file is read (`DISTRO` is the name that `wsl -l -v` shows):

```powershell
# in Windows PowerShell
wsl --terminate DISTRO
```

Open the distro again and check: `/mnt/c` is now an empty directory (it is neither absent nor a mount of the Windows drive), so `ls -A /mnt/c` prints nothing, and the second command should print 0:

```bash
ls -A /mnt/c
echo "$PATH" | tr ':' '\n' | grep -c '^/mnt/'
```

With automount off and `appendWindowsPath` left on, `wsl.exe` prints a "Failed to translate" line for every Windows PATH entry (earlier run A saw this); `appendWindowsPath=false` avoids that. From Windows, results can still be read through the distro's network path `\\wsl.localhost\DISTRO\home\USER\verify_bundle\work` (not tested here).

**Steps 1 to 5 (every Linux machine):**

```bash
# 1. system packages (sudo): C compiler and make, git, curl, certificates, Python 3
sudo apt-get update && sudo apt-get install -y build-essential git curl ca-certificates python3

# 2. elan (provides lake); no default toolchain, each deposit pins its own
curl https://elan.lean-lang.org/elan-init.sh -sSf | sh -s -- -y --default-toolchain none

# 3. Rust (provides cargo)
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

# 4. put both on the PATH of this shell (later login shells read them from ~/.profile; a shell that is not a login shell does not: see below)
. "$HOME/.elan/env"
. "$HOME/.cargo/env"

# 5. check that everything is found
python3 --version && git --version && gcc --version && make --version && elan --version && cargo --version && command -v lake
```

If you did not do step 0, copy or unpack the bundle to a folder of your own (for example `~/verify_bundle`) before "Run it".

**Non-login shells.** In earlier run B, `bash -l` found `lake`, `elan` and `cargo`, `bash -i` found `cargo` only, and a plain `bash -c '...'` found none of them, because only a login shell reads `~/.profile`. The commands in this README do not depend on that: the block above sets the PATH in step 4 itself, and the "Run it" block for Linux starts with the same two lines (`. "$HOME/.elan/env"; . "$HOME/.cargo/env"`), so each block works when pasted into a non-login shell, for example `wsl -d DISTRO -- bash -c '...'`. The scripts do not look for `elan` or `cargo` on their own; if one is missing they stop with a message that names the tool and repeats this advice.

### Windows

Run these in Windows PowerShell, in this order. Installers are downloaded to the temporary folder, not into the bundle.

```powershell
# 1. Git and Python 3 (skip what is already installed)
winget install --id Git.Git -e
winget install --id Python.Python.3.12 -e

# 2. MSVC build tools, with the C++ workload (the linker that Rust needs; a large download)
winget install --id Microsoft.VisualStudio.2022.BuildTools -e --override "--passive --wait --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"

# 3. elan (provides lake); no default toolchain, each deposit pins its own
Set-Location $env:TEMP
Invoke-WebRequest https://elan.lean-lang.org/elan-init.ps1 -OutFile elan-init.ps1
powershell -ExecutionPolicy Bypass -Command ".\elan-init.ps1 -NoPrompt 1 -DefaultToolchain none"

# 4. Rust (provides cargo)
Invoke-WebRequest https://win.rustup.rs/x86_64 -OutFile rustup-init.exe
.\rustup-init.exe -y
```

5. Close PowerShell and open a fresh PowerShell window, so that the PATH changes of steps 1 to 4 apply, then check:

```powershell
python --version; git --version; elan --version; cargo --version; Get-Command lake
```

### Disk space

Each figure is marked **measured** (read from a log or a table named in the last column), **derived** (arithmetic on measured figures, shown) or **estimate** (not measured). There are two sets of measured figures. Those of earlier run B come from a clean WSL distro that ran the Lean v4.29.0 group (A1, A4, A5) and the builds of the Lean v4.30.0 group (A3, A6, A7); the Lean v4.34.1 group (A2) never built there, and the A4 and A5 nanoda steps did not finish, so **they are lower bounds for a complete run**. Those of the run of 2026-11-23 come from one complete run (`CLEAN_RUN.md`); in that run the operator removed the three Lean v4.29.0 builds (7.4 GB each) by hand between the v4.29.0 and v4.30.0 groups, so its disk figures are lower than those of a run that keeps them. `df` figures are quoted as `df -h /` printed them.

| Item | Value | Kind | Source or derivation |
|---|---|---|---|
| Distro `df -h /` used, before the v4.29.0 group | 3.5G | measured | report of earlier run B, section 4 (its log is not included) |
| Distro used, after the v4.29.0 group (A1, A4, A5 builds, `nanoda_lib`, `lean4export`, a partial A4 export) | 34G | measured | same table |
| Distro used, when the v4.30.0 retry started (A3, A6, A7 built) | 59G | measured | same table, `s11` attempt 2 |
| Distro used, at the end of the run | 63G | measured | same table, `s13` |
| Growth during the v4.29.0 group | 30.5 GB | derived | 34 - 3.5 |
| Growth during the v4.30.0 group (three builds and their Mathlib caches) | 25 GB | derived | 59 - 34 |
| Growth during the v4.34.1 attempts (A2 did not build) | 4 GB | derived | 63 - 59 |
| Windows drive C: free space, before and after the run | 111.00 GB and 39.46 GB | measured | same report, section 4 |
| Fall of the free space of the Windows drive | 71.54 GB | derived | 111.00 - 39.46 |
| Fall of the Windows drive minus the distro's used space | 8.54 GB | derived | 71.54 - 63; the cause was not examined |
| Distro used, run of 2026-11-23: start and end of the v4.29.0, v4.30.0 and v4.34.1 groups | 3.5G to 29G; 7.1G to 33G; 33G to 44G | measured | `CLEAN_RUN.md`, section 5 |
| Distro used, run of 2026-11-23, highest value in the samples taken every 120 s | 46G (during v4.34.1) | measured | same |
| Windows drive C: free, run of 2026-11-23: at the v4.29.0 launch, lowest read, after the v4.34.1 group | 85.47 GB, 33.99 GB, 40.17 GB | measured | same; read about every 10 minutes, so a peak between reads is not seen |
| Fall of the free space of drive C:, run of 2026-11-23, launch to the lowest read (builds removed between groups) | 51.48 GB | derived | 85.47 - 33.99 |
| The same fall if the three v4.29.0 builds had been kept | about 74 GB | estimate | 51.48 + 22.2 (3 x 7.4 GB) |
| Nanoda export of A4 (the largest of the nine roots) | 5.64 GB | measured | `CHECKERS.md`, audit |
| Nanoda exports of all nine roots, summed | 21.3 GB | derived | the nine sizes in `CHECKERS.md` (2.55, 2.55, 1.46, 1.44, 1.74, 5.64, 1.32, 2.42, 2.22 GB) |
| **Plan for all three groups, `--cleanup-exports` ON (the commands below)** | **about 80 GB free** | estimate | run of 2026-11-23: 51.48 GB fall measured with the v4.29.0 builds removed between groups; about 74 GB derived if they are kept (rows above); rounded up |
| Plan for all three groups, `--cleanup-exports` OFF, Linux | about 100 GB free | estimate | 63 GB + 21.3 GB of exports + the A2 build (not measured), rounded up |
| Plan, `--cleanup-exports` OFF, Windows | between 80 and 100 GB | estimate | the scripts compress each export in place with `compact`; the ratio was not measured |

The README of earlier run B gave about 50 GB and about 65 GB as peaks, derived from 43 GB for the builds. The measurements of earlier run B contradict that: the distro already held 59G after two of the three groups had built. Those two figures are withdrawn.

The run of 2026-11-23 removed the three v4.29.0 builds by hand between the v4.29.0 and v4.30.0 groups, after that group's results had been written to `work/logs/results_v4.29.0.jsonl`. The bundle does not do this itself. The removal lowered the distro's used space (29G at the end of the v4.29.0 group, 7.1G at the start of the v4.30.0 group) but did not return space to the Windows drive (50.34 GB free after the group, 50.71 GB at the next launch), because the virtual disk does not shrink (next paragraph).

**The virtual disk of a WSL distro does not shrink afterwards.** Space freed inside the distro (deleted exports, a deleted `work/` folder) is not returned to the Windows drive by itself; the `ext4.vhdx` file keeps the size it grew to. Plan the free space of the Windows drive for the peak, not for what is left at the end. Giving the space back needs a separate step on the Windows side (see Microsoft's WSL documentation; not tested here). Removing the whole distro with `wsl --unregister DISTRO` returns all of it and deletes everything in that distro.

The free-disk check of each group run (40 GB) is a floor that stops a run that cannot work at all; it is not a peak figure, and it is per group. It reports the free space it measured and the folder it measured on. **On WSL that figure is the distro's virtual disk, which can report a very large size; it is not the free space of the Windows drive that holds the virtual disk. Check the free space of that Windows drive yourself, against the figures above.**

### Memory

The runner prints the available RAM when a group starts and warns below 10 GB. The A4 export needs about 8 GB. In earlier run B the runner reported 7.2 GB available, and the A4 `lean4export` call did not finish within 7200 s; on the audit machine (16 GB) the same export took 2512 s (`CHECKERS.md`). With too little RAM the exports become much slower, so a machine that is short of memory needs the larger `--timeout-lean4export` below, or more memory.

On WSL, the virtual machine gets only part of the host's RAM. Microsoft's WSL documentation gives half of the host's memory as the default (not re-checked here). To give it more, create or edit `%UserProfile%\.wslconfig` in Windows (the setting used in the run of 2026-11-23, on a host with 16 GB of RAM):

```ini
[wsl2]
memory=12GB
swap=16GB
```

Use a `memory=` value that leaves the host enough for Windows itself (about 12 GB suits a host with 16 GB). The swap file also lives on the Windows drive, so add its size to the disk figures above. Then stop the VM with `wsl --shutdown` in Windows PowerShell and open the distro again; check with `free -g`.

**Measured (run of 2026-11-23: host with 16 GB of RAM, `memory=12GB`, `swap=16GB`; `CLEAN_RUN.md`).** Treat 12 GB as the practical minimum: it is the smallest setting that has been run to completion, and less was not tried. With it the Lean v4.30.0 group used all 16 GB of swap (16382 MB at most; the lowest available RAM was 806 MB) and still ended `RESULT: PASS` with no timeout; the lowest available RAM was 4644 MB in the v4.29.0 group (swap at most 465 MB) and 8528 MB in the v4.34.1 group (swap at most 12 MB). While the groups were running, calls to `wsl.exe` from Windows failed intermittently with the error code `0x8007274c` (12 log lines in all: 11 during the v4.29.0 group, 10 of them while the A4 `nanoda` row (export and check) ran, and 1 during the v4.30.0 group; 4 further log lines read `unexpected EOF`; all recovered, no row outcome affected; counts and method in `CLEAN_RUN.md`, section 7); no job stopped. Start each group as a detached background job that outlives the terminal you used (that run launched each one from a separate minimized `wsl` process) and poll it with separate calls: a failed poll is not a failed job.

## Run it

Run the scripts from the bundle's root folder (the folder that holds `fetch.py`). They also work from any other folder when you give the absolute path of the script: each script finds its own files, and `EXPECTED.tsv`, by its own location, and it writes no `__pycache__`. The work directory `--work` defaults to `work/` inside the bundle root; a relative `--work` is resolved against the bundle root, never against the current directory; give an absolute path to put it elsewhere.

Linux (bash):

```bash
. "$HOME/.elan/env"; . "$HOME/.cargo/env"       # needed in a shell that is not a login shell; harmless otherwise
cd ~/verify_bundle
python3 fetch.py
python3 check_v4.29.0.py --cleanup-exports      # A1, A4, A5
python3 check_v4.30.0.py --cleanup-exports      # A3, A6, A7
python3 check_v4.34.1.py --cleanup-exports      # A2
```

Windows (PowerShell):

```powershell
Set-Location C:\PATH\TO\verify_bundle
python fetch.py
python check_v4.29.0.py --cleanup-exports      # A1, A4, A5
python check_v4.30.0.py --cleanup-exports      # A3, A6, A7
python check_v4.34.1.py --cleanup-exports      # A2
```

`--cleanup-exports` (given in the commands above): after nanoda has finished with an export, the script records the export's sha256 and size (in `work/logs/result_<toolchain>.json` and on the log line `export ...`) and then deletes the export. The verdicts and the comparison with `EXPECTED.tsv` do not depend on it. Without the option the exports stay on disk (see "Disk space").
Options of the `check_*` scripts: `--work DIR` (see above), `--only A1,A4` (subset), `--skip-default`, `--skip-fresh`, `--skip-nanoda`, `--cleanup-exports` (delete each nanoda export after its check; off unless given), `--resume` (continue a stopped run; see "Long runs"), `--timeout-NAME SECONDS` and the environment variables `VB_TIMEOUT_<NAME>` (time limits; see "Time limits"), `--timeout SECONDS` (the older form: sets the limits of `leanchecker` and `fresh`), `--expected PATH` (default: `EXPECTED.tsv` next to the scripts), `--partial` (a deliberately partial run; see below). Logs are never overwritten: a second run writes `_2`, `_3`, ... next to the earlier log. Each script prints the time limits in force, a per-row comparison with `EXPECTED.tsv`, ends with a line `RESULT: PASS` or `RESULT: FAIL`, and writes `work/logs/result_<toolchain>.json` listing every item. Each finished row is also appended at once to `work/logs/results_<toolchain>.jsonl` (one JSON object per line).

Every row ends as one outcome: `PASS`, `FAIL`, `FINDING:<cause>` (a documented gap), `TIMEOUT` (its time limit was reached: the script kills the process and everything it started, records the elapsed time, and goes on with the next row) or `ERROR` (the row raised an exception: the script records its text, with no traceback, and goes on). A `TIMEOUT` or `ERROR` row has no verdict, so the final comparison with `EXPECTED.tsv` is `RESULT: FAIL` and lists those rows; it is never taken as a pass.

### Time limits

Each limit is in seconds. The order of precedence is the flag `--timeout-NAME S`, then (for `leanchecker` and `fresh` only) the older `--timeout S`, then the environment variable `VB_TIMEOUT_<NAME>` (NAME in capitals), then the default. A value that is not a positive whole number stops the run with a message. The limits in force are printed when the run starts.

| NAME | What it limits | Default (s) |
|---|---|---|
| `leanchecker` | one `leanchecker` call in default mode, and the control calls | 10800 (3 h) |
| `fresh` | one `leanchecker --fresh` call (one root module) | 10800 (3 h) |
| `lean4export` | one `lean4export` call (one root module) | 28800 (8 h) |
| `nanoda` | one nanoda check of one export | 14400 (4 h) |
| `lake` | `lake exe cache get` and `lake build` of a project, the control build, and the `lake build` of `lean4export` | 14400 (4 h) |
| `cargo` | the `cargo build` of nanoda | 3600 (1 h) |
| `git` | each `git` call (clone, checkout, the check of a package clone) | 1800 (30 min) |

Basis for the `lean4export` default: the audit's A4 export took 2512 s on a 16 GB machine (`CHECKERS.md`); on the machine of earlier run B, with 7.2 GB available, it did not finish within 7200 s, so the limit of that version was too low there. 28800 s is 11.5 times the audit figure (derived: 28800 / 2512). It is a margin, not a prediction; the real time on a machine with little RAM was not measured. With `--cleanup-exports` ON, a `lean4export` that times out leaves no partial export on disk.

Example: `python3 check_v4.29.0.py --cleanup-exports --timeout-lean4export 43200 --resume`, or `VB_TIMEOUT_LEAN4EXPORT=43200 python3 check_v4.29.0.py`.

### Long runs

A full run takes many hours (see "Expected run times"). Each toolchain group is a separate script and can be run alone, on a different day: `check_v4.29.0.py` covers A1, A4, A5; `check_v4.30.0.py` covers A3, A6, A7; `check_v4.34.1.py` covers A2. A run that stops (a time limit, a closed terminal, a power cut) is continued with the same command plus `--resume`:

```bash
python3 check_v4.29.0.py --cleanup-exports --resume
```

`--resume` reads the latest `work/logs/results_<toolchain>.jsonl` and skips every row that already ended `PASS`, `FAIL` or `FINDING`. Rows that ended `TIMEOUT` or `ERROR` are run again. Rows written by another bundle version, or for another toolchain, are ignored. The bundle version of this release is `1.0.0` (`BUNDLE_VERSION` in `common.py`). Results files written by earlier versions of this bundle carry another version string, so their rows are not reused, and those rows run again; this includes the results files of the 2026-11-23 clean-machine run. A half-written last line (a run killed in the middle of a write) is ignored. The final comparison with `EXPECTED.tsv` still covers all 25 rows, the skipped ones included. Rows already recorded are listed in the log as `resumed from results file`. The cache download and the build of each project run again but are quick when the caches are present (earlier run B, second attempt: 3 to 4 s per build, 17 to 41 s per `lake exe cache get`; its log is not included). A package clone with no `HEAD` (the v4.34.1 failure of earlier run B) is detected before the build: the script deletes that project's `.lake` folder and rebuilds it from the pins in the lake manifest, and logs it. It never runs `lake update`. If the results file disappears or changes size during a run, the run stops with `RESULT: FAIL`.

## Expected results (`EXPECTED.tsv`)

`RESULT: PASS` means **every item matched `EXPECTED.tsv`**; it does not mean every artifact is machine-checked. Each row gives a toolchain, artifact, root, checker (`leanchecker-default`, `leanchecker-fresh`, `nanoda`), the expected outcome (`PASS`, `FAIL` or `EXPECTED-FINDING`), the finding, and a note. The script prints the sha256 of the file it used, then for every row the expected outcome, the observed outcome and `OK` or `DIFF`.

- The only `EXPECTED-FINDING` row is **A5 `QEkr` under nanoda** (finding `sorryAx`): nanoda rejects the module with exit code 101 (`QEkr.q_ekr depends on sorryAx`) because its proof contains `sorry`; leanchecker accepts it. It is printed as `DOCUMENTED GAP (not a failure)` and counts as a match only if nanoda fails *for that reason*; a pass, or a failure with another cause, is a `DIFF`. See `KNOWN_ISSUES.md` item 1. Do not describe A5 as a proved theorem.
- Every other row is expected to be PASS (source: `CHECKERS.md`).
- The result is `FAIL` for any `DIFF`, any observed item with no expected row, any expected row that was not run, any failed build or control, or a malformed `EXPECTED.tsv`. A run that skips rows through `--only` or the `--skip-*` options must either cover the missing rows on purpose with `--partial`, which prints `RESULT: PASS (PARTIAL RUN: n expected rows not run: ...)` and still fails on any real `DIFF`, or fail. With `--only`, only the rows of the chosen artifacts are in scope.

## What the checks are

1. **Controls first.** For each toolchain a tiny project is built with a good module and a bad module (`hacked : False`, admitted with `debug.skipKernelTC`). Each checker must accept the good one and reject the bad one **with its own failure message**; a crash does not count. Only then are the real artifacts checked.
2. **leanchecker, default mode.** Replays every declaration of the project's own modules; imported modules (Mathlib, Lean core) are trusted from their cached `.olean` files.
3. **leanchecker, `--fresh`.** Replays everything in the root module's import closure, Mathlib included. Slow (A4: about 75 minutes on an idle machine).
4. **nanoda.** An independent implementation of the Lean kernel. Each root module is exported with `lean4export` and the export is checked by nanoda. A pass needs the export exit code 0, nanoda exit code 0, the line `Checked N declarations with no typechecker errors`, and no `panicked` on stderr. The message `1 pretty printer errors: Unable to print axioms` is benign and appears every time.

**Wording matters:** leanchecker is a kernel replay: *the same kernel implementation* that compiled the code. Only nanoda is an *independent implementation*. Default-mode leanchecker also trusts the Mathlib `.olean` files; `--fresh` and nanoda do not.

## Expected run times

Two kinds of figures, kept apart. **Measured on the audit machine** (16 GB, 8 logical cores, mostly under heavy contention: several builds and checkers shared it, the nanoda runs shared it with other jobs, and only the A4 `--fresh` rerun had it otherwise idle; indicative only): the per-root times in `CHECKERS.md`. **Derived** from them (sums of the table cells; the builds and the Mathlib cache downloads are not in them):

| Group | `leanchecker` default | `leanchecker --fresh` | nanoda, export + check | Total (derived) |
|---|---|---|---|---|
| Lean v4.29.0 (A1, A4, A5) | 3131 s | 9571 s | 4717 s + 2426 s = 7143 s | 19845 s (5.5 h) |
| Lean v4.30.0 (A3, A6, A7) | 6235 s | 6044 s | 1843 s + 1096 s = 2939 s | 15218 s (4.2 h) |
| Lean v4.34.1 (A2) | 944 s | 2849 s | 612 s + 299 s = 911 s | 4704 s (1.3 h) |
| All three | | | | 39767 s (11.1 h) |

The audit's own total, with builds, controls and the Mathlib cache download, was roughly 16 hours of machine time (the download about 4 hours of that). **Measured on the machine of earlier run B** (a WSL VM with 7.2 GB of available RAM; partial run, so only these steps): `lake exe cache get` and `lake build` for A1 took 589 s and 169 s, for A4 630 s and 1329 s, for A5 507 s and 144 s (3368 s in all: derived); for A3, A6 and A7 (v4.30.0, attempt 1) 202, 177 and 164 s and 46, 59 and 100 s. The v4.29.0 group ran 23272 s (6.5 h) of wall time and stopped at the A4 `lean4export` call, which was cut off at its 7200 s limit. The A2 cache download took 56 s and failed. **Measured on the machine of the run of 2026-11-23** (a WSL VM with 12 GB of memory and 16 GB of swap; a complete run, with builds, cache downloads, controls, checks and nanoda exports; `CLEAN_RUN.md`): the wall time was 24913 s (6.9 h) for the Lean v4.29.0 group, 14145 s (3.9 h) for v4.30.0 and 3559 s (1.0 h) for v4.34.1, 42617 s (11.8 h) in all (derived: the sum of the three). The derived table above leaves out builds and downloads; the v4.29.0 group took longer than its derived figure there (A4 nanoda alone, export plus check: 10111.8 s), the other two groups took less. Plan each group on its own (see "Long runs"). Per-root nanoda times are in `CHECKERS.md`; the largest is A4 (export 42 min, nanoda 24 min, 670,670 declarations on the audit machine).

## Pinned tool revisions

- nanoda_lib: `0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929` (a master revision, not a tagged release).
- lean4export: `v4.29.0` -> `5a53b634f6a3e21e55b4852337c4fcf0781ad1aa`; `v4.30.0` -> `a3e35a584f59b390667db7269cd37fca8575e4bf`; for the v4.34.1 toolchain (A2) **lean4export v4.34.0** (`076e8e57707e813375e8f9da8bf989799ace9680`) is used with toolchain v4.34.1, because **lean4export has no v4.34.1 tag**. This is a version pairing, not an exact match; nanoda accepted the A2 exports built that way (`KNOWN_ISSUES.md` item 12).
- The scripts print the sha256 of the nanoda binary they built; the audit's binary was `6eec12510fd6572a7780701b269957d177e6131d0fba83c1a64ce2784edceb97` (it may differ on another machine or Rust version; the audit used rustc 1.100.0).

## Formalized with documented gaps (A5)

A5 (`QEkr`) is **formalized with documented gaps**. `QEkr.q_ekr` is **not machine-checked**: its proof contains `sorry`. Twelve supporting declarations are sorry-free and use only `propext`, `Classical.choice`, `Quot.sound`. The record has no paper statement for A5, so its three statement rows (A5-1..A5-3 in `STATEMENTS.md`) are tagged NO PAPER STATEMENT: the Lean statement is the deposited claim. nanoda rejects the module as described above. Do not describe A5 as a proved theorem.

## Axiom sets (A3 coverage)

`AXIOMS.md` reports axiom sets from `collectAxioms` over every non-internal declaration in each rebuilt artifact's modules; for A3 that is 124 declarations with 5 distinct axiom sets. The A3 deposit's own `Check.lean` prints `#print axioms` for only 87 of those 124 declarations and does not print `PcfGeneralCaso.casoMat`, so it misses the fifth set, `[Quot.sound]`. Both counts are stated in `AXIOMS.md` and `KNOWN_ISSUES.md` item 5; the A3 total is 5.

## Licences

**The deposits keep their own licences.** From the Zenodo API records and the licence files in the deposits:

| Key | Zenodo record licence | Files inside the deposit |
|---|---|---|
| A1 | Apache-2.0 | `LICENSE`: Apache-2.0 |
| A2 | CC-BY-4.0 | no licence file |
| A3 | CC-BY-4.0 | `LICENSE` (CC BY 4.0 text), `LICENSE-CODE` (Apache-2.0) |
| A4 | Apache-2.0 | `LICENSE`: Apache-2.0 |
| A5 | CC-BY-4.0 | `LICENSE` (MIT), `LICENSE-DOCS` |
| A6 | CC-BY-4.0 | `LICENSE` (MIT) in `artifact\` |
| A7 | CC-BY-4.0 | `LICENSE-CC-BY-4.0.txt`, `LICENSE-MIT.txt`, `lean\LICENSE` (MIT) |

Several records state a record-level licence that differs from the licence file inside the artifact; this bundle does not resolve that, it only reports it.

**Licence of the bundle's own files: MIT** (`LICENSE` in this repository, copyright 2026 Papanokechi). Every script carries `SPDX-License-Identifier: MIT` on line 1. The licence covers the scripts, `EXPECTED.tsv` and the reports and documents of this bundle; it does not cover the deposits, which keep their own licences (table above). The four reports (`AXIOMS.md`, `CHECKERS.md`, `STATEMENTS.md`, `KNOWN_ISSUES.md`) and `EXPECTED.tsv` quote Lean source and paper text from CC-BY-4.0 or Apache-2.0 records, so attribution to the records is needed wherever they are reused.

## What this bundle does not do

It does not publish anything, write to Zenodo, create a repository, or modify any deposit, lakefile, manifest or toolchain pin. It does not run `lake update`. The audit that produced the reports kept its logs, scripts and failed attempts in a separate local folder that is not part of this bundle.

## References to files not in this repository

`STATEMENTS.md`, `AXIOMS.md` and `CHECKERS.md` are reports of the audit and are kept as written. They quote some file names that are not files of this repository. Each such name was checked against the downloaded Zenodo files: the 14 files that `fetch.py` downloads (listed in `MANIFEST.tsv`) and the members of the zip files among them. The names fall into four groups. Reproducing a check needs this repository and the downloaded artifacts only; it does not need the files of groups 3 and 4.

**1. Inside a downloaded Zenodo artifact.** In `STATEMENTS.md`, `builds\A1` to `builds\A7` stand for the Lean project directory of each artifact (the directory named in `PROJECT` in `common.py`): `builds\A6\PcfC6\Defs.lean` is the zip member `artifact/lean/PcfC6/Defs.lean`. A name written with a shorter path, or as a bare file name, is the end of a member path. Every name below was found in the record on its row.

| Artifact | Record | Names found in it |
| --- | --- | --- |
| A1 `pcf-casoratian-lean-v1.0.1.zip` | 23073027 | `builds\A1\Casoratian.lean`, `builds\A1\CasoratianConcrete.lean`, `lake-manifest.json` |
| A2 `evenquadcf_L1c_artifact.zip` | 23309312 | `builds\A2\EvenQuadCF.lean`, `builds\A2\EvenQuadCFAnalytic.lean`, `EvenQuadCFAnalytic.lean`, `manuscript_source.pdf`, `lake-manifest.json`, `lakefile.toml`, `paper_nucleus.pdf` |
| A3 `pcf-delta-v1.5.zip` | 23072950 | `builds\A3\PcfContinuant\Basic.lean`, `builds\A3\PcfContinuant\Bracket.lean`, `builds\A3\PcfContinuant\Indep.lean`, `builds\A3\PcfContinuant\Sigma.lean`, `builds\A3\PcfContinuant\Sigma3.lean`, `Check.lean`, `lake-manifest.json`, `lakefile.toml` |
| A4 `ebr-uplift-lean-v1.0.zip` | 23073057 | `builds\A4\EBR_uplift.lean`, `EBR_uplift.lean`, `lake-manifest.json` |
| A5 `qekr-tier2-source-v1.1.zip` | 23073077 | `builds\A5\QEkr\IsDimIntersectingOf.lean`, `builds\A5\QEkr\PointPencilCounting\Basic.lean`, `QEkr/PointPencilCounting/Basic.lean`, `Basic.lean`, `capability/qekr_substrate.gap.md`, `targets/success_predicate.md`, `lake-manifest.json` |
| A6 `artifact.zip` | 23581163 | `builds\A6\PcfC6\Defs.lean`, `builds\A6\PcfC6\Statements.lean`, `PcfC6\T0.lean`, `PcfC6\T1.lean`, `PcfC6\T2.lean`, `lean/BUILD_RECORD.md`, `lake-manifest.json`, `lakefile.toml` |
| A7 `if-direction-conjecture-1.4-arXiv-2111.04468-v1.1.0.zip` | 23596311 | `builds\A7\PcfC7\Defs.lean`, `builds\A7\PcfC7\Statements.lean`, `PcfC7\Delta0Drise.lean`, `PcfC7\Delta0Main.lean`, `PcfC7\Sanity.lean`, `Defs.lean`, `Delta0Drise.lean`, `Delta0Main.lean`, `Sanity.lean`, `LICENSE-CC-BY-4.0.txt`, `LICENSE-MIT.txt`, `lake-manifest.json`, `lakefile.toml` |

**2. Written by the scripts when the bundle runs.** These are in no artifact either: a run creates them under its `work` folder (`DIR` in the script comments): `MANIFEST.tsv`, `_api_record.json`, `results_<toolchain>.jsonl`, `result_<toolchain>.json`, `result_<KEY>_*.json`, `results_v4.29.0.jsonl`, `results_v4.30.0.jsonl`, `results_v4.34.1.jsonl`, `ctx.log`, `self.log`, `cargo_build_nanoda.txt`, `s.json`, `s.jsonl`, `s.txt`, `s_build.txt`, `s_cache_get.txt`, `s_default_Good.txt`, `s_default_Bad.txt`, `s_fresh_Bad.txt`, `s_leanchecker_default.txt`, `Good.lean`, `Bad.lean`, `Hack.lean`.

**3. Not files of the audit.** `elan-init.ps1` and `elan-init.sh` are the installer scripts of elan, which the prerequisites above download from `elan.lean-lang.org`; `Real.log` is the Lean function `Real.log`, quoted in source code.

**4. Working files of the author's private record.** The other references point to the author's private working record of the verification: `STATEMENTS_reader1.md` and `STATEMENTS_reader2.md` (the two reading passes, also written `reports\STATEMENTS_reader1.md` and `reports\STATEMENTS_reader2.md`), `ROWS.tsv` (the working table of rows, also `reports\stmt_work\ROWS.tsv`), everything under `scripts\` and `scripts/`, `logs\` and `logs/`, `reports\`, and the raw logs and scripts whose names begin with a step number, such as `s05_A1_audit_all.txt` or `s07_stage2_reader1.py` (their sha256 values are listed in `AXIOMS.md`, `CHECKERS.md` and `STATEMENTS.md`). Four more names were not found in the downloaded files and are classed as working files as well: `verify.py` (in a quotation of a paper, as "continuant verify.py"; `pcf-delta-v1.5.zip` holds `src/continuant_verify.py`, probably the script meant, but the name does not match exactly), `Sorried.lean`, and the two papers `EBR-paper.pdf` (Zenodo record 23012568) and `pcf_unified_arxiv.pdf` (record 19491768), which this bundle does not download. None of these files is needed to reproduce any check, and none of them is published.

## File hashes

SHA-256 and size of every file in this folder, written when the folder was last changed. `README.md` itself is not listed (a file cannot contain its own hash). Check a file with `sha256sum FILE` on Linux or `Get-FileHash -Algorithm SHA256 FILE` in PowerShell.

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| `.gitignore` | 6 | `61f65dd9598c7421870bf4918332637f83f34abe1f9fc7cc095852ef7a1b44f7` |
| `AXIOMS.md` | 5888 | `e40ad2f396335ef0777bda3341a6461c9c346b8c914d75945fd5ba600a3d3de7` |
| `CHECKERS.md` | 11196 | `18d75daea3ac0bc060822ad5bcb35fc2f60db01979abb7aa150861c6839f27a9` |
| `CITATION.cff` | 981 | `8654ec1e8ee8a066683e510a7528b1db63673b6bd8f745dcc86d33c7ddddff29` |
| `CLEAN_RUN.md` | 12960 | `7acd98fcc4b087e41fde635681d54208b20172a5aa668c4ad3ad1e9ef1c19376` |
| `EXPECTED.tsv` | 1742 | `afd2cb3d3a381c457d7314cd745516d392ebc6072f25564022a6ee3422efa11c` |
| `KNOWN_ISSUES.md` | 9608 | `0032c5606b8bf603eeaa8a35fcdc7ad4a3ef7493735172b104911c383b2eef8e` |
| `LICENSE` | 1068 | `aeae008974877032db1c33ff59129c980a83187e2434817ea4205f892ec4fa84` |
| `STATEMENTS.md` | 198760 | `0b902b0e17eca2f64ceb37d7a6af0aa0d19f72add55089f50a642d2da154683c` |
| `check_v4.29.0.py` | 792 | `b3c99520edda8ec8631c4a0d8b18a24be173aecefde69e081476706c749be88e` |
| `check_v4.30.0.py` | 792 | `46a3c26c308218c0a3bcc3aaec97b3834931c3039ff00049625ea6de3ef38fa1` |
| `check_v4.34.1.py` | 769 | `27b2d3e4d6d4bd84e69c514120c9ce1cbff0ae602f14a5b6caf52811cc67b007` |
| `common.py` | 25850 | `249838b61efcf21649ac8746bdee0f6b510697bf02a7dada6abf56dc0c042ef7` |
| `expected.py` | 7757 | `062cc911bf2b3379698e9ebb7c4ab21799a9a1afce6a71a6acddf3c94c09d8b5` |
| `fetch.py` | 4777 | `eeb61a08d1739e20334ca25a3d1516aab54d9866295fc39008da249c3486c58b` |
| `group_runner.py` | 23911 | `1181cb6b167c80fbae4809d683200535da5bb3d42673d4beb67ee0fde9a10279` |

## Continuous checks on GitHub Actions

The workflow `.github/workflows/lean_checks.yml` rebuilds Lean deposits from Zenodo on
GitHub-hosted runners and compares the printed axioms with expected tables. Each deposit is one
file `ci/targets/<name>.json`; the size, md5 and sha256 of the downloaded zip are checked
before anything is built. Results are on the repository's Actions page: each run has a job
summary per target, and the logs are in the artifact `lean-check-<name>-logs`. See
`ci/lean_check/README.md` for the fields and the checks. The bundle scripts in this folder are
unchanged and separate from the workflow.
