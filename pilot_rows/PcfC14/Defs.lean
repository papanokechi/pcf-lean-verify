import PcfC9.Defs
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Definitions for Theorem C with a general constant denominator `b > 0`, Track C14

The continued fraction is `K(b, s) = b s + K_{n ≥ 1} n² / (b s)`, for real `b` and `s` (the statements restrict to
`b > 0` and `s = 1 ∨ s = -1`). With `b = 4` it is the continued fraction of `drafts/C5/pi_class.md` §0 and of C11.

* `yAux b s a c` is the sequence `y_{-1} = a`, `y_0 = c`, `y_n = b s y_{n-1} + n² y_{n-2}`, stored with the index shifted by
  one: `yAux b s a c 0 = y_{-1}`, `yAux b s a c 1 = y_0`, `yAux b s a c (n+2) = y_{n+1}`. It is the C11 `yAux` with
  `4 * s` replaced by `b * s`. `P b s n = P_n` (`a = 1`, `c = b s`), `Q b s n = Q_n` (`a = 0`, `c = 1`),
  `K b s n = P_n / Q_n`, for every `n ≥ 0`.
* `Jb b = J(b) = ∫ w(t) / (b² + t²) dt` (the integral itself), with `w` the C9 weight. `Jb 4` is the C10/C11 quantity `I`.
These are NOT the C11 definitions (those are `PcfC11.yAux`, `PcfC11.P`, `PcfC11.Q`, `PcfC11.K`, `PcfC11.Iw`).
-/

namespace PcfC14

open MeasureTheory

/-- the sequence `y_{-1} = a`, `y_0 = c`, `y_n = b s y_{n-1} + n² y_{n-2}`, index shifted by one -/
noncomputable def yAux (b s a c : ℝ) : ℕ → ℝ
  | 0 => a
  | 1 => c
  | n + 2 => b * s * yAux b s a c (n + 1) + (((n + 1 : ℕ) : ℝ) ^ 2) * yAux b s a c n

/-- `P_n`: `P_{-1} = 1`, `P_0 = b s` -/
noncomputable def P (b s : ℝ) (n : ℕ) : ℝ := yAux b s 1 (b * s) (n + 1)

/-- `Q_n`: `Q_{-1} = 0`, `Q_0 = 1` -/
noncomputable def Q (b s : ℝ) (n : ℕ) : ℝ := yAux b s 0 1 (n + 1)

/-- the convergent `K_n = P_n / Q_n` -/
noncomputable def K (b s : ℝ) (n : ℕ) : ℝ := P b s n / Q b s n

/-- `J(b) = ∫ w(t) / (b² + t²) dt` -/
noncomputable def Jb (b : ℝ) : ℝ := ∫ t : ℝ, PcfC9.weight t / (b ^ 2 + t ^ 2)

end PcfC14
