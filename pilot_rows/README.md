# pcf_rows_lean: constant-denominator rows a(n) = n(n + nu)

Lean 4.30.0, Mathlib `c5ea00351c28e24afc9f0f84379aa41082b1188f`. Statements: `PilotStatements.lean` (frozen, Mathlib imports only, no proof). Prose: `PARAPHRASE.md`.

| Module | Content |
|---|---|
| `Pilot/SixRows.lean` | target 1A, from `PcfC14.theorem_cb_proved` and three antiderivatives |
| `Pilot/Decay.lean` | the error ratio tends to 0 |
| `Pilot/General.lean` | target 1B, general statement |
| `Pilot/EightRows.lean` | target 1B, closed forms |
| `Pilot/Antideriv.lean` | shared integral lemma |
| `Pilot/Comparator.lean` | independent restatement |
| `Pilot/Axioms.lean` | `#print axioms` of the six headline theorems |

`PcfC9` to `PcfC14` are unchanged copies from the artifact of Zenodo record 23785226. Target 1B does not use them.

## Rebuild

    lake exe cache get
    lake build

Do not run `lake update`. Expected: `Build completed successfully`, and six axiom lines listing only `propext`, `Classical.choice`, `Quot.sound`.

These are formal proofs of known kinds of evaluations. No claim of novelty or priority is made, and no human has checked the statements or the proofs.
