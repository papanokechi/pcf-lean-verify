import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Pre-registered statements of the Lean-first pilot (Tier 1)

Definitions and `Prop`s only: this file contains no theorem and no proof. It imports Mathlib only, so it is also the
minimal restatement used by the statement-fidelity check. The continued fraction is
`K = b 0 + a 1 / (b 1 + a 2 / (b 2 + ...))`, with `P_{-1} = 1, P_0 = b 0, Q_{-1} = 0, Q_0 = 1` and
`y_n = b n * y_{n-1} + a n * y_{n-2}`. Sequences are stored with the index shifted by one: `num a b (n+1) = P_n`.
-/

namespace Pilot

open Filter MeasureTheory

/-- `num a b (n + 1) = P_n`, `num a b 0 = P_{-1} = 1` -/
def num (a b : ℕ → ℝ) : ℕ → ℝ
  | 0 => 1
  | 1 => b 0
  | n + 2 => b (n + 1) * num a b (n + 1) + a (n + 1) * num a b n

/-- `den a b (n + 1) = Q_n`, `den a b 0 = Q_{-1} = 0` -/
def den (a b : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | 1 => 1
  | n + 2 => b (n + 1) * den a b (n + 1) + a (n + 1) * den a b n

/-- every convergent `P_n / Q_n`, `n ≥ 0`, is defined, and the convergents tend to `L` -/
def ConvergesTo (a b : ℕ → ℝ) (L : ℝ) : Prop :=
  (∀ n : ℕ, den a b (n + 1) ≠ 0) ∧
    Tendsto (fun n : ℕ => num a b (n + 1) / den a b (n + 1)) atTop (nhds L)

/-- census row `A[a0, a1, a2]B[b0, 0, 0]`: `a(n) = a0 + a1 n + a2 n²`, `b(n) = b0` -/
def Row (a0 a1 a2 b0 L : ℝ) : Prop :=
  ConvergesTo (fun n : ℕ => a0 + a1 * (n : ℝ) + a2 * (n : ℝ) ^ 2) (fun _ : ℕ => b0) L

/-- Target 1A: the six rows `A[0,0,1]B[b,0,0]`, `|b| ≤ 3`. The leading conjunct says that no closed form below divides by zero. -/
def SixRowsStatement : Prop :=
  (Real.log 2 ≠ 0 ∧ 4 - Real.pi ≠ 0 ∧ 1 - Real.log 2 ≠ 0) ∧
  Row 0 0 1 1 (1 / Real.log 2) ∧ Row 0 0 1 (-1) (-(1 / Real.log 2)) ∧
  Row 0 0 1 2 (2 / (4 - Real.pi)) ∧ Row 0 0 1 (-2) (-(2 / (4 - Real.pi))) ∧
  Row 0 0 1 3 (1 / (1 - Real.log 2)) ∧ Row 0 0 1 (-3) (-(1 / (1 - Real.log 2)))

/-- `I(ν, b) = ∫_{u > 0} e^{-b u} / (cosh u)^{ν + 1} du` -/
noncomputable def Iint (ν b : ℝ) : ℝ :=
  ∫ u in Set.Ioi (0 : ℝ), Real.exp (-(b * u)) / Real.cosh u ^ (ν + 1)

/-- Target 1B, general part: `a(n) = n (n + ν)`, `b(n) = s b`, for real `ν ≥ 0`, `b > 0` and `s = ±1` -/
def GeneralStatement : Prop :=
  ∀ ν b : ℝ, 0 ≤ ν → 0 < b →
    IntegrableOn (fun u : ℝ => Real.exp (-(b * u)) / Real.cosh u ^ (ν + 1)) (Set.Ioi 0) ∧ 0 < Iint ν b ∧
      ∀ s : ℝ, (s = 1 ∨ s = -1) → Row 0 ν 1 (s * b) (s / Iint ν b)

/-- Target 1B, closed forms: the eight rows `A[0,1,1]B[b,0,0]`, `1 ≤ |b| ≤ 4` -/
def EightRowsStatement : Prop :=
  (Real.pi - 2 ≠ 0 ∧ 2 * Real.log 2 - 1 ≠ 0 ∧ 10 - 3 * Real.pi ≠ 0 ∧ 3 - 4 * Real.log 2 ≠ 0) ∧
  Row 0 1 1 1 (2 / (Real.pi - 2)) ∧ Row 0 1 1 (-1) (-(2 / (Real.pi - 2))) ∧
  Row 0 1 1 2 (1 / (2 * Real.log 2 - 1)) ∧ Row 0 1 1 (-2) (-(1 / (2 * Real.log 2 - 1))) ∧
  Row 0 1 1 3 (2 / (10 - 3 * Real.pi)) ∧ Row 0 1 1 (-3) (-(2 / (10 - 3 * Real.pi))) ∧
  Row 0 1 1 4 (1 / (3 - 4 * Real.log 2)) ∧ Row 0 1 1 (-4) (-(1 / (3 - 4 * Real.log 2)))

end Pilot
