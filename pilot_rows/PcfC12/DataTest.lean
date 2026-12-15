import PcfC12.Statements

/-!
# Data test of the definitions used by the C12 statements (proved examples only)

`R n t` is the C10 polynomial, evaluated at a complex number: `R_0 = 1`, `R_1 = t`, `R_2 = t² − 1`, `R_3 = t³ − 5 t`.
These agree with the exact values of `scripts/c12_1_datatest.py` (the integer coefficient lists of `R_n`). The last two
theorems check that the elaborated conclusions of `TheoremCStatement` and of the C11 statement are the same proposition
(so no name resolved differently once `PcfC9`, `PcfC10` and `PcfC11` are all open) and that `TheoremCStatement` implies
`TheoremCOfMeanNormStatement`.
-/

namespace PcfC12

open PcfC10

theorem R_val_zero (t : ℂ) : R 0 t = 1 := rfl

theorem R_val_one (t : ℂ) : R 1 t = t := rfl

theorem R_val_two (t : ℂ) : R 2 t = t ^ 2 - 1 := by
  simp only [R]
  push_cast
  ring

theorem R_val_three (t : ℂ) : R 3 t = t ^ 3 - 5 * t := by
  simp only [R]
  push_cast
  ring

theorem conclusion_agrees (hB : PcfC11.LemmaBStatement) :
    PcfC11.TheoremCOfLemmaBStatement ↔ TheoremCStatement :=
  ⟨fun h => h hB, fun h _ => h⟩

theorem mean_norm_of_theorem_c : TheoremCStatement → TheoremCOfMeanNormStatement :=
  fun h _ _ => h

#print axioms R_val_zero
#print axioms R_val_one
#print axioms R_val_two
#print axioms R_val_three
#print axioms conclusion_agrees
#print axioms mean_norm_of_theorem_c

end PcfC12
