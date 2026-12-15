import PcfC14.Statements
import PcfC12.Statements
import PcfC10.Step11

/-!
# Data test (C14.1, D23.1(1)): proved evaluation points and the proved `b = 4` bridge

`ℝ` is noncomputable, so Lean cannot print `P b s n`. The exact comparison of `P_n`, `Q_n` (n ≤ 20) and the partial sums
with Python, for `b ∈ {1/2, 1, 2, 3, 4, 7/3}` and both signs, is done by `scripts/c14_1_datatest.py`, which also reads
`Defs.lean`, `Statements.lean`, `Sorried.lean` and this file back against fragments typed independently. With `x = b s`:
`P_0 = x`, `Q_0 = 1`, `P_1 = x² + 1`, `Q_1 = x`, `P_2 = x³ + 5 x`, `Q_2 = x² + 4` (proved below for general `b` and `s`).

The last part proves the bridge to C11/C12 (nothing here is a hypothesis): `Jb 4 = PcfC11.Iw`, the C11 recurrence
sequences equal the C14 ones at `b = 4`, `1 / (4 J(4)) = 6 / (3π − 8)`, `TheoremCbFourStatement` itself, and the converse
direction `PcfC12.TheoremCStatement → (the b = 4 instance of the conclusion of TheoremCbStatement)`.
-/

namespace PcfC14

open Filter

theorem P_zero (b s : ℝ) : P b s 0 = b * s := by simp [P, yAux]

theorem Q_zero (b s : ℝ) : Q b s 0 = 1 := by simp [Q, yAux]

theorem P_one (b s : ℝ) : P b s 1 = (b * s) ^ 2 + 1 := by
  simp [P, yAux]
  ring

theorem Q_one (b s : ℝ) : Q b s 1 = b * s := by simp [Q, yAux]

theorem P_two (b s : ℝ) : P b s 2 = (b * s) ^ 3 + 5 * (b * s) := by
  simp [P, yAux]
  ring

theorem Q_two (b s : ℝ) : Q b s 2 = (b * s) ^ 2 + 4 := by
  simp [Q, yAux]
  ring

theorem K_zero (b s : ℝ) : K b s 0 = b * s := by simp [K, P_zero, Q_zero]

theorem yAux_four (s a c : ℝ) (n : ℕ) :
    yAux 4 s a c n = PcfC11.yAux s a c n ∧ yAux 4 s a c (n + 1) = PcfC11.yAux s a c (n + 1) := by
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    change 4 * s * yAux 4 s a c (n + 1) + (((n + 1 : ℕ) : ℝ) ^ 2) * yAux 4 s a c n
      = 4 * s * PcfC11.yAux s a c (n + 1) + (((n + 1 : ℕ) : ℝ) ^ 2) * PcfC11.yAux s a c n
    rw [ih.1, ih.2]

theorem P_four (s : ℝ) (n : ℕ) : P 4 s n = PcfC11.P s n := (yAux_four s 1 (4 * s) (n + 1)).1

theorem Q_four (s : ℝ) (n : ℕ) : Q 4 s n = PcfC11.Q s n := (yAux_four s 0 1 (n + 1)).1

theorem K_four (s : ℝ) (n : ℕ) : K 4 s n = PcfC11.K s n := by
  unfold K PcfC11.K
  rw [P_four, Q_four]

theorem Jb_four : Jb 4 = PcfC11.Iw := by
  unfold Jb PcfC11.Iw
  congr 1
  funext t
  norm_num

theorem Jb_four_value : Jb 4 = (3 * Real.pi - 8) / 24 := by
  rw [Jb_four]
  exact PcfC10.step11_proved.2

theorem limit_four (s : ℝ) : s / (4 * Jb 4) = s * (6 / (3 * Real.pi - 8)) := by
  rw [Jb_four_value]
  have h : 3 * Real.pi - 8 ≠ 0 := by
    have := Real.pi_gt_three
    intro h0
    linarith
  field_simp
  ring

theorem theorem_cb_four_proved : TheoremCbFourStatement := by
  intro h s hs
  obtain ⟨hQ, hK⟩ := h 4 (by norm_num) s hs
  refine ⟨fun n => ?_, ?_⟩
  · have h1 := hQ n
    rwa [Q_four] at h1
  · have e : (fun n : ℕ => K 4 s n) = fun n : ℕ => PcfC11.K s n := funext (K_four s)
    rw [e, limit_four] at hK
    exact hK

theorem c12_gives_cb_four (h : PcfC12.TheoremCStatement) (s : ℝ) (hs : s = 1 ∨ s = -1) :
    (∀ n : ℕ, Q 4 s n ≠ 0) ∧ Tendsto (fun n : ℕ => K 4 s n) atTop (nhds (s / (4 * Jb 4))) := by
  obtain ⟨hQ, hK, -⟩ := h s hs
  refine ⟨fun n => ?_, ?_⟩
  · rw [Q_four]
    exact hQ n
  · have e : (fun n : ℕ => K 4 s n) = fun n : ℕ => PcfC11.K s n := funext (K_four s)
    rw [e, limit_four]
    exact hK

end PcfC14

#print axioms PcfC14.P_zero
#print axioms PcfC14.Q_zero
#print axioms PcfC14.P_one
#print axioms PcfC14.Q_one
#print axioms PcfC14.P_two
#print axioms PcfC14.Q_two
#print axioms PcfC14.K_zero
#print axioms PcfC14.P_four
#print axioms PcfC14.Q_four
#print axioms PcfC14.K_four
#print axioms PcfC14.Jb_four
#print axioms PcfC14.Jb_four_value
#print axioms PcfC14.limit_four
#print axioms PcfC14.theorem_cb_four_proved
#print axioms PcfC14.c12_gives_cb_four
