import EulerFR

namespace Arxiv.«2111.04468»

open Polynomial Filter

/-- The sequence $u_n$ of the three-term recursion $u_n = a_n u_{n-1} + b_n u_{n-2}$ with
initial values $u_{-1} = x$ and $u_0 = y$. -/
def pcfSeq (a b : ℤ[X]) (x y : ℤ) : ℕ → ℤ
  | 0 => y
  | 1 => a.eval 1 * y + b.eval 1 * x
  | n + 2 => a.eval ((n + 2 : ℕ) : ℤ) * pcfSeq a b x y (n + 1) +
      b.eval ((n + 2 : ℕ) : ℤ) * pcfSeq a b x y n

/-- The numerator $p_n$ of the $n$-th convergent of $\mathrm{PCF}[a_n, b_n]$:
$p_{-1} = 1$, $p_0 = a_0$. -/
def pcfNum (a b : ℤ[X]) : ℕ → ℤ := pcfSeq a b 1 (a.eval 0)

/-- The denominator $q_n$ of the $n$-th convergent of $\mathrm{PCF}[a_n, b_n]$:
$q_{-1} = 0$, $q_0 = 1$. -/
def pcfDen (a b : ℤ[X]) : ℕ → ℤ := pcfSeq a b 0 1

/-- The $n$-th term $\frac{1}{n} \ln \frac{g}{n!^d}$ of the sequence in the definition of
factorial reduction, with $g = \mathrm{GCD}_n$ and $d = \deg a_n$, using $\ln 0 = -\infty$. -/
noncomputable def frTerm (d g n : ℕ) : EReal :=
  if g = 0 then ⊥
  else (((Real.log g - d * Real.log (Nat.factorial n)) / n : ℝ) : EReal)

/-- Factorial reduction for $\mathrm{PCF}[a_n, b_n]$ with integer polynomials $a_n, b_n$:
$\limsup_{n \to \infty} \frac{1}{n} \ln \frac{\mathrm{GCD}_n}{n!^{\deg a_n}} > -\infty$. -/
noncomputable def HasFRInt (a b : ℤ[X]) : Prop :=
  ⊥ < limsup (fun n : ℕ => frTerm a.natDegree (Int.gcd (pcfNum a b n) (pcfDen a b n)) n) atTop

/-- Factorial reduction for $\mathrm{PCF}[a_n, b_n]$ with rational polynomials $a_n, b_n$:
the integer PCF obtained from every integer inflation $(a_n, b_n) \mapsto
(\lambda a_n, \lambda^2 b_n)$ with $\lambda \ge 1$ and integer coefficients has FR. -/
noncomputable def HasFR (a b : ℚ[X]) : Prop :=
  ∀ (lam : ℕ) (A B : ℤ[X]), 0 < lam →
    A.map (Int.castRingHom ℚ) = C (lam : ℚ) * a →
    B.map (Int.castRingHom ℚ) = C ((lam : ℚ) ^ 2) * b →
    HasFRInt A B

/-- The family of Eq. 6: $a_n = (B/m - m) n + k$ with $k \in \mathbb{Q} \setminus \{0\}$ and
$m \in \mathbb{Q} \setminus \{0, \pm\sqrt{|B|}\}$. The last condition is written $m^2 \ne |B|$. -/
def InFamilyEq6 (B : ℚ) (a : ℚ[X]) : Prop :=
  ∃ m k : ℚ, k ≠ 0 ∧ m ≠ 0 ∧ m ^ 2 ≠ |B| ∧ a = C (B / m - m) * X + C k

/-- The family of Eq. 7: $a_n = k (2n - x_1 - x_2 + 1)$ with $k \in \mathbb{Q} \setminus \{0\}$. -/
def InFamilyEq7 (x₁ x₂ : ℚ) (a : ℚ[X]) : Prop :=
  ∃ k : ℚ, k ≠ 0 ∧ a = C k * (2 * X - C x₁ - C x₂ + 1)

/-- The "only if" statement of the issue, as a proposition. -/
def OnlyIfStatement : Prop :=
  ∀ (B x₁ x₂ : ℚ) (hB : B ≠ 0) (a b : ℚ[X])
    (hb : b = C B * (X - C x₁) * (X - C x₂))
    (hb0 : ∀ n : ℕ, 0 < n → b.eval (n : ℚ) ≠ 0)
    (ha : a.natDegree = 1),
    HasFR a b → InFamilyEq6 B a ∨ InFamilyEq7 x₁ x₂ a

/-- The full equivalence of the issue, as a proposition. -/
def IffStatement : Prop :=
  ∀ (B x₁ x₂ : ℚ) (hB : B ≠ 0) (a b : ℚ[X])
    (hb : b = C B * (X - C x₁) * (X - C x₂))
    (hb0 : ∀ n : ℕ, 0 < n → b.eval (n : ℚ) ≠ 0)
    (ha : a.natDegree = 1),
    HasFR a b ↔ InFamilyEq6 B a ∨ InFamilyEq7 x₁ x₂ a

/-! ### Bridge: the issue's integer convergents are EF2's `pConv` and `qConv` -/

theorem eval_cast (A : ℤ[X]) (k : ℕ) :
    ((A.eval (k : ℤ) : ℤ) : ℚ) = (A.map (Int.castRingHom ℚ)).eval (k : ℚ) := by
  have h := eval_intCast_map (Int.castRingHom ℚ) A (k : ℤ)
  simpa using h.symm

theorem cast_pcfSeq_aux (A B : ℤ[X]) (a b : ℕ → ℚ)
    (ha : ∀ k : ℕ, ((A.eval (k : ℤ) : ℤ) : ℚ) = a k)
    (hb : ∀ k : ℕ, ((B.eval (k : ℤ) : ℤ) : ℚ) = b k) (n : ℕ) :
    (((pcfNum A B n : ℤ) : ℚ) = EulerFR.pcfP a b (n + 1) ∧
        ((pcfNum A B (n + 1) : ℤ) : ℚ) = EulerFR.pcfP a b (n + 2)) ∧
      (((pcfDen A B n : ℤ) : ℚ) = EulerFR.pcfQ a b (n + 1) ∧
        ((pcfDen A B (n + 1) : ℤ) : ℚ) = EulerFR.pcfQ a b (n + 2)) := by
  induction n with
  | zero =>
    have h0 := ha 0
    have h1 := ha 1
    have g1 := hb 1
    simp only [Nat.cast_zero, Nat.cast_one] at h0 h1 g1
    refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
    · show ((A.eval 0 : ℤ) : ℚ) = a 0
      simpa using h0
    · show ((A.eval 1 * A.eval 0 + B.eval 1 * 1 : ℤ) : ℚ) = a 1 * a 0 + b 1 * 1
      simp only [Int.cast_add, Int.cast_mul, Int.cast_one, h0, h1, g1]
    · show ((1 : ℤ) : ℚ) = 1
      simp
    · show ((A.eval 1 * 1 + B.eval 1 * 0 : ℤ) : ℚ) = a 1 * 1 + b 1 * 0
      simp only [Int.cast_add, Int.cast_mul, Int.cast_one, Int.cast_zero, h1, g1]
  | succ n ih =>
    obtain ⟨⟨hp0, hp1⟩, ⟨hq0, hq1⟩⟩ := ih
    refine ⟨⟨hp1, ?_⟩, ⟨hq1, ?_⟩⟩
    · show ((A.eval ((n + 2 : ℕ) : ℤ) * pcfNum A B (n + 1) +
          B.eval ((n + 2 : ℕ) : ℤ) * pcfNum A B n : ℤ) : ℚ) =
        a (n + 2) * EulerFR.pcfP a b (n + 2) + b (n + 2) * EulerFR.pcfP a b (n + 1)
      simp only [Int.cast_add, Int.cast_mul, ha, hb, hp0, hp1]
    · show ((A.eval ((n + 2 : ℕ) : ℤ) * pcfDen A B (n + 1) +
          B.eval ((n + 2 : ℕ) : ℤ) * pcfDen A B n : ℤ) : ℚ) =
        a (n + 2) * EulerFR.pcfQ a b (n + 2) + b (n + 2) * EulerFR.pcfQ a b (n + 1)
      simp only [Int.cast_add, Int.cast_mul, ha, hb, hq0, hq1]

theorem cast_pcfNum (A B : ℤ[X]) (n : ℕ) :
    ((pcfNum A B n : ℤ) : ℚ) =
      EulerFR.pConv (A.map (Int.castRingHom ℚ)) (B.map (Int.castRingHom ℚ)) n :=
  (cast_pcfSeq_aux A B (fun k : ℕ => (A.map (Int.castRingHom ℚ)).eval (k : ℚ))
    (fun k : ℕ => (B.map (Int.castRingHom ℚ)).eval (k : ℚ)) (eval_cast A) (eval_cast B) n).1.1

theorem cast_pcfDen (A B : ℤ[X]) (n : ℕ) :
    ((pcfDen A B n : ℤ) : ℚ) =
      EulerFR.qConv (A.map (Int.castRingHom ℚ)) (B.map (Int.castRingHom ℚ)) n :=
  (cast_pcfSeq_aux A B (fun k : ℕ => (A.map (Int.castRingHom ℚ)).eval (k : ℚ))
    (fun k : ℕ => (B.map (Int.castRingHom ℚ)).eval (k : ℚ)) (eval_cast A) (eval_cast B) n).2.1

theorem gcdConv_eq (A B : ℤ[X]) (n : ℕ) :
    EulerFR.gcdConv (A.map (Int.castRingHom ℚ)) (B.map (Int.castRingHom ℚ)) n =
      Int.gcd (pcfNum A B n) (pcfDen A B n) := by
  unfold EulerFR.gcdConv
  rw [← cast_pcfNum, ← cast_pcfDen, Rat.num_intCast, Rat.num_intCast]

theorem admissible_of_inflation (a b : ℚ[X]) (lam : ℕ) (A B : ℤ[X]) (hl : 0 < lam)
    (hA : A.map (Int.castRingHom ℚ) = C (lam : ℚ) * a)
    (hB : B.map (Int.castRingHom ℚ) = C ((lam : ℚ) ^ 2) * b) :
    EulerFR.Admissible a b lam := by
  refine ⟨hl, fun i => ⟨A.coeff i, ?_⟩, fun i => ⟨B.coeff i, ?_⟩⟩
  · rw [smul_eq_C_mul, ← hA, coeff_map]
    simp
  · rw [smul_eq_C_mul, ← hB, coeff_map]
    simp

/-! ### The witness `B = 2`, `x = (1/2, -1)`, `d = 1`, `m = 1` -/

def xw : Fin (2 * 1) → ℚ := ![1 / 2, -1]

theorem filt0 : (Finset.univ.filter (fun i : Fin (2 * 1) => i.val < 1)) = {0} := by decide

theorem filt1 : (Finset.univ.filter (fun i : Fin (2 * 1) => 1 ≤ i.val)) = {1} := by decide

theorem hyp_witness : EulerFR.Hyp 1 2 xw 1 := by
  refine ⟨le_refl 1, by norm_num, ?_, one_ne_zero, ?_⟩
  · rintro i ⟨n, hn, h⟩
    have h1 : (1 : ℚ) ≤ n := by exact_mod_cast hn
    fin_cases i <;> simp [xw] at h <;> linarith
  · norm_num

theorem aPoly_witness : EulerFR.aPoly 1 2 xw 1 = X := by
  apply Polynomial.funext
  intro r
  rw [EulerFR.eval_aPoly, filt0, filt1]
  simp [xw]
  ring

theorem bPoly_witness :
    EulerFR.bPoly 1 2 xw = C 2 * (X - C (1 / 2)) * (X - C (-1)) := by
  apply Polynomial.funext
  intro r
  rw [EulerFR.eval_bPoly, Fin.prod_univ_two]
  simp [xw]
  ring

theorem X_not_Eq6 : ¬ InFamilyEq6 2 (X : ℚ[X]) := by
  rintro ⟨m, k, hk, -, -, h⟩
  have h0 := congrArg (Polynomial.eval 0) h
  simp at h0
  exact hk (by linarith)

theorem X_not_Eq7 : ¬ InFamilyEq7 (1 / 2) (-1) (X : ℚ[X]) := by
  rintro ⟨k, hk, h⟩
  have h0 := congrArg (Polynomial.eval 0) h
  simp at h0
  rcases h0 with h0 | h0
  · exact hk h0
  · norm_num at h0

theorem witness_hb0 :
    ∀ n : ℕ, 0 < n → (C 2 * (X - C (1 / 2)) * (X - C (-1)) : ℚ[X]).eval (n : ℚ) ≠ 0 := by
  intro n hn
  have h1 : (1 : ℚ) ≤ n := by exact_mod_cast hn
  simp only [eval_mul, eval_C, eval_sub, eval_X]
  exact (mul_pos (mul_pos two_pos (by linarith)) (by linarith)).ne'

theorem witness_hasFR : HasFR (X : ℚ[X]) (C 2 * (X - C (1 / 2)) * (X - C (-1))) := by
  intro lam A B hl hA hB
  have hadm : EulerFR.Admissible (EulerFR.aPoly 1 2 xw 1) (EulerFR.bPoly 1 2 xw) lam := by
    rw [aPoly_witness, bPoly_witness]
    exact admissible_of_inflation _ _ lam A B hl hA hB
  have hA' : EulerFR.aInt 1 2 xw 1 lam = A.map (Int.castRingHom ℚ) := by
    rw [hA, EulerFR.aInt, smul_eq_C_mul, aPoly_witness]
  have hB' : EulerFR.bInt 1 2 xw lam = B.map (Int.castRingHom ℚ) := by
    rw [hB, EulerFR.bInt, smul_eq_C_mul, bPoly_witness]
  obtain ⟨K, hK⟩ := EulerFR.factorial_reduction 1 2 xw 1 hyp_witness lam hadm
  have hdeg : A.natDegree = 1 := by
    have h := EulerFR.natDegree_aInt 1 2 xw 1 one_ne_zero (by norm_num) lam hl
    rw [hA', natDegree_map_eq_of_injective Int.cast_injective] at h
    exact h
  have hg : ∀ n : ℕ, 1 ≤ n → Int.gcd (pcfNum A B n) (pcfDen A B n) ≠ 0 := by
    intro n hn h0
    have h := EulerFR.theoremA 1 2 xw 1 hyp_witness lam hadm n hn
    rw [hA', hB', gcdConv_eq, h0, Nat.cast_zero, mul_zero, pow_one] at h
    have : (0 : ℝ) < ((Nat.factorial n : ℕ) : ℝ) := by exact_mod_cast Nat.factorial_pos n
    linarith
  unfold HasFRInt
  rw [hdeg]
  refine lt_of_lt_of_le (EReal.bot_lt_coe K) (Filter.le_limsup_of_frequently_le' ?_)
  refine Filter.Eventually.frequently ?_
  filter_upwards [Filter.eventually_ge_atTop 1] with n hn
  have hKn := hK n hn
  rw [hA', hB', gcdConv_eq] at hKn
  have hne := hg n hn
  have hpos : (0 : ℝ) < ((Int.gcd (pcfNum A B n) (pcfDen A B n) : ℕ) : ℝ) :=
    Nat.cast_pos.2 (Nat.pos_of_ne_zero hne)
  have hfac : (0 : ℝ) < ((Nat.factorial n : ℕ) : ℝ) ^ 1 := by
    have : (0 : ℝ) < ((Nat.factorial n : ℕ) : ℝ) := by exact_mod_cast Nat.factorial_pos n
    positivity
  rw [Real.log_div hpos.ne' hfac.ne', Real.log_pow] at hKn
  unfold frTerm
  rw [if_neg hne]
  refine EReal.coe_le_coe_iff.2 ?_
  simpa using hKn

theorem not_onlyIf : ¬ OnlyIfStatement := by
  intro h
  rcases h 2 (1 / 2) (-1) (by norm_num) X (C 2 * (X - C (1 / 2)) * (X - C (-1))) rfl
      witness_hb0 natDegree_X witness_hasFR with h6 | h7
  · exact X_not_Eq6 h6
  · exact X_not_Eq7 h7

theorem not_iff : ¬ IffStatement := by
  intro h
  rcases (h 2 (1 / 2) (-1) (by norm_num) X (C 2 * (X - C (1 / 2)) * (X - C (-1))) rfl
      witness_hb0 natDegree_X).1 witness_hasFR with h6 | h7
  · exact X_not_Eq6 h6
  · exact X_not_Eq7 h7

/-! ### Sanity values: `a = X`, integer `b = 2 X ^ 2 + X - 1` (note, section 8) -/

theorem sanity_num_1 : pcfNum X (2 * X ^ 2 + X - 1 : ℤ[X]) 1 = 2 := by
  norm_num [pcfNum, pcfSeq]

theorem sanity_den_1 : pcfDen X (2 * X ^ 2 + X - 1 : ℤ[X]) 1 = 1 := by
  norm_num [pcfDen, pcfSeq]

theorem sanity_num_2 : pcfNum X (2 * X ^ 2 + X - 1 : ℤ[X]) 2 = 4 := by
  norm_num [pcfNum, pcfSeq]

theorem sanity_den_2 : pcfDen X (2 * X ^ 2 + X - 1 : ℤ[X]) 2 = 11 := by
  norm_num [pcfDen, pcfSeq]

theorem sanity_pConv_1 :
    EulerFR.pConv (EulerFR.aPoly 1 2 xw 1) (EulerFR.bPoly 1 2 xw) 1 = 2 := by
  rw [aPoly_witness, bPoly_witness]
  norm_num [EulerFR.pConv, EulerFR.pcfP]

theorem sanity_qConv_1 :
    EulerFR.qConv (EulerFR.aPoly 1 2 xw 1) (EulerFR.bPoly 1 2 xw) 1 = 1 := by
  rw [aPoly_witness, bPoly_witness]
  norm_num [EulerFR.qConv, EulerFR.pcfQ]

theorem sanity_pConv_2 :
    EulerFR.pConv (EulerFR.aPoly 1 2 xw 1) (EulerFR.bPoly 1 2 xw) 2 = 4 := by
  rw [aPoly_witness, bPoly_witness]
  norm_num [EulerFR.pConv, EulerFR.pcfP]

theorem sanity_qConv_2 :
    EulerFR.qConv (EulerFR.aPoly 1 2 xw 1) (EulerFR.bPoly 1 2 xw) 2 = 11 := by
  rw [aPoly_witness, bPoly_witness]
  norm_num [EulerFR.qConv, EulerFR.pcfQ]

#print axioms not_onlyIf
#print axioms not_iff

end Arxiv.«2111.04468»
