import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import PcfC9.LemmaA
import PcfC9.Weights
import PcfC10.Step10
import PcfC10.Step11
import PcfC11.Statements
import PcfC11.Uncond
import PcfC11.Cond

open Filter MeasureTheory

#eval Lean.versionString
#eval Lean.githash

theorem smoke_norm : (2 : ℝ) + 2 = 4 := by norm_num

theorem smoke_pos (x : ℝ) (h : x ≠ 0) : 0 < x ^ 2 := by positivity

theorem smoke_ring (a b : ℚ) : (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 := by ring

#print axioms smoke_norm
#print axioms smoke_pos
#print axioms smoke_ring

#check @PcfC9.lemmaA_proved
#check @PcfC9.weight_mgf_proved
#check @PcfC9.weight_integral_proved
#check @PcfC10.step11_proved
#check @PcfC11.lemma_b_integrable_proved
#check @PcfC11.p_convergent_proved
#check @PcfC11.sign_reduction_proved
#check @PcfC11.f_value_proved
#check @PcfC11.error_identity_proved
#check @PcfC11.s_recurrence_proved
#check @PcfC11.q_convergent_proved
#check @PcfC11.cauchy_schwarz_proved
#check @PcfC11.theorem_c_of_lemma_b_proved
#print axioms PcfC11.theorem_c_of_lemma_b_proved
