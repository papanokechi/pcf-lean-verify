import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import Mathlib.Analysis.Real.Pi.Leibniz
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Complex.Arctan
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecificLimits.Basic
import PcfC9.LemmaA
import PcfC9.Weights

open Filter MeasureTheory

#eval Lean.versionString
#eval Lean.githash

theorem smoke_norm : (2 : ℝ) + 2 = 4 := by norm_num

theorem smoke_pos (x : ℝ) (h : x ≠ 0) : 0 < x ^ 2 := by positivity

theorem smoke_ring (a b : ℚ) : (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 := by ring

#print axioms smoke_norm
#print axioms smoke_pos
#print axioms smoke_ring

#check @Real.tendsto_sum_pi_div_four
#check @integral_exp_neg_Ioi
#check @integral_exp_mul_complex_Ioi
#check @MeasureTheory.integral_integral_swap
#check @MeasureTheory.integral_prod
#check @MeasureTheory.hasSum_integral_of_dominated_convergence
#check @Complex.hasSum_arctan
#check @tendsto_atTop_atTop_of_monotone
#check @PcfC9.lemmaA_proved
#check @PcfC9.weight_mgf_proved
#print axioms PcfC9.lemmaA_proved
