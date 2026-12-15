import PcfC9.Statements
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Data test (C9.1, D18.1(1)): proved evaluation points of the definitions

`ℝ` and `ℂ` are noncomputable, so Lean cannot print `weight t` or the integrand. The numerical comparison of the
quadrature values with `2 / cos a`, `1 / cos a` and the secant numbers is done by `scripts/c9_1_datatest.py`, which
also reads `Defs.lean` and `Statements.lean` back against fragments typed independently. What this file adds is
`example`/`theorem` proofs of exact values and symmetries of the definitions, and that the hypotheses of the
statements are satisfiable (no vacuous `∀`). Every `theorem` is followed by `#print axioms`.
-/

namespace PcfC9

theorem weight_zero : weight 0 = 1 / 2 := by
  simp [weight]

theorem weight_even (t : ℝ) : weight (-t) = weight t := by
  unfold weight
  rw [show Real.pi * -t / 2 = -(Real.pi * t / 2) by ring, Real.cosh_neg]

theorem integrand_zero (a : ℂ) : lemmaAIntegrand a 0 = 1 := by
  simp [lemmaAIntegrand]

theorem integrand_neg (a : ℂ) (t : ℝ) : lemmaAIntegrand a (-t) = lemmaAIntegrand (-a) t := by
  unfold lemmaAIntegrand
  have h1 : a * ((-t : ℝ) : ℂ) = -a * (t : ℂ) := by push_cast; ring
  have h2 : (Real.pi : ℂ) * ((-t : ℝ) : ℂ) / 2 = -((Real.pi : ℂ) * (t : ℂ) / 2) := by push_cast; ring
  rw [h1, h2, Complex.cosh_neg]

theorem cosh_arg_ne_zero (t : ℝ) : Complex.cosh ((Real.pi : ℂ) * (t : ℂ) / 2) ≠ 0 := by
  have h : Complex.cosh ((Real.pi : ℂ) * (t : ℂ) / 2) = ((Real.cosh (Real.pi * t / 2) : ℝ) : ℂ) := by
    push_cast
    rfl
  rw [h]
  exact_mod_cast (Real.cosh_pos _).ne'

theorem weight_cast (t : ℝ) :
    (weight t : ℂ) = (1 / 2) / Complex.cosh ((Real.pi : ℂ) * (t : ℂ) / 2) := by
  unfold weight
  push_cast
  rfl

theorem integrand_eq_two_mul_weight (a : ℂ) (t : ℝ) :
    lemmaAIntegrand a t = 2 * (Complex.exp (a * (t : ℂ)) * (weight t : ℂ)) := by
  rw [weight_cast]
  unfold lemmaAIntegrand
  have := cosh_arg_ne_zero t
  field_simp

/-- the strip hypothesis is satisfiable: `a = 1` (`π > 3`) -/
theorem strip_nonempty : |(1 : ℂ).re| < Real.pi / 2 := by
  simp
  linarith [Real.pi_gt_three]

/-- and not trivial: `a = 2` is outside the strip -/
theorem strip_not_everything : ¬ (|(2 : ℂ).re| < Real.pi / 2) := by
  simp
  linarith [Real.pi_lt_four]

/-- the cosine in the conclusion is nonzero at a point of the strip (`cos 0 = 1`) -/
theorem cos_zero_ne : Complex.cos 0 ≠ 0 := by
  simp

end PcfC9

#print axioms PcfC9.weight_zero
#print axioms PcfC9.weight_even
#print axioms PcfC9.integrand_zero
#print axioms PcfC9.integrand_neg
#print axioms PcfC9.cosh_arg_ne_zero
#print axioms PcfC9.weight_cast
#print axioms PcfC9.integrand_eq_two_mul_weight
#print axioms PcfC9.strip_nonempty
#print axioms PcfC9.strip_not_everything
#print axioms PcfC9.cos_zero_ne
