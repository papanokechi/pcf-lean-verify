import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# Integrals over `u > 0` of functions of `e^{-u}`, shared by targets 1A and 1B
-/

namespace Pilot

open Filter MeasureTheory Topology

lemma exp_neg_tendsto : Tendsto (fun u : ℝ => Real.exp (-u)) atTop (𝓝 0) :=
  Real.tendsto_exp_neg_atTop_nhds_zero

lemma exp_neg_hasDeriv (u : ℝ) : HasDerivAt (fun u : ℝ => Real.exp (-u)) (-Real.exp (-u)) u := by
  simpa using (hasDerivAt_neg u).exp

/-- `F(e^{-u})` as an antiderivative: the integral over `u > 0` is `F 1 - F 0` -/
lemma integral_of_antideriv {F F' g : ℝ → ℝ} (hF : ∀ x, HasDerivAt F (F' x) x)
    (hg : ∀ u, g u = F' (Real.exp (-u)) * Real.exp (-u)) (hi : IntegrableOn g (Set.Ioi 0)) :
    ∫ u in Set.Ioi (0 : ℝ), g u = F 1 - F 0 := by
  have h := integral_Ioi_of_hasDerivAt_of_tendsto' (a := 0) (f := fun u => -F (Real.exp (-u))) (f' := g) (m := -F 0)
    (fun u _ => by
      have := ((hF _).comp u (exp_neg_hasDeriv u)).neg
      rw [hg]
      convert this using 1
      ring) hi
    (((hF 0).continuousAt.tendsto.comp exp_neg_tendsto).neg)
  rw [h]
  simp
  ring

end Pilot
