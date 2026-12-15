import PcfC9.Defs
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Analysis.Calculus.IteratedDeriv.Defs

/-!
# Main statements for Lemma A and the weight, Track C9

Each statement is a `Prop` (a `def`), so that a later proof `theorem X : XStatement := ...` cannot change what is
stated. Paraphrases and the clauses of `drafts/C5/pi_class.md` each one formalizes: `drafts/C9/paraphrase_table.md`.
Every integral statement carries its integrability as a conjunct: the Bochner integral of a non-integrable function
is `0`, so an equation without integrability would not say that the integral exists.
-/

namespace PcfC9

open MeasureTheory

/-- Lemma A over `ℂ`: for `|Re a| < π/2`, `∫_ℝ e^{a t} / cosh(π t / 2) dt = 2 / cos a`, integrable, and `cos a ≠ 0` -/
def LemmaAStatement : Prop :=
  ∀ a : ℂ, |a.re| < Real.pi / 2 →
    Integrable (fun t : ℝ => lemmaAIntegrand a t) ∧
    Complex.cos a ≠ 0 ∧
    ∫ t : ℝ, lemmaAIntegrand a t = 2 / Complex.cos a

/-- Lemma A for real `a`, written with real functions only: `|a| < π/2` -/
def LemmaARealStatement : Prop :=
  ∀ a : ℝ, |a| < Real.pi / 2 →
    Integrable (fun t : ℝ => Real.exp (a * t) / Real.cosh (Real.pi * t / 2)) ∧
    0 < Real.cos a ∧
    ∫ t : ℝ, Real.exp (a * t) / Real.cosh (Real.pi * t / 2) = 2 / Real.cos a

/-- the weight is positive -/
def WeightPosStatement : Prop := ∀ t : ℝ, 0 < weight t

/-- the weight has total mass `1` -/
def WeightIntegralStatement : Prop := Integrable weight ∧ ∫ t : ℝ, weight t = 1

/-- the moment generating function of the weight: `∫ e^{a t} w(t) dt = 1 / cos a` for `|Re a| < π/2` -/
def WeightMgfStatement : Prop :=
  ∀ a : ℂ, |a.re| < Real.pi / 2 →
    Integrable (fun t : ℝ => Complex.exp (a * (t : ℂ)) * (weight t : ℂ)) ∧
    Complex.cos a ≠ 0 ∧
    ∫ t : ℝ, Complex.exp (a * (t : ℂ)) * (weight t : ℂ) = 1 / Complex.cos a

/-- every moment of the weight exists -/
def WeightMomentIntegrableStatement : Prop := ∀ k : ℕ, Integrable (fun t : ℝ => t ^ k * weight t)

/-- the moments of the weight are the derivatives of `1 / cos` at `0`:
`∫ t^k w(t) dt = (d/da)^k (1 / cos a) |_{a = 0}` -/
def WeightMomentStatement : Prop :=
  ∀ k : ℕ, ∫ t : ℝ, t ^ k * weight t = iteratedDeriv k (fun a : ℝ => 1 / Real.cos a) 0

/-- the odd moments of the weight vanish -/
def WeightOddMomentStatement : Prop := ∀ k : ℕ, Odd k → ∫ t : ℝ, t ^ k * weight t = 0

end PcfC9
