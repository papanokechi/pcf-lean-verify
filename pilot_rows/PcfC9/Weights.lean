import PcfC9.LemmaA
import PcfC9.DataTest
import Mathlib.Probability.Moments.MGFAnalytic

/-!
# The weight and its moments from Lemma A, Track C9 (C9.3)

`e^{a t} w(t) = (1/2) · lemmaAIntegrand a t` gives the moment generating function `1 / cos a` of the weight. The moments
are the derivatives of that function at `0`: the weight is turned into a measure `wmeas` and the Mathlib theory of the
moment generating function (`ProbabilityTheory.iteratedDeriv_mgf_zero`) is used.
-/

namespace PcfC9

open MeasureTheory ProbabilityTheory Filter Topology

theorem weight_pos_proved : WeightPosStatement := by
  intro t
  unfold weight
  have := Real.cosh_pos (Real.pi * t / 2)
  positivity

theorem weight_mgf_proved : WeightMgfStatement := by
  intro a ha
  obtain ⟨hint, hcos, hval⟩ := lemmaA_proved a ha
  have heq : (fun t : ℝ => Complex.exp (a * (t : ℂ)) * (weight t : ℂ))
      = fun t => (1 / 2 : ℂ) * lemmaAIntegrand a t := by
    funext t
    rw [integrand_eq_two_mul_weight]
    ring
  refine ⟨?_, hcos, ?_⟩
  · rw [heq]
    exact hint.const_mul _
  · rw [heq, integral_const_mul, hval]
    field_simp

lemma integrable_of_ofReal {f : ℝ → ℝ} (h : Integrable (fun t => (f t : ℂ))) : Integrable f := by
  simpa using h.re

/-- the real form of the moment generating function, for real `a` -/
lemma mgf_real (a : ℝ) (ha : |a| < Real.pi / 2) :
    Integrable (fun t : ℝ => Real.exp (a * t) * weight t) ∧
      ∫ t : ℝ, Real.exp (a * t) * weight t = 1 / Real.cos a := by
  have ha' : |((a : ℂ)).re| < Real.pi / 2 := by simpa using ha
  obtain ⟨hint, _, hval⟩ := weight_mgf_proved (a : ℂ) ha'
  have hf : (fun t : ℝ => Complex.exp ((a : ℂ) * (t : ℂ)) * (weight t : ℂ))
      = fun t => ((Real.exp (a * t) * weight t : ℝ) : ℂ) := by
    funext t
    push_cast
    rfl
  rw [hf] at hint hval
  refine ⟨integrable_of_ofReal hint, ?_⟩
  rw [integral_complex_ofReal] at hval
  have h2 : ((∫ t : ℝ, Real.exp (a * t) * weight t : ℝ) : ℂ) = ((1 / Real.cos a : ℝ) : ℂ) := by
    rw [hval]
    push_cast
    rfl
  exact_mod_cast h2

theorem weight_integral_proved : WeightIntegralStatement := by
  have h := mgf_real 0 (by simp; positivity)
  simp only [zero_mul, Real.exp_zero, one_mul, Real.cos_zero, div_one] at h
  exact h

theorem lemmaA_real_proved : LemmaARealStatement := by
  intro a ha
  obtain ⟨hint, hval⟩ := mgf_real a ha
  have hcos : 0 < Real.cos a := by
    have := abs_lt.1 ha
    exact Real.cos_pos_of_mem_Ioo ⟨this.1, this.2⟩
  have heq : (fun t : ℝ => Real.exp (a * t) / Real.cosh (Real.pi * t / 2))
      = fun t => 2 * (Real.exp (a * t) * weight t) := by
    funext t
    unfold weight
    have := (Real.cosh_pos (Real.pi * t / 2)).ne'
    field_simp
  refine ⟨?_, hcos, ?_⟩
  · rw [heq]
    exact hint.const_mul _
  · rw [heq, integral_const_mul, hval]
    field_simp

/-- the weight as a measure on `ℝ` -/
noncomputable def wmeas : Measure ℝ := volume.withDensity (fun t => ENNReal.ofReal (weight t))

lemma weight_continuous : Continuous weight := by
  unfold weight
  exact continuous_const.div (by fun_prop) (fun t => (Real.cosh_pos _).ne')

lemma weight_meas_ofReal : Measurable (fun t => ENNReal.ofReal (weight t)) :=
  ENNReal.measurable_ofReal.comp weight_continuous.measurable

lemma integral_wmeas (g : ℝ → ℝ) : ∫ x, g x ∂wmeas = ∫ x, weight x * g x := by
  unfold wmeas
  rw [integral_withDensity_eq_integral_toReal_smul weight_meas_ofReal
    (Filter.Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)]
  congr 1
  funext x
  rw [ENNReal.toReal_ofReal (weight_pos_proved x).le, smul_eq_mul]

lemma integrable_wmeas (g : ℝ → ℝ) : Integrable g wmeas ↔ Integrable (fun x => weight x * g x) := by
  unfold wmeas
  rw [integrable_withDensity_iff_integrable_smul' weight_meas_ofReal
    (Filter.Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)]
  have : (fun x => (ENNReal.ofReal (weight x)).toReal • g x) = fun x => weight x * g x := by
    funext x
    rw [ENNReal.toReal_ofReal (weight_pos_proved x).le, smul_eq_mul]
  rw [this]

lemma strip_subset : Set.Ioo (-(Real.pi / 2)) (Real.pi / 2) ⊆ integrableExpSet id wmeas := by
  intro a ha
  have ha' : |a| < Real.pi / 2 := abs_lt.2 ⟨ha.1, ha.2⟩
  show Integrable (fun x => Real.exp (a * id x)) wmeas
  rw [integrable_wmeas]
  have := (mgf_real a ha').1
  refine this.congr (Filter.Eventually.of_forall fun x => ?_)
  simp [mul_comm]

lemma zero_mem_interior : (0 : ℝ) ∈ interior (integrableExpSet id wmeas) := by
  have hpi := Real.pi_pos
  exact (isOpen_Ioo.subset_interior_iff.2 strip_subset) ⟨by linarith, by linarith⟩

theorem weight_moment_integrable_proved : WeightMomentIntegrableStatement := by
  intro k
  have h := integrable_pow_of_mem_interior_integrableExpSet zero_mem_interior k
  have h2 := (integrable_wmeas (fun x => (id x) ^ k)).1 h
  refine h2.congr (Filter.Eventually.of_forall fun x => ?_)
  simp [mul_comm]

lemma mgf_eventually : mgf id wmeas =ᶠ[𝓝 0] fun a : ℝ => 1 / Real.cos a := by
  have hpi := Real.pi_pos
  have hmem : Set.Ioo (-(Real.pi / 2)) (Real.pi / 2) ∈ 𝓝 (0 : ℝ) :=
    Ioo_mem_nhds (by linarith) (by linarith)
  filter_upwards [hmem] with a ha
  have ha' : |a| < Real.pi / 2 := abs_lt.2 ⟨ha.1, ha.2⟩
  unfold mgf
  rw [integral_wmeas]
  rw [← (mgf_real a ha').2]
  congr 1
  funext x
  simp [mul_comm]

theorem weight_moment_proved : WeightMomentStatement := by
  intro k
  have h1 := iteratedDeriv_mgf_zero (X := id) (μ := wmeas) zero_mem_interior k
  rw [mgf_eventually.iteratedDeriv_eq k] at h1
  rw [h1, integral_wmeas]
  congr 1
  funext x
  simp [mul_comm]

theorem weight_odd_moment_proved : WeightOddMomentStatement := by
  intro k hk
  have h : ∫ t : ℝ, (-t) ^ k * weight (-t) = ∫ t : ℝ, t ^ k * weight t :=
    integral_neg_eq_self (fun t : ℝ => t ^ k * weight t) volume
  have h2 : (fun t : ℝ => (-t) ^ k * weight (-t)) = fun t => -(t ^ k * weight t) := by
    funext t
    rw [hk.neg_pow, weight_even]
    ring
  rw [h2, integral_neg] at h
  linarith

end PcfC9
