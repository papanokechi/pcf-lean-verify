import PcfC11.Uncond
import PcfC10.Step10
import PcfC10.Step11

/-!
# Proofs conditional on `LemmaBStatement` (C11.3): `S_n` recurrence, `Q_n`, Cauchy-Schwarz bound, Theorem C
-/

namespace PcfC11

open MeasureTheory Filter PcfC9 PcfC10

/-! ### the `S_n` recurrence (uses Lemma B) -/

lemma S_zero (z : ℂ) : Sz 0 z = 0 := by
  unfold Sz
  simp [R]

lemma S_one (z : ℂ) (hz : z.im ≠ 0) : Sz 1 z = 1 := by
  unfold Sz
  have h : ∀ t : ℝ, (R 1 z - R 1 (t : ℂ)) / (z - (t : ℂ)) * (weight t : ℂ) = (weight t : ℂ) := by
    intro t
    have hne := z_sub_ne z hz t
    show (z - (t : ℂ)) / (z - (t : ℂ)) * (weight t : ℂ) = _
    rw [div_self hne, one_mul]
  simp_rw [h]
  rw [integral_complex_ofReal, weight_integral_proved.2]
  simp

lemma R_mul_one_integral (hB : LemmaBStatement) (n : ℕ) :
    ∫ t : ℝ, R (n + 1) (t : ℂ) * (weight t : ℂ) = 0 := by
  have h := (hB (n + 1) 0).2
  have e : (fun t : ℝ => R (n + 1) (t : ℂ) * R 0 (t : ℂ) * (weight t : ℂ))
      = fun t : ℝ => R (n + 1) (t : ℂ) * (weight t : ℂ) := by
    funext t
    simp [R]
  rw [e, if_neg (Nat.succ_ne_zero n)] at h
  exact h

theorem s_recurrence_proved : SRecurrenceStatement := by
  intro hB z hz
  refine ⟨S_zero z, S_one z hz, fun n => ?_⟩
  have i1 := (error_identity_proved (n + 1) z hz).2.1
  have i0 := (error_identity_proved n z hz).2.1
  have iR := R_weight_integrable (n + 1)
  have hR0 := R_mul_one_integral hB n
  have key : ∀ t : ℝ, (R (n + 2) z - R (n + 2) (t : ℂ)) / (z - (t : ℂ)) * (weight t : ℂ)
      = z * ((R (n + 1) z - R (n + 1) (t : ℂ)) / (z - (t : ℂ)) * (weight t : ℂ))
        + R (n + 1) (t : ℂ) * (weight t : ℂ)
        - (((n + 1 : ℕ) : ℂ) ^ 2) * ((R n z - R n (t : ℂ)) / (z - (t : ℂ)) * (weight t : ℂ)) := by
    intro t
    have hne := z_sub_ne z hz t
    have hd : (z - (t : ℂ)) * (z - (t : ℂ))⁻¹ = 1 := mul_inv_cancel₀ hne
    rw [R_rec n z, R_rec n (t : ℂ)]
    linear_combination (R (n + 1) (t : ℂ) * (weight t : ℂ)) * hd
  unfold Sz
  have hfun : (fun t : ℝ => (R (n + 2) z - R (n + 2) (t : ℂ)) / (z - (t : ℂ)) * (weight t : ℂ))
      = fun t : ℝ => z * ((R (n + 1) z - R (n + 1) (t : ℂ)) / (z - (t : ℂ)) * (weight t : ℂ))
        + R (n + 1) (t : ℂ) * (weight t : ℂ)
        - (((n + 1 : ℕ) : ℂ) ^ 2) * ((R n z - R n (t : ℂ)) / (z - (t : ℂ)) * (weight t : ℂ)) :=
    funext key
  have a1 : Integrable (fun t : ℝ => z * ((R (n + 1) z - R (n + 1) (t : ℂ)) / (z - (t : ℂ)) * (weight t : ℂ))) :=
    i1.const_mul z
  have a2 : Integrable (fun t : ℝ => z * ((R (n + 1) z - R (n + 1) (t : ℂ)) / (z - (t : ℂ)) * (weight t : ℂ))
        + R (n + 1) (t : ℂ) * (weight t : ℂ)) := a1.add iR
  have a3 : Integrable (fun t : ℝ => (((n + 1 : ℕ) : ℂ) ^ 2) * ((R n z - R n (t : ℂ)) / (z - (t : ℂ)) * (weight t : ℂ))) :=
    i0.const_mul _
  rw [hfun, integral_sub a2 a3, integral_add a1 iR, integral_const_mul, integral_const_mul, hR0]
  ring

lemma q_pair (hB : LemmaBStatement) (n : ℕ) :
    (Q 1 n : ℂ) * Complex.I ^ n = Sz (n + 1) (4 * Complex.I) ∧
      (Q 1 (n + 1) : ℂ) * Complex.I ^ (n + 1) = Sz (n + 2) (4 * Complex.I) := by
  have hz : (4 * Complex.I).im ≠ 0 := by simp
  obtain ⟨h0, h1, hrec⟩ := s_recurrence_proved hB (4 * Complex.I) hz
  induction n with
  | zero =>
    constructor
    · show (Q 1 0 : ℂ) * Complex.I ^ 0 = Sz 1 (4 * Complex.I)
      rw [Q_at_zero, h1]
      simp
    · have h2 : Sz 2 (4 * Complex.I)
          = 4 * Complex.I * Sz 1 (4 * Complex.I) - (((1 : ℕ) : ℂ) ^ 2) * Sz 0 (4 * Complex.I) := hrec 0
      show (Q 1 1 : ℂ) * Complex.I ^ 1 = Sz 2 (4 * Complex.I)
      rw [h2, h0, h1, Q_at_one]
      push_cast
      ring
  | succ n ih =>
    obtain ⟨ih1, ih2⟩ := ih
    refine ⟨ih2, ?_⟩
    show (Q 1 (n + 2) : ℂ) * Complex.I ^ (n + 2) = Sz (n + 3) (4 * Complex.I)
    have e1 : Complex.I ^ (n + 2) = Complex.I * Complex.I ^ (n + 1) := by ring
    have e3 : Complex.I ^ (n + 2) = -Complex.I ^ n := by
      rw [pow_add, Complex.I_sq]
      ring
    have hS3 : Sz (n + 3) (4 * Complex.I)
        = 4 * Complex.I * Sz (n + 2) (4 * Complex.I)
          - (((n + 2 : ℕ) : ℂ) ^ 2) * Sz (n + 1) (4 * Complex.I) := hrec (n + 1)
    rw [Q_succ_succ, hS3]
    push_cast
    linear_combination (4 * (Q 1 (n + 1) : ℂ)) * e1 + (4 * Complex.I) * ih2
      + (((n : ℂ) + 2) ^ 2 * (Q 1 n : ℂ)) * e3 - (((n : ℂ) + 2) ^ 2) * ih1

theorem q_convergent_proved : QConvergentStatement := by
  intro hB n
  rw [eq_div_iff (pow_ne_zero _ Complex.I_ne_zero)]
  exact (q_pair hB n).1

/-! ### the Cauchy-Schwarz bound (uses Lemma B) -/

/-- the real recurrence of the polynomials `R_n` -/
noncomputable def Rr : ℕ → ℝ → ℝ
  | 0, _ => 1
  | 1, t => t
  | n + 2, t => t * Rr (n + 1) t - (((n + 1 : ℕ) : ℝ) ^ 2) * Rr n t

lemma R_eq_Rr_pair (t : ℝ) (n : ℕ) :
    R n (t : ℂ) = ((Rr n t : ℝ) : ℂ) ∧ R (n + 1) (t : ℂ) = ((Rr (n + 1) t : ℝ) : ℂ) := by
  induction n with
  | zero => exact ⟨by simp [R, Rr], by simp [R, Rr]⟩
  | succ n ih =>
    obtain ⟨ih1, ih2⟩ := ih
    refine ⟨ih2, ?_⟩
    show R (n + 2) (t : ℂ) = ((Rr (n + 2) t : ℝ) : ℂ)
    rw [R_rec, ih1, ih2]
    show _ = ((t * Rr (n + 1) t - (((n + 1 : ℕ) : ℝ) ^ 2) * Rr n t : ℝ) : ℂ)
    push_cast
    ring

lemma R_eq_Rr (n : ℕ) (t : ℝ) : R n (t : ℂ) = ((Rr n t : ℝ) : ℂ) := (R_eq_Rr_pair t n).1

lemma amgm (a b r c : ℝ) (hr : 0 < r) (hc : 0 < c) :
    a * b ≤ (r / (2 * c)) * a ^ 2 + (c / (2 * r)) * b ^ 2 := by
  have hr' := hr.ne'
  have hc' := hc.ne'
  have h : (r / (2 * c)) * a ^ 2 + (c / (2 * r)) * b ^ 2 - a * b = (r * a - c * b) ^ 2 / (2 * r * c) := by
    field_simp
    ring
  have h2 : 0 ≤ (r * a - c * b) ^ 2 / (2 * r * c) := by positivity
  linarith

lemma Iw_eq : Iw = (3 * Real.pi - 8) / 24 := step11_proved.2

lemma Iw_pos : 0 < Iw := by
  rw [Iw_eq]
  linarith [Real.pi_gt_three]

lemma norm_sq_four_I_sub (t : ℝ) : ‖4 * Complex.I - (t : ℂ)‖ ^ 2 = 16 + t ^ 2 := by
  rw [Complex.sq_norm, Complex.normSq_apply]
  simp
  ring

theorem cauchy_schwarz_proved : CauchySchwarzStatement := by
  intro hB n
  have hI := Iw_pos
  have hz : (4 * Complex.I).im ≠ 0 := by simp
  obtain ⟨hwd, _⟩ := step11_proved
  have hr : 0 < Real.sqrt Iw := Real.sqrt_pos.2 hI
  have hr2 : Real.sqrt Iw ^ 2 = Iw := Real.sq_sqrt hI.le
  have hc : 0 < (n.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos n
  -- the real integral of `(R_n)² w`
  have hcf : (fun t : ℝ => R n (t : ℂ) * R n (t : ℂ) * (weight t : ℂ))
      = fun t => (((Rr n t) ^ 2 * weight t : ℝ) : ℂ) := by
    funext t
    rw [R_eq_Rr]
    push_cast
    ring
  have hRRint : Integrable (fun t : ℝ => (Rr n t) ^ 2 * weight t) := by
    have h := (hB n n).1
    rw [hcf] at h
    exact integrable_of_ofReal h
  have hRR : ∫ t : ℝ, (Rr n t) ^ 2 * weight t = (n.factorial : ℝ) ^ 2 := by
    have h := (hB n n).2
    rw [hcf, integral_complex_ofReal, if_pos rfl] at h
    exact_mod_cast h
  have hpt : ∀ t : ℝ, ‖R n (t : ℂ) / (4 * Complex.I - (t : ℂ)) * (weight t : ℂ)‖
      ≤ (Real.sqrt Iw / (2 * (n.factorial : ℝ))) * ((Rr n t) ^ 2 * weight t)
        + ((n.factorial : ℝ) / (2 * Real.sqrt Iw)) * (weight t / (16 + t ^ 2)) := by
    intro t
    have hw := weight_pos_proved t
    have hd2 := norm_sq_four_I_sub t
    have hdpos : 0 < ‖4 * Complex.I - (t : ℂ)‖ := norm_pos_iff.2 (z_sub_ne _ hz t)
    have e1 : ‖R n (t : ℂ) / (4 * Complex.I - (t : ℂ)) * (weight t : ℂ)‖
        = ‖R n (t : ℂ)‖ * ‖4 * Complex.I - (t : ℂ)‖⁻¹ * weight t := by
      rw [norm_mul, norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hw]
      ring
    have e2 : ‖R n (t : ℂ)‖ ^ 2 = (Rr n t) ^ 2 := by
      rw [R_eq_Rr, Complex.norm_real, Real.norm_eq_abs, sq_abs]
    have e3 : (‖4 * Complex.I - (t : ℂ)‖⁻¹) ^ 2 * weight t = weight t / (16 + t ^ 2) := by
      rw [inv_pow, hd2]
      ring
    rw [e1]
    have h := amgm ‖R n (t : ℂ)‖ ‖4 * Complex.I - (t : ℂ)‖⁻¹ (Real.sqrt Iw) (n.factorial : ℝ) hr hc
    calc ‖R n (t : ℂ)‖ * ‖4 * Complex.I - (t : ℂ)‖⁻¹ * weight t
        ≤ ((Real.sqrt Iw / (2 * (n.factorial : ℝ))) * ‖R n (t : ℂ)‖ ^ 2
          + ((n.factorial : ℝ) / (2 * Real.sqrt Iw)) * (‖4 * Complex.I - (t : ℂ)‖⁻¹) ^ 2) * weight t :=
          mul_le_mul_of_nonneg_right h hw.le
      _ = (Real.sqrt Iw / (2 * (n.factorial : ℝ))) * (‖R n (t : ℂ)‖ ^ 2 * weight t)
          + ((n.factorial : ℝ) / (2 * Real.sqrt Iw)) * ((‖4 * Complex.I - (t : ℂ)‖⁻¹) ^ 2 * weight t) := by
          ring
      _ = _ := by rw [e2, e3]
  have hk : Integrable (fun t : ℝ =>
      (Real.sqrt Iw / (2 * (n.factorial : ℝ))) * ((Rr n t) ^ 2 * weight t)
        + ((n.factorial : ℝ) / (2 * Real.sqrt Iw)) * (weight t / (16 + t ^ 2))) :=
    (hRRint.const_mul _).add (hwd.const_mul _)
  have hnorm := (R_kernel_weight_integrable n (4 * Complex.I) hz).norm
  have hmono := integral_mono hnorm hk hpt
  have hint : ∫ t : ℝ, ((Real.sqrt Iw / (2 * (n.factorial : ℝ))) * ((Rr n t) ^ 2 * weight t)
        + ((n.factorial : ℝ) / (2 * Real.sqrt Iw)) * (weight t / (16 + t ^ 2)))
      = (n.factorial : ℝ) * Real.sqrt Iw := by
    rw [integral_add (hRRint.const_mul _) (hwd.const_mul _), integral_const_mul, integral_const_mul, hRR]
    have hIw : ∫ t : ℝ, weight t / (16 + t ^ 2) = Iw := rfl
    rw [hIw]
    have hc' := hc.ne'
    generalize Real.sqrt Iw = r at hr hr2 ⊢
    have hr' := hr.ne'
    rw [← hr2]
    field_simp
    ring
  calc ‖Ez n (4 * Complex.I)‖ ≤ ∫ t : ℝ, ‖R n (t : ℂ) / (4 * Complex.I - (t : ℂ)) * (weight t : ℂ)‖ :=
        norm_integral_le_integral_norm _
    _ ≤ _ := hmono
    _ = (n.factorial : ℝ) * Real.sqrt Iw := hint

/-! ### the main conditional statement -/

lemma main_one (hB : LemmaBStatement) (n : ℕ) :
    Q 1 n ≠ 0 ∧ Real.sqrt Iw < 4 * Iw * g (n + 1) ∧
      |K 1 n - 1 / (4 * Iw)| ≤
        Real.sqrt Iw / (4 * Iw * (4 * Iw * g (n + 1) - Real.sqrt Iw)) := by
  have hI := Iw_pos
  have hz : (4 * Complex.I).im ≠ 0 := by simp
  have hr : 0 < Real.sqrt Iw := Real.sqrt_pos.2 hI
  have hr2 : Real.sqrt Iw ^ 2 = Iw := Real.sq_sqrt hI.le
  have hg1 : g 1 = 4 := by simp [g, R]
  have hgm : 4 ≤ g (n + 1) := by
    have h : g 1 ≤ g (n + 1) := (g_monotone_proved : Monotone g) (by omega)
    linarith
  have hr16 : 1 / 16 < Real.sqrt Iw := by
    rw [Real.lt_sqrt (by norm_num), Iw_eq]
    nlinarith [Real.pi_gt_three]
  have hr16' : Real.sqrt Iw < 16 * Iw := by
    have h : Real.sqrt Iw < 16 * Real.sqrt Iw ^ 2 := by nlinarith
    rwa [hr2] at h
  have hcond : Real.sqrt Iw < 4 * Iw * g (n + 1) := by nlinarith
  have hMpos : 0 < 4 * Iw * g (n + 1) - Real.sqrt Iw := by linarith
  have hc : 0 < ((n + 1).factorial : ℝ) := by exact_mod_cast Nat.factorial_pos (n + 1)
  have hid := (error_identity_proved (n + 1) (4 * Complex.I) hz).2.2.2
  have hF : Fz (4 * Complex.I) = -(4 * Complex.I) * (Iw : ℂ) := f_value_proved.2
  have hCS := cauchy_schwarz_proved hB (n + 1)
  have hP := p_convergent_proved n
  have hQ := q_convergent_proved hB n
  have hFn : ‖Fz (4 * Complex.I)‖ = 4 * Iw := by
    rw [hF]
    simp [abs_of_pos hI]
  have hRn : ‖R (n + 1) (4 * Complex.I)‖ = ((n + 1).factorial : ℝ) * g (n + 1) := by
    unfold g
    field_simp
  have hEn : Ez (n + 1) (4 * Complex.I)
      = R (n + 1) (4 * Complex.I) * Fz (4 * Complex.I) - Sz (n + 1) (4 * Complex.I) := by
    linear_combination (-1 : ℂ) * hid
  have hSlow : ((n + 1).factorial : ℝ) * (4 * Iw * g (n + 1) - Real.sqrt Iw)
      ≤ ‖Sz (n + 1) (4 * Complex.I)‖ := by
    have h1 := norm_sub_norm_le (R (n + 1) (4 * Complex.I) * Fz (4 * Complex.I))
      (Ez (n + 1) (4 * Complex.I))
    have h2 : R (n + 1) (4 * Complex.I) * Fz (4 * Complex.I) - Ez (n + 1) (4 * Complex.I)
        = Sz (n + 1) (4 * Complex.I) := by
      linear_combination (-1 : ℂ) * hEn
    rw [h2, norm_mul, hFn, hRn] at h1
    nlinarith [hCS]
  have hSpos : 0 < ‖Sz (n + 1) (4 * Complex.I)‖ := lt_of_lt_of_le (mul_pos hc hMpos) hSlow
  have hSne : Sz (n + 1) (4 * Complex.I) ≠ 0 := norm_pos_iff.1 hSpos
  have hI0 : Complex.I ^ n ≠ 0 := pow_ne_zero n Complex.I_ne_zero
  have hQne : Q 1 n ≠ 0 := by
    intro h0
    have h : Sz (n + 1) (4 * Complex.I) / Complex.I ^ n = 0 := by
      rw [← hQ, h0]
      simp
    rcases div_eq_zero_iff.1 h with h | h
    · exact hSne h
    · exact hI0 h
  refine ⟨hQne, hcond, ?_⟩
  have hFne : Fz (4 * Complex.I) ≠ 0 := by
    intro h0
    have : ‖Fz (4 * Complex.I)‖ = 0 := by rw [h0, norm_zero]
    rw [hFn] at this
    linarith
  have hIwc : (Iw : ℂ) ≠ 0 := by exact_mod_cast hI.ne'
  have hKc : ((K 1 n : ℝ) : ℂ) = -Complex.I * R (n + 1) (4 * Complex.I) / Sz (n + 1) (4 * Complex.I) := by
    unfold K
    push_cast
    rw [hP, hQ]
    have h1 : R (n + 1) (4 * Complex.I) / Complex.I ^ (n + 1) / (Sz (n + 1) (4 * Complex.I) / Complex.I ^ n)
        = R (n + 1) (4 * Complex.I) / (Complex.I * Sz (n + 1) (4 * Complex.I)) := by
      rw [pow_succ]
      field_simp
    rw [h1, div_eq_div_iff (mul_ne_zero Complex.I_ne_zero hSne) hSne]
    linear_combination (R (n + 1) (4 * Complex.I) * Sz (n + 1) (4 * Complex.I)) * Complex.I_sq
  have hLc : ((1 / (4 * Iw) : ℝ) : ℂ) = -Complex.I / Fz (4 * Complex.I) := by
    rw [hF]
    push_cast
    field_simp
  have hdiff : ((K 1 n : ℝ) : ℂ) - ((1 / (4 * Iw) : ℝ) : ℂ)
      = -Complex.I * Ez (n + 1) (4 * Complex.I)
        / (Sz (n + 1) (4 * Complex.I) * Fz (4 * Complex.I)) := by
    rw [hKc, hLc, hEn]
    generalize R (n + 1) (4 * Complex.I) = a at hSne hFne ⊢
    generalize Sz (n + 1) (4 * Complex.I) = b at hSne hFne ⊢
    generalize Fz (4 * Complex.I) = f at hSne hFne ⊢
    field_simp
    ring
  have hnorm : |K 1 n - 1 / (4 * Iw)|
      = ‖Ez (n + 1) (4 * Complex.I)‖ / (‖Sz (n + 1) (4 * Complex.I)‖ * (4 * Iw)) := by
    have h := congrArg norm hdiff
    rw [← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs] at h
    rw [h, norm_div, norm_mul, norm_mul, norm_neg, Complex.norm_I, one_mul, hFn]
  rw [hnorm]
  have hX : ‖Ez (n + 1) (4 * Complex.I)‖ ≤ ((n + 1).factorial : ℝ) * Real.sqrt Iw := hCS
  rw [div_le_iff₀ (mul_pos hSpos (by positivity))]
  have e : Real.sqrt Iw / (4 * Iw * (4 * Iw * g (n + 1) - Real.sqrt Iw))
      * (‖Sz (n + 1) (4 * Complex.I)‖ * (4 * Iw))
      = Real.sqrt Iw * ‖Sz (n + 1) (4 * Complex.I)‖ / (4 * Iw * g (n + 1) - Real.sqrt Iw) := by
    field_simp
  rw [e, le_div_iff₀ hMpos]
  calc ‖Ez (n + 1) (4 * Complex.I)‖ * (4 * Iw * g (n + 1) - Real.sqrt Iw)
      ≤ (((n + 1).factorial : ℝ) * Real.sqrt Iw) * (4 * Iw * g (n + 1) - Real.sqrt Iw) :=
        mul_le_mul_of_nonneg_right hX hMpos.le
    _ = Real.sqrt Iw * (((n + 1).factorial : ℝ) * (4 * Iw * g (n + 1) - Real.sqrt Iw)) := by ring
    _ ≤ Real.sqrt Iw * ‖Sz (n + 1) (4 * Complex.I)‖ := mul_le_mul_of_nonneg_left hSlow hr.le

theorem theorem_c_of_lemma_b_proved : TheoremCOfLemmaBStatement := by
  intro hB s hs
  have hI := Iw_pos
  have hs2 : s ^ 2 = 1 := by rcases hs with rfl | rfl <;> norm_num
  have hs0 : s ≠ 0 := by
    rintro rfl
    norm_num at hs2
  have habs : |s| = 1 := by rcases hs with rfl | rfl <;> norm_num
  have hL : 1 / (4 * Iw) = 6 / (3 * Real.pi - 8) := step11_corollary_proved.2.2
  have red := sign_reduction_proved s hs
  refine ⟨fun n => ?_, ?_, fun n _ => ?_⟩
  · rw [(red n).2.1]
    exact mul_ne_zero (pow_ne_zero _ hs0) (main_one hB n).1
  · have hr := Real.sqrt_pos.2 hI
    have hg : Tendsto (fun n : ℕ => g (n + 1)) atTop atTop :=
      (g_tendsto_proved : Tendsto g atTop atTop).comp (tendsto_add_atTop_nat 1)
    have h3 : Tendsto (fun n : ℕ => 4 * Iw * g (n + 1)) atTop atTop :=
      hg.const_mul_atTop (by positivity)
    have h4 : Tendsto (fun n : ℕ => 4 * Iw * g (n + 1) - Real.sqrt Iw) atTop atTop := by
      simpa [sub_eq_add_neg] using tendsto_atTop_add_const_right atTop (-Real.sqrt Iw) h3
    have h5 : Tendsto (fun n : ℕ => 4 * Iw * (4 * Iw * g (n + 1) - Real.sqrt Iw)) atTop atTop :=
      h4.const_mul_atTop (by positivity)
    have hlim : Tendsto (fun n : ℕ => Real.sqrt Iw / (4 * Iw * (4 * Iw * g (n + 1) - Real.sqrt Iw)))
        atTop (nhds 0) := tendsto_const_nhds.div_atTop h5
    have h1 : Tendsto (fun n : ℕ => K 1 n) atTop (nhds (1 / (4 * Iw))) := by
      rw [tendsto_iff_norm_sub_tendsto_zero]
      exact squeeze_zero (fun n => norm_nonneg _)
        (fun n => by rw [Real.norm_eq_abs]; exact (main_one hB n).2.2) hlim
    have h2 := h1.const_mul s
    rw [hL] at h2
    exact Tendsto.congr (fun n => by rw [(red n).2.2]) h2
  · rw [(red n).2.2, ← hL, ← mul_sub, abs_mul, habs, one_mul]
    exact (main_one hB n).2.2

end PcfC11

