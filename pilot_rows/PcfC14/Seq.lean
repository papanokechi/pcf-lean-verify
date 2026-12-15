import PcfC14.Defs
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# Real analysis of the convergents for `s = 1`, Track C14.2

For `b > 0`: `Q_n > 0`, `K_{n+1} - K_n = (-1)^n / a_n` with `a_n = Q_{n+1} Q_n / ((n+1)!)²`, `a_{n+1} = a_n + b e_{n+1}²`
with `e_n = Q_n / (n+1)!`, `a_0 = b`; the harmonic series forces `Σ e_n² = ∞`, so `a_n → ∞` and Leibniz gives convergence.
-/

namespace PcfC14

open Filter Topology

variable {b : ℝ}

lemma Qb_zero (s : ℝ) : Q b s 0 = 1 := rfl

lemma Qb_one (s : ℝ) : Q b s 1 = b * s := by simp [Q, yAux]

lemma Pb_zero (s : ℝ) : P b s 0 = b * s := rfl

lemma Pb_one (s : ℝ) : P b s 1 = b * s * (b * s) + 1 := by simp [P, yAux]

lemma Q_rec (s : ℝ) (n : ℕ) :
    Q b s (n + 1 + 1) = b * s * Q b s (n + 1) + ((n : ℝ) + 2) ^ 2 * Q b s n := by
  simp only [Q, yAux]
  push_cast
  ring

lemma P_rec (s : ℝ) (n : ℕ) :
    P b s (n + 1 + 1) = b * s * P b s (n + 1) + ((n : ℝ) + 2) ^ 2 * P b s n := by
  simp only [P, yAux]
  push_cast
  ring

lemma Q_pos (hb : 0 < b) : ∀ n : ℕ, 0 < Q b 1 n ∧ 0 < Q b 1 (n + 1) := by
  intro n
  induction n with
  | zero => exact ⟨by simp [Qb_zero], by simp [Qb_one, hb]⟩
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    rw [Q_rec]
    have := ih.1
    have := ih.2
    positivity

lemma Q_ne (hb : 0 < b) (n : ℕ) : Q b 1 n ≠ 0 := (Q_pos hb n).1.ne'

lemma det (n : ℕ) :
    P b 1 (n + 1) * Q b 1 n - P b 1 n * Q b 1 (n + 1) = (-1) ^ n * ((n + 1).factorial : ℝ) ^ 2 := by
  induction n with
  | zero => simp [Pb_one, Pb_zero, Qb_zero, Qb_one]
  | succ n ih =>
    have hf : ((n + 1 + 1).factorial : ℝ) = ((n : ℝ) + 2) * ((n + 1).factorial : ℝ) := by
      rw [Nat.factorial_succ]
      push_cast
      ring
    rw [P_rec, Q_rec, hf]
    linear_combination (-((n : ℝ) + 2) ^ 2) * ih

noncomputable def ee (b : ℝ) (n : ℕ) : ℝ := Q b 1 n / ((n + 1).factorial : ℝ)

noncomputable def aa (b : ℝ) (n : ℕ) : ℝ := Q b 1 (n + 1) * Q b 1 n / (((n + 1).factorial : ℝ) ^ 2)

lemma ee_pos (hb : 0 < b) (n : ℕ) : 0 < ee b n := div_pos (Q_pos hb n).1 (by positivity)

lemma aa_zero : aa b 0 = b := by simp [aa, Qb_zero, Qb_one]

lemma aa_succ (n : ℕ) : aa b (n + 1) = aa b n + b * ee b (n + 1) ^ 2 := by
  have hf : ((n + 1 + 1).factorial : ℝ) = ((n : ℝ) + 2) * ((n + 1).factorial : ℝ) := by
    rw [Nat.factorial_succ]
    push_cast
    ring
  have hF : ((n + 1).factorial : ℝ) ≠ 0 := by positivity
  unfold aa ee
  rw [Q_rec, hf]
  field_simp
  ring

lemma aa_eq_sum (hb : 0 < b) (n : ℕ) : aa b n = b + b * ∑ k ∈ Finset.range n, ee b (k + 1) ^ 2 := by
  induction n with
  | zero => simp [aa_zero]
  | succ n ih => rw [aa_succ, ih, Finset.sum_range_succ]; ring

lemma aa_ge (hb : 0 < b) (n : ℕ) : b ≤ aa b n := by
  rw [aa_eq_sum hb]
  have : 0 ≤ ∑ k ∈ Finset.range n, ee b (k + 1) ^ 2 := Finset.sum_nonneg fun k _ => sq_nonneg _
  nlinarith

lemma aa_eq_prod (n : ℕ) : aa b n = ((n : ℝ) + 2) * ee b (n + 1) * ee b n := by
  have hf : ((n + 1 + 1).factorial : ℝ) = ((n : ℝ) + 2) * ((n + 1).factorial : ℝ) := by
    rw [Nat.factorial_succ]
    push_cast
    ring
  have hF : ((n + 1).factorial : ℝ) ≠ 0 := by positivity
  unfold aa ee
  rw [hf]
  field_simp

lemma ee_not_summable (hb : 0 < b) : ¬ Summable (fun n : ℕ => ee b n ^ 2) := by
  intro h
  have h1 : Summable (fun n : ℕ => ee b (n + 1) ^ 2) := (summable_nat_add_iff 1).2 h
  have h2 : Summable (fun n : ℕ => ee b (n + 1) * ee b n) := by
    refine Summable.of_nonneg_of_le (fun n => (mul_pos (ee_pos hb _) (ee_pos hb _)).le) (fun n => ?_) (h1.add h)
    nlinarith [sq_nonneg (ee b (n + 1) - ee b n), ee_pos hb n, ee_pos hb (n + 1)]
  have h3 : Summable (fun n : ℕ => b / ((n : ℝ) + 2)) := by
    refine Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ?_) h2
    have h := aa_ge hb n
    rw [aa_eq_prod] at h
    rw [div_le_iff₀ (by positivity)]
    nlinarith
  have h4 : Summable (fun n : ℕ => 1 / (((n + 2 : ℕ) : ℝ))) := by
    refine (h3.mul_left b⁻¹).congr (fun n => ?_)
    push_cast
    field_simp
  exact Real.not_summable_one_div_natCast ((summable_nat_add_iff 2).1 h4)

lemma aa_tendsto (hb : 0 < b) : Tendsto (aa b) atTop atTop := by
  have hns : ¬ Summable (fun k : ℕ => ee b (k + 1) ^ 2) := fun h => ee_not_summable hb ((summable_nat_add_iff 1).1 h)
  have h := (not_summable_iff_tendsto_nat_atTop_of_nonneg (fun k => sq_nonneg (ee b (k + 1)))).1 hns
  have h2 := tendsto_atTop_add_const_left atTop b (h.const_mul_atTop hb)
  exact h2.congr (fun n => (aa_eq_sum hb n).symm)

lemma Kb_zero : K b 1 0 = b := by simp [K, Pb_zero, Qb_zero]

lemma K_succ (hb : 0 < b) (n : ℕ) : K b 1 (n + 1) = K b 1 n + (-1) ^ n * (1 / aa b n) := by
  have hq := Q_ne hb n
  have hq1 := Q_ne hb (n + 1)
  have hF : ((n + 1).factorial : ℝ) ≠ 0 := by positivity
  have hd := det (b := b) n
  unfold K aa
  field_simp
  linear_combination hd

theorem K_conv (hb : 0 < b) : ∃ l : ℝ, Tendsto (K b 1) atTop (𝓝 l) := by
  have hpos : ∀ n, 0 < aa b n := fun n => lt_of_lt_of_le hb (aa_ge hb n)
  have hanti : Antitone (fun n => 1 / aa b n) :=
    antitone_nat_of_succ_le fun n => one_div_le_one_div_of_le (hpos n) (by rw [aa_succ]; nlinarith [sq_nonneg (ee b (n + 1))])
  have hf0 : Tendsto (fun n => 1 / aa b n) atTop (𝓝 0) := tendsto_const_nhds.div_atTop (aa_tendsto hb)
  obtain ⟨l, hl⟩ := hanti.tendsto_alternating_series_of_tendsto_zero hf0
  refine ⟨b + l, (hl.const_add b).congr (fun n => ?_)⟩
  induction n with
  | zero => simp [Kb_zero]
  | succ n ih => rw [K_succ hb, ← ih, Finset.sum_range_succ]; ring

end PcfC14
