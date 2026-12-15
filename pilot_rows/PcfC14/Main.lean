import PcfC14.Conv

/-!
# Theorem C for every `b > 0`: identification of the limit and the sign reduction, Track C14.2

`ε_n(bi)` splits into the real and imaginary coefficients of the bounded continuous functions `-t/(b²+t²)` and
`-b/(b²+t²)` against `R_n`; Bessel's inequality (`PcfC14.coeff_summable`) makes `Σ (‖ε_n‖/n!)²` finite, which together with
`|K_n - L| e_n = L ‖ε_{n+1}‖/(n+1)!`, `Σ e_n² = ∞` and the existence of `lim K_n` gives `lim K_n = L = 1/(b J(b))`.
-/

namespace PcfC14

open MeasureTheory Filter Topology PcfC9 PcfC10 PcfC12
open PcfC11 (Rr Fz Sz Ez)

section Limit

variable {b : ℝ}

lemma Lb_pos (hb : 0 < b) : 0 < Lb b := by
  have := (jb_proved b hb).2
  unfold Lb
  positivity

lemma Y_norm (hb : 0 < b) (n : ℕ) : |Yb b (n + 1)| = Lb b * ‖Ez (n + 1) ((b : ℂ) * Complex.I)‖ := by
  have h := congrArg norm (Y_eq hb (n + 1)).1
  have hL := Lb_pos hb
  simpa [norm_mul, abs_of_pos hL] using h

lemma key_norm (hb : 0 < b) (n : ℕ) :
    |K b 1 n - Lb b| * Q b 1 n = Lb b * ‖Ez (n + 1) ((b : ℂ) * Complex.I)‖ := by
  have hq := Q_ne hb n
  have hqp := (Q_pos hb n).1
  have hY : Yb b (n + 1) = P b 1 n - Lb b * Q b 1 n := rfl
  have h : K b 1 n - Lb b = Yb b (n + 1) / Q b 1 n := by
    rw [hY]
    unfold K
    field_simp
  rw [h, abs_div, abs_of_pos hqp, div_mul_cancel₀ _ hq, Y_norm hb]

noncomputable def f1 (b t : ℝ) : ℝ := -t / (b ^ 2 + t ^ 2)

noncomputable def f2 (b t : ℝ) : ℝ := -b / (b ^ 2 + t ^ 2)

lemma f1_cont (hb : 0 < b) : Continuous (f1 b) := by
  unfold f1
  exact Continuous.div (by fun_prop) (by fun_prop) fun t => by positivity

lemma f2_cont (hb : 0 < b) : Continuous (f2 b) := by
  unfold f2
  exact Continuous.div (by fun_prop) (by fun_prop) fun t => by positivity

lemma f1_bd (hb : 0 < b) (t : ℝ) : |f1 b t| ≤ 1 / b := by
  have hd : 0 < b ^ 2 + t ^ 2 := by positivity
  unfold f1
  rw [abs_div, abs_neg, abs_of_pos hd, div_le_div_iff₀ hd hb]
  nlinarith [sq_nonneg (|t| - b), sq_abs t]

lemma f2_bd (hb : 0 < b) (t : ℝ) : |f2 b t| ≤ 1 / b := by
  have hd : 0 < b ^ 2 + t ^ 2 := by positivity
  unfold f2
  rw [abs_div, abs_neg, abs_of_pos hd, abs_of_pos hb, div_le_div_iff₀ hd hb]
  nlinarith [sq_nonneg t]

lemma Ez_integrand (hb : 0 < b) (n : ℕ) (t : ℝ) :
    R n (t : ℂ) / ((b : ℂ) * Complex.I - (t : ℂ)) * (weight t : ℂ)
      = ((weight t * (f1 b t * Rr n t) : ℝ) : ℂ) + Complex.I * ((weight t * (f2 b t * Rr n t) : ℝ) : ℂ) := by
  have hb2 : ((b : ℂ) ^ 2 + (t : ℂ) ^ 2) ≠ 0 := by
    have : (b ^ 2 + t ^ 2 : ℝ) ≠ 0 := by positivity
    exact_mod_cast this
  have e : R n (t : ℂ) / ((b : ℂ) * Complex.I - (t : ℂ))
      = R n (t : ℂ) * (1 / ((b : ℂ) * Complex.I - (t : ℂ))) := div_eq_mul_one_div _ _
  rw [e, kernel_eq_b hb t, PcfC11.R_eq_Rr]
  unfold f1 f2
  push_cast
  field_simp
  ring

lemma Ez_split (hb : 0 < b) (n : ℕ) :
    Ez n ((b : ℂ) * Complex.I)
      = ((∫ x, f1 b x * Rr n x ∂wmeas : ℝ) : ℂ) + Complex.I * ((∫ x, f2 b x * Rr n x ∂wmeas : ℝ) : ℂ) := by
  have hi1 : Integrable (fun x => weight x * (f1 b x * Rr n x)) :=
    (integrable_wmeas _).1 (bdd_int (f1_cont hb) (f1_bd hb) (rr_int n))
  have hi2 : Integrable (fun x => weight x * (f2 b x * Rr n x)) :=
    (integrable_wmeas _).1 (bdd_int (f2_cont hb) (f2_bd hb) (rr_int n))
  have hc1 : Integrable (fun x : ℝ => ((weight x * (f1 b x * Rr n x) : ℝ) : ℂ)) := hi1.ofReal
  have hc2 : Integrable (fun x : ℝ => Complex.I * ((weight x * (f2 b x * Rr n x) : ℝ) : ℂ)) :=
    hi2.ofReal.const_mul Complex.I
  have hf : (fun t : ℝ => R n (t : ℂ) / ((b : ℂ) * Complex.I - (t : ℂ)) * (weight t : ℂ))
      = fun t => ((weight t * (f1 b t * Rr n t) : ℝ) : ℂ) + Complex.I * ((weight t * (f2 b t * Rr n t) : ℝ) : ℂ) :=
    funext (Ez_integrand hb n)
  unfold Ez
  rw [hf, integral_add hc1 hc2, integral_const_mul,
    integral_complex_ofReal, integral_complex_ofReal, integral_wmeas, integral_wmeas]

lemma Ez_norm_sq (hb : 0 < b) (n : ℕ) :
    ‖Ez n ((b : ℂ) * Complex.I)‖ ^ 2
      = (∫ x, f1 b x * Rr n x ∂wmeas) ^ 2 + (∫ x, f2 b x * Rr n x ∂wmeas) ^ 2 := by
  rw [Ez_split hb n, Complex.sq_norm, Complex.normSq_apply]
  simp
  ring

lemma c_sq_summable (hb : 0 < b) :
    Summable (fun n : ℕ => (‖Ez (n + 1) ((b : ℂ) * Complex.I)‖ / ((n + 1).factorial : ℝ)) ^ 2) := by
  have h3 := (coeff_summable (f1_cont hb) (f1_bd hb)).add (coeff_summable (f2_cont hb) (f2_bd hb))
  have h4 : Summable (fun n : ℕ => (‖Ez n ((b : ℂ) * Complex.I)‖ / (n.factorial : ℝ)) ^ 2) := by
    refine h3.congr fun n => ?_
    have e := Ez_norm_sq hb n
    rw [div_pow, div_pow, div_pow, ← add_div, e]
  exact (summable_nat_add_iff 1).2 h4

theorem K_limit (hb : 0 < b) : Tendsto (K b 1) atTop (𝓝 (Lb b)) := by
  obtain ⟨l, hl⟩ := K_conv hb
  by_contra hne
  have hlL : l ≠ Lb b := by
    rintro rfl
    exact hne hl
  have hLpos := Lb_pos hb
  obtain ⟨δ, hδ⟩ : ∃ δ, δ = |l - Lb b| := ⟨_, rfl⟩
  have hδpos : 0 < δ := hδ ▸ abs_pos.2 (sub_ne_zero.2 hlL)
  have hev : ∀ᶠ n in atTop, δ / 2 < |K b 1 n - Lb b| := by
    have h : Tendsto (fun n => |K b 1 n - Lb b|) atTop (𝓝 |l - Lb b|) := (hl.sub_const _).abs
    exact h.eventually (lt_mem_nhds (by rw [← hδ]; linarith))
  have hsum := c_sq_summable hb
  have hbound : ∀ᶠ n in atTop, ‖ee b n ^ 2‖
      ≤ (2 * Lb b / δ) ^ 2 * (‖Ez (n + 1) ((b : ℂ) * Complex.I)‖ / ((n + 1).factorial : ℝ)) ^ 2 := by
    filter_upwards [hev] with n hn
    have hk := key_norm hb n
    have hep := ee_pos hb n
    have h1 : |K b 1 n - Lb b| * ee b n
        = Lb b * (‖Ez (n + 1) ((b : ℂ) * Complex.I)‖ / ((n + 1).factorial : ℝ)) := by
      unfold ee
      rw [← mul_div_assoc, hk, mul_div_assoc]
    have h2 : δ / 2 * ee b n ≤ |K b 1 n - Lb b| * ee b n := mul_le_mul_of_nonneg_right hn.le hep.le
    have hle : ee b n ≤ 2 * Lb b / δ
        * (‖Ez (n + 1) ((b : ℂ) * Complex.I)‖ / ((n + 1).factorial : ℝ)) := by
      rw [div_mul_eq_mul_div, le_div_iff₀ hδpos]
      linarith
    rw [Real.norm_of_nonneg (sq_nonneg _), ← mul_pow]
    exact pow_le_pow_left₀ hep.le hle 2
  exact ee_not_summable hb
    (Summable.of_norm_bounded_eventually (hsum.mul_left ((2 * Lb b / δ) ^ 2))
      (by rwa [Nat.cofinite_eq_atTop]))

end Limit

section Sign

variable {b : ℝ}

lemma sign_pair_b (s : ℝ) (hs : s ^ 2 = 1) (n : ℕ) :
    (P b s n = s ^ (n + 1) * P b 1 n ∧ Q b s n = s ^ n * Q b 1 n) ∧
      (P b s (n + 1) = s ^ (n + 2) * P b 1 (n + 1) ∧ Q b s (n + 1) = s ^ (n + 1) * Q b 1 (n + 1)) := by
  induction n with
  | zero =>
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
    · rw [Pb_zero, Pb_zero]; ring
    · rw [Qb_zero, Qb_zero]; ring
    · rw [Pb_one, Pb_one]; linear_combination (-1 : ℝ) * hs
    · rw [Qb_one, Qb_one]; ring
  | succ n ih =>
    obtain ⟨ih1, ih2⟩ := ih
    refine ⟨ih2, ?_, ?_⟩
    · show P b s (n + 1 + 1) = s ^ (n + 3) * P b 1 (n + 1 + 1)
      have e : s ^ (n + 3) = s ^ (n + 1) := by
        calc s ^ (n + 3) = s ^ (n + 1) * s ^ 2 := by ring
          _ = s ^ (n + 1) := by rw [hs, mul_one]
      rw [P_rec, P_rec, ih2.1, ih1.1, e]
      have e2 : s ^ (n + 2) = s ^ (n + 1) * s := by ring
      rw [e2]
      linear_combination (b * s ^ (n + 1) * P b 1 (n + 1)) * hs
    · show Q b s (n + 1 + 1) = s ^ (n + 2) * Q b 1 (n + 1 + 1)
      have e : s ^ (n + 2) = s ^ n := by
        calc s ^ (n + 2) = s ^ n * s ^ 2 := by ring
          _ = s ^ n := by rw [hs, mul_one]
      rw [Q_rec, Q_rec, ih2.2, ih1.2, e]
      have e2 : s ^ (n + 1) = s ^ n * s := by ring
      rw [e2]
      linear_combination (b * s ^ n * Q b 1 (n + 1)) * hs

end Sign

theorem theorem_cb_proved : TheoremCbStatement := by
  intro b hb s hs
  have hs2 : s ^ 2 = 1 := by rcases hs with rfl | rfl <;> norm_num
  have hs0 : s ≠ 0 := by
    rintro rfl
    norm_num at hs2
  have hQ : ∀ n, Q b s n = s ^ n * Q b 1 n := fun n => (sign_pair_b s hs2 n).1.2
  have hP : ∀ n, P b s n = s ^ (n + 1) * P b 1 n := fun n => (sign_pair_b s hs2 n).1.1
  have hK : ∀ n, K b s n = s * K b 1 n := by
    intro n
    unfold K
    rw [hP, hQ]
    calc s ^ (n + 1) * P b 1 n / (s ^ n * Q b 1 n) = s ^ n * (s * P b 1 n) / (s ^ n * Q b 1 n) := by
          congr 1; ring
      _ = s * P b 1 n / Q b 1 n := mul_div_mul_left _ _ (pow_ne_zero n hs0)
      _ = s * (P b 1 n / Q b 1 n) := mul_div_assoc _ _ _
  refine ⟨fun n => ?_, ?_⟩
  · rw [hQ]
    exact mul_ne_zero (pow_ne_zero n hs0) (Q_ne hb n)
  · have h := (K_limit hb).const_mul s
    have e : (fun n : ℕ => K b s n) = fun n => s * K b 1 n := funext hK
    rw [e]
    have e2 : s * Lb b = s / (b * Jb b) := by
      unfold Lb
      ring
    rwa [e2] at h

end PcfC14
