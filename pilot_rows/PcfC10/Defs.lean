import PcfC9.Defs
import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Nat.Factorial.Basic

/-!
# Definitions for steps 10 and 11 of `drafts/C5/pi_class.md` (§1, §6, §7), Track C10

* `R n t` is the polynomial `R_n` of §1 evaluated at a COMPLEX number `t`: `R_0 = 1`, `R_1 = t`,
  `R_{n+2}(t) = t R_{n+1}(t) - (n+1)^2 R_n(t)` (the recurrence `R_{n+1} = t R_n - n^2 R_{n-1}`, shifted by one).
  It is a function `ℕ → ℂ → ℂ`, not a `Polynomial`; the paraphrase table says why that is enough.
* `g n = |R_n(4i)| / n!`, a real number (§6).
* `rho n = Re (R_n(4i) / (i^n n!))` (scoping §3, observation 3). The denominator is never zero.
The weight `w` is `PcfC9.weight` of the byte-copied C9 sources.
-/

namespace PcfC10

/-- `R_n(t)` for complex `t`: `R_0 = 1`, `R_1 = t`, `R_{n+2}(t) = t R_{n+1}(t) - (n+1)^2 R_n(t)` -/
noncomputable def R : ℕ → ℂ → ℂ
  | 0, _ => 1
  | 1, t => t
  | n + 2, t => t * R (n + 1) t - (((n + 1 : ℕ) : ℂ) ^ 2) * R n t

/-- `g_n = |R_n(4i)| / n!` -/
noncomputable def g (n : ℕ) : ℝ := ‖R n (4 * Complex.I)‖ / (n.factorial : ℝ)

/-- `ρ_n = Re (R_n(4i) / (i^n n!))` -/
noncomputable def rho (n : ℕ) : ℝ :=
  (R n (4 * Complex.I) / (Complex.I ^ n * (n.factorial : ℂ))).re

end PcfC10
