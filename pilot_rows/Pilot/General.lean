import PilotStatements
import Pilot.Decay
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# Target 1B, general part: `a(n) = n (n + ν)`, `b(n) = s b`

`J n = ∫_{u>0} e^{-bu} (cosh u)^{-(ν+1)} (tanh u)^n du`. One integration by parts gives a three-term recurrence for `J`,
hence `J 0 * P_n - Q_n = (-1)^{n+1} c_{n+1} J (n+1)` with `c_n = (ν+1)...(ν+n)`; `Decay` sends the error to zero.
-/

namespace Pilot

open Filter MeasureTheory Topology

variable {ν b : ℝ}

/-- the weight `e^{-bu} / (cosh u)^{ν+1}` -/
noncomputable def ker (ν b u : ℝ) : ℝ := Real.exp (-(b * u)) / Real.cosh u ^ (ν + 1)

noncomputable def J (ν b : ℝ) (n : ℕ) : ℝ := ∫ u in Set.Ioi (0 : ℝ), ker ν b u * Real.tanh u ^ n

lemma ker_pos (ν b u : ℝ) : 0 < ker ν b u := div_pos (Real.exp_pos _) (Real.rpow_pos_of_pos (Real.cosh_pos u) _)

lemma ker_le (hν : 0 ≤ ν) (b u : ℝ) : ker ν b u ≤ Real.exp (-(b * u)) :=
  div_le_self (Real.exp_pos _).le (Real.one_le_rpow (Real.one_le_cosh u) (by linarith))

lemma tanh_deriv (u : ℝ) : HasDerivAt Real.tanh (1 - Real.tanh u ^ 2) u := by
  have h := (Real.hasDerivAt_sinh u).div (Real.hasDerivAt_cosh u) (Real.cosh_pos u).ne'
  have e : Real.tanh = fun x => Real.sinh x / Real.cosh x := funext Real.tanh_eq_sinh_div_cosh
  rw [e]
  convert h using 1
  have := (Real.cosh_pos u).ne'
  field_simp

lemma ker_deriv (ν b u : ℝ) : HasDerivAt (ker ν b) (ker ν b u * (-b - (ν + 1) * Real.tanh u)) u := by
  have hc := Real.cosh_pos u
  have h1 : HasDerivAt (fun u : ℝ => Real.exp (-(b * u))) (Real.exp (-(b * u)) * -b) u := by
    have : HasDerivAt (fun u : ℝ => -(b * u)) (-b) u := by simpa using ((hasDerivAt_id u).const_mul b).neg
    exact this.exp
  have h2 := (Real.hasDerivAt_cosh u).rpow_const (p := ν + 1) (Or.inl hc.ne')
  have h3 := h1.div h2 (Real.rpow_pos_of_pos hc _).ne'
  convert h3 using 1
  have h4 : Real.cosh u ^ (ν + 1) = Real.cosh u ^ ν * Real.cosh u := Real.rpow_add_one hc.ne' ν
  have h5 := (Real.rpow_pos_of_pos hc ν).ne'
  have h6 := hc.ne'
  unfold ker
  rw [add_sub_cancel_right, h4, Real.tanh_eq_sinh_div_cosh]
  field_simp

lemma tanh_continuous : Continuous Real.tanh :=
  continuous_iff_continuousAt.2 fun u => (tanh_deriv u).continuousAt

lemma abs_term_le (hν : 0 ≤ ν) (b u : ℝ) (n : ℕ) : |ker ν b u * Real.tanh u ^ n| ≤ Real.exp (-(b * u)) := by
  rw [abs_mul, abs_of_pos (ker_pos ν b u), abs_pow]
  have h1 : |Real.tanh u| ^ n ≤ 1 := pow_le_one₀ (abs_nonneg _) (Real.abs_tanh_lt_one u).le
  calc ker ν b u * |Real.tanh u| ^ n ≤ ker ν b u * 1 := mul_le_mul_of_nonneg_left h1 (ker_pos ν b u).le
    _ ≤ _ := by rw [mul_one]; exact ker_le hν b u

lemma term_int (hν : 0 ≤ ν) (hb : 0 < b) (n : ℕ) :
    IntegrableOn (fun u : ℝ => ker ν b u * Real.tanh u ^ n) (Set.Ioi 0) := by
  have hg : IntegrableOn (fun u : ℝ => Real.exp (-(b * u))) (Set.Ioi 0) := by
    simpa [neg_mul] using exp_neg_integrableOn_Ioi 0 hb
  refine hg.mono' ?_ (Eventually.of_forall fun u => abs_term_le hν b u n)
  have hk : Continuous (ker ν b) := continuous_iff_continuousAt.2 fun u => (ker_deriv ν b u).continuousAt
  exact (hk.mul (tanh_continuous.pow n)).aestronglyMeasurable

lemma term_tendsto (hν : 0 ≤ ν) (hb : 0 < b) (n : ℕ) :
    Tendsto (fun u : ℝ => ker ν b u * Real.tanh u ^ n) atTop (𝓝 0) := by
  refine squeeze_zero_norm (fun u => abs_term_le hν b u n) ?_
  exact Real.tendsto_exp_neg_atTop_nhds_zero.comp (tendsto_id.const_mul_atTop hb)

lemma J_pos (hν : 0 ≤ ν) (hb : 0 < b) (n : ℕ) : 0 < J ν b n := by
  have hp : ∀ u ∈ Set.Ioi (0 : ℝ), 0 < ker ν b u * Real.tanh u ^ n := fun u hu => by
    have : 0 < Real.tanh u := by
      rw [Real.tanh_eq_sinh_div_cosh]
      exact div_pos (Real.sinh_pos_iff.2 hu) (Real.cosh_pos u)
    exact mul_pos (ker_pos ν b u) (pow_pos this n)
  unfold J
  rw [setIntegral_pos_iff_support_of_nonneg_ae
    ((ae_restrict_mem measurableSet_Ioi).mono fun u hu => (hp u hu).le) (term_int hν hb n)]
  have : Set.Ioi (0 : ℝ) ⊆ Function.support fun u => ker ν b u * Real.tanh u ^ n := fun u hu => (hp u hu).ne'
  rw [Set.inter_eq_self_of_subset_right this]
  simp

lemma ker_zero (ν b : ℝ) : ker ν b 0 = 1 := by simp [ker]

lemma J_zero (hν : 0 ≤ ν) (hb : 0 < b) : b * J ν b 0 = 1 - (ν + 1) * J ν b 1 := by
  have i0 : IntegrableOn (fun u => -b * (ker ν b u * Real.tanh u ^ 0)) (Set.Ioi 0) := (term_int hν hb 0).const_mul _
  have i1 : IntegrableOn (fun u => (ν + 1) * (ker ν b u * Real.tanh u ^ 1)) (Set.Ioi 0) := (term_int hν hb 1).const_mul _
  have hd : ∀ u ∈ Set.Ici (0 : ℝ), HasDerivAt (fun u => ker ν b u * Real.tanh u ^ 0)
      (-b * (ker ν b u * Real.tanh u ^ 0) - (ν + 1) * (ker ν b u * Real.tanh u ^ 1)) u := fun u _ => by
    simp only [pow_zero, pow_one, mul_one]
    convert ker_deriv ν b u using 1
    ring
  have h := integral_Ioi_of_hasDerivAt_of_tendsto' hd (i0.sub i1) (term_tendsto hν hb 0)
  rw [integral_sub i0 i1, integral_const_mul, integral_const_mul] at h
  change -b * J ν b 0 - (ν + 1) * J ν b 1 = _ at h
  simp only [pow_zero, mul_one, ker_zero] at h
  linarith

lemma J_succ (hν : 0 ≤ ν) (hb : 0 < b) (n : ℕ) :
    b * J ν b (n + 1) = ((n : ℝ) + 1) * J ν b n - ((n : ℝ) + 1 + ν + 1) * J ν b (n + 2) := by
  have i0 := (term_int hν hb n).const_mul ((n : ℝ) + 1)
  have i1 := (term_int hν hb (n + 1)).const_mul (-b)
  have i2 := (term_int hν hb (n + 2)).const_mul ((n : ℝ) + 1 + ν + 1)
  have i3 : Integrable (fun u => -b * (ker ν b u * Real.tanh u ^ (n + 1)) + ((n : ℝ) + 1) * (ker ν b u * Real.tanh u ^ n))
      (volume.restrict (Set.Ioi 0)) := i1.add i0
  have hd : ∀ u ∈ Set.Ici (0 : ℝ), HasDerivAt (fun u => ker ν b u * Real.tanh u ^ (n + 1))
      (-b * (ker ν b u * Real.tanh u ^ (n + 1)) + ((n : ℝ) + 1) * (ker ν b u * Real.tanh u ^ n)
        - ((n : ℝ) + 1 + ν + 1) * (ker ν b u * Real.tanh u ^ (n + 2))) u := fun u _ => by
    convert (ker_deriv ν b u).fun_mul ((tanh_deriv u).fun_pow (n + 1)) using 1
    simp only [Nat.add_sub_cancel]
    push_cast
    ring
  have h := integral_Ioi_of_hasDerivAt_of_tendsto' hd (i3.sub i2) (term_tendsto hν hb (n + 1))
  rw [integral_sub i3 i2, integral_add i1 i0, integral_const_mul, integral_const_mul, integral_const_mul] at h
  change -b * J ν b (n + 1) + ((n : ℝ) + 1) * J ν b n - ((n : ℝ) + 1 + ν + 1) * J ν b (n + 2) = _ at h
  simp only [Real.tanh_zero, ne_eq, Nat.succ_ne_zero, not_false_eq_true, zero_pow, mul_zero, sub_zero] at h
  linarith

/-- `c_n = (ν+1)(ν+2)...(ν+n)` -/
noncomputable def cc (ν : ℝ) : ℕ → ℝ
  | 0 => 1
  | n + 1 => cc ν n * (ν + (n : ℝ) + 1)

lemma cc_pos (hν : 0 ≤ ν) (n : ℕ) : 0 < cc ν n := by
  induction n with
  | zero => exact one_pos
  | succ n ih => exact mul_pos ih (by positivity)

/-- the positive solution of the sign-changed recurrence -/
noncomputable def uu (ν b : ℝ) (n : ℕ) : ℝ := cc ν n * J ν b n

lemma uu_pos (hν : 0 ≤ ν) (hb : 0 < b) (n : ℕ) : 0 < uu ν b n := mul_pos (cc_pos hν n) (J_pos hν hb n)

lemma uu_rec (hν : 0 ≤ ν) (hb : 0 < b) (n : ℕ) :
    uu ν b (n + 2) = ((n : ℝ) + 1) * ((n : ℝ) + 1 + ν) * uu ν b n - b * uu ν b (n + 1) := by
  have h := J_succ hν hb n
  simp only [uu, cc]
  push_cast
  linear_combination (cc ν n * (ν + (n : ℝ) + 1)) * h

/-- the partial numerators of the row -/
noncomputable abbrev aa (ν : ℝ) : ℕ → ℝ := fun n => 0 + ν * (n : ℝ) + 1 * (n : ℝ) ^ 2

lemma aa_succ (ν : ℝ) (n : ℕ) : aa ν (n + 1) = ((n : ℝ) + 1) * ((n : ℝ) + 1 + ν) := by
  simp only [aa]
  push_cast
  ring

/-- the error identity: `J 0 * P - Q = ± u` -/
lemma error_identity (hν : 0 ≤ ν) (hb : 0 < b) (n : ℕ) :
    J ν b 0 * num (aa ν) (fun _ => b) n - den (aa ν) (fun _ => b) n = (-1) ^ n * uu ν b n ∧
    J ν b 0 * num (aa ν) (fun _ => b) (n + 1) - den (aa ν) (fun _ => b) (n + 1) = (-1) ^ (n + 1) * uu ν b (n + 1) := by
  induction n with
  | zero =>
    have h := J_zero hν hb
    constructor
    · simp [num, den, uu, cc]
    · simp [num, den, uu, cc]
      linarith
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    rw [show n + 1 + 1 = n + 2 from rfl, uu_rec hν hb n]
    rw [num, den, aa_succ]
    linear_combination b * ih.2 + ((n : ℝ) + 1) * ((n : ℝ) + 1 + ν) * ih.1

lemma den_pos (hν : 0 ≤ ν) (hb : 0 < b) (n : ℕ) :
    0 < den (aa ν) (fun _ => b) (n + 1) ∧ 0 < den (aa ν) (fun _ => b) (n + 2) := by
  induction n with
  | zero => simp [den, hb]
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    have h1 := ih.1
    have h2 := ih.2
    rw [show n + 1 + 2 = (n + 1) + 2 from rfl, den]
    positivity

lemma ratio_tendsto (hν : 0 ≤ ν) (hb : 0 < b) :
    Tendsto (fun n : ℕ => uu ν b (n + 1) / den (aa ν) (fun _ => b) (n + 1)) atTop (𝓝 0) := by
  refine decay (A := fun k : ℕ => ((k : ℝ) + 2) * ((k : ℝ) + 2 + ν)) (b := b) (C := 3 + ν)
    (q := fun k => den (aa ν) (fun _ => b) (k + 1)) (u := fun k => uu ν b (k + 1)) hb (by positivity)
    (fun k => by positivity) (fun k => ?_) (fun k => (den_pos hν hb k).1) (fun k => uu_pos hν hb _) (fun k => ?_) (fun k => ?_)
  · push_cast
    have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    have h1 : (k : ℝ) + 1 + 2 ≤ (3 + ν) * ((k : ℝ) + 1) := by nlinarith [mul_nonneg hν hk]
    have h2 : (k : ℝ) + 1 + 2 + ν ≤ (3 + ν) * ((k : ℝ) + 1) := by nlinarith [mul_nonneg hν hk]
    rw [sq]
    exact mul_le_mul h1 h2 (by positivity) (by positivity)
  · change den _ _ (k + 1 + 2) = _
    rw [den, aa_succ]
    push_cast
    ring
  · have h := uu_rec hν hb (k + 1)
    push_cast at h
    change uu ν b (k + 1 + 2) = _
    rw [h]
    ring

lemma limit_pos (hν : 0 ≤ ν) (hb : 0 < b) :
    Tendsto (fun n : ℕ => num (aa ν) (fun _ => b) (n + 1) / den (aa ν) (fun _ => b) (n + 1)) atTop (𝓝 (1 / J ν b 0)) := by
  have hJ := J_pos hν hb 0
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have h := (ratio_tendsto hν hb).div_const (J ν b 0)
  rw [zero_div] at h
  refine h.congr fun n => ?_
  have hd := (den_pos hν hb n).1
  have hu := uu_pos hν hb (n + 1)
  have e := (error_identity hν hb n).2
  have e2 : num (aa ν) (fun _ => b) (n + 1) / den (aa ν) (fun _ => b) (n + 1) - 1 / J ν b 0
      = (-1) ^ (n + 1) * (uu ν b (n + 1) / den (aa ν) (fun _ => b) (n + 1) / J ν b 0) := by
    field_simp
    linear_combination e
  rw [e2, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, Real.norm_eq_abs, abs_of_pos (by positivity)]

/-- sign reduction: `P_n` and `Q_n` for denominator `s b`, `s² = 1` -/
lemma sign_red (a : ℕ → ℝ) (b : ℝ) {s : ℝ} (hs : s * s = 1) (n : ℕ) :
    (num a (fun _ => s * b) n = s ^ n * num a (fun _ => b) n ∧
      s * den a (fun _ => s * b) n = s ^ n * den a (fun _ => b) n) ∧
    (num a (fun _ => s * b) (n + 1) = s ^ (n + 1) * num a (fun _ => b) (n + 1) ∧
      s * den a (fun _ => s * b) (n + 1) = s ^ (n + 1) * den a (fun _ => b) (n + 1)) := by
  induction n with
  | zero => simp [num, den]
  | succ n ih =>
    refine ⟨ih.2, ?_, ?_⟩
    · simp only [num]
      rw [ih.2.1, ih.1.1]
      linear_combination (-(a (n + 1) * s ^ n * num a (fun _ => b) n)) * hs
    · simp only [den]
      linear_combination s * b * ih.2.2 + a (n + 1) * ih.1.2 - (a (n + 1) * s ^ n * den a (fun _ => b) n) * hs

lemma row_general (hν : 0 ≤ ν) (hb : 0 < b) {s : ℝ} (hs : s = 1 ∨ s = -1) : Row 0 ν 1 (s * b) (s / J ν b 0) := by
  have hss : s * s = 1 := by rcases hs with rfl | rfl <;> norm_num
  have hs0 : s ≠ 0 := fun h => by simp [h] at hss
  have hden : ∀ n, den (aa ν) (fun _ => s * b) (n + 1) ≠ 0 := fun n h => by
    have h1 := (sign_red (aa ν) b hss n).2.2
    rw [h, mul_zero] at h1
    exact mul_ne_zero (pow_ne_zero _ hs0) (den_pos hν hb n).1.ne' h1.symm
  refine ⟨hden, ?_⟩
  have h := (limit_pos hν hb).const_mul s
  rw [mul_one_div] at h
  refine h.congr fun n => ?_
  obtain ⟨h1, h2⟩ := (sign_red (aa ν) b hss n).2
  have hp := (den_pos hν hb n).1.ne'
  have hn := hden n
  have hpow := pow_ne_zero (n + 1) hs0
  change _ = num (aa ν) (fun _ => s * b) (n + 1) / den (aa ν) (fun _ => s * b) (n + 1)
  rw [h1, ← mul_div_assoc, div_eq_div_iff hp hn]
  linear_combination num (aa ν) (fun _ => b) (n + 1) * h2

lemma J_eq_Iint (ν b : ℝ) : J ν b 0 = Iint ν b := by simp [J, Iint, ker]

theorem general_proved : GeneralStatement := by
  intro ν b hν hb
  refine ⟨?_, ?_, fun s hs => ?_⟩
  · simpa [ker] using term_int hν hb 0
  · rw [← J_eq_Iint]
    exact J_pos hν hb 0
  · rw [← J_eq_Iint]
    exact row_general hν hb hs

end Pilot

