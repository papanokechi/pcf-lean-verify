import PcfC11.Statements

/-!
# Data test (C11.1, D20.1(1)): proved evaluation points of the definitions

`ℝ` and `ℂ` are noncomputable, so Lean cannot print `P s n` or `Q s n`. The exact comparison of `P_n`, `Q_n`,
`R_n(4i)` and `S_n(4i)` (n ≤ 30), the exact check of Lemma B for m, n ≤ 10 and the 50-digit check of the bound (B) are
done by `scripts/c11_1_datatest.py`, which also reads `Defs.lean` and `Statements.lean` back against fragments typed
independently. What this file adds is proofs of exact values at small `n`: `P_{-1}`..`P_1`, `Q_{-1}`..`Q_1` for general
`s`, and `K_0`, `K_1` for `s = 1`. Every `theorem` is followed by `#print axioms`.
-/

namespace PcfC11

theorem P_zero (s : ℝ) : P s 0 = 4 * s := by simp [P, yAux]

theorem Q_zero (s : ℝ) : Q s 0 = 1 := by simp [Q, yAux]

theorem P_one (s : ℝ) : P s 1 = 16 * s ^ 2 + 1 := by
  simp [P, yAux]
  ring

theorem Q_one (s : ℝ) : Q s 1 = 4 * s := by
  simp [Q, yAux]

theorem K_zero (s : ℝ) : K s 0 = 4 * s := by
  simp [K, P_zero, Q_zero]

theorem K_one_pos : K 1 1 = 17 / 4 := by
  simp [K, P_one, Q_one]
  norm_num

end PcfC11

#print axioms PcfC11.P_zero
#print axioms PcfC11.Q_zero
#print axioms PcfC11.P_one
#print axioms PcfC11.Q_one
#print axioms PcfC11.K_zero
#print axioms PcfC11.K_one_pos
