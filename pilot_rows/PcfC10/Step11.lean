import PcfC10.Statements
import PcfC9.Weights
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Analysis.Real.Pi.Leibniz
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Integral.Prod

/-!
# Step 11 of `drafts/C5/pi_class.md` (§7): `I = ∫ w(t)/(16 + t²) dt = (3π - 8)/24`, Track C10 (C10.2)

Route: Fubini on `w(t) e^{-4u} cos(tu)` over `ℝ × (0, ∞)`, the cos average from the moment generating function of the
weight (C9), and an antiderivative with `x = e^{-u}` for `∫_0^∞ e^{-4u}/cosh u du`. The Leibniz series of the clause is
proved separately (`alt_series_proved`); the main value does not use it.
-/

namespace PcfC10

open MeasureTheory Filter Topology PcfC9

theorem cos_average_proved : CosAverageStatement := by
  intro u
  have ha : |((u : ℂ) * Complex.I).re| < Real.pi / 2 := by simp; positivity
  obtain ⟨hint, _, hval⟩ := weight_mgf_proved ((u : ℂ) * Complex.I) ha
  have hre : ∀ t : ℝ, (Complex.exp (((u : ℂ) * Complex.I) * (t : ℂ)) * (weight t : ℂ)).re
      = Real.cos (t * u) * weight t := by
    intro t
    have h1 : ((u : ℂ) * Complex.I) * (t : ℂ) = ((t * u : ℝ) : ℂ) * Complex.I := by push_cast; ring
    rw [h1, Complex.re_mul_ofReal, Complex.exp_ofReal_mul_I_re]
  have hfun : (fun t : ℝ => Real.cos (t * u) * weight t)
      = fun t : ℝ => (Complex.exp (((u : ℂ) * Complex.I) * (t : ℂ)) * (weight t : ℂ)).re := by
    funext t
    rw [hre]
  refine ⟨?_, ?_⟩
  · rw [hfun]
    exact hint.re
  · rw [hfun]
    have h2 := integral_re hint
    simp only [RCLike.re_to_complex] at h2
    rw [h2, hval, Complex.cos_mul_I]
    have h3 : (1 : ℂ) / Complex.cosh (u : ℂ) = ((1 / Real.cosh u : ℝ) : ℂ) := by
      push_cast
      rfl
    rw [h3, Complex.ofReal_re]

theorem laplace_proved : LaplaceStatement := by
  intro t
  have hc : (-4 + (t : ℂ) * Complex.I).re < 0 := by simp
  have hint := integrableOn_exp_mul_complex_Ioi hc 0
  have hval := integral_exp_mul_complex_Ioi hc 0
  have hre : ∀ u : ℝ, (Complex.exp ((-4 + (t : ℂ) * Complex.I) * (u : ℂ))).re
      = Real.exp (-4 * u) * Real.cos (t * u) := by
    intro u
    rw [Complex.exp_re]
    congr 2 <;> simp
  have hfun : (fun u : ℝ => Real.exp (-4 * u) * Real.cos (t * u))
      = fun u : ℝ => (Complex.exp ((-4 + (t : ℂ) * Complex.I) * (u : ℂ))).re := by
    funext u
    rw [hre]
  refine ⟨?_, ?_⟩
  · rw [hfun]
    exact hint.re
  · rw [hfun]
    have h2 := integral_re hint
    simp only [RCLike.re_to_complex] at h2
    rw [h2, hval]
    have hne : (-4 + (t : ℂ) * Complex.I) ≠ 0 := by
      intro h
      have := congrArg Complex.re h
      simp at this
    simp only [Complex.ofReal_zero, mul_zero, Complex.exp_zero]
    rw [Complex.div_re]
    simp [Complex.normSq_apply]
    have h16 : (16 + t ^ 2 : ℝ) ≠ 0 := by positivity
    field_simp
    ring

theorem alt_series_proved : AltSeriesStatement := by
  have h := Real.tendsto_sum_pi_div_four
  have h2 := (tendsto_add_atTop_iff_nat 2).2 h
  have h3 := h2.sub_const (2 / 3 : ℝ)
  refine h3.congr (fun N => ?_)
  rw [Finset.sum_range_succ', Finset.sum_range_succ']
  have hs : ∀ i ∈ Finset.range N,
      (-1 : ℝ) ^ (i + 1 + 1) / (2 * ((i + 1 + 1 : ℕ) : ℝ) + 1) = (-1 : ℝ) ^ i / (2 * (i : ℝ) + 5) := by
    intro i _
    have hp : (-1 : ℝ) ^ (i + 1 + 1) = (-1 : ℝ) ^ i := by rw [pow_succ, pow_succ]; ring
    rw [hp]
    congr 1
    push_cast
    ring
  rw [Finset.sum_congr rfl hs]
  norm_num
  ring

/-- the antiderivative of `2 e^{-5u}/(1 + e^{-2u})`, through `x = e^{-u}` -/
noncomputable def Fant (u : ℝ) : ℝ :=
  -2 * (Real.exp (-u) ^ 3 / 3 - Real.exp (-u) + Real.arctan (Real.exp (-u)))

lemma integrand_eq (u : ℝ) :
    Real.exp (-4 * u) / Real.cosh u = 2 * Real.exp (-u) ^ 5 / (1 + Real.exp (-u) ^ 2) := by
  have hx : Real.exp (-u) ≠ 0 := (Real.exp_pos _).ne'
  have h4 : Real.exp (-4 * u) = Real.exp (-u) ^ 4 := by
    rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
  have hc : Real.cosh u = (1 + Real.exp (-u) ^ 2) / (2 * Real.exp (-u)) := by
    rw [Real.cosh_eq]
    have : Real.exp u = (Real.exp (-u))⁻¹ := by rw [Real.exp_neg, inv_inv]
    rw [this]
    field_simp
  have h1 : (1 + Real.exp (-u) ^ 2) ≠ 0 := by positivity
  rw [h4, hc]
  field_simp

lemma Fant_deriv (u : ℝ) :
    HasDerivAt Fant (2 * Real.exp (-u) ^ 5 / (1 + Real.exp (-u) ^ 2)) u := by
  have he : HasDerivAt (fun v : ℝ => Real.exp (-v)) (-Real.exp (-u)) u := by
    simpa using (Real.hasDerivAt_exp (-u)).comp u (hasDerivAt_neg u)
  have h3 : HasDerivAt (fun v : ℝ => Real.exp (-v) ^ 3 / 3) (3 * Real.exp (-u) ^ 2 * (-Real.exp (-u)) / 3) u := by
    simpa using (he.pow 3).div_const 3
  have ha : HasDerivAt (fun v : ℝ => Real.arctan (Real.exp (-v)))
      (1 / (1 + Real.exp (-u) ^ 2) * (-Real.exp (-u))) u := he.arctan
  have hall := ((h3.sub he).add ha).const_mul (-2 : ℝ)
  have hx : (1 + Real.exp (-u) ^ 2) ≠ 0 := by positivity
  convert hall using 1
  field_simp
  ring

lemma Fant_tendsto : Tendsto Fant atTop (𝓝 0) := by
  have hc : Continuous (fun x : ℝ => -2 * (x ^ 3 / 3 - x + Real.arctan x)) := by fun_prop
  have h0 := (hc.tendsto 0).comp Real.tendsto_exp_neg_atTop_nhds_zero
  have hF : Fant = (fun x : ℝ => -2 * (x ^ 3 / 3 - x + Real.arctan x)) ∘ (fun u : ℝ => Real.exp (-u)) := rfl
  have h00 : (-2 : ℝ) * ((0 : ℝ) ^ 3 / 3 - 0 + Real.arctan 0) = 0 := by simp
  rw [hF]
  rw [h00] at h0
  exact h0

lemma Fant_zero : Fant 0 = -(Real.pi / 2 - 4 / 3) := by
  simp only [Fant, neg_zero, Real.exp_zero, Real.arctan_one]
  ring

lemma J_integrable : IntegrableOn (fun u : ℝ => Real.exp (-4 * u) / Real.cosh u) (Set.Ioi 0) := by
  have hcont : ContinuousWithinAt Fant (Set.Ici 0) 0 := by
    have : Continuous Fant := by unfold Fant; fun_prop
    exact this.continuousWithinAt
  have := integrableOn_Ioi_deriv_of_nonneg hcont (fun u _ => Fant_deriv u)
    (fun u _ => by positivity) Fant_tendsto
  refine this.congr_fun (fun u _ => ?_) measurableSet_Ioi
  exact (integrand_eq u).symm

lemma J_value : ∫ u in Set.Ioi (0 : ℝ), Real.exp (-4 * u) / Real.cosh u = Real.pi / 2 - 4 / 3 := by
  have hcont : ContinuousWithinAt Fant (Set.Ici 0) 0 := by
    have : Continuous Fant := by unfold Fant; fun_prop
    exact this.continuousWithinAt
  have h := integral_Ioi_of_hasDerivAt_of_nonneg hcont (fun u _ => Fant_deriv u)
    (fun u _ => by positivity) Fant_tendsto
  rw [Fant_zero] at h
  have : (fun u : ℝ => Real.exp (-4 * u) / Real.cosh u)
      = fun u : ℝ => 2 * Real.exp (-u) ^ 5 / (1 + Real.exp (-u) ^ 2) := by
    funext u
    exact integrand_eq u
  rw [this, h]
  ring

/-- the integrand of the Fubini step -/
noncomputable def kernel (z : ℝ × ℝ) : ℝ := weight z.1 * (Real.exp (-4 * z.2) * Real.cos (z.1 * z.2))

lemma weight_div_integrable : Integrable (fun t : ℝ => weight t / (16 + t ^ 2)) := by
  refine (weight_integral_proved.1).mono' ?_ (Filter.Eventually.of_forall fun t => ?_)
  · exact (weight_continuous.div (by fun_prop) (fun t => by positivity)).aestronglyMeasurable
  · have hw := weight_pos_proved t
    have h16 : (1 : ℝ) ≤ 16 + t ^ 2 := by nlinarith [sq_nonneg t]
    rw [Real.norm_eq_abs, abs_of_pos (by positivity)]
    exact div_le_self hw.le h16

lemma kernel_integrable :
    Integrable kernel ((volume : Measure ℝ).prod ((volume : Measure ℝ).restrict (Set.Ioi 0))) := by
  have hg : Integrable (fun u : ℝ => Real.exp (-4 * u)) ((volume : Measure ℝ).restrict (Set.Ioi 0)) :=
    exp_neg_integrableOn_Ioi 0 (by norm_num : (0 : ℝ) < 4)
  have hprod := Integrable.mul_prod weight_integral_proved.1 hg
  refine hprod.mono' ?_ (Filter.Eventually.of_forall fun z => ?_)
  · have : Continuous kernel := by
      unfold kernel
      have := weight_continuous
      fun_prop
    exact this.aestronglyMeasurable
  · have hw := weight_pos_proved z.1
    have hcos := Real.abs_cos_le_one (z.1 * z.2)
    unfold kernel
    rw [Real.norm_eq_abs, abs_mul, abs_mul, abs_of_pos hw, abs_of_pos (Real.exp_pos _)]
    have := mul_le_mul_of_nonneg_left hcos (Real.exp_pos (-4 * z.2)).le
    nlinarith [this, hw]

theorem step11_proved : Step11Statement := by
  have hI := weight_div_integrable
  refine ⟨hI, ?_⟩
  have hswap := integral_integral_swap (f := fun t u => kernel (t, u)) kernel_integrable
  -- left side: integrate over u first
  have hL : ∀ t : ℝ, ∫ u in Set.Ioi (0 : ℝ), kernel (t, u) = 4 * (weight t / (16 + t ^ 2)) := by
    intro t
    have h := (laplace_proved t).2
    have : (fun u : ℝ => kernel (t, u)) = fun u => weight t * (Real.exp (-4 * u) * Real.cos (t * u)) := by
      funext u; rfl
    rw [this, integral_const_mul, h]
    ring
  -- right side: integrate over t first
  have hR : ∀ u : ℝ, ∫ t : ℝ, kernel (t, u) = Real.exp (-4 * u) / Real.cosh u := by
    intro u
    have h := (cos_average_proved u).2
    have : (fun t : ℝ => kernel (t, u)) = fun t => Real.exp (-4 * u) * (Real.cos (t * u) * weight t) := by
      funext t; unfold kernel; ring
    rw [this, integral_const_mul, h]
    ring
  simp only [hL, hR] at hswap
  rw [integral_const_mul, J_value] at hswap
  linarith

theorem step11_corollary_proved : Step11CorollaryStatement := by
  obtain ⟨hI, hval⟩ := step11_proved
  have hpi := Real.pi_gt_three
  have hne : 3 * Real.pi - 8 ≠ 0 := by linarith
  refine ⟨hI, hne, ?_⟩
  rw [hval]
  field_simp
  norm_num

end PcfC10
