import PcfC10.Statements

/-!
# Data test (C10.1, D19.1(1)): proved evaluation points of the definitions

`ℝ` and `ℂ` are noncomputable, so Lean cannot print `R n t` or `g n`. The exact comparison of `R_n(4i)` (n ≤ 30), of
`g_n` and of `ρ_n`, and the 50-digit comparison of `I`, is done by `scripts/c10_1_datatest.py`, which also reads
`Defs.lean` and `Statements.lean` back against fragments typed independently. What this file adds is proofs of exact
values of the definitions at small `n` (the first four values of `R_n(4i)`, `g_n`), and that the integrand of step 11
has a positive denominator. Every `theorem` is followed by `#print axioms`.
-/

namespace PcfC10

theorem R_zero (t : ℂ) : R 0 t = 1 := by simp [R]

theorem R_one (t : ℂ) : R 1 t = t := by simp [R]

theorem R_two (t : ℂ) : R 2 t = t * t - 1 := by simp [R]

theorem R_three (t : ℂ) : R 3 t = t * (t * t - 1) - 4 * t := by
  simp [R]
  norm_num

theorem R_two_at : R 2 (4 * Complex.I) = -17 := by
  rw [R_two]
  ring_nf
  simp [Complex.I_sq]
  norm_num

theorem R_three_at : R 3 (4 * Complex.I) = -84 * Complex.I := by
  rw [R_three]
  ring_nf
  simp [Complex.I_sq]
  ring_nf

theorem g_zero : g 0 = 1 := by
  simp [g, R]

theorem g_one : g 1 = 4 := by
  simp [g, R]

theorem g_two : g 2 = 17 / 2 := by
  simp only [g, R_two_at]
  simp [Nat.factorial]

theorem g_three : g 3 = 14 := by
  simp only [g, R_three_at]
  simp [Nat.factorial]
  norm_num

theorem sixteen_add_sq_pos (t : ℝ) : 0 < 16 + t ^ 2 := by positivity

theorem weight_div_pos (t : ℝ) : 0 < PcfC9.weight t / (16 + t ^ 2) := by
  unfold PcfC9.weight
  have h : 0 < Real.cosh (Real.pi * t / 2) := Real.cosh_pos _
  positivity

end PcfC10

#print axioms PcfC10.R_zero
#print axioms PcfC10.R_one
#print axioms PcfC10.R_two
#print axioms PcfC10.R_three
#print axioms PcfC10.R_two_at
#print axioms PcfC10.R_three_at
#print axioms PcfC10.g_zero
#print axioms PcfC10.g_one
#print axioms PcfC10.g_two
#print axioms PcfC10.g_three
#print axioms PcfC10.sixteen_add_sq_pos
#print axioms PcfC10.weight_div_pos
