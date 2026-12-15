import PcfC10.Statements

/-!
# Proofs of the step-10 statements of Track C10 (`drafts/C10/paraphrase_table.md`)

`rseq` is the real sequence `r_0 = 1`, `r_1 = 4`, `(n+2) r_{n+2} = 4 r_{n+1} + (n+1) r_n`. It is shown that
`R_n(4i) = i^n n! r_n`, so `rho n = r_n = g n`, and then that `r` is positive, non-decreasing and `r_n ≥ n + 1`.
-/

namespace PcfC10

open Filter

noncomputable def rseq : ℕ → ℝ
  | 0 => 1
  | 1 => 4
  | n + 2 => (4 * rseq (n + 1) + ((n : ℝ) + 1) * rseq n) / ((n : ℝ) + 2)

lemma rseq_two (n : ℕ) :
    ((n : ℝ) + 2) * rseq (n + 2) = 4 * rseq (n + 1) + ((n : ℝ) + 1) * rseq n := by
  have h : ((n : ℝ) + 2) ≠ 0 := by positivity
  rw [rseq]
  field_simp

lemma rseq_pos_pair (n : ℕ) : 0 < rseq n ∧ 0 < rseq (n + 1) := by
  induction n with
  | zero => simp [rseq]
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    have h := rseq_two n
    have hn : (0 : ℝ) < (n : ℝ) + 2 := by positivity
    have h1 : 0 < ((n : ℝ) + 1) * rseq n := by have := ih.1; positivity
    have h2 : 0 < (n : ℝ) + 2 := hn
    have h3 : 0 < ((n : ℝ) + 2) * rseq (n + 2) := by rw [h]; linarith [ih.2]
    exact pos_of_mul_pos_right h3 h2.le

lemma rseq_pos (n : ℕ) : 0 < rseq n := (rseq_pos_pair n).1

lemma R_eq_pair (n : ℕ) :
    R n (4 * Complex.I) = Complex.I ^ n * (n.factorial : ℂ) * (rseq n : ℂ) ∧
    R (n + 1) (4 * Complex.I) = Complex.I ^ (n + 1) * ((n + 1).factorial : ℂ) * (rseq (n + 1) : ℂ) := by
  induction n with
  | zero => simp [R, rseq]; ring
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    have key : ((n : ℂ) + 2) * (rseq (n + 1 + 1) : ℂ) = 4 * (rseq (n + 1) : ℂ) + ((n : ℂ) + 1) * (rseq n : ℂ) := by
      have := rseq_two n
      exact_mod_cast this
    have hR : R (n + 2) (4 * Complex.I) =
        4 * Complex.I * R (n + 1) (4 * Complex.I) - (((n + 1 : ℕ) : ℂ) ^ 2) * R n (4 * Complex.I) := rfl
    rw [hR, ih.1, ih.2]
    have hf1 : ((n + 1).factorial : ℂ) = ((n : ℂ) + 1) * (n.factorial : ℂ) := by
      rw [Nat.factorial_succ]; push_cast; ring
    have hf2 : ((n + 1 + 1).factorial : ℂ) = ((n : ℂ) + 2) * (((n : ℂ) + 1) * (n.factorial : ℂ)) := by
      rw [Nat.factorial_succ, Nat.factorial_succ]; push_cast; ring
    rw [hf2, hf1]
    have hI : Complex.I ^ (n + 1 + 1) = - Complex.I ^ n := by
      rw [pow_succ, pow_succ, mul_assoc, Complex.I_mul_I]; ring
    have hI1 : Complex.I ^ (n + 1) = Complex.I ^ n * Complex.I := pow_succ _ _
    rw [hI, hI1]
    push_cast
    linear_combination ((Complex.I ^ n) * ((n : ℂ) + 1) * (n.factorial : ℂ)) * key
      + (4 * Complex.I ^ n * ((n : ℂ) + 1) * (n.factorial : ℂ) * (rseq (n + 1) : ℂ)) * Complex.I_sq

lemma rho_eq (n : ℕ) : rho n = rseq n := by
  have hne : (Complex.I ^ n * (n.factorial : ℂ)) ≠ 0 := by
    have : (n.factorial : ℂ) ≠ 0 := by exact_mod_cast n.factorial_ne_zero
    exact mul_ne_zero (pow_ne_zero _ Complex.I_ne_zero) this
  unfold rho
  rw [(R_eq_pair n).1, mul_comm (Complex.I ^ n * (n.factorial : ℂ)), mul_div_assoc,
    div_self hne, mul_one]
  exact Complex.ofReal_re _

theorem rho_real_pos_proved : RhoRealPosStatement := by
  intro n
  rw [rho_eq]
  exact ⟨(R_eq_pair n).1, rseq_pos n⟩

theorem rho_recurrence_proved : RhoRecurrenceStatement := by
  intro n
  rw [rho_eq, rho_eq, rho_eq]
  exact rseq_two n

lemma g_eq (n : ℕ) : g n = rseq n := by
  have hf : (0 : ℝ) < (n.factorial : ℝ) := by exact_mod_cast n.factorial_pos
  unfold g
  rw [(R_eq_pair n).1, norm_mul, norm_mul, norm_pow, Complex.norm_I, one_pow, one_mul,
    Complex.norm_natCast, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (rseq_pos n)]
  field_simp

lemma rseq_mono_pair (n : ℕ) :
    rseq n ≤ rseq (n + 1) ∧ ((n : ℝ) - 2) * rseq (n + 1) ≤ ((n : ℝ) + 1) * rseq n := by
  induction n with
  | zero => simp [rseq]; norm_num
  | succ n ih =>
    obtain ⟨h1, h2⟩ := ih
    have key := rseq_two n
    have p0 := rseq_pos n
    have p1 := rseq_pos (n + 1)
    have p2 := rseq_pos (n + 2)
    have hn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
    refine ⟨?_, ?_⟩
    · have : ((n : ℝ) + 2) * rseq (n + 1) ≤ ((n : ℝ) + 2) * rseq (n + 2) := by
        rw [key]; nlinarith
      exact le_of_mul_le_mul_left this (by positivity)
    · push_cast
      have : ((n : ℝ) + 2) * (((n : ℝ) + 1 - 2) * rseq (n + 2)) ≤ ((n : ℝ) + 2) * (((n : ℝ) + 1 + 1) * rseq (n + 1)) := by
        have e : ((n : ℝ) + 2) * (((n : ℝ) + 1 - 2) * rseq (n + 2)) =
            ((n : ℝ) - 1) * (4 * rseq (n + 1) + ((n : ℝ) + 1) * rseq n) := by
          rw [← key]; ring
        rw [e]
        nlinarith [mul_nonneg (sq_nonneg (n : ℝ)) (sub_nonneg.2 h1)]
      exact le_of_mul_le_mul_left this (by positivity)

lemma rseq_mono : Monotone rseq := monotone_nat_of_le_succ fun n => (rseq_mono_pair n).1

lemma rseq_ge_pair (n : ℕ) : (n : ℝ) + 1 ≤ rseq n ∧ (n : ℝ) + 2 ≤ rseq (n + 1) := by
  induction n with
  | zero => simp [rseq]; norm_num
  | succ n ih =>
    obtain ⟨h0, h1⟩ := ih
    refine ⟨by push_cast; linarith, ?_⟩
    have key := rseq_two n
    have hn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
    push_cast
    have : ((n : ℝ) + 2) * ((n : ℝ) + 1 + 2) ≤ ((n : ℝ) + 2) * rseq (n + 2) := by
      rw [key]
      nlinarith [mul_le_mul_of_nonneg_left h0 (by positivity : (0 : ℝ) ≤ (n : ℝ) + 1)]
    exact le_of_mul_le_mul_left this (by positivity)

theorem g_monotone_proved : GMonotoneStatement := by
  have : g = rseq := funext g_eq
  unfold GMonotoneStatement
  rw [this]
  exact rseq_mono

theorem g_tendsto_proved : GTendstoStatement := by
  have : g = rseq := funext g_eq
  unfold GTendstoStatement
  rw [this]
  exact tendsto_atTop_mono (fun n => (rseq_ge_pair n).1)
    (tendsto_atTop_add_const_right _ 1 tendsto_natCast_atTop_atTop)

end PcfC10
