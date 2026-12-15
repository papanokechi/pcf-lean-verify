import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Pow.Complex
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Function.JacobianOneDim
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

#eval Lean.versionString
#eval Lean.githash

theorem smoke_norm : (2 : ℝ) + 2 = 4 := by norm_num

theorem smoke_pos (x : ℝ) (h : x ≠ 0) : 0 < x ^ 2 := by positivity

theorem smoke_ring (a b : ℚ) : (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 := by ring

#print axioms smoke_norm
#print axioms smoke_pos
#print axioms smoke_ring

#check @Complex.betaIntegral
#check @Complex.Gamma_mul_Gamma_eq_betaIntegral
#check @Complex.Gamma_mul_Gamma_one_sub
#check @MeasureTheory.integral_image_eq_integral_abs_deriv_smul
#check @MeasureTheory.integral_comp_mul_deriv_Ioi
