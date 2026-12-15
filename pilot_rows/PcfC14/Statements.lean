import PcfC14.Defs
import PcfC11.Defs
import PcfC9.Defs
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Main statements for Track C14: Theorem C for every constant denominator `b > 0`

Each statement is a `Prop` (a `def`), so that a later proof `theorem X : XStatement := ...` cannot change what is
stated. Paraphrases and the clauses they formalize: `drafts/C14/paraphrase_table.md`. The integral statement carries its
integrability as a conjunct (the Bochner integral of a non-integrable function is `0`). None of these statements is
postulated, and none has a hypothesis other than `0 < b` and `s = 1 ∨ s = -1`; the bound (B) of C11 is not stated.
-/

namespace PcfC14

open MeasureTheory Filter PcfC9

/-- `w(t) / (b² + t²)` is integrable and `0 < J(b)`, for every `b > 0` -/
def JbStatement : Prop :=
  ∀ b : ℝ, 0 < b → Integrable (fun t : ℝ => weight t / (b ^ 2 + t ^ 2)) ∧ 0 < Jb b

/-- Theorem C for every `b > 0` and `s = ±1`: `Q_n ≠ 0` for every `n`, and `K_n → s / (b J(b))` -/
def TheoremCbStatement : Prop :=
  ∀ b : ℝ, 0 < b → ∀ s : ℝ, (s = 1 ∨ s = -1) →
    (∀ n : ℕ, Q b s n ≠ 0) ∧ Tendsto (fun n : ℕ => K b s n) atTop (nhds (s / (b * Jb b)))

/-- the elementary series form: the partial sums of `2 Σ_{k ≥ 0} (−1)^k / (b + 2k + 1)` tend to `b J(b)` -/
def SeriesStatement : Prop :=
  ∀ b : ℝ, 0 < b →
    Tendsto (fun N : ℕ => 2 * ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k / (b + 2 * (k : ℝ) + 1)) atTop (nhds (b * Jb b))

/-- the `b = 4` instance of `TheoremCbStatement` gives, for the C11 definitions, the conclusions `Q_n ≠ 0` and
`K_n → s · 6/(3π − 8)` of `PcfC12.TheoremCStatement` (the bound (B) is not part of this statement) -/
def TheoremCbFourStatement : Prop :=
  TheoremCbStatement → ∀ s : ℝ, (s = 1 ∨ s = -1) →
    (∀ n : ℕ, PcfC11.Q s n ≠ 0) ∧
      Tendsto (fun n : ℕ => PcfC11.K s n) atTop (nhds (s * (6 / (3 * Real.pi - 8))))

end PcfC14
