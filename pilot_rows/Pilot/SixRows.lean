import PilotStatements
import PcfC14.Main
import PcfC14.Jb
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
import Pilot.Antideriv

/-!
# Target 1A: the six rows `A[0,0,1]B[b,0,0]`, `|b| ≤ 3`

Convergence and nonzero denominators come from `PcfC14.theorem_cb_proved`. What is proved here is the translation of the
recurrences and the three values of `b J(b) = ∫_{u > 0} e^{-bu} / cosh u du`, each by an explicit antiderivative.
-/

namespace Pilot

open Filter MeasureTheory Topology

lemma yAux_eq (b s : ℝ) (m : ℕ) :
    (num (fun n : ℕ => 0 + 0 * (n : ℝ) + 1 * (n : ℝ) ^ 2) (fun _ => b * s) m = PcfC14.yAux b s 1 (b * s) m ∧
      den (fun n : ℕ => 0 + 0 * (n : ℝ) + 1 * (n : ℝ) ^ 2) (fun _ => b * s) m = PcfC14.yAux b s 0 1 m) ∧
    (num (fun n : ℕ => 0 + 0 * (n : ℝ) + 1 * (n : ℝ) ^ 2) (fun _ => b * s) (m + 1) = PcfC14.yAux b s 1 (b * s) (m + 1) ∧
      den (fun n : ℕ => 0 + 0 * (n : ℝ) + 1 * (n : ℝ) ^ 2) (fun _ => b * s) (m + 1) = PcfC14.yAux b s 0 1 (m + 1)) := by
  induction m with
  | zero => exact ⟨⟨rfl, rfl⟩, rfl, rfl⟩
  | succ m ih =>
    refine ⟨ih.2, ?_, ?_⟩
    · simp only [num, PcfC14.yAux]
      rw [ih.2.1, ih.1.1]
      ring
    · simp only [den, PcfC14.yAux]
      rw [ih.2.2, ih.1.2]
      ring

/-- the two signs of a row, from the value of `b J(b)` -/
lemma row_of_value {b v : ℝ} (hb : 0 < b) (hv : b * PcfC14.Jb b = v) {s : ℝ} (hs : s = 1 ∨ s = -1) :
    Row 0 0 1 (b * s) (s / v) := by
  obtain ⟨hQ, hK⟩ := PcfC14.theorem_cb_proved b hb s hs
  refine ⟨fun n => ?_, ?_⟩
  · rw [(yAux_eq b s n).2.2]
    exact hQ n
  · rw [← hv]
    refine hK.congr fun n => ?_
    rw [(yAux_eq b s n).2.1, (yAux_eq b s n).2.2]
    rfl

lemma exp_div_cosh (k : ℕ) (u : ℝ) : Real.exp (-((k : ℝ)) * u) / Real.cosh u
    = 2 * Real.exp (-u) ^ k * Real.exp (-u) / (1 + Real.exp (-u) ^ 2) := by
  have h1 : Real.exp (-((k : ℝ)) * u) = Real.exp (-u) ^ k := by
    rw [← Real.exp_nat_mul]
    congr 1
    ring
  have h2 : Real.exp u = (Real.exp (-u))⁻¹ := by rw [Real.exp_neg, inv_inv]
  have h3 := Real.exp_pos (-u)
  rw [h1, Real.cosh_eq, h2]
  field_simp

lemma value_one : (1 : ℝ) * PcfC14.Jb 1 = Real.log 2 := by
  rw [PcfC14.bj_eq one_pos, integral_of_antideriv (F := fun x => Real.log (1 + x ^ 2))
    (F' := fun x => 2 * x / (1 + x ^ 2)) ?_ ?_ (PcfC14.ib_int one_pos)]
  · norm_num
  · intro x
    have h : HasDerivAt (fun x : ℝ => 1 + x ^ 2) (2 * x) x := by simpa using (hasDerivAt_pow 2 x).const_add 1
    exact h.log (by positivity)
  · intro u
    have := exp_div_cosh 1 u
    norm_num at this ⊢
    rw [this]
    ring

lemma value_two : (2 : ℝ) * PcfC14.Jb 2 = (4 - Real.pi) / 2 := by
  rw [PcfC14.bj_eq two_pos, integral_of_antideriv (F := fun x => 2 * x - 2 * Real.arctan x)
    (F' := fun x => 2 - 2 * (1 / (1 + x ^ 2))) ?_ ?_ (PcfC14.ib_int two_pos)]
  · simp
    ring
  · intro x
    simpa using ((hasDerivAt_id x).const_mul 2).sub ((Real.hasDerivAt_arctan x).const_mul 2)
  · intro u
    have := exp_div_cosh 2 u
    push_cast at this
    rw [this]
    field_simp
    ring

lemma value_three : (3 : ℝ) * PcfC14.Jb 3 = 1 - Real.log 2 := by
  rw [PcfC14.bj_eq three_pos, integral_of_antideriv (F := fun x => x ^ 2 - Real.log (1 + x ^ 2))
    (F' := fun x => 2 * x - 2 * x / (1 + x ^ 2)) ?_ ?_ (PcfC14.ib_int three_pos)]
  · norm_num
  · intro x
    have h0 : HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x := by simpa using hasDerivAt_pow 2 x
    exact h0.sub ((h0.const_add 1).log (by positivity))
  · intro u
    have := exp_div_cosh 3 u
    push_cast at this
    rw [this]
    field_simp
    ring

theorem six_rows_proved : SixRowsStatement := by
  have hl : Real.log 2 ≠ 0 := (Real.log_pos one_lt_two).ne'
  have hp : 4 - Real.pi ≠ 0 := (sub_pos.2 Real.pi_lt_four).ne'
  have hm : 1 - Real.log 2 ≠ 0 := by
    have := Real.log_lt_sub_one_of_pos two_pos (by norm_num)
    intro h
    linarith
  have P {b v L : ℝ} (hb : 0 < b) (hv : b * PcfC14.Jb b = v) (e : 1 / v = L) : Row 0 0 1 b L ∧ Row 0 0 1 (-b) (-L) := by
    have h1 := row_of_value hb hv (Or.inl rfl)
    have h2 := row_of_value hb hv (Or.inr rfl)
    rw [mul_one, e] at h1
    rw [mul_neg_one, neg_div, e] at h2
    exact ⟨h1, h2⟩
  have r1 := P one_pos value_one rfl
  have r2 := P two_pos value_two (L := 2 / (4 - Real.pi)) (by rw [one_div_div])
  have r3 := P three_pos value_three rfl
  exact ⟨⟨hl, hp, hm⟩, r1.1, r1.2, r2.1, r2.2, r3.1, r3.2⟩

end Pilot

