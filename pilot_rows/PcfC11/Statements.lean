import PcfC11.Defs
import PcfC10.Defs
import PcfC9.Defs
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# Main statements for Theorem C conditional on Lemma B, Track C11

Each statement is a `Prop` (a `def`), so that a later proof `theorem X : XStatement := ...` cannot change what is
stated. Paraphrases and the clauses of `drafts/C5/pi_class.md` each one formalizes: `drafts/C11/paraphrase_table.md`.
Every integral statement carries its integrability as a conjunct (the Bochner integral of a non-integrable function is
`0`). `LemmaBStatement` is only ever the hypothesis of the conditional statements; it is never postulated.
-/

namespace PcfC11

open MeasureTheory Filter PcfC9 PcfC10

/-- Lemma B, integrability part (unconditional: polynomial times weight): `R_m R_n w` is integrable -/
def LemmaBIntegrableStatement : Prop :=
  ∀ m n : ℕ, Integrable (fun t : ℝ => R m (t : ℂ) * R n (t : ℂ) * (weight t : ℂ))

/-- Lemma B: `⟨R_m R_n⟩ = δ_{mn} (n!)²`, with the integrability of `R_m R_n w` -/
def LemmaBStatement : Prop :=
  ∀ m n : ℕ, Integrable (fun t : ℝ => R m (t : ℂ) * R n (t : ℂ) * (weight t : ℂ)) ∧
    ∫ t : ℝ, R m (t : ℂ) * R n (t : ℂ) * (weight t : ℂ) = if m = n then ((n.factorial : ℂ)) ^ 2 else 0

/-- §4, unconditional: `P_n = R_{n+1}(4i) / i^{n+1}` (for `s = 1`) -/
def PConvergentStatement : Prop :=
  ∀ n : ℕ, (P 1 n : ℂ) = R (n + 1) (4 * Complex.I) / Complex.I ^ (n + 1)

/-- §4, uses Lemma B (through the `S_n` recurrence): `Q_n = S_{n+1}(4i) / i^n` (for `s = 1`) -/
def QConvergentStatement : Prop :=
  LemmaBStatement → ∀ n : ℕ, (Q 1 n : ℂ) = Sz (n + 1) (4 * Complex.I) / Complex.I ^ n

/-- §0, unconditional: the reduction to `s = 1`: `P^{(s)}_n = s^{n+1} P^{+}_n`, `Q^{(s)}_n = s^n Q^{+}_n`,
`K^{(s)}_n = s K^{+}_n` -/
def SignReductionStatement : Prop :=
  ∀ s : ℝ, (s = 1 ∨ s = -1) → ∀ n : ℕ,
    P s n = s ^ (n + 1) * P 1 n ∧ Q s n = s ^ n * Q 1 n ∧ K s n = s * K 1 n

/-- §5, unconditional: `F(4i) = ⟨(−4i − t)/(16 + t²)⟩ = −4i I`, with the integrability of the integrand -/
def FValueStatement : Prop :=
  Integrable (fun t : ℝ => 1 / (4 * Complex.I - (t : ℂ)) * (weight t : ℂ)) ∧
    Fz (4 * Complex.I) = -(4 * Complex.I) * (Iw : ℂ)

/-- §3, unconditional: for `Im z ≠ 0` the three integrands are integrable and `R_n(z) F(z) − S_n(z) = ε_n(z)` -/
def ErrorIdentityStatement : Prop :=
  ∀ (n : ℕ) (z : ℂ), z.im ≠ 0 →
    Integrable (fun t : ℝ => 1 / (z - (t : ℂ)) * (weight t : ℂ)) ∧
    Integrable (fun t : ℝ => (R n z - R n (t : ℂ)) / (z - (t : ℂ)) * (weight t : ℂ)) ∧
    Integrable (fun t : ℝ => R n (t : ℂ) / (z - (t : ℂ)) * (weight t : ℂ)) ∧
    R n z * Fz z - Sz n z = Ez n z

/-- §3, uses Lemma B: `S_0 = 0`, `S_1 = 1`, `S_{n+1} = z S_n − n² S_{n−1}` for `n ≥ 1`, for `Im z ≠ 0` -/
def SRecurrenceStatement : Prop :=
  LemmaBStatement → ∀ z : ℂ, z.im ≠ 0 →
    Sz 0 z = 0 ∧ Sz 1 z = 1 ∧
      ∀ n : ℕ, Sz (n + 2) z = z * Sz (n + 1) z - (((n + 1 : ℕ) : ℂ) ^ 2) * Sz n z

/-- §3, uses Lemma B: the Cauchy–Schwarz bound `|ε_n(4i)| ≤ n! √I` -/
def CauchySchwarzStatement : Prop :=
  LemmaBStatement → ∀ n : ℕ, ‖Ez n (4 * Complex.I)‖ ≤ (n.factorial : ℝ) * Real.sqrt Iw

/-- Theorem C conditional on Lemma B (§0), for `s = 1` and `s = −1`: `Q_n ≠ 0` for every `n`; `K_n → s · 6/(3π − 8)`;
and the bound (B) whenever `4 I g_{n+1} > √I` -/
def TheoremCOfLemmaBStatement : Prop :=
  LemmaBStatement → ∀ s : ℝ, (s = 1 ∨ s = -1) →
    (∀ n : ℕ, Q s n ≠ 0) ∧
    Tendsto (fun n : ℕ => K s n) atTop (nhds (s * (6 / (3 * Real.pi - 8)))) ∧
    ∀ n : ℕ, Real.sqrt Iw < 4 * Iw * g (n + 1) →
      |K s n - s * (6 / (3 * Real.pi - 8))| ≤
        Real.sqrt Iw / (4 * Iw * (4 * Iw * g (n + 1) - Real.sqrt Iw))

end PcfC11
