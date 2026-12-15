import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import PcfC9.LemmaA
import PcfC9.Weights
import PcfC10.Step10
import PcfC10.Step11
import PcfC11.Statements
import PcfC11.Uncond
import PcfC11.Cond
import PcfC12.TheoremC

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
#check @PcfC10.step11_proved
#check @PcfC11.theorem_c_of_lemma_b_proved
#check @PcfC12.theorem_c_proved
#print axioms PcfC12.theorem_c_proved
