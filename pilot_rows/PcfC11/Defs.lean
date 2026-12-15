import PcfC10.Defs
import PcfC9.Defs
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Definitions for Theorem C of `drafts/C5/pi_class.md` (§0, §3), Track C11

* `yAux s a b` is the sequence `y_{-1} = a`, `y_0 = b`, `y_n = 4 s y_{n-1} + n² y_{n-2}` stored with the index shifted by
  one: `yAux s a b 0 = y_{-1}`, `yAux s a b 1 = y_0`, `yAux s a b (n+2) = y_{n+1}`. `P s n = P_n` (`a = 1`, `b = 4 s`),
  `Q s n = Q_n` (`a = 0`, `b = 1`), `K s n = P_n / Q_n`, for every `n ≥ 0` (the index convention of `pi_class.md` §0).
  These are NOT the C6 family-H definitions.
* `Iw = I = ∫ w(t)/(16 + t²) dt` (the integral itself; C10 proves it equals `(3π - 8)/24`).
* `Fz z = F(z) = ⟨1/(z - t)⟩`, `Sz n z = S_n(z) = ⟨(R_n(z) - R_n(t))/(z - t)⟩`, `Ez n z = ε_n(z) = ⟨R_n(t)/(z - t)⟩`
  (§3), with `⟨f⟩ = ∫ f(t) w(t) dt`, `t` real, cast to `ℂ`; `R` is the C10 function and `w` is `PcfC9.weight`.
-/

namespace PcfC11

open MeasureTheory

/-- the sequence `y_{-1} = a`, `y_0 = b`, `y_n = 4 s y_{n-1} + n² y_{n-2}`, index shifted by one -/
noncomputable def yAux (s a b : ℝ) : ℕ → ℝ
  | 0 => a
  | 1 => b
  | n + 2 => 4 * s * yAux s a b (n + 1) + (((n + 1 : ℕ) : ℝ) ^ 2) * yAux s a b n

/-- `P_n` of `pi_class.md` §0: `P_{-1} = 1`, `P_0 = 4 s` -/
noncomputable def P (s : ℝ) (n : ℕ) : ℝ := yAux s 1 (4 * s) (n + 1)

/-- `Q_n` of `pi_class.md` §0: `Q_{-1} = 0`, `Q_0 = 1` -/
noncomputable def Q (s : ℝ) (n : ℕ) : ℝ := yAux s 0 1 (n + 1)

/-- the convergent `K_n = P_n / Q_n` -/
noncomputable def K (s : ℝ) (n : ℕ) : ℝ := P s n / Q s n

/-- `I = ∫ w(t) / (16 + t²) dt` -/
noncomputable def Iw : ℝ := ∫ t : ℝ, PcfC9.weight t / (16 + t ^ 2)

/-- `F(z) = ⟨1/(z - t)⟩` -/
noncomputable def Fz (z : ℂ) : ℂ := ∫ t : ℝ, 1 / (z - (t : ℂ)) * (PcfC9.weight t : ℂ)

/-- `S_n(z) = ⟨(R_n(z) - R_n(t))/(z - t)⟩` -/
noncomputable def Sz (n : ℕ) (z : ℂ) : ℂ :=
  ∫ t : ℝ, (PcfC10.R n z - PcfC10.R n (t : ℂ)) / (z - (t : ℂ)) * (PcfC9.weight t : ℂ)

/-- `ε_n(z) = ⟨R_n(t)/(z - t)⟩` -/
noncomputable def Ez (n : ℕ) (z : ℂ) : ℂ := ∫ t : ℝ, PcfC10.R n (t : ℂ) / (z - (t : ℂ)) * (PcfC9.weight t : ℂ)

end PcfC11
