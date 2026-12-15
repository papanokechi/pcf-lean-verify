import PcfC10.Defs
import PcfC9.Defs
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# Main statements for steps 10 and 11, Track C10

Each statement is a `Prop` (a `def`), so that a later proof `theorem X : XStatement := ...` cannot change what is
stated. Paraphrases and the clauses of `drafts/C5/pi_class.md` each one formalizes: `drafts/C10/paraphrase_table.md`.
Every integral statement carries its integrability as a conjunct (the Bochner integral of a non-integrable function is
`0`). The series statement is a statement about partial sums: the series is conditionally convergent, so `HasSum`
(unconditional convergence) would be false for it; the paraphrase table says so.
-/

namespace PcfC10

open MeasureTheory Filter PcfC9

/-- step 10, intermediate: `R_n(4i) = i^n n! ρ_n` with `ρ_n` real, and `ρ_n > 0` -/
def RhoRealPosStatement : Prop :=
  ∀ n : ℕ, R n (4 * Complex.I) = Complex.I ^ n * (n.factorial : ℂ) * (rho n : ℂ) ∧ 0 < rho n

/-- step 10, intermediate (scoping §3, observation 3): `(n+2) ρ_{n+2} = 4 ρ_{n+1} + (n+1) ρ_n` -/
def RhoRecurrenceStatement : Prop :=
  ∀ n : ℕ, ((n : ℝ) + 2) * rho (n + 2) = 4 * rho (n + 1) + ((n : ℝ) + 1) * rho n

/-- step 10: `g_n` is non-decreasing -/
def GMonotoneStatement : Prop := Monotone g

/-- step 10: `g_n → ∞` -/
def GTendstoStatement : Prop := Tendsto g atTop atTop

/-- step 11, intermediate: `⟨cos(t u)⟩ = 1 / cosh u` for real `u`, with integrability -/
def CosAverageStatement : Prop :=
  ∀ u : ℝ, Integrable (fun t : ℝ => Real.cos (t * u) * weight t) ∧
    ∫ t : ℝ, Real.cos (t * u) * weight t = 1 / Real.cosh u

/-- step 11, intermediate: `∫_0^∞ e^{-4u} cos(t u) du = 4 / (16 + t²)` for real `t`, with integrability on `(0, ∞)` -/
def LaplaceStatement : Prop :=
  ∀ t : ℝ, IntegrableOn (fun u : ℝ => Real.exp (-4 * u) * Real.cos (t * u)) (Set.Ioi 0) ∧
    ∫ u in Set.Ioi (0 : ℝ), Real.exp (-4 * u) * Real.cos (t * u) = 4 / (16 + t ^ 2)

/-- step 11, intermediate: the partial sums of `Σ_{k≥0} (-1)^k / (2k + 5)` tend to `π/4 - 2/3` -/
def AltSeriesStatement : Prop :=
  Tendsto (fun N : ℕ => ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k / (2 * (k : ℝ) + 5)) atTop
    (nhds (Real.pi / 4 - 2 / 3))

/-- step 11: `t ↦ w(t) / (16 + t²)` is integrable and `I = ∫ w(t) / (16 + t²) dt = (3π - 8)/24` -/
def Step11Statement : Prop :=
  Integrable (fun t : ℝ => weight t / (16 + t ^ 2)) ∧
    ∫ t : ℝ, weight t / (16 + t ^ 2) = (3 * Real.pi - 8) / 24

/-- step 11, corollary: `3π - 8 ≠ 0` and `1 / (4 I) = 6 / (3π - 8)` (with the integrability of the integrand) -/
def Step11CorollaryStatement : Prop :=
  Integrable (fun t : ℝ => weight t / (16 + t ^ 2)) ∧ 3 * Real.pi - 8 ≠ 0 ∧
    1 / (4 * ∫ t : ℝ, weight t / (16 + t ^ 2)) = 6 / (3 * Real.pi - 8)

end PcfC10
