import PcfC12.Statements
import PcfC9.Weights
import PcfC11.Cond
import Mathlib.Probability.Moments.MGFAnalytic

/-!
# The mean fact of Lemma B (C12.3): `⟨R_n⟩ = δ_{n0}`

For `|a| < π/2` put `W_n(a) = ∫ R_n(t) e^{a t} w(t) dt`. The moment generating function of `w` is `1 / cos a`, and its
derivative in `a` is the integral against `t e^{a t} w`, so the recurrence `R_{n+2} = t R_{n+1} - (n+1)² R_n` gives
`W_{n+2} = W_{n+1}' - (n+1)² W_n`. The closed form `uu n a = n! sin^n a / cos^{n+1} a` satisfies the same recurrence and
the same two initial values, so `W_n = uu n` on the strip, and `uu n 0 = δ_{n0}`.
-/

namespace PcfC12

open MeasureTheory ProbabilityTheory Filter Topology PcfC9 PcfC10 PcfC11

lemma mem_int {a : ℝ} (ha : |a| < Real.pi / 2) : a ∈ interior (integrableExpSet id wmeas) := by
  have h : Set.Ioo (-(Real.pi / 2)) (Real.pi / 2) ⊆ interior (integrableExpSet id wmeas) :=
    isOpen_Ioo.subset_interior_iff.2 strip_subset
  exact h (abs_lt.1 ha)

lemma ev_strip {a : ℝ} (ha : |a| < Real.pi / 2) : ∀ᶠ b in 𝓝 a, |b| < Real.pi / 2 :=
  (isOpen_lt continuous_abs continuous_const).mem_nhds ha

lemma mon_int {a : ℝ} (ha : |a| < Real.pi / 2) (k : ℕ) :
    Integrable (fun x : ℝ => x ^ k * Real.exp (a * x)) wmeas :=
  integrable_pow_mul_exp_of_mem_interior_integrableExpSet (X := id) (mem_int ha) k

lemma mon_deriv {a : ℝ} (ha : |a| < Real.pi / 2) (k : ℕ) :
    HasDerivAt (fun b : ℝ => ∫ x, x ^ k * Real.exp (b * x) ∂wmeas)
      (∫ x, x ^ (k + 1) * Real.exp (a * x) ∂wmeas) a :=
  hasDerivAt_integral_pow_mul_exp_real (X := id) (μ := wmeas) (mem_int ha) k

lemma poly_pack (p : Polynomial ℝ) : ∀ a : ℝ, |a| < Real.pi / 2 →
    Integrable (fun x : ℝ => p.eval x * Real.exp (a * x)) wmeas ∧
    HasDerivAt (fun b : ℝ => ∫ x, p.eval x * Real.exp (b * x) ∂wmeas)
      (∫ x, x * p.eval x * Real.exp (a * x) ∂wmeas) a ∧
    Integrable (fun x : ℝ => x * p.eval x * Real.exp (a * x)) wmeas := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
    intro a ha
    obtain ⟨hp1, hp2, hp3⟩ := hp a ha
    obtain ⟨hq1, hq2, hq3⟩ := hq a ha
    refine ⟨?_, ?_, ?_⟩
    · refine (hp1.add hq1).congr (Filter.Eventually.of_forall fun x => ?_)
      simp only [Polynomial.eval_add, Pi.add_apply]
      ring
    · have e : (fun b : ℝ => ∫ x, (p + q).eval x * Real.exp (b * x) ∂wmeas) =ᶠ[𝓝 a]
          fun b => (∫ x, p.eval x * Real.exp (b * x) ∂wmeas) + ∫ x, q.eval x * Real.exp (b * x) ∂wmeas := by
        filter_upwards [ev_strip ha] with b hb
        rw [← integral_add (hp b hb).1 (hq b hb).1]
        refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
        dsimp only
        rw [Polynomial.eval_add]
        ring
      have e2 : ∫ x, x * (p + q).eval x * Real.exp (a * x) ∂wmeas
          = (∫ x, x * p.eval x * Real.exp (a * x) ∂wmeas) + ∫ x, x * q.eval x * Real.exp (a * x) ∂wmeas := by
        rw [← integral_add hp3 hq3]
        refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
        dsimp only
        rw [Polynomial.eval_add]
        ring
      rw [e2]
      exact (hp2.add hq2).congr_of_eventuallyEq e
    · refine (hp3.add hq3).congr (Filter.Eventually.of_forall fun x => ?_)
      simp only [Polynomial.eval_add, Pi.add_apply]
      ring
  | monomial n c =>
    intro a ha
    have e1 : ∀ b x : ℝ, (Polynomial.monomial n c).eval x * Real.exp (b * x)
        = c * (x ^ n * Real.exp (b * x)) := by
      intro b x
      rw [Polynomial.eval_monomial]
      ring
    have e2 : ∀ b x : ℝ, x * (Polynomial.monomial n c).eval x * Real.exp (b * x)
        = c * (x ^ (n + 1) * Real.exp (b * x)) := by
      intro b x
      rw [Polynomial.eval_monomial]
      ring
    simp only [e1, e2, integral_const_mul]
    exact ⟨(mon_int ha n).const_mul c, (mon_deriv ha n).const_mul c, (mon_int ha (n + 1)).const_mul c⟩

lemma Rr_poly (n : ℕ) : (∃ p : Polynomial ℝ, ∀ x, Rr n x = p.eval x) ∧
    (∃ p : Polynomial ℝ, ∀ x, Rr (n + 1) x = p.eval x) := by
  induction n with
  | zero => exact ⟨⟨1, fun x => by simp [Rr]⟩, ⟨Polynomial.X, fun x => by simp [Rr]⟩⟩
  | succ n ih =>
    obtain ⟨⟨p, hp⟩, ⟨q, hq⟩⟩ := ih
    refine ⟨⟨q, hq⟩, ⟨Polynomial.X * q - Polynomial.C (((n + 1 : ℕ) : ℝ) ^ 2) * p, fun x => ?_⟩⟩
    rw [show Rr (n + 1 + 1) x = x * Rr (n + 1) x - (((n + 1 : ℕ) : ℝ) ^ 2) * Rr n x from rfl, hq, hp]
    simp

noncomputable def WW (n : ℕ) (b : ℝ) : ℝ := ∫ x, Rr n x * Real.exp (b * x) ∂wmeas

lemma Rr_int (n : ℕ) {a : ℝ} (ha : |a| < Real.pi / 2) :
    Integrable (fun x : ℝ => Rr n x * Real.exp (a * x)) wmeas := by
  obtain ⟨p, hp⟩ := (Rr_poly n).1
  simpa only [← hp] using (poly_pack p a ha).1

lemma Rr_xint (n : ℕ) {a : ℝ} (ha : |a| < Real.pi / 2) :
    Integrable (fun x : ℝ => x * Rr n x * Real.exp (a * x)) wmeas := by
  obtain ⟨p, hp⟩ := (Rr_poly n).1
  simpa only [← hp] using (poly_pack p a ha).2.2

lemma WW_deriv (n : ℕ) {a : ℝ} (ha : |a| < Real.pi / 2) :
    HasDerivAt (WW n) (∫ x, x * Rr n x * Real.exp (a * x) ∂wmeas) a := by
  obtain ⟨p, hp⟩ := (Rr_poly n).1
  have h := (poly_pack p a ha).2.1
  have e : WW n = fun b : ℝ => ∫ x, p.eval x * Real.exp (b * x) ∂wmeas := by
    funext b
    simp only [WW, hp]
  rw [e]
  simpa only [hp] using h

lemma WW_succ_succ (n : ℕ) {a : ℝ} (ha : |a| < Real.pi / 2) :
    WW (n + 2) a = (∫ x, x * Rr (n + 1) x * Real.exp (a * x) ∂wmeas)
      - (((n + 1 : ℕ) : ℝ) ^ 2) * WW n a := by
  unfold WW
  rw [← integral_const_mul, ← integral_sub (Rr_xint (n + 1) ha) ((Rr_int n ha).const_mul _)]
  refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
  dsimp only
  rw [show Rr (n + 2) x = x * Rr (n + 1) x - (((n + 1 : ℕ) : ℝ) ^ 2) * Rr n x from rfl]
  ring

noncomputable def uu (n : ℕ) (a : ℝ) : ℝ := (n.factorial : ℝ) * Real.sin a ^ n / Real.cos a ^ (n + 1)

lemma uu_step (n : ℕ) (a : ℝ) (hc : Real.cos a ≠ 0) :
    HasDerivAt (uu (n + 1)) (uu (n + 2) a + (((n + 1 : ℕ) : ℝ) ^ 2) * uu n a) a := by
  have h1 : HasDerivAt (fun x => Real.sin x ^ (n + 1)) (((n + 1 : ℕ) : ℝ) * Real.sin a ^ n * Real.cos a) a := by
    simpa using (Real.hasDerivAt_sin a).pow (n + 1)
  have h2 : HasDerivAt (fun x => Real.cos x ^ (n + 1 + 1))
      (((n + 1 + 1 : ℕ) : ℝ) * Real.cos a ^ (n + 1) * (-Real.sin a)) a := by
    simpa using (Real.hasDerivAt_cos a).pow (n + 1 + 1)
  have h3 := (h1.const_mul (((n + 1).factorial : ℕ) : ℝ)).div h2 (pow_ne_zero _ hc)
  show HasDerivAt (fun x => (((n + 1).factorial : ℕ) : ℝ) * Real.sin x ^ (n + 1) / Real.cos x ^ (n + 1 + 1)) _ a
  convert h3 using 1
  unfold uu
  field_simp
  push_cast [Nat.factorial_succ]
  ring

lemma uu_zero_deriv (a : ℝ) (hc : Real.cos a ≠ 0) : HasDerivAt (uu 0) (uu 1 a) a := by
  have h := (hasDerivAt_const a (1 : ℝ)).div (Real.hasDerivAt_cos a) hc
  show HasDerivAt (fun x => ((Nat.factorial 0 : ℕ) : ℝ) * Real.sin x ^ 0 / Real.cos x ^ (0 + 1)) _ a
  have e : (fun x => ((Nat.factorial 0 : ℕ) : ℝ) * Real.sin x ^ 0 / Real.cos x ^ (0 + 1))
      = fun x => (fun _ => (1 : ℝ)) x / Real.cos x := by
    funext x
    simp
  rw [e]
  convert h using 1
  unfold uu
  field_simp
  ring

lemma cos_ne_of_strip {a : ℝ} (ha : |a| < Real.pi / 2) : Real.cos a ≠ 0 := by
  have := abs_lt.1 ha
  exact (Real.cos_pos_of_mem_Ioo ⟨this.1, this.2⟩).ne'

lemma WW_zero {a : ℝ} (ha : |a| < Real.pi / 2) : WW 0 a = uu 0 a := by
  have h := (mgf_real a ha).2
  unfold WW uu
  rw [integral_wmeas]
  simp only [Rr, one_mul, Nat.factorial_zero, Nat.cast_one, pow_zero, mul_one, zero_add, pow_one]
  rw [← h]
  refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
  dsimp only
  ring

lemma WW_pair (n : ℕ) : ∀ a : ℝ, |a| < Real.pi / 2 → WW n a = uu n a ∧ WW (n + 1) a = uu (n + 1) a := by
  induction n with
  | zero =>
    intro a ha
    refine ⟨WW_zero ha, ?_⟩
    have hc := cos_ne_of_strip ha
    have e : WW 0 =ᶠ[𝓝 a] uu 0 := by
      filter_upwards [ev_strip ha] with b hb using WW_zero hb
    have hd := (uu_zero_deriv a hc).congr_of_eventuallyEq e
    have hu := (WW_deriv 0 ha).unique hd
    have e1 : WW 1 a = ∫ x, x * Rr 0 x * Real.exp (a * x) ∂wmeas := by
      unfold WW
      refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
      simp [Rr]
    rw [e1, hu]
  | succ n ih =>
    intro a ha
    obtain ⟨ih1, ih2⟩ := ih a ha
    refine ⟨ih2, ?_⟩
    have hc := cos_ne_of_strip ha
    have e : WW (n + 1) =ᶠ[𝓝 a] uu (n + 1) := by
      filter_upwards [ev_strip ha] with b hb using (ih b hb).2
    have hd := (uu_step n a hc).congr_of_eventuallyEq e
    have hu := (WW_deriv (n + 1) ha).unique hd
    rw [WW_succ_succ n ha, hu, ih1]
    ring

lemma mean_real (n : ℕ) : ∫ t : ℝ, Rr n t * weight t = if n = 0 then 1 else 0 := by
  have h := (WW_pair n 0 (by simp; positivity)).1
  have e : WW n 0 = ∫ t : ℝ, Rr n t * weight t := by
    unfold WW
    rw [integral_wmeas]
    refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
    simp only [zero_mul, Real.exp_zero, mul_one]
    ring
  rw [← e, h]
  unfold uu
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp
  · simp [Nat.pos_iff_ne_zero.1 hn, zero_pow (Nat.pos_iff_ne_zero.1 hn)]

theorem lemma_b_mean_proved : LemmaBMeanStatement := by
  intro n
  refine ⟨R_weight_integrable n, ?_⟩
  have e : (fun t : ℝ => R n (t : ℂ) * (weight t : ℂ)) = fun t => ((Rr n t * weight t : ℝ) : ℂ) := by
    funext t
    rw [R_eq_Rr]
    push_cast
    rfl
  rw [e, integral_complex_ofReal, mean_real]
  split_ifs <;> simp

end PcfC12
