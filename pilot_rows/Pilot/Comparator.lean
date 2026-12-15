import Pilot.SixRows
import Pilot.EightRows

/-!
# Comparator: a second restatement, written with Mathlib notions only and no definition of `PilotStatements`

Convergents are the first column ratio of the product of the matrices `!![b, a; 1, 0]`, not the recursion of the frozen file.
`main_*` proves the restated statements from the proved ones; it fails if a frozen definition is weakened.
-/

namespace PilotCompare

open Filter MeasureTheory

/-- `!![b 0, 1; 1, 0] * !![b 1, 1; a 1, 0] * ... * !![b n, 1; a n, 0]` -/
noncomputable def mat (a b : ℕ → ℝ) : ℕ → Matrix (Fin 2) (Fin 2) ℝ
  | 0 => !![b 0, 1; 1, 0]
  | n + 1 => mat a b n * !![b (n + 1), 1; a (n + 1), 0]

def Lim (c1 c : ℝ) (L : ℝ) : Prop :=
  (∀ n, mat (fun n => (n : ℝ) ^ 2 + c1 * n) (fun _ => c) n 1 0 ≠ 0) ∧
  Tendsto (fun n => mat (fun n => (n : ℝ) ^ 2 + c1 * n) (fun _ => c) n 0 0 /
    mat (fun n => (n : ℝ) ^ 2 + c1 * n) (fun _ => c) n 1 0) atTop (nhds L)

lemma mat_eq (a b : ℕ → ℝ) (n : ℕ) :
    mat a b n 0 0 = Pilot.num a b (n + 1) ∧ mat a b n 0 1 = Pilot.num a b n ∧
    mat a b n 1 0 = Pilot.den a b (n + 1) ∧ mat a b n 1 1 = Pilot.den a b n := by
  induction n with
  | zero => simp [mat, Pilot.num, Pilot.den]
  | succ n ih =>
    obtain ⟨h1, h2, h3, h4⟩ := ih
    simp [mat, Matrix.mul_apply, Fin.sum_univ_two, h1, h2, h3, h4, Pilot.num, Pilot.den]
    constructor <;> ring

lemma lim_of_row {c1 c L : ℝ} (h : Pilot.Row 0 c1 1 c L) : Lim c1 c L := by
  have e : (fun n : ℕ => (n : ℝ) ^ 2 + c1 * n) = fun n : ℕ => 0 + c1 * (n : ℝ) + 1 * (n : ℝ) ^ 2 := by
    funext n; ring
  unfold Lim
  rw [e]
  refine ⟨fun n => ?_, ?_⟩
  · rw [(mat_eq _ _ n).2.2.1]
    exact h.1 n
  · refine h.2.congr fun n => ?_
    rw [(mat_eq _ _ n).1, (mat_eq _ _ n).2.2.1]

theorem main_six :
    (Lim 0 1 (1 / Real.log 2) ∧ Lim 0 (-1) (-(1 / Real.log 2))) ∧
    (Lim 0 2 (2 / (4 - Real.pi)) ∧ Lim 0 (-2) (-(2 / (4 - Real.pi)))) ∧
    (Lim 0 3 (1 / (1 - Real.log 2)) ∧ Lim 0 (-3) (-(1 / (1 - Real.log 2)))) := by
  obtain ⟨-, a, b, c, d, e, f⟩ := Pilot.six_rows_proved
  exact ⟨⟨lim_of_row a, lim_of_row b⟩, ⟨lim_of_row c, lim_of_row d⟩, lim_of_row e, lim_of_row f⟩

theorem main_eight :
    (Lim 1 1 (2 / (Real.pi - 2)) ∧ Lim 1 (-1) (-(2 / (Real.pi - 2)))) ∧
    (Lim 1 2 (1 / (2 * Real.log 2 - 1)) ∧ Lim 1 (-2) (-(1 / (2 * Real.log 2 - 1)))) ∧
    (Lim 1 3 (2 / (10 - 3 * Real.pi)) ∧ Lim 1 (-3) (-(2 / (10 - 3 * Real.pi)))) ∧
    (Lim 1 4 (1 / (3 - 4 * Real.log 2)) ∧ Lim 1 (-4) (-(1 / (3 - 4 * Real.log 2)))) := by
  obtain ⟨-, a, b, c, d, e, f, g, h⟩ := Pilot.eight_rows_proved
  exact ⟨⟨lim_of_row a, lim_of_row b⟩, ⟨lim_of_row c, lim_of_row d⟩, ⟨lim_of_row e, lim_of_row f⟩, lim_of_row g, lim_of_row h⟩

theorem main_general (ν b : ℝ) (hν : 0 ≤ ν) (hb : 0 < b) :
    0 < (∫ u in Set.Ioi (0 : ℝ), Real.exp (-(b * u)) / Real.cosh u ^ (ν + 1)) ∧
    Lim ν b (1 / ∫ u in Set.Ioi (0 : ℝ), Real.exp (-(b * u)) / Real.cosh u ^ (ν + 1)) ∧
    Lim ν (-b) (-(1 / ∫ u in Set.Ioi (0 : ℝ), Real.exp (-(b * u)) / Real.cosh u ^ (ν + 1))) := by
  obtain ⟨-, hp, hr⟩ := Pilot.general_proved ν b hν hb
  have h1 := lim_of_row (hr 1 (Or.inl rfl))
  have h2 := lim_of_row (hr (-1) (Or.inr rfl))
  rw [one_mul] at h1
  rw [neg_one_mul, neg_div] at h2
  exact ⟨hp, h1, h2⟩

end PilotCompare
