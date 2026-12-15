import PcfC9.Statements
import Mathlib.Analysis.SpecialFunctions.Sigmoid
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.MeasureTheory.Function.JacobianOneDim

/-!
# Lemma A by the Beta integral (route 3′), Track C9

The substitution `x = σ(π t)` with `σ` the logistic function turns `∫ e^{a t} / cosh(π t / 2) dt` into
`(2/π) · B(1/2 + a/π, 1/2 - a/π)`, and Gamma reflection gives `2 / cos a`.
-/

namespace PcfC9

open MeasureTheory Set

/-- the logistic substitution `t ↦ σ(π t)` -/
noncomputable def lg (t : ℝ) : ℝ := Real.sigmoid (Real.pi * t)

lemma lg_pos (t : ℝ) : 0 < lg t := Real.sigmoid_pos _

lemma lg_lt_one (t : ℝ) : lg t < 1 := Real.sigmoid_lt_one _

lemma lg_strictMono : StrictMono lg := fun _ _ hst =>
  Real.sigmoid_strictMono (mul_lt_mul_of_pos_left hst Real.pi_pos)

lemma hasDerivAt_lg (t : ℝ) : HasDerivAt lg (Real.pi * (lg t * (1 - lg t))) t := by
  have h := (Real.hasDerivAt_sigmoid (Real.pi * t)).comp t ((hasDerivAt_id t).const_mul Real.pi)
  simpa [lg, mul_comm] using h

lemma image_lg : lg '' univ = Ioo 0 1 := by
  ext x
  constructor
  · rintro ⟨t, -, rfl⟩
    exact ⟨lg_pos t, lg_lt_one t⟩
  · intro hx
    have hx' : x ∈ Set.range Real.sigmoid := by rw [Real.range_sigmoid]; exact hx
    obtain ⟨s, hs⟩ := hx'
    refine ⟨s / Real.pi, mem_univ _, ?_⟩
    simp only [lg]
    rw [mul_div_cancel₀ _ Real.pi_ne_zero]
    exact hs

/-- the Beta exponents `1/2 ± a/π` -/
noncomputable def bu (a : ℂ) : ℂ := 1 / 2 + a / (Real.pi : ℂ)

noncomputable def bv (a : ℂ) : ℂ := 1 / 2 - a / (Real.pi : ℂ)

/-- the Beta integrand -/
noncomputable def betaInt (a : ℂ) (x : ℝ) : ℂ :=
  (x : ℂ) ^ (bu a - 1) * (1 - (x : ℂ)) ^ (bv a - 1)

lemma one_sub_lg (t : ℝ) :
    1 - lg t = Real.exp (-(Real.pi * t)) / (1 + Real.exp (-(Real.pi * t))) := by
  have h : 0 < 1 + Real.exp (-(Real.pi * t)) := by positivity
  simp only [lg, Real.sigmoid_def]
  field_simp
  ring

/-- pure algebra of the key identity -/
lemma alg (p q e : ℂ) (hq : q ≠ 0) (h1 : 1 + q⁻¹ * q⁻¹ ≠ 0) :
    p * ((1 + q⁻¹ * q⁻¹)⁻¹ * (1 - (1 + q⁻¹ * q⁻¹)⁻¹)) * ((1 + q⁻¹ * q⁻¹) * q * e)
      = p / 2 * (e / ((q + q⁻¹) / 2)) := by
  have h3 : q ^ 2 + 1 ≠ 0 := by
    intro h
    apply h1
    field_simp
    linear_combination h
  field_simp
  ring

lemma key (a : ℂ) (t : ℝ) :
    |Real.pi * (lg t * (1 - lg t))| • betaInt a (lg t)
      = ((Real.pi / 2 : ℝ) : ℂ) * lemmaAIntegrand a t := by
  set E : ℝ := Real.exp (-(Real.pi * t)) with hE
  have hEpos : 0 < E := Real.exp_pos _
  have h1E : (0 : ℝ) < 1 + E := by positivity
  have hl : lg t = (1 + E)⁻¹ := rfl
  have hone : 1 - lg t = E / (1 + E) := one_sub_lg t
  have hpi : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hlog1 : Complex.log (lg t : ℂ) = -(Real.log (1 + E) : ℂ) := by
    rw [← Complex.ofReal_log (lg_pos t).le, hl, Real.log_inv, Complex.ofReal_neg]
  have hcast : (1 - (lg t : ℂ)) = ((1 - lg t : ℝ) : ℂ) := by push_cast; ring
  have hlog2 : Complex.log (1 - (lg t : ℂ))
      = -((Real.pi * t : ℝ) : ℂ) - (Real.log (1 + E) : ℂ) := by
    rw [hcast, ← Complex.ofReal_log (by linarith [lg_lt_one t]), hone,
      Real.log_div hEpos.ne' h1E.ne', hE, Real.log_exp]
    push_cast
    ring
  have hne1 : (lg t : ℂ) ≠ 0 := by exact_mod_cast (lg_pos t).ne'
  have hne2 : (1 - (lg t : ℂ)) ≠ 0 := by
    rw [hcast]
    exact_mod_cast (sub_pos.2 (lg_lt_one t)).ne'
  have hexp : Complex.exp (Real.log (1 + E) : ℂ) = ((1 + E : ℝ) : ℂ) := by
    rw [← Complex.ofReal_exp, Real.exp_log h1E]
  have hp : 0 < Real.pi * (lg t * (1 - lg t)) :=
    mul_pos Real.pi_pos (mul_pos (lg_pos t) (sub_pos.2 (lg_lt_one t)))
  unfold betaInt
  rw [Complex.cpow_def_of_ne_zero hne1, Complex.cpow_def_of_ne_zero hne2, hlog1, hlog2,
    ← Complex.exp_add]
  have hsum : -(Real.log (1 + E) : ℂ) * (bu a - 1)
      + (-((Real.pi * t : ℝ) : ℂ) - (Real.log (1 + E) : ℂ)) * (bv a - 1)
      = (Real.log (1 + E) : ℂ) + ((Real.pi * t / 2 : ℝ) : ℂ) + a * t := by
    simp only [bu, bv]
    push_cast
    field_simp
    ring
  rw [hsum, Complex.exp_add, Complex.exp_add, hexp, abs_of_pos hp, Complex.real_smul]
  set q : ℂ := Complex.exp ((Real.pi : ℂ) * t / 2) with hq
  have hqne : q ≠ 0 := Complex.exp_ne_zero _
  have hEq : ((E : ℝ) : ℂ) = q⁻¹ * q⁻¹ := by
    rw [hE, Complex.ofReal_exp, hq, ← Complex.exp_neg, ← Complex.exp_add]
    congr 1
    push_cast
    ring
  have h1 : 1 + q⁻¹ * q⁻¹ ≠ 0 := by
    rw [← hEq]
    exact_mod_cast h1E.ne'
  have hlc : (lg t : ℂ) = (1 + q⁻¹ * q⁻¹)⁻¹ := by
    rw [hl, ← hEq]
    push_cast
    rfl
  have hcosh : Complex.cosh ((Real.pi : ℂ) * t / 2) = (q + q⁻¹) / 2 := by
    simp only [Complex.cosh, Complex.exp_neg, hq]
  unfold lemmaAIntegrand
  rw [hcosh]
  have hE1 : (((1 + E : ℝ)) : ℂ) = 1 + q⁻¹ * q⁻¹ := by
    push_cast
    rw [hEq]
  have hpq : (((Real.pi * t / 2 : ℝ)) : ℂ) = (Real.pi : ℂ) * t / 2 := by push_cast; ring
  rw [hE1, hpq, ← hq]
  push_cast
  rw [hlc]
  have := alg (Real.pi : ℂ) q (Complex.exp (a * t)) hqne h1
  rw [this]

lemma cos_ne_zero_of_strip (a : ℂ) (ha : |a.re| < Real.pi / 2) : Complex.cos a ≠ 0 := by
  intro h
  obtain ⟨k, hk⟩ := Complex.cos_eq_zero_iff.1 h
  have hre : a.re = (2 * (k : ℝ) + 1) * Real.pi / 2 := by
    have := congrArg Complex.re hk
    simpa using this
  have h1 : (1 : ℤ) ≤ |2 * k + 1| := Int.one_le_abs (by omega)
  have h2 : (1 : ℝ) ≤ |2 * (k : ℝ) + 1| := by exact_mod_cast h1
  have h3 : |a.re| = |2 * (k : ℝ) + 1| * Real.pi / 2 := by
    rw [hre, abs_div, abs_mul, abs_of_pos Real.pi_pos, abs_two]
  nlinarith [Real.pi_pos]

theorem lemmaA_proved : LemmaAStatement := by
  intro a ha
  have hpi := Real.pi_pos
  have hbd := abs_lt.1 ha
  have hr1 : -(1 / 2) < a.re / Real.pi := by
    rw [lt_div_iff₀ hpi]
    linarith [hbd.1]
  have hr2 : a.re / Real.pi < 1 / 2 := by
    rw [div_lt_iff₀ hpi]
    linarith [hbd.2]
  have hu : 0 < (bu a).re := by
    simp only [bu, Complex.add_re, Complex.div_ofReal_re]
    norm_num
    linarith
  have hv : 0 < (bv a).re := by
    simp only [bv, Complex.sub_re, Complex.div_ofReal_re]
    norm_num
    linarith
  have hconv := Complex.betaIntegral_convergent hu hv
  have hI : IntegrableOn (betaInt a) (Ioo 0 1) :=
    (intervalIntegrable_iff_integrableOn_Ioo_of_le zero_le_one).1 hconv
  have hder : ∀ t ∈ (univ : Set ℝ),
      HasDerivWithinAt lg (Real.pi * (lg t * (1 - lg t))) univ t :=
    fun t _ => (hasDerivAt_lg t).hasDerivWithinAt
  have hmap := integrableOn_image_iff_integrableOn_abs_deriv_smul MeasurableSet.univ hder
    lg_strictMono.injective.injOn (betaInt a)
  rw [image_lg] at hmap
  have heq : (fun t => |Real.pi * (lg t * (1 - lg t))| • betaInt a (lg t))
      = fun t => ((Real.pi / 2 : ℝ) : ℂ) * lemmaAIntegrand a t := funext (key a)
  have hint := hmap.1 hI
  rw [heq, integrableOn_univ] at hint
  have hk : ((Real.pi / 2 : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (half_pos hpi).ne'
  have hint2 : Integrable (fun t : ℝ => lemmaAIntegrand a t) := by
    refine (hint.const_mul (((Real.pi / 2 : ℝ) : ℂ)⁻¹)).congr
      (Filter.Eventually.of_forall fun t => ?_)
    simp only
    rw [← mul_assoc, inv_mul_cancel₀ hk, one_mul]
  have hval := integral_image_eq_integral_abs_deriv_smul MeasurableSet.univ hder
    lg_strictMono.injective.injOn (betaInt a)
  rw [image_lg, heq, setIntegral_univ, integral_const_mul] at hval
  have hbeta : Complex.betaIntegral (bu a) (bv a) = ∫ x in Ioo (0 : ℝ) 1, betaInt a x := by
    rw [Complex.betaIntegral, intervalIntegral.integral_of_le zero_le_one,
      integral_Ioc_eq_integral_Ioo]
    rfl
  have hcos := cos_ne_zero_of_strip a ha
  have hpiC : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast hpi.ne'
  have hsum : bu a + bv a = 1 := by
    simp only [bu, bv]
    ring
  have hbv : bv a = 1 - bu a := by
    rw [← hsum]
    ring
  have hsin : Complex.sin ((Real.pi : ℂ) * bu a) = Complex.cos a := by
    have : (Real.pi : ℂ) * bu a = a + (Real.pi : ℂ) / 2 := by
      simp only [bu]
      field_simp
      ring
    rw [this, Complex.sin_add_pi_div_two]
  have hgamma : Complex.betaIntegral (bu a) (bv a) = (Real.pi : ℂ) / Complex.cos a := by
    rw [Complex.betaIntegral_eq_Gamma_mul_div _ _ hu hv, hsum, Complex.Gamma_one, div_one, hbv,
      Complex.Gamma_mul_Gamma_one_sub, hsin]
  refine ⟨hint2, hcos, ?_⟩
  rw [← hbeta, hgamma] at hval
  have hk2 : ((Real.pi / 2 : ℝ) : ℂ) = (Real.pi : ℂ) / 2 := by push_cast; ring
  rw [hk2] at hval
  field_simp at hval ⊢
  linear_combination -hval

end PcfC9
