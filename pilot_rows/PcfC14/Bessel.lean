import PcfC12.Norm

/-!
# Bessel's inequality for the orthogonal polynomials `R_n`, Track C14.2

For a bounded continuous `f`, `Σ_k (∫ f R_k dw / k!)²` is summable, because the `R_k / k!` are orthonormal in `L²(w)`
(`PcfC12.MM_all`) and the partial sums are bounded by `∫ f² dw`.
-/

namespace PcfC14

open MeasureTheory Filter Topology PcfC9 PcfC11 PcfC12

lemma bessel {μ : Measure ℝ} (p : ℕ → ℝ → ℝ) (f : ℝ → ℝ)
    (hpp : ∀ k l, Integrable (fun x => p k x * p l x) μ) (hfp : ∀ k, Integrable (fun x => f x * p k x) μ)
    (hff : Integrable (fun x => f x * f x) μ)
    (ho : ∀ k l, ∫ x, p k x * p l x ∂μ = if k = l then 1 else 0) (N : ℕ) :
    ∑ k ∈ Finset.range N, (∫ x, f x * p k x ∂μ) ^ 2 ≤ ∫ x, f x * f x ∂μ := by
  obtain ⟨c, hc⟩ : ∃ c : ℕ → ℝ, ∀ k, c k = ∫ x, f x * p k x ∂μ := ⟨_, fun _ => rfl⟩
  simp only [← hc]
  have h1 : ∫ x, ∑ k ∈ Finset.range N, c k * (f x * p k x) ∂μ = ∑ k ∈ Finset.range N, c k ^ 2 := by
    rw [integral_finsetSum _ (fun k _ => (hfp k).const_mul _)]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [integral_const_mul, ← hc]
    ring
  have h2k : ∀ k ∈ Finset.range N,
      ∫ x, ∑ l ∈ Finset.range N, c k * c l * (p k x * p l x) ∂μ = c k ^ 2 := by
    intro k hk
    rw [integral_finsetSum _ (fun l _ => (hpp k l).const_mul _)]
    simp_rw [integral_const_mul, ho]
    simp [hk]
    ring
  have h2 : ∫ x, ∑ k ∈ Finset.range N, ∑ l ∈ Finset.range N, c k * c l * (p k x * p l x) ∂μ
      = ∑ k ∈ Finset.range N, c k ^ 2 := by
    rw [integral_finsetSum _ (fun k _ => integrable_finsetSum _ (fun l _ => (hpp k l).const_mul _))]
    exact Finset.sum_congr rfl h2k
  have hpt : ∀ x, (f x - ∑ k ∈ Finset.range N, c k * p k x) * (f x - ∑ k ∈ Finset.range N, c k * p k x)
      = f x * f x - 2 * ∑ k ∈ Finset.range N, c k * (f x * p k x)
        + ∑ k ∈ Finset.range N, ∑ l ∈ Finset.range N, c k * c l * (p k x * p l x) := by
    intro x
    have e1 : f x * ∑ k ∈ Finset.range N, c k * p k x = ∑ k ∈ Finset.range N, c k * (f x * p k x) := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun k _ => by ring
    have e2 : (∑ k ∈ Finset.range N, c k * p k x) * ∑ l ∈ Finset.range N, c l * p l x
        = ∑ k ∈ Finset.range N, ∑ l ∈ Finset.range N, c k * c l * (p k x * p l x) := by
      rw [Finset.sum_mul_sum]
      exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => by ring
    rw [← e2]
    nlinarith [e1]
  have hi1 : Integrable (fun x => ∑ k ∈ Finset.range N, c k * (f x * p k x)) μ :=
    integrable_finsetSum _ fun k _ => (hfp k).const_mul _
  have hi2 : Integrable (fun x => ∑ k ∈ Finset.range N, ∑ l ∈ Finset.range N,
      c k * c l * (p k x * p l x)) μ :=
    integrable_finsetSum _ fun k _ => integrable_finsetSum _ fun l _ => (hpp k l).const_mul _
  have h0 : 0 ≤ ∫ x, (f x - ∑ k ∈ Finset.range N, c k * p k x) * (f x - ∑ k ∈ Finset.range N, c k * p k x) ∂μ :=
    integral_nonneg fun x => mul_self_nonneg _
  simp_rw [hpt] at h0
  have hA : Integrable (fun x => f x * f x - 2 * ∑ k ∈ Finset.range N, c k * (f x * p k x)) μ :=
    hff.sub (hi1.const_mul 2)
  rw [integral_add hA hi2, integral_sub hff (hi1.const_mul 2), integral_const_mul,
    h1, h2] at h0
  linarith

lemma rr_int (k : ℕ) : Integrable (Rr k) wmeas := int_of_poly _ (Rr_poly k).1

lemma bdd_int {f : ℝ → ℝ} (hf : Continuous f) {C : ℝ} (hC : ∀ x, |f x| ≤ C) {g : ℝ → ℝ}
    (hg : Integrable g wmeas) : Integrable (fun x => f x * g x) wmeas :=
  hg.bdd_mul hf.aestronglyMeasurable (Filter.Eventually.of_forall fun x => by simpa using hC x)

theorem coeff_summable {f : ℝ → ℝ} (hf : Continuous f) {C : ℝ} (hC : ∀ x, |f x| ≤ C) :
    Summable (fun k : ℕ => ((∫ x, f x * Rr k x ∂wmeas) / (k.factorial : ℝ)) ^ 2) := by
  set p : ℕ → ℝ → ℝ := fun k x => Rr k x / (k.factorial : ℝ) with hp
  have hF : ∀ k : ℕ, (k.factorial : ℝ) ≠ 0 := fun k => by positivity
  have hpp : ∀ k l, Integrable (fun x => p k x * p l x) wmeas := by
    intro k l
    refine ((rr_mul_int k l).const_mul (1 / ((k.factorial : ℝ) * (l.factorial : ℝ)))).congr
      (Filter.Eventually.of_forall fun x => ?_)
    simp only [hp]
    field_simp [hF k, hF l]
  have hpi : ∀ k, Integrable (p k) wmeas := fun k => (rr_int k).div_const _
  have hfp : ∀ k, Integrable (fun x => f x * p k x) wmeas := fun k => bdd_int hf hC (hpi k)
  have hff : Integrable (fun x => f x * f x) wmeas := by
    have h0 : Integrable f wmeas := by
      have := (hfp 0)
      simpa [hp, Rr] using this
    exact bdd_int hf hC h0
  have ho : ∀ k l, ∫ x, p k x * p l x ∂wmeas = if k = l then 1 else 0 := by
    intro k l
    have h := (MM_all l k).1
    have e : ∫ x, p k x * p l x ∂wmeas = (1 / ((k.factorial : ℝ) * (l.factorial : ℝ))) * MM k l := by
      rw [MM, ← integral_const_mul]
      refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
      simp only [hp]
      field_simp [hF k, hF l]
    rw [e, h]
    split_ifs with hkl
    · subst hkl
      field_simp [hF k]
    · simp
  have hterm : ∀ k, ∫ x, f x * p k x ∂wmeas = (∫ x, f x * Rr k x ∂wmeas) / (k.factorial : ℝ) := by
    intro k
    have : (fun x => f x * p k x) = fun x => (f x * Rr k x) / (k.factorial : ℝ) := by
      funext x
      simp only [hp]
      ring
    rw [this, integral_div]
  refine summable_of_sum_range_le (c := ∫ x, f x * f x ∂wmeas) (fun k => sq_nonneg _) (fun N => ?_)
  have := bessel p f hpp hfp hff ho N
  simpa only [hterm] using this

end PcfC14
