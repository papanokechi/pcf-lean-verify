import PcfC14.Jb
import PcfC14.Seq
import PcfC14.Bessel
import PcfC12.MeanNorm

/-!
# Theorem C for every `b > 0`, Track C14.2

Route (`s = 1`, then the sign reduction): with `z = b i`, `F(z) = -i b J(b)`, `L = 1 / (b J(b))` and `ε_n = ⟨R_n/(z - t)⟩`,
the real number `Y_{n+1} = P_n - L Q_n` satisfies `i^{n+1} Y_{n+1} = i L ε_{n+1}`, so `|K_n - L| e_n = L ‖ε_{n+1}‖ / (n+1)!`
with `e_n = Q_n / (n+1)!`. Bessel's inequality makes `Σ (‖ε_n‖ / n!)²` finite; `Σ e_n² = ∞` (C14 `Seq`) and the existence of
`lim K_n` (Leibniz) then force `lim K_n = L`.
-/

namespace PcfC14

open MeasureTheory Filter Topology PcfC9 PcfC10 PcfC12
open PcfC11 (Rr Fz Sz Ez)

variable {b : ℝ}

noncomputable def Lb (b : ℝ) : ℝ := 1 / (b * Jb b)

noncomputable def Yb (b : ℝ) (m : ℕ) : ℝ := yAux b 1 1 (b * 1) m - Lb b * yAux b 1 0 1 m

lemma kernel_eq_b (hb : 0 < b) (t : ℝ) :
    1 / ((b : ℂ) * Complex.I - (t : ℂ))
      = (-((b : ℂ) * Complex.I) - (t : ℂ)) / ((b : ℂ) ^ 2 + (t : ℂ) ^ 2) := by
  have hz : ((b : ℂ) * Complex.I).im ≠ 0 := by simp [hb.ne']
  have hne := PcfC11.z_sub_ne _ hz t
  have hb2 : ((b : ℂ) ^ 2 + (t : ℂ) ^ 2) ≠ 0 := by
    have : (b ^ 2 + t ^ 2 : ℝ) ≠ 0 := by positivity
    exact_mod_cast this
  have h : ((b : ℂ) * Complex.I - (t : ℂ)) * (-((b : ℂ) * Complex.I) - (t : ℂ))
      = (b : ℂ) ^ 2 + (t : ℂ) ^ 2 := by
    linear_combination (-(b : ℂ) ^ 2) * Complex.I_sq
  rw [div_eq_div_iff hne hb2]
  linear_combination (-1 : ℂ) * h

lemma f_value_b (hb : 0 < b) : Fz ((b : ℂ) * Complex.I) = -((b : ℂ) * Complex.I) * (Jb b : ℂ) := by
  have hz : ((b : ℂ) * Complex.I).im ≠ 0 := by simp [hb.ne']
  have hF := PcfC11.kernel_weight_integrable _ hz
  have ha : Integrable (fun t : ℝ => ((weight t / (b ^ 2 + t ^ 2) : ℝ) : ℂ)) :=
    (weight_div_integrable_b hb).ofReal
  have hfe : ∀ t : ℝ, 1 / ((b : ℂ) * Complex.I - (t : ℂ)) * (weight t : ℂ)
      = (-((b : ℂ) * Complex.I)) * ((weight t / (b ^ 2 + t ^ 2) : ℝ) : ℂ)
        - ((t * (weight t / (b ^ 2 + t ^ 2)) : ℝ) : ℂ) := by
    intro t
    rw [kernel_eq_b hb t]
    push_cast
    ring
  have ho : Integrable (fun t : ℝ => ((t * (weight t / (b ^ 2 + t ^ 2)) : ℝ) : ℂ)) := by
    have h := (ha.const_mul (-((b : ℂ) * Complex.I))).sub hF
    refine h.congr (Filter.Eventually.of_forall fun t => ?_)
    simp only [Pi.sub_apply]
    rw [hfe]
    ring
  have hodd : ∫ t : ℝ, ((t * (weight t / (b ^ 2 + t ^ 2)) : ℝ) : ℂ) = 0 := by
    rw [integral_complex_ofReal]
    have h : ∫ t : ℝ, (-t) * (weight (-t) / (b ^ 2 + (-t) ^ 2)) = ∫ t : ℝ, t * (weight t / (b ^ 2 + t ^ 2)) :=
      integral_neg_eq_self (fun t : ℝ => t * (weight t / (b ^ 2 + t ^ 2))) volume
    have h2 : (fun t : ℝ => (-t) * (weight (-t) / (b ^ 2 + (-t) ^ 2)))
        = fun t => -(t * (weight t / (b ^ 2 + t ^ 2))) := by
      funext t
      rw [weight_even]
      ring
    rw [h2, integral_neg] at h
    have h0 : ∫ t : ℝ, t * (weight t / (b ^ 2 + t ^ 2)) = 0 := by linarith
    rw [h0]
    simp
  unfold Fz
  rw [funext hfe, integral_sub (ha.const_mul _) ho, integral_const_mul, hodd, integral_complex_ofReal]
  unfold Jb
  ring

lemma eps_rec (hb : 0 < b) (n : ℕ) :
    Ez (n + 2) ((b : ℂ) * Complex.I)
      = ((b : ℂ) * Complex.I) * Ez (n + 1) ((b : ℂ) * Complex.I)
        - (((n + 1 : ℕ) : ℂ) ^ 2) * Ez n ((b : ℂ) * Complex.I) := by
  have hz : ((b : ℂ) * Complex.I).im ≠ 0 := by simp [hb.ne']
  obtain ⟨_, _, hrec⟩ := s_recurrence_of_mean lemma_b_mean_proved _ hz
  have e : ∀ n : ℕ, Ez n ((b : ℂ) * Complex.I)
      = R n ((b : ℂ) * Complex.I) * Fz ((b : ℂ) * Complex.I) - Sz n ((b : ℂ) * Complex.I) :=
    fun n => ((PcfC11.error_identity_proved n _ hz).2.2.2).symm
  rw [e (n + 2), e (n + 1), e n, hrec n, PcfC11.R_rec n]
  ring

lemma eps_zero (hb : 0 < b) : Ez 0 ((b : ℂ) * Complex.I) = Fz ((b : ℂ) * Complex.I) := by
  have hz : ((b : ℂ) * Complex.I).im ≠ 0 := by simp [hb.ne']
  obtain ⟨h0, _, _⟩ := s_recurrence_of_mean lemma_b_mean_proved _ hz
  rw [← sub_zero (Fz _), ← h0, ← ((PcfC11.error_identity_proved 0 _ hz).2.2.2)]
  simp [R]

lemma eps_one (hb : 0 < b) :
    Ez 1 ((b : ℂ) * Complex.I) = ((b : ℂ) * Complex.I) * Fz ((b : ℂ) * Complex.I) - 1 := by
  have hz : ((b : ℂ) * Complex.I).im ≠ 0 := by simp [hb.ne']
  obtain ⟨_, h1, _⟩ := s_recurrence_of_mean lemma_b_mean_proved _ hz
  rw [← ((PcfC11.error_identity_proved 1 _ hz).2.2.2), h1]
  simp [R]

lemma Yb_rec (m : ℕ) : Yb b (m + 2) = b * Yb b (m + 1) + (((m + 1 : ℕ) : ℝ) ^ 2) * Yb b m := by
  simp only [Yb, yAux]
  ring

lemma Y_eq (hb : 0 < b) (m : ℕ) :
    Complex.I ^ m * ((Yb b m : ℝ) : ℂ) = Complex.I * (Lb b : ℂ) * Ez m ((b : ℂ) * Complex.I) ∧
      Complex.I ^ (m + 1) * ((Yb b (m + 1) : ℝ) : ℂ)
        = Complex.I * (Lb b : ℂ) * Ez (m + 1) ((b : ℂ) * Complex.I) := by
  have hJ := (jb_proved b hb).2
  have hLJ : (Lb b : ℂ) * ((b : ℂ) * (Jb b : ℂ)) = 1 := by
    have : Lb b * (b * Jb b) = 1 := one_div_mul_cancel (by positivity)
    exact_mod_cast this
  have hI := Complex.I_sq
  induction m with
  | zero =>
    refine ⟨?_, ?_⟩
    · rw [eps_zero hb, f_value_b hb]
      simp only [Yb, yAux, pow_zero, mul_zero, sub_zero, Complex.ofReal_one, one_mul]
      linear_combination (Complex.I ^ 2) * hLJ + hI
    · rw [eps_one hb, f_value_b hb]
      simp only [Yb, yAux, zero_add, pow_one, mul_one, Complex.ofReal_sub, mul_zero, add_zero]
      push_cast
      linear_combination (Complex.I * (b : ℂ) * Complex.I ^ 2) * hLJ + (Complex.I * (b : ℂ)) * hI
  | succ m ih =>
    refine ⟨ih.2, ?_⟩
    rw [Yb_rec, eps_rec hb]
    push_cast
    linear_combination (Complex.I * (b : ℂ)) * ih.2 - (((m : ℂ) + 1) ^ 2) * ih.1
      + (((m : ℂ) + 1) ^ 2 * Complex.I ^ m * (Yb b m : ℂ)) * hI

end PcfC14
