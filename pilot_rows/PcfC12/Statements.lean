import PcfC11.Statements
import PcfC11.Defs
import PcfC10.Defs
import PcfC9.Defs
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# Main statements for Track C12: the two facts of Lemma B that Theorem C uses, and Theorem C

Each statement is a `Prop` (a `def`), so that a later proof `theorem X : XStatement := ...` cannot change what is
stated. Paraphrases and the clauses of `drafts/C5/pi_class.md` each one formalizes: `drafts/C12/paraphrase_table.md`.
Every integral statement carries its integrability as a conjunct (the Bochner integral of a non-integrable function is
`0`). `LemmaBMeanStatement` and `LemmaBNormStatement` are hypotheses of `TheoremCOfMeanNormStatement` and are never
postulated. The conclusion of `TheoremCOfMeanNormStatement` and of `TheoremCStatement` is copied character for
character from `PcfC11.TheoremCOfLemmaBStatement` (frozen in C11).
-/

namespace PcfC12

open MeasureTheory Filter PcfC9 PcfC10 PcfC11

/-- Lemma B, the mean: `⟨R_n⟩ = δ_{n0}`, with the integrability of `R_n w` -/
def LemmaBMeanStatement : Prop :=
  ∀ n : ℕ, Integrable (fun t : ℝ => R n (t : ℂ) * (weight t : ℂ)) ∧
    ∫ t : ℝ, R n (t : ℂ) * (weight t : ℂ) = if n = 0 then (1 : ℂ) else 0

/-- Lemma B, the norm: `⟨R_n²⟩ = (n!)²`, with the integrability of `R_n R_n w` -/
def LemmaBNormStatement : Prop :=
  ∀ n : ℕ, Integrable (fun t : ℝ => R n (t : ℂ) * R n (t : ℂ) * (weight t : ℂ)) ∧
    ∫ t : ℝ, R n (t : ℂ) * R n (t : ℂ) * (weight t : ℂ) = ((n.factorial : ℂ)) ^ 2

/-- Theorem C with only the two facts as hypotheses, for `s = 1` and `s = −1` -/
def TheoremCOfMeanNormStatement : Prop :=
  LemmaBMeanStatement → LemmaBNormStatement → ∀ s : ℝ, (s = 1 ∨ s = -1) →
    (∀ n : ℕ, Q s n ≠ 0) ∧
    Tendsto (fun n : ℕ => K s n) atTop (nhds (s * (6 / (3 * Real.pi - 8)))) ∧
    ∀ n : ℕ, Real.sqrt Iw < 4 * Iw * g (n + 1) →
      |K s n - s * (6 / (3 * Real.pi - 8))| ≤
        Real.sqrt Iw / (4 * Iw * (4 * Iw * g (n + 1) - Real.sqrt Iw))

/-- Theorem C with no hypothesis, for `s = 1` and `s = −1` -/
def TheoremCStatement : Prop :=
  ∀ s : ℝ, (s = 1 ∨ s = -1) →
    (∀ n : ℕ, Q s n ≠ 0) ∧
    Tendsto (fun n : ℕ => K s n) atTop (nhds (s * (6 / (3 * Real.pi - 8)))) ∧
    ∀ n : ℕ, Real.sqrt Iw < 4 * Iw * g (n + 1) →
      |K s n - s * (6 / (3 * Real.pi - 8))| ≤
        Real.sqrt Iw / (4 * Iw * (4 * Iw * g (n + 1) - Real.sqrt Iw))

end PcfC12
