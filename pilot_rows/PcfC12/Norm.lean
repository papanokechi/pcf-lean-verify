import PcfC12.Mean

/-!
# The norm fact of Lemma B (C12.4): `⟨R_n²⟩ = (n!)²`

Put `M(n, m) = ∫ R_n R_m dw`. The mean fact is `M(n, 0) = δ_{n0}`. With `t R_n = R_{n+1} + n² R_{n-1}` (for `n = 0` the second
term vanishes) and `R_{m+2} = t R_{m+1} - (m+1)² R_m` one gets
`M(n, m+2) = M(n+1, m+1) + n² M(n-1, m+1) - (m+1)² M(n, m)` and `M(n, 1) = M(n+1, 0) + n² M(n-1, 0)`.
By induction on `m` these give `M(n, m) = δ_{nm} (n!)²`. All integrals are polynomial integrals against `wmeas`, integrable by the
strip results of `PcfC12.Mean`.
-/

namespace PcfC12

open MeasureTheory ProbabilityTheory Filter Topology PcfC9 PcfC10 PcfC11

lemma int_of_poly (f : ℝ → ℝ) (h : ∃ p : Polynomial ℝ, ∀ x, f x = p.eval x) : Integrable f wmeas := by
  obtain ⟨p, hp⟩ := h
  have h0 := (poly_pack p 0 (by simp; positivity)).1
  have e : f = fun x => p.eval x * Real.exp (0 * x) := by
    funext x
    simp [hp]
  rw [e]
  exact h0

lemma rr_mul_int (n m : ℕ) : Integrable (fun x : ℝ => Rr n x * Rr m x) wmeas := by
  obtain ⟨p, hp⟩ := (Rr_poly n).1
  obtain ⟨q, hq⟩ := (Rr_poly m).1
  exact int_of_poly _ ⟨p * q, fun x => by simp [hp, hq]⟩

lemma rr_xmul_int (n m : ℕ) : Integrable (fun x : ℝ => x * Rr n x * Rr m x) wmeas := by
  obtain ⟨p, hp⟩ := (Rr_poly n).1
  obtain ⟨q, hq⟩ := (Rr_poly m).1
  exact int_of_poly _ ⟨Polynomial.X * p * q, fun x => by simp [hp, hq]⟩

noncomputable def MM (n m : ℕ) : ℝ := ∫ x, Rr n x * Rr m x ∂wmeas

lemma x_Rr (n : ℕ) (x : ℝ) : x * Rr n x = Rr (n + 1) x + ((n : ℝ) ^ 2) * Rr (n - 1) x := by
  cases n with
  | zero => simp [Rr]
  | succ k =>
    rw [show Rr (k + 1 + 1) x = x * Rr (k + 1) x - (((k + 1 : ℕ) : ℝ) ^ 2) * Rr k x from rfl]
    simp only [Nat.add_sub_cancel]
    ring

lemma MM_x (n m : ℕ) :
    ∫ x, x * Rr n x * Rr m x ∂wmeas = MM (n + 1) m + ((n : ℝ) ^ 2) * MM (n - 1) m := by
  unfold MM
  rw [← integral_const_mul, ← integral_add (rr_mul_int _ _) ((rr_mul_int _ _).const_mul _)]
  refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
  dsimp only
  rw [x_Rr n x]
  ring

lemma MM_rec (n m : ℕ) :
    MM n (m + 2) = MM (n + 1) (m + 1) + ((n : ℝ) ^ 2) * MM (n - 1) (m + 1)
      - (((m + 1 : ℕ) : ℝ) ^ 2) * MM n m := by
  have h : MM n (m + 2) = (∫ x, x * Rr n x * Rr (m + 1) x ∂wmeas) - (((m + 1 : ℕ) : ℝ) ^ 2) * MM n m := by
    unfold MM
    rw [← integral_const_mul, ← integral_sub (rr_xmul_int n (m + 1)) ((rr_mul_int n m).const_mul _)]
    refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
    dsimp only
    rw [show Rr (m + 2) x = x * Rr (m + 1) x - (((m + 1 : ℕ) : ℝ) ^ 2) * Rr m x from rfl]
    ring
  rw [h, MM_x]

lemma MM_one (n : ℕ) : MM n 1 = MM (n + 1) 0 + ((n : ℝ) ^ 2) * MM (n - 1) 0 := by
  rw [← MM_x]
  unfold MM
  refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
  dsimp only
  have h0 : Rr 0 x = 1 := by simp [Rr]
  have h1 : Rr 1 x = x := by simp [Rr]
  rw [h0, h1]
  ring

lemma MM_zero (n : ℕ) : MM n 0 = if n = 0 then 1 else 0 := by
  rw [← mean_real n]
  unfold MM
  rw [integral_wmeas]
  refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
  dsimp only
  have h0 : Rr 0 x = 1 := by simp [Rr]
  rw [h0]
  ring

lemma MM_all (m : ℕ) : ∀ n : ℕ,
    (MM n m = if n = m then ((n.factorial : ℝ)) ^ 2 else 0) ∧
    (MM n (m + 1) = if n = m + 1 then (((m + 1).factorial : ℝ)) ^ 2 else 0) := by
  induction m with
  | zero =>
    intro n
    refine ⟨?_, ?_⟩
    · rw [MM_zero n]
      by_cases h : n = 0
      · subst h
        simp
      · simp [h]
    · rcases n with _ | _ | k
      · simp [MM_one, MM_zero]
      · simp [MM_one, MM_zero]
      · simp [MM_one, MM_zero]
  | succ m ih =>
    intro n
    refine ⟨?_, ?_⟩
    · rw [(ih n).2]
      by_cases h : n = m + 1 <;> simp [h]
    · have h1 := (ih (n + 1)).2
      have h2 := (ih (n - 1)).2
      have h3 := (ih n).1
      rw [show m + 1 + 1 = m + 2 from rfl, MM_rec, h1, h2, h3]
      by_cases hnm : n = m
      · have hA : n + 1 = m + 1 := by omega
        have hB : ¬ (n - 1 = m + 1) := by omega
        have hT : ¬ (n = m + 2) := by omega
        rw [if_pos hA, if_neg hB, if_pos hnm, if_neg hT]
        subst hnm
        push_cast [Nat.factorial_succ]
        ring
      · by_cases hn2 : n = m + 2
        · have hA : ¬ (n + 1 = m + 1) := by omega
          have hB : n - 1 = m + 1 := by omega
          rw [if_neg hA, if_pos hB, if_neg hnm, if_pos hn2]
          subst hn2
          push_cast [Nat.factorial_succ]
          ring
        · have hA : ¬ (n + 1 = m + 1) := by omega
          have hB : ¬ (n - 1 = m + 1) := by omega
          rw [if_neg hA, if_neg hB, if_neg hnm, if_neg hn2]
          simp

lemma norm_real (n : ℕ) : ∫ t : ℝ, Rr n t * Rr n t * weight t = ((n.factorial : ℝ)) ^ 2 := by
  have h := (MM_all n n).1
  rw [if_pos rfl] at h
  rw [← h]
  unfold MM
  rw [integral_wmeas]
  refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
  dsimp only
  ring

theorem lemma_b_norm_proved : LemmaBNormStatement := by
  intro n
  have e : (fun t : ℝ => R n (t : ℂ) * R n (t : ℂ) * (weight t : ℂ))
      = fun t => ((Rr n t * Rr n t * weight t : ℝ) : ℂ) := by
    funext t
    rw [R_eq_Rr]
    push_cast
    rfl
  have hi : Integrable (fun t : ℝ => Rr n t * Rr n t * weight t) := by
    have h := (integrable_wmeas (fun x => Rr n x * Rr n x)).1 (rr_mul_int n n)
    refine h.congr (Filter.Eventually.of_forall fun x => ?_)
    dsimp only
    ring
  rw [e]
  refine ⟨hi.ofReal, ?_⟩
  rw [integral_complex_ofReal, norm_real]
  push_cast
  rfl

end PcfC12
