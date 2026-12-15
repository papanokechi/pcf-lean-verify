import Mathlib.Analysis.PSeries

/-!
# Decay of the error ratio

`q` grows by `q_{k+2} = b q_{k+1} + A_k q_k`; `u` is a positive solution of the sign-changed recurrence
`u_{k+2} = A_k u_k - b u_{k+1}`. If `A_{k+1} ≤ (C (k+1))²` then `u_k / q_k → 0`. The Casoratian
`W_k = u_k q_{k+1} + u_{k+1} q_k` satisfies `W_{k+1} = A_k W_k`, and `h_k = q_k q_{k+1} / W_k` grows at least like a harmonic sum.
-/

namespace Pilot

open Filter Topology

section
variable {A q u : ℕ → ℝ} {b C : ℝ}

/-- Casoratian of `q` and the sign-changed solution -/
def W (q u : ℕ → ℝ) (k : ℕ) : ℝ := u k * q (k + 1) + u (k + 1) * q k

noncomputable def hh (q u : ℕ → ℝ) (k : ℕ) : ℝ := q k * q (k + 1) / W q u k

lemma W_pos (hq : ∀ k, 0 < q k) (hu : ∀ k, 0 < u k) (k : ℕ) : 0 < W q u k := by
  have := hq k; have := hq (k + 1); have := hu k; have := hu (k + 1)
  unfold W; positivity

lemma W_succ (hqr : ∀ k, q (k + 2) = b * q (k + 1) + A k * q k) (hur : ∀ k, u (k + 2) = A k * u k - b * u (k + 1)) (k : ℕ) :
    W q u (k + 1) = A k * W q u k := by
  unfold W
  rw [show k + 1 + 1 = k + 2 from rfl, hqr, hur]
  ring

lemma hh_succ (hA : ∀ k, 0 < A k) (hq : ∀ k, 0 < q k) (hu : ∀ k, 0 < u k)
    (hqr : ∀ k, q (k + 2) = b * q (k + 1) + A k * q k) (hur : ∀ k, u (k + 2) = A k * u k - b * u (k + 1)) (k : ℕ) :
    hh q u (k + 1) = hh q u k + b * q (k + 1) ^ 2 / (A k * W q u k) := by
  have h1 := (W_pos hq hu k).ne'
  have h2 := (hA k).ne'
  unfold hh
  rw [W_succ hqr hur, show k + 1 + 1 = k + 2 from rfl, hqr]
  field_simp
  ring

lemma hh_two (hb : 0 < b) (hC : 0 < C) (hA : ∀ k, 0 < A k) (hAC : ∀ k : ℕ, A (k + 1) ≤ (C * ((k : ℝ) + 1)) ^ 2)
    (hq : ∀ k, 0 < q k) (hu : ∀ k, 0 < u k)
    (hqr : ∀ k, q (k + 2) = b * q (k + 1) + A k * q k) (hur : ∀ k, u (k + 2) = A k * u k - b * u (k + 1)) (k : ℕ) :
    hh q u k + 2 * b * hh q u k / (C * ((k : ℝ) + 1)) ≤ hh q u (k + 2) := by
  have hW := W_pos hq hu k
  have hA0 := hA k
  have hA1 := hA (k + 1)
  have hq0 := hq k
  have hq1 := hq (k + 1)
  have hq2 := hq (k + 2)
  have hc : 0 < C * ((k : ℝ) + 1) := by positivity
  rw [show k + 2 = (k + 1) + 1 from rfl, hh_succ hA hq hu hqr hur (k + 1), hh_succ hA hq hu hqr hur k, W_succ hqr hur, add_assoc]
  have key : 2 * (A k * q k) * q (k + 1) / (C * ((k : ℝ) + 1)) ≤ q (k + 1) ^ 2 + q (k + 2) ^ 2 / A (k + 1) := by
    have h1 : (q (k + 2) / (C * ((k : ℝ) + 1))) ^ 2 ≤ q (k + 2) ^ 2 / A (k + 1) := by
      rw [div_pow]
      exact div_le_div_of_nonneg_left (by positivity) hA1 (hAC k)
    have h2 : A k * q k ≤ q (k + 2) := by rw [hqr]; nlinarith [mul_pos hb hq1]
    have h3 : 2 * (A k * q k) * q (k + 1) / (C * ((k : ℝ) + 1)) ≤ 2 * q (k + 1) * (q (k + 2) / (C * ((k : ℝ) + 1))) := by
      rw [← mul_div_assoc]
      refine div_le_div_of_nonneg_right ?_ hc.le
      nlinarith [mul_le_mul_of_nonneg_right h2 hq1.le]
    nlinarith [sq_nonneg (q (k + 1) - q (k + 2) / (C * ((k : ℝ) + 1)))]
  have e1 : 2 * b * hh q u k / (C * ((k : ℝ) + 1))
      = b / (A k * W q u k) * (2 * (A k * q k) * q (k + 1) / (C * ((k : ℝ) + 1))) := by
    unfold hh
    field_simp
  have e2 : b * q (k + 1) ^ 2 / (A k * W q u k) + b * q (k + 1 + 1) ^ 2 / (A (k + 1) * (A k * W q u k))
      = b / (A k * W q u k) * (q (k + 1) ^ 2 + q (k + 2) ^ 2 / A (k + 1)) := by
    field_simp
  rw [e1, e2]
  gcongr

theorem decay (hb : 0 < b) (hC : 0 < C) (hA : ∀ k, 0 < A k) (hAC : ∀ k : ℕ, A (k + 1) ≤ (C * ((k : ℝ) + 1)) ^ 2)
    (hq : ∀ k, 0 < q k) (hu : ∀ k, 0 < u k)
    (hqr : ∀ k, q (k + 2) = b * q (k + 1) + A k * q k) (hur : ∀ k, u (k + 2) = A k * u k - b * u (k + 1)) :
    Tendsto (fun k => u k / q k) atTop (𝓝 0) := by
  have hpos : ∀ k, 0 < hh q u k := fun k => div_pos (mul_pos (hq k) (hq (k + 1))) (W_pos hq hu k)
  have hmono : Monotone (hh q u) := monotone_nat_of_le_succ fun k => by
    rw [hh_succ hA hq hu hqr hur]
    have := hA k; have := W_pos hq hu k
    exact le_add_of_nonneg_right (by positivity)
  have hlow : ∀ k : ℕ, hh q u 0 * (b / C) * ∑ j ∈ Finset.range k, 1 / ((j : ℝ) + 1) ≤ hh q u (2 * k) := by
    intro k
    induction k with
    | zero => simpa using (hpos 0).le
    | succ k ih =>
      rw [Finset.sum_range_succ, mul_add]
      refine le_trans ?_ (hh_two hb hC hA hAC hq hu hqr hur (2 * k))
      refine add_le_add ih ?_
      have h0 : hh q u 0 ≤ hh q u (2 * k) := hmono (Nat.zero_le _)
      have e : hh q u 0 * (b / C) * (1 / ((k : ℝ) + 1)) = 2 * b * hh q u 0 / (C * (2 * ((k : ℝ) + 1))) := by
        field_simp
      rw [e]
      have : C * (((2 * k : ℕ) : ℝ) + 1) ≤ C * (2 * ((k : ℝ) + 1)) := by
        push_cast
        nlinarith
      have h1 : 0 ≤ 2 * b * hh q u (2 * k) := mul_nonneg (by positivity) (hpos _).le
      gcongr
  have hinf : Tendsto (hh q u) atTop atTop := by
    refine tendsto_atTop_of_monotone_of_subseq (φ := fun k : ℕ => 2 * k) (l := atTop) hmono ?_
    exact tendsto_atTop_mono hlow
      (Real.tendsto_sum_range_one_div_nat_succ_atTop.const_mul_atTop (mul_pos (hpos 0) (div_pos hb hC)))
  refine squeeze_zero (fun k => (div_pos (hu k) (hq k)).le) (fun k => ?_) hinf.inv_tendsto_atTop
  have h1 := hq k; have h2 := hq (k + 1); have h3 := hu k; have h4 := hu (k + 1)
  have e : (hh q u)⁻¹ k = u k / q k + u (k + 1) / q (k + 1) := by
    simp only [Pi.inv_apply, hh, W]
    field_simp
  rw [e]
  exact le_add_of_nonneg_right (by positivity)

end

end Pilot
