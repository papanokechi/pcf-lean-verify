import PcfC11.Statements
import PcfC9.Weights
import PcfC10.Step10
import PcfC10.Step11
import Mathlib.Algebra.Polynomial.Eval.Defs

/-!
# Unconditional proofs (C11.2): `Lemma B` integrability, `P_n`, sign reduction, `F(4i)`, error identity
-/

namespace PcfC11

open MeasureTheory Filter PcfC9 PcfC10

/-! ### the sequences `P`, `Q` and the sign reduction -/

lemma yAux_rec (s a b : ℝ) (n : ℕ) :
    yAux s a b (n + 2) = 4 * s * yAux s a b (n + 1) + (((n + 1 : ℕ) : ℝ) ^ 2) * yAux s a b n := rfl

lemma P_at_zero (s : ℝ) : P s 0 = 4 * s := rfl

lemma P_at_one (s : ℝ) : P s 1 = 4 * s * (4 * s) + 1 := by
  show 4 * s * (4 * s) + (((0 + 1 : ℕ) : ℝ) ^ 2) * 1 = _
  norm_num

lemma P_succ_succ (s : ℝ) (n : ℕ) :
    P s (n + 2) = 4 * s * P s (n + 1) + (((n + 2 : ℕ) : ℝ) ^ 2) * P s n := rfl

lemma Q_at_zero (s : ℝ) : Q s 0 = 1 := rfl

lemma Q_at_one (s : ℝ) : Q s 1 = 4 * s := by
  show 4 * s * 1 + (((0 + 1 : ℕ) : ℝ) ^ 2) * 0 = _
  norm_num

lemma Q_succ_succ (s : ℝ) (n : ℕ) :
    Q s (n + 2) = 4 * s * Q s (n + 1) + (((n + 2 : ℕ) : ℝ) ^ 2) * Q s n := rfl

lemma sign_pair (s : ℝ) (hs : s ^ 2 = 1) (n : ℕ) :
    (P s n = s ^ (n + 1) * P 1 n ∧ Q s n = s ^ n * Q 1 n) ∧
      (P s (n + 1) = s ^ (n + 2) * P 1 (n + 1) ∧ Q s (n + 1) = s ^ (n + 1) * Q 1 (n + 1)) := by
  induction n with
  | zero =>
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
    · rw [P_at_zero, P_at_zero]; ring
    · rw [Q_at_zero, Q_at_zero]; ring
    · rw [P_at_one, P_at_one]; linear_combination (-1 : ℝ) * hs
    · rw [Q_at_one, Q_at_one]; ring
  | succ n ih =>
    obtain ⟨ih1, ih2⟩ := ih
    refine ⟨ih2, ?_, ?_⟩
    · show P s (n + 2) = s ^ (n + 3) * P 1 (n + 2)
      have e : s ^ (n + 3) = s ^ (n + 1) := by
        calc s ^ (n + 3) = s ^ (n + 1) * s ^ 2 := by ring
          _ = s ^ (n + 1) := by rw [hs, mul_one]
      rw [P_succ_succ, P_succ_succ, ih2.1, ih1.1, e]
      have e2 : s ^ (n + 2) = s ^ (n + 1) * s := by ring
      rw [e2]
      linear_combination (4 * s ^ (n + 1) * P 1 (n + 1)) * hs
    · show Q s (n + 2) = s ^ (n + 2) * Q 1 (n + 2)
      have e : s ^ (n + 2) = s ^ n := by
        calc s ^ (n + 2) = s ^ n * s ^ 2 := by ring
          _ = s ^ n := by rw [hs, mul_one]
      rw [Q_succ_succ, Q_succ_succ, ih2.2, ih1.2, e]
      have e2 : s ^ (n + 1) = s ^ n * s := by ring
      rw [e2]
      linear_combination (4 * s ^ n * Q 1 (n + 1)) * hs

theorem sign_reduction_proved : SignReductionStatement := by
  intro s hs n
  have hs2 : s ^ 2 = 1 := by rcases hs with rfl | rfl <;> norm_num
  have hs0 : s ≠ 0 := by
    rintro rfl
    norm_num at hs2
  obtain ⟨⟨hP, hQ⟩, _⟩ := sign_pair s hs2 n
  refine ⟨hP, hQ, ?_⟩
  unfold K
  rw [hP, hQ]
  calc s ^ (n + 1) * P 1 n / (s ^ n * Q 1 n) = s ^ n * (s * P 1 n) / (s ^ n * Q 1 n) := by
        congr 1; ring
    _ = s * P 1 n / Q 1 n := mul_div_mul_left _ _ (pow_ne_zero n hs0)
    _ = s * (P 1 n / Q 1 n) := mul_div_assoc _ _ _

/-! ### `P_n = R_{n+1}(4i) / i^{n+1}` -/

lemma R_rec (n : ℕ) (t : ℂ) :
    R (n + 2) t = t * R (n + 1) t - (((n + 1 : ℕ) : ℂ) ^ 2) * R n t := rfl

lemma p_pair (n : ℕ) :
    (P 1 n : ℂ) * Complex.I ^ (n + 1) = R (n + 1) (4 * Complex.I) ∧
      (P 1 (n + 1) : ℂ) * Complex.I ^ (n + 2) = R (n + 2) (4 * Complex.I) := by
  induction n with
  | zero =>
    constructor
    · show (P 1 0 : ℂ) * Complex.I ^ 1 = R 1 (4 * Complex.I)
      rw [P_at_zero]
      simp [R]
    · show (P 1 1 : ℂ) * Complex.I ^ 2 = R 2 (4 * Complex.I)
      have h2 : R 2 (4 * Complex.I) = 4 * Complex.I * (4 * Complex.I) - 1 := by
        show 4 * Complex.I * (4 * Complex.I) - (((0 + 1 : ℕ) : ℂ) ^ 2) * 1 = _
        norm_num
      rw [h2, P_at_one]
      push_cast
      linear_combination Complex.I_sq
  | succ n ih =>
    obtain ⟨ih1, ih2⟩ := ih
    refine ⟨ih2, ?_⟩
    show (P 1 (n + 2) : ℂ) * Complex.I ^ (n + 3) = R (n + 3) (4 * Complex.I)
    have e1 : Complex.I ^ (n + 3) = Complex.I * Complex.I ^ (n + 2) := by ring
    have e3 : Complex.I ^ (n + 3) = -Complex.I ^ (n + 1) := by
      rw [show n + 3 = (n + 1) + 2 by ring, pow_add, Complex.I_sq]
      ring
    have hR : R (n + 3) (4 * Complex.I) =
        4 * Complex.I * R (n + 2) (4 * Complex.I) - (((n + 2 : ℕ) : ℂ) ^ 2) * R (n + 1) (4 * Complex.I) := rfl
    rw [P_succ_succ, hR]
    push_cast
    linear_combination (4 * (P 1 (n + 1) : ℂ)) * e1 + (4 * Complex.I) * ih2
      + (((n : ℂ) + 2) ^ 2 * (P 1 n : ℂ)) * e3 - (((n : ℂ) + 2) ^ 2) * ih1

theorem p_convergent_proved : PConvergentStatement := by
  intro n
  rw [eq_div_iff (pow_ne_zero _ Complex.I_ne_zero)]
  exact (p_pair n).1

/-! ### integrability -/

lemma weight_cpow_integrable (k : ℕ) : Integrable (fun t : ℝ => (t : ℂ) ^ k * (weight t : ℂ)) := by
  have h := (weight_moment_integrable_proved k).ofReal (𝕜 := ℂ)
  have e : (fun t : ℝ => (t : ℂ) ^ k * (weight t : ℂ)) = fun t : ℝ => ((t ^ k * weight t : ℝ) : ℂ) := by
    funext t
    simp
  rw [e]
  exact h

lemma poly_weight_integrable (p : Polynomial ℂ) :
    Integrable (fun t : ℝ => p.eval (t : ℂ) * (weight t : ℂ)) := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
    refine (hp.add hq).congr (Filter.Eventually.of_forall fun t => ?_)
    simp [Polynomial.eval_add, add_mul]
  | monomial n a =>
    refine ((weight_cpow_integrable n).const_mul a).congr (Filter.Eventually.of_forall fun t => ?_)
    simp [Polynomial.eval_monomial]
    ring

lemma R_poly (n : ℕ) :
    (∃ p : Polynomial ℂ, ∀ z, R n z = p.eval z) ∧ (∃ p : Polynomial ℂ, ∀ z, R (n + 1) z = p.eval z) := by
  induction n with
  | zero =>
    exact ⟨⟨1, fun z => by simp [R]⟩, ⟨Polynomial.X, fun z => by simp [R]⟩⟩
  | succ n ih =>
    obtain ⟨⟨p0, h0⟩, ⟨p1, h1⟩⟩ := ih
    refine ⟨⟨p1, h1⟩, ⟨Polynomial.X * p1 - Polynomial.C (((n + 1 : ℕ) : ℂ) ^ 2) * p0, fun z => ?_⟩⟩
    show R (n + 2) z = _
    rw [R_rec, h0, h1]
    simp

lemma R_weight_integrable (n : ℕ) : Integrable (fun t : ℝ => R n (t : ℂ) * (weight t : ℂ)) := by
  obtain ⟨p, hp⟩ := (R_poly n).1
  refine (poly_weight_integrable p).congr (Filter.Eventually.of_forall fun t => ?_)
  simp [hp]

theorem lemma_b_integrable_proved : LemmaBIntegrableStatement := by
  intro m n
  obtain ⟨pm, hm⟩ := (R_poly m).1
  obtain ⟨pn, hn⟩ := (R_poly n).1
  refine (poly_weight_integrable (pm * pn)).congr (Filter.Eventually.of_forall fun t => ?_)
  simp [Polynomial.eval_mul, hm, hn]

lemma z_sub_ne (z : ℂ) (hz : z.im ≠ 0) (t : ℝ) : z - (t : ℂ) ≠ 0 := by
  intro h
  apply hz
  have := congrArg Complex.im h
  simpa using this

lemma norm_sub_ge (z : ℂ) (t : ℝ) : |z.im| ≤ ‖z - (t : ℂ)‖ := by
  have := Complex.abs_im_le_norm (z - (t : ℂ))
  simpa using this

lemma kernel_bound (z : ℂ) (hz : z.im ≠ 0) (t : ℝ) : ‖1 / (z - (t : ℂ))‖ ≤ 1 / |z.im| := by
  rw [norm_div, norm_one]
  exact one_div_le_one_div_of_le (abs_pos.2 hz) (norm_sub_ge z t)

lemma kernel_continuous (z : ℂ) (hz : z.im ≠ 0) : Continuous (fun t : ℝ => 1 / (z - (t : ℂ))) :=
  continuous_const.div (continuous_const.sub Complex.continuous_ofReal) (z_sub_ne z hz)

lemma weight_ofReal_integrable : Integrable (fun t : ℝ => (weight t : ℂ)) := by
  obtain ⟨hw, _⟩ := weight_integral_proved
  exact hw.ofReal

lemma kernel_weight_integrable (z : ℂ) (hz : z.im ≠ 0) :
    Integrable (fun t : ℝ => 1 / (z - (t : ℂ)) * (weight t : ℂ)) :=
  weight_ofReal_integrable.bdd_mul (kernel_continuous z hz).aestronglyMeasurable
    (Filter.Eventually.of_forall (kernel_bound z hz))

lemma R_kernel_weight_integrable (n : ℕ) (z : ℂ) (hz : z.im ≠ 0) :
    Integrable (fun t : ℝ => R n (t : ℂ) / (z - (t : ℂ)) * (weight t : ℂ)) := by
  have h := (R_weight_integrable n).bdd_mul (kernel_continuous z hz).aestronglyMeasurable
    (Filter.Eventually.of_forall (kernel_bound z hz))
  refine h.congr (Filter.Eventually.of_forall fun t => ?_)
  ring

theorem error_identity_proved : ErrorIdentityStatement := by
  intro n z hz
  have h1 := kernel_weight_integrable z hz
  have h3 := R_kernel_weight_integrable n z hz
  have h2 : Integrable (fun t : ℝ => (R n z - R n (t : ℂ)) / (z - (t : ℂ)) * (weight t : ℂ)) := by
    have h := (h1.const_mul (R n z)).sub h3
    refine h.congr (Filter.Eventually.of_forall fun t => ?_)
    simp only [Pi.sub_apply]
    ring
  refine ⟨h1, h2, h3, ?_⟩
  have e : ∀ t : ℝ, R n z * (1 / (z - (t : ℂ)) * (weight t : ℂ))
      - (R n z - R n (t : ℂ)) / (z - (t : ℂ)) * (weight t : ℂ)
      = R n (t : ℂ) / (z - (t : ℂ)) * (weight t : ℂ) := fun t => by ring
  have hint := integral_sub (h1.const_mul (R n z)) h2
  unfold Fz Sz Ez
  rw [← integral_const_mul, ← hint]
  exact integral_congr_ae (Filter.Eventually.of_forall e)

/-! ### `F(4i) = -4 i I` -/

lemma kernel_eq (t : ℝ) :
    1 / (4 * Complex.I - (t : ℂ)) = (-(4 * Complex.I) - (t : ℂ)) / (16 + (t : ℂ) ^ 2) := by
  have hne : (4 * Complex.I - (t : ℂ)) ≠ 0 := z_sub_ne _ (by simp) t
  have h16 : (16 + (t : ℂ) ^ 2) ≠ 0 := by
    have : (16 + t ^ 2 : ℝ) ≠ 0 := by positivity
    exact_mod_cast this
  have h : (4 * Complex.I - (t : ℂ)) * (-(4 * Complex.I) - (t : ℂ)) = 16 + (t : ℂ) ^ 2 := by
    linear_combination (-16 : ℂ) * Complex.I_sq
  rw [div_eq_div_iff hne h16]
  linear_combination (-1 : ℂ) * h

lemma F_integrand_eq (t : ℝ) :
    1 / (4 * Complex.I - (t : ℂ)) * (weight t : ℂ)
      = (-(4 * Complex.I)) * ((weight t / (16 + t ^ 2) : ℝ) : ℂ)
        - ((t * (weight t / (16 + t ^ 2)) : ℝ) : ℂ) := by
  rw [kernel_eq t]
  push_cast
  ring

theorem f_value_proved : FValueStatement := by
  have hI4 : (4 * Complex.I).im ≠ 0 := by simp
  have hF := kernel_weight_integrable _ hI4
  refine ⟨hF, ?_⟩
  obtain ⟨hwd, _⟩ := step11_proved
  have ha : Integrable (fun t : ℝ => ((weight t / (16 + t ^ 2) : ℝ) : ℂ)) := hwd.ofReal
  have ho : Integrable (fun t : ℝ => ((t * (weight t / (16 + t ^ 2)) : ℝ) : ℂ)) := by
    have h := (ha.const_mul (-(4 * Complex.I))).sub hF
    refine h.congr (Filter.Eventually.of_forall fun t => ?_)
    simp only [Pi.sub_apply]
    rw [F_integrand_eq]
    ring
  have hodd : ∫ t : ℝ, ((t * (weight t / (16 + t ^ 2)) : ℝ) : ℂ) = 0 := by
    rw [integral_complex_ofReal]
    have h : ∫ t : ℝ, (-t) * (weight (-t) / (16 + (-t) ^ 2)) = ∫ t : ℝ, t * (weight t / (16 + t ^ 2)) :=
      integral_neg_eq_self (fun t : ℝ => t * (weight t / (16 + t ^ 2))) volume
    have h2 : (fun t : ℝ => (-t) * (weight (-t) / (16 + (-t) ^ 2)))
        = fun t => -(t * (weight t / (16 + t ^ 2))) := by
      funext t
      rw [weight_even]
      ring
    rw [h2, integral_neg] at h
    have h0 : ∫ t : ℝ, t * (weight t / (16 + t ^ 2)) = 0 := by linarith
    rw [h0]
    simp
  unfold Fz
  have hfe : (fun t : ℝ => 1 / (4 * Complex.I - (t : ℂ)) * (weight t : ℂ))
      = fun t => (-(4 * Complex.I)) * ((weight t / (16 + t ^ 2) : ℝ) : ℂ)
        - ((t * (weight t / (16 + t ^ 2)) : ℝ) : ℂ) := funext F_integrand_eq
  rw [hfe, integral_sub (ha.const_mul _) ho, integral_const_mul, hodd, integral_complex_ofReal]
  unfold Iw
  ring

end PcfC11

