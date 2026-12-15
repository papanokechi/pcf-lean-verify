import PcfC14.Jb

/-!
# The series form of `b J(b)`, Track C14.2
-/

namespace PcfC14

open MeasureTheory Filter Topology

lemma exp_int {a : ℝ} (ha : 0 < a) : IntegrableOn (fun u : ℝ => Real.exp (-a * u)) (Set.Ioi 0) :=
  exp_neg_integrableOn_Ioi 0 ha

lemma pos_k {b : ℝ} (hb : 0 < b) (k : ℕ) : (0 : ℝ) < b + 1 + 2 * (k : ℝ) := by
  have := Nat.cast_nonneg (α := ℝ) k
  linarith

lemma exp_val {a : ℝ} (ha : 0 < a) : ∫ u in Set.Ioi (0 : ℝ), Real.exp (-a * u) = 1 / a := by
  have h := integral_exp_mul_Ioi (a := -a) (neg_neg_of_pos ha) 0
  simpa [neg_div_neg_eq] using h

lemma tail_eq (b u : ℝ) (N : ℕ) :
    Real.exp (-b * u) / Real.cosh u
        - 2 * ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k * Real.exp (-(b + 1 + 2 * (k : ℝ)) * u)
      = 2 * (Real.exp (-b * u) * Real.exp (-u)) * (-(Real.exp (-u) ^ 2)) ^ N / (1 + Real.exp (-u) ^ 2) := by
  have he0 : 0 < Real.exp (-u) := Real.exp_pos _
  have hterm : ∀ k : ℕ, (-1 : ℝ) ^ k * Real.exp (-(b + 1 + 2 * (k : ℝ)) * u)
      = Real.exp (-b * u) * Real.exp (-u) * (-(Real.exp (-u) ^ 2)) ^ k := by
    intro k
    have h : Real.exp (-(b + 1 + 2 * (k : ℝ)) * u)
        = Real.exp (-b * u) * Real.exp (-u) * (Real.exp (-u) ^ 2) ^ k := by
      rw [← Real.exp_nat_mul, ← Real.exp_nat_mul, ← Real.exp_add, ← Real.exp_add]
      congr 1
      ring
    rw [h, neg_pow (Real.exp (-u) ^ 2) k]
    ring
  simp_rw [hterm]
  have hne : -(Real.exp (-u) ^ 2) ≠ 1 := by nlinarith [sq_nonneg (Real.exp (-u))]
  rw [← Finset.mul_sum, geom_sum_eq hne]
  have hc : Real.cosh u = (1 + Real.exp (-u) ^ 2) / (2 * Real.exp (-u)) := by
    rw [Real.cosh_eq]
    have : Real.exp u = (Real.exp (-u))⁻¹ := by rw [Real.exp_neg, inv_inv]
    rw [this]
    field_simp
  have h1 : (1 + Real.exp (-u) ^ 2) ≠ 0 := by positivity
  have h2 : (-(Real.exp (-u) ^ 2) - 1) ≠ 0 := by nlinarith [sq_nonneg (Real.exp (-u))]
  rw [hc]
  field_simp
  ring

theorem series_proved : SeriesStatement := by
  intro b hb
  have hS : ∀ N : ℕ, ∫ u in Set.Ioi (0 : ℝ),
      2 * ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k * Real.exp (-(b + 1 + 2 * (k : ℝ)) * u)
        = 2 * ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k / (b + 2 * (k : ℝ) + 1) := by
    intro N
    rw [integral_const_mul, integral_finsetSum _
      (fun k _ => (exp_int (pos_k hb k)).const_mul _)]
    congr 1
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [integral_const_mul, exp_val (pos_k hb k), mul_one_div]
    congr 1
    ring
  have hbound : ∀ N : ℕ,
      ‖b * Jb b - 2 * ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k / (b + 2 * (k : ℝ) + 1)‖
        ≤ 2 / (b + 1 + 2 * (N : ℝ)) := by
    intro N
    have hSint : IntegrableOn (fun u : ℝ =>
        2 * ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k * Real.exp (-(b + 1 + 2 * (k : ℝ)) * u)) (Set.Ioi 0) :=
      (integrable_finsetSum _ fun k _ =>
        (exp_int (pos_k hb k)).const_mul _).const_mul 2
    rw [bj_eq hb, ← hS N, ← integral_sub (ib_int hb) hSint]
    have hpos : (0 : ℝ) < b + 1 + 2 * (N : ℝ) := pos_k hb N
    have hg : IntegrableOn (fun u : ℝ => 2 * Real.exp (-(b + 1 + 2 * (N : ℝ)) * u)) (Set.Ioi 0) :=
      (exp_int hpos).const_mul 2
    refine (norm_integral_le_of_norm_le hg ?_).trans_eq ?_
    · refine Filter.Eventually.of_forall fun u => ?_
      have hc := Real.exp_pos (-b * u)
      have he := Real.exp_pos (-u)
      have hexp : Real.exp (-(b + 1 + 2 * (N : ℝ)) * u)
          = Real.exp (-b * u) * Real.exp (-u) * (Real.exp (-u) ^ 2) ^ N := by
        rw [← Real.exp_nat_mul, ← Real.exp_nat_mul, ← Real.exp_add, ← Real.exp_add]
        congr 1
        ring
      have hP : 0 < Real.exp (-b * u) * Real.exp (-u) * (Real.exp (-u) ^ 2) ^ N := by positivity
      rw [tail_eq, Real.norm_eq_abs, abs_div, abs_of_pos (by positivity : 0 < 1 + Real.exp (-u) ^ 2),
        abs_mul, abs_pow, abs_neg, abs_of_pos (pow_pos he 2),
        abs_of_pos (by positivity : 0 < 2 * (Real.exp (-b * u) * Real.exp (-u))), hexp,
        div_le_iff₀ (by positivity)]
      nlinarith [mul_nonneg hP.le (sq_nonneg (Real.exp (-u)))]
    · rw [integral_const_mul, exp_val hpos]
      ring
  have hlim : Tendsto (fun N : ℕ => 2 / (b + 1 + 2 * (N : ℝ))) atTop (𝓝 0) := by
    have h := tendsto_atTop_add_const_left atTop (b + 1)
      (Tendsto.const_mul_atTop (by norm_num : (0 : ℝ) < 2) tendsto_natCast_atTop_atTop)
    exact tendsto_const_nhds.div_atTop h
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero (fun N => norm_nonneg _) (fun N => ?_) hlim
  rw [norm_sub_rev]
  exact hbound N

end PcfC14
