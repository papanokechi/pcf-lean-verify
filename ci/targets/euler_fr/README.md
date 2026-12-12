# Counterexample to the statements of formal-conjectures issue #8194

`Counterexample.lean` is checked in the same GitHub Actions run that rebuilds EulerFR
(see `ci/lean_check/README.md` and `.github/workflows/lean_checks.yml`).

## What the file shows
The two theorems `Arxiv.«2111.04468».not_onlyIf : ¬ OnlyIfStatement` and
`Arxiv.«2111.04468».not_iff : ¬ IffStatement` are closed in Lean 4 with Mathlib (axioms:
propext, Classical.choice, Quot.sound); they are the negations of the two statements proposed in
https://github.com/google-deepmind/formal-conjectures/issues/8194 .

## Where the definitions come from
The definitions are copied verbatim from the Lean file proposed in that issue. The copy was
checked byte for byte in a local step called OP2, after normalising line endings.

## The witness
a_n = n and b_n = 2n² + n − 1. That this pair has factorial reduction comes from
`EulerFR.factorial_reduction`, closed in Zenodo record 10.5281/zenodo.25113318, which the
file imports through `import EulerFR`.

## What the workflow checks
After `lake build EulerFR`, the step "extra files (compiled against the built project)" runs
`lake env lean ci/targets/euler_fr/Counterexample.lean` in the unpacked project and saves the
output and the exit status. `ci/lean_check/check_axioms.py`, with the table
`ci/targets/euler_fr/counterexample_axioms.tsv`, then requires:
- the Lean exit status is 0;
- no output line has `error`, and there is no `declaration uses 'sorry'` warning;
- exactly one `depends on axioms` line names each of the two theorems, and each list is
  exactly propext, Classical.choice, Quot.sound.

## Caveats
This is the work of an AI pipeline. The checks are AI checks. No human referee has read the
file or the proofs. The only claim made is of the form "closed in Lean (axioms: propext,
Classical.choice, Quot.sound)", for the Lean and Mathlib versions the project pins. The check
says nothing about the issue's mathematics beyond what those two theorems state.
