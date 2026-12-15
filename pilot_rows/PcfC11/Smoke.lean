import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import PcfC9.LemmaA
import PcfC9.Weights
import PcfC10.Step10
import PcfC10.Step11

open Filter MeasureTheory

#eval Lean.versionString
#eval Lean.githash

theorem smoke_norm : (2 : ℝ) + 2 = 4 := by norm_num

theorem smoke_pos (x : ℝ) (h : x ≠ 0) : 0 < x ^ 2 := by positivity

theorem smoke_ring (a b : ℚ) : (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 := by ring

#print axioms smoke_norm
#print axioms smoke_pos
#print axioms smoke_ring

#check @MeasureTheory.integral_mul_norm_le_Lp_mul_Lq
#check @MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg
#check @MeasureTheory.norm_integral_le_integral_norm
#check @PcfC9.lemmaA_proved
#check @PcfC9.weight_mgf_proved
#check @PcfC9.weight_integral_proved
#check @PcfC10.rho_recurrence_proved
#check @PcfC10.g_monotone_proved
#check @PcfC10.g_tendsto_proved
#check @PcfC10.step11_proved
#check @PcfC10.step11_corollary_proved
#print axioms PcfC10.step11_proved
