import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# Definitions for Lemma A and the weight of `drafts/C5/pi_class.md`, Track C9

* `lemmaAIntegrand a t = e^{a t} / cosh(π t / 2)` over `ℂ`, for real `t` and complex `a` (§2, Lemma A).
* `weight t = (1/2) / cosh(π t / 2)` (§0 notation, the weight `w`), a real function of the real variable `t`.
The hyperbolic cosine of a real argument is at least `1`, so neither definition divides by zero: no junk value of
`x / 0 = 0` is ever used.
-/

namespace PcfC9

/-- the Lemma A integrand `e^{a t} / cosh(π t / 2)` -/
noncomputable def lemmaAIntegrand (a : ℂ) (t : ℝ) : ℂ :=
  Complex.exp (a * (t : ℂ)) / Complex.cosh ((Real.pi : ℂ) * (t : ℂ) / 2)

/-- the weight `w(t) = 1 / (2 cosh(π t / 2))` -/
noncomputable def weight (t : ℝ) : ℝ := (1 / 2) / Real.cosh (Real.pi * t / 2)

end PcfC9
