import Pilot.General
import Pilot.Antideriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Target 1B, closed forms: the eight rows `A[0,1,1]B[b,0,0]`, `1 ≤ |b| ≤ 4`

`General` gives the limit `s / Iint 1 |b|`. Here `Iint 1 b` is evaluated for `b = 1, 2, 3, 4` by an explicit antiderivative
in `x = e^{-u}`.
-/

namespace Pilot

open Filter MeasureTheory Topology

lemma ker_one (k : ℕ) (u : ℝ) : Real.exp (-((k : ℝ) * u)) / Real.cosh u ^ ((1 : ℝ) + 1)
    = 4 * Real.exp (-u) ^ (k + 1) / (1 + Real.exp (-u) ^ 2) ^ 2 * Real.exp (-u) := by
  have h1 : Real.exp (-((k : ℝ) * u)) = Real.exp (-u) ^ k := by
    rw [← Real.exp_nat_mul]
    congr 1
    ring
  have h2 : Real.exp u = (Real.exp (-u))⁻¹ := by rw [Real.exp_neg, inv_inv]
  have h3 := Real.exp_pos (-u)
  have h4 : Real.cosh u ^ ((1 : ℝ) + 1) = Real.cosh u ^ 2 := by
    rw [← Real.rpow_natCast]
    norm_num
  rw [h1, h4, Real.cosh_eq, h2]
  field_simp
  ring

lemma Iint_one {F : ℝ → ℝ} (k : ℕ) (hk : 0 < k)
    (hF : ∀ x, HasDerivAt F (4 * x ^ (k + 1) / (1 + x ^ 2) ^ 2) x) : Iint 1 k = F 1 - F 0 := by
  have hi := (general_proved 1 k zero_le_one (Nat.cast_pos.2 hk)).1
  exact integral_of_antideriv hF (fun u => ker_one k u) hi

lemma sq_deriv (x : ℝ) : HasDerivAt (fun x : ℝ => 1 + x ^ 2) (2 * x) x := by
  simpa using (hasDerivAt_pow 2 x).const_add 1

lemma log_deriv (x : ℝ) : HasDerivAt (fun x : ℝ => Real.log (1 + x ^ 2)) (2 * x / (1 + x ^ 2)) x :=
  (sq_deriv x).log (by positivity)

lemma inv_deriv (x : ℝ) : HasDerivAt (fun x : ℝ => 1 / (1 + x ^ 2)) (-(2 * x) / (1 + x ^ 2) ^ 2) x := by
  simpa using (sq_deriv x).fun_inv (by positivity)

lemma frac_deriv (x : ℝ) : HasDerivAt (fun x : ℝ => x * (1 / (1 + x ^ 2)))
    (1 * (1 / (1 + x ^ 2)) + x * (-(2 * x) / (1 + x ^ 2) ^ 2)) x := (hasDerivAt_id' x).fun_mul (inv_deriv x)

lemma I_one : Iint 1 1 = (Real.pi - 2) / 2 := by
  have h := Iint_one (F := fun x => 2 * Real.arctan x - 2 * (x * (1 / (1 + x ^ 2)))) 1 one_pos fun x => by
    convert ((Real.hasDerivAt_arctan x).const_mul 2).fun_sub ((frac_deriv x).const_mul 2) using 1
    field_simp
    ring
  norm_num at h
  rw [h]
  ring

lemma I_two : Iint 1 2 = 2 * Real.log 2 - 1 := by
  have h := Iint_one (F := fun x => 2 * Real.log (1 + x ^ 2) + 2 * (1 / (1 + x ^ 2))) 2 two_pos fun x => by
    convert ((log_deriv x).const_mul 2).fun_add ((inv_deriv x).const_mul 2) using 1
    field_simp
    ring
  norm_num at h
  rw [h]
  ring

lemma I_three : Iint 1 3 = (10 - 3 * Real.pi) / 2 := by
  have h := Iint_one (F := fun x => 4 * x + 2 * (x * (1 / (1 + x ^ 2))) - 6 * Real.arctan x) 3 three_pos fun x => by
    convert (((hasDerivAt_id' x).const_mul 4).fun_add ((frac_deriv x).const_mul 2)).fun_sub
      ((Real.hasDerivAt_arctan x).const_mul 6) using 1
    field_simp
    ring
  norm_num at h
  rw [h]
  ring

lemma I_four : Iint 1 4 = 3 - 4 * Real.log 2 := by
  have h := Iint_one (F := fun x => 2 * (1 + x ^ 2) - 4 * Real.log (1 + x ^ 2) - 2 * (1 / (1 + x ^ 2))) 4 four_pos fun x => by
    convert (((sq_deriv x).const_mul 2).fun_sub ((log_deriv x).const_mul 4)).fun_sub ((inv_deriv x).const_mul 2) using 1
    field_simp
    ring
  norm_num at h
  rw [h]
  ring

theorem eight_rows_proved : EightRowsStatement := by
  have P {b v L : ℝ} (hb : 0 < b) (hv : Iint 1 b = v) (e : 1 / v = L) :
      v ≠ 0 ∧ Row 0 1 1 b L ∧ Row 0 1 1 (-b) (-L) := by
    obtain ⟨-, hp, hr⟩ := general_proved 1 b zero_le_one hb
    have h1 := hr 1 (Or.inl rfl)
    have h2 := hr (-1) (Or.inr rfl)
    rw [one_mul, hv, e] at h1
    rw [neg_one_mul, hv, neg_div, e] at h2
    exact ⟨hv ▸ hp.ne', h1, h2⟩
  obtain ⟨n1, a1, b1⟩ := P one_pos I_one (L := 2 / (Real.pi - 2)) (by rw [one_div_div])
  obtain ⟨n2, a2, b2⟩ := P two_pos I_two rfl
  obtain ⟨n3, a3, b3⟩ := P three_pos I_three (L := 2 / (10 - 3 * Real.pi)) (by rw [one_div_div])
  obtain ⟨n4, a4, b4⟩ := P four_pos I_four rfl
  exact ⟨⟨fun h => n1 (by rw [h, zero_div]), n2, fun h => n3 (by rw [h, zero_div]), n4⟩, a1, b1, a2, b2, a3, b3, a4, b4⟩

end Pilot

