import PcfC14.Statements
import PcfC10.Step11
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# `J(b)` and the series form, Track C14.2

`b J(b) = ∫_0^∞ e^{-bu} / cosh u du` (Fubini on `w(t) e^{-bu} cos(tu)`, as in C10 Step 11 with `4` replaced by `b`), and
the partial sums of `2 Σ (-1)^k / (b + 2k + 1)` are the integrals of the partial sums of `2 e^{-(b+1)u} / (1 + e^{-2u})`.
-/

namespace PcfC14

open MeasureTheory Filter Topology PcfC9 PcfC10

lemma laplace_b {b : ℝ} (hb : 0 < b) (t : ℝ) :
    IntegrableOn (fun u : ℝ => Real.exp (-b * u) * Real.cos (t * u)) (Set.Ioi 0) ∧
      ∫ u in Set.Ioi (0 : ℝ), Real.exp (-b * u) * Real.cos (t * u) = b / (b ^ 2 + t ^ 2) := by
  have hc : (-(b : ℂ) + (t : ℂ) * Complex.I).re < 0 := by simp [hb]
  have hint := integrableOn_exp_mul_complex_Ioi hc 0
  have hval := integral_exp_mul_complex_Ioi hc 0
  have hfun : (fun u : ℝ => Real.exp (-b * u) * Real.cos (t * u))
      = fun u : ℝ => (Complex.exp ((-(b : ℂ) + (t : ℂ) * Complex.I) * (u : ℂ))).re := by
    funext u
    rw [Complex.exp_re]
    congr 2 <;> simp
  rw [hfun]
  refine ⟨hint.re, ?_⟩
  have h2 := integral_re hint
  simp only [RCLike.re_to_complex] at h2
  rw [h2, hval]
  simp only [Complex.ofReal_zero, mul_zero, Complex.exp_zero]
  rw [Complex.div_re]
  simp [Complex.normSq_apply]
  have hb2 : (b ^ 2 + t ^ 2 : ℝ) ≠ 0 := by positivity
  field_simp

noncomputable def kernelb (b : ℝ) (z : ℝ × ℝ) : ℝ := weight z.1 * (Real.exp (-b * z.2) * Real.cos (z.1 * z.2))

lemma weight_div_integrable_b {b : ℝ} (hb : 0 < b) : Integrable (fun t : ℝ => weight t / (b ^ 2 + t ^ 2)) := by
  refine ((weight_integral_proved.1).div_const (b ^ 2)).mono' ?_ (Filter.Eventually.of_forall fun t => ?_)
  · exact (weight_continuous.div (by fun_prop) (fun t => by positivity)).aestronglyMeasurable
  · have hw := weight_pos_proved t
    rw [Real.norm_eq_abs, abs_of_pos (by positivity)]
    exact div_le_div_of_nonneg_left hw.le (by positivity) (by nlinarith [sq_nonneg t])

lemma kernelb_integrable {b : ℝ} (hb : 0 < b) :
    Integrable (kernelb b) ((volume : Measure ℝ).prod ((volume : Measure ℝ).restrict (Set.Ioi 0))) := by
  have hg : Integrable (fun u : ℝ => Real.exp (-b * u)) ((volume : Measure ℝ).restrict (Set.Ioi 0)) :=
    exp_neg_integrableOn_Ioi 0 hb
  have hprod := Integrable.mul_prod weight_integral_proved.1 hg
  refine hprod.mono' ?_ (Filter.Eventually.of_forall fun z => ?_)
  · have : Continuous (kernelb b) := by
      unfold kernelb
      have := weight_continuous
      fun_prop
    exact this.aestronglyMeasurable
  · have hw := weight_pos_proved z.1
    have hcos := Real.abs_cos_le_one (z.1 * z.2)
    unfold kernelb
    rw [Real.norm_eq_abs, abs_mul, abs_mul, abs_of_pos hw, abs_of_pos (Real.exp_pos _)]
    have := mul_le_mul_of_nonneg_left hcos (Real.exp_pos (-b * z.2)).le
    nlinarith [this, hw]

lemma ib_int {b : ℝ} (hb : 0 < b) :
    IntegrableOn (fun u : ℝ => Real.exp (-b * u) / Real.cosh u) (Set.Ioi 0) := by
  refine (exp_neg_integrableOn_Ioi 0 hb).mono' ?_ (Filter.Eventually.of_forall fun u => ?_)
  · exact ((Real.continuous_exp.comp (continuous_const.mul continuous_id)).div Real.continuous_cosh
      (fun u => (Real.cosh_pos u).ne')).aestronglyMeasurable
  · rw [Real.norm_eq_abs, abs_of_pos (div_pos (Real.exp_pos _) (Real.cosh_pos u))]
    exact div_le_self (Real.exp_pos _).le (Real.one_le_cosh u)

lemma bj_eq {b : ℝ} (hb : 0 < b) :
    b * Jb b = ∫ u in Set.Ioi (0 : ℝ), Real.exp (-b * u) / Real.cosh u := by
  have hswap := integral_integral_swap (f := fun t u => kernelb b (t, u)) (kernelb_integrable hb)
  have hL : ∀ t : ℝ, ∫ u in Set.Ioi (0 : ℝ), kernelb b (t, u) = b * (weight t / (b ^ 2 + t ^ 2)) := by
    intro t
    have h := (laplace_b hb t).2
    have : (fun u : ℝ => kernelb b (t, u)) = fun u => weight t * (Real.exp (-b * u) * Real.cos (t * u)) := by
      funext u; rfl
    rw [this, integral_const_mul, h]
    ring
  have hR : ∀ u : ℝ, ∫ t : ℝ, kernelb b (t, u) = Real.exp (-b * u) / Real.cosh u := by
    intro u
    have h := (cos_average_proved u).2
    have : (fun t : ℝ => kernelb b (t, u)) = fun t => Real.exp (-b * u) * (Real.cos (t * u) * weight t) := by
      funext t; unfold kernelb; ring
    rw [this, integral_const_mul, h]
    ring
  simp only [hL, hR] at hswap
  rw [integral_const_mul] at hswap
  exact hswap

theorem jb_proved : JbStatement := by
  intro b hb
  refine ⟨weight_div_integrable_b hb, ?_⟩
  have hpos : ∀ t : ℝ, 0 < weight t / (b ^ 2 + t ^ 2) := fun t => div_pos (weight_pos_proved t) (by positivity)
  exact integral_pos_iff_support_of_nonneg (fun t => (hpos t).le) (weight_div_integrable_b hb) |>.2
    (by
      have : Function.support (fun t : ℝ => weight t / (b ^ 2 + t ^ 2)) = Set.univ :=
        Set.eq_univ_of_forall fun t => (hpos t).ne'
      rw [this]
      simp)

end PcfC14
