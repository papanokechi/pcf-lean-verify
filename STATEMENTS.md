# STATEMENTS - statement fidelity of the Lean deposits (A1-A7) against their papers

Reconciliation of two reading passes (reader 1: `STATEMENTS_reader1.md`; reader 2: `STATEMENTS_reader2.md`). Two sequential reading passes by the same agent in one session; independence is procedural only. Isolation between the two passes: no contact found in the saved record; isolation not proven. Paper statements are quoted from the PDFs inside the Zenodo records (record id, PDF page, label); Lean statements are cut verbatim from the built sources. Every tag in this file is **VERIFIED-by-reading**: the paper text and the Lean statement (and the definitions it uses) were read and compared. It is not a machine check of the paper and not a proof that the paper is correct.

## Tag policy

- **MATCH**: the Lean statement says what the paper claim says at the row's stated scope (harmless indexing/notation differences only), **and** the Lean statement is machine-proved in the build (a proving theorem exists, no `sorry`).
- **NARROWER**: the Lean proves strictly less than the paper claims at the row's scope: fewer cases, extra hypotheses, weaker conclusion, the claim is not formalized, or the Lean statement exists but nothing proves it.
- **MISMATCH**: the Lean says something different from, or contradicting, the paper, or is vacuous. None found.
- **NO PAPER STATEMENT**: the record has no paper statement for the row (A5 only: the A1 and A4 papers were found in the follow-up pass, in Zenodo records 19491768 and 23012568, and their 7 rows are assessed). The Lean statement is the deposited claim; it is quoted with a plain-mathematics reading and a docstring-consistency check only. These rows are not counted as MATCH. (operator ruling in the follow-up pass: A5-1..A5-3 were NOT ASSESSED and are now NO PAPER STATEMENT.)
- 'Row-scoped' MATCH: the row label names a sub-fact; the tag is on that sub-fact and the rest of the paper claim is stated as not covered (rows A3-5, A6-2, A7-2).

## Counts (31 rows)

| MATCH | NARROWER | MISMATCH | NO PAPER STATEMENT |
|---|---|---|---|
| 14 | 14 | 0 | 3 |

COUNTS: MATCH=14 NARROWER=14 MISMATCH=0 NO_PAPER_STATEMENT=3 TOTAL=31

Reader 1 alone: MATCH 12, NARROWER 16, NO PAPER STATEMENT 3. Reader 2 alone: MATCH 16, NARROWER 12, NO PAPER STATEMENT 3. The readers agreed on 25 of 31 rows (unchanged by the follow-up pass: the 7 rows added in it all agree).

## Row table

| Row | Artifact | Label | Reader 1 | Reader 2 | **Final** |
|---|---|---|---|---|---|
| A1-1 | A1 | Lemma 6.2 (Casoratian recursion) | MATCH | MATCH | **MATCH** |
| A1-2 | A1 | Theorem 6.3 (Casoratian closed form) | MATCH | MATCH | **MATCH** |
| A1-3 | A1 | Theorem 6.3 for h_n = n^2+3n+1, g_n = q_n/(2n-1)!! | MATCH | MATCH | **MATCH** |
| A1-4 | A1 | Proof of Theorem 6.4(iii): the ratio g_n/h_n telescopes | MATCH | MATCH | **MATCH** |
| A2-1 | A2 | Prop 1 proof, "Convergence and the error identity" (determinant identity); p4 Formal verification | MATCH | MATCH | **MATCH** |
| A2-2 | A2 | Prop 1(i) bracket | NARROWER | NARROWER | **NARROWER** |
| A2-3 | A2 | Prop 1(i) irrationality of V(A,C) | MATCH | MATCH | **MATCH** |
| A2-4 | A2 | Prop 1(ii) growth law, (iii) measure, (iv)/Thm 1 effective constant | NARROWER | NARROWER | **NARROWER** |
| A3-1 | A3 | Lemma 2 (Casoratian) | MATCH | NARROWER | **NARROWER** |
| A3-2 | A3 | Theorem 2(A) (general Casoratian over a commutative ring) | MATCH | MATCH | **MATCH** |
| A3-3 | A3 | Proposition 1 (independence-polynomial identity) | NARROWER | NARROWER | **NARROWER** |
| A3-4 | A3 | Proposition 2 (bracket) | NARROWER | NARROWER | **NARROWER** |
| A3-5 | A3 | Lemma 1 (scaled recurrence; strict-increase sub-fact) | NARROWER | MATCH | **MATCH** |
| A3-6 | A3 | Proposition 4 (sigma2 closed form); Theorem 2(B) sigma3 | NARROWER | NARROWER | **NARROWER** |
| A4-1 | A4 | Lemma 4.1, root set of a_2d at d=2 | MATCH | MATCH | **MATCH** |
| A4-2 | A4 | Lemma 5.1, example d=2, b=3n^2+n+1 | MATCH | MATCH | **MATCH** |
| A4-3 | A4 | Corollary 4.2 (uniqueness on the circle), degree 2 | NARROWER | NARROWER | **NARROWER** |
| A5-1 | A5 | (no paper label) | NO PAPER STATEMENT | NO PAPER STATEMENT | **NO PAPER STATEMENT** |
| A5-2 | A5 | (no paper label) | NO PAPER STATEMENT | NO PAPER STATEMENT | **NO PAPER STATEMENT** |
| A5-3 | A5 | (no paper label) | NO PAPER STATEMENT | NO PAPER STATEMENT | **NO PAPER STATEMENT** |
| A6-1 | A6 | Theorem 1, T0 (convergents), s=+1 | NARROWER | NARROWER | **NARROWER** |
| A6-2 | A6 | Theorem 1, T0 closed form for D>0 | NARROWER | MATCH | **MATCH** |
| A6-3 | A6 | Theorem 1, T0' (double root / prime) | MATCH | MATCH | **MATCH** |
| A6-4 | A6 | Theorem 1, T1 (termination) | NARROWER | NARROWER | **NARROWER** |
| A6-5 | A6 | Theorem 1, T2 (D>0, non-terminating) | NARROWER | NARROWER | **NARROWER** |
| A6-6 | A6 | Theorem 1, T3 (D=0) and T4 (D<0) | NARROWER | NARROWER | **NARROWER** |
| A7-1 | A7 | Proposition 7.1 | MATCH | MATCH | **MATCH** |
| A7-2 | A7 | Theorem 8.1 (thm:main), the Delta=0 case | NARROWER | MATCH | **MATCH** |
| A7-3 | A7 | Theorem 6.2 (Theorem B) | NARROWER | MATCH | **NARROWER** |
| A7-4 | A7 | Theorem 8.1 in full (Eq. 6 and Eq. 7); Remark 8.3 (degenerate case) | NARROWER | MATCH | **NARROWER** |
| A7-5 | A7 | Theorem 9.1 (Theorem A) | NARROWER | NARROWER | **NARROWER** |

## Explicit marks

- **A5: `QEkr.q_ekr` is NOT MACHINE-CHECKED.** Its proof contains `sorry`; the axiom check shows `sorryAx` among its axioms (`[Classical.choice, Quot.sound, propext, sorryAx]`). The deposit is formalized with documented gaps.
  The 12 sorry-free declarations of A5 (axioms `[Classical.choice, Quot.sound, propext]` only), listed separately from `q_ekr`:
  - `QEkr.IsDimIntersectingOf`
  - `QEkr.IsDimIntersectingOf.anti`
  - `QEkr.IsDimIntersectingOf.empty`
  - `QEkr.IsDimIntersectingOf.mono`
  - `QEkr.IsDimIntersectingOf.singleton`
  - `QEkr.IsDimIntersectingOf.univ`
  - `QEkr.pointPencil`
  - `QEkr.pointPencil.contains_centre`
  - `QEkr.pointPencil.isDimIntersectingOf_ge`
  - `QEkr.pointPencil.le_inf_of_mem_mem`
  - `QEkr.pointPencil.mem_iff`
  - `QEkr.pointPencil.uniform_dim`
- **A7: machine-checked scope is Proposition 7.1 (`prop:delta0`, `delta0_prop`) and the Delta = 0 case of Theorem 8.1 (`thm:main`, `main_delta0`) only.** `ThmBStatement` (Theorem 6.2) and `MainStatement` (Theorem 8.1 in full) are statements without proofs in the build tree; Remark 8.3 is proved (`degenerate_not_FR`). The record states that Lean-versus-paper fidelity was checked by AI models only; this file does not change that.
- **A2: the manuscript mentions a Mathlib v4.29.0 survey (PDF page 4); the deposited pin is `v4.34.1`.** The PDF text contains no '4.34'.
- **A3: the README's 'twenty-six axiom cones' matches neither axiom count we have.** The axiom table of the rebuilt A3 (the axiom table of the audit, not included in this folder) has 124 declarations with 5 distinct axiom sets; the A3 `Check.lean` listing in `AXIOMS.md` has 87 lines with 4 distinct sets (re-read from the raw `Check.lean` output in the follow-up pass; the correct A3 total is 5, the fifth set being `[Quot.sound]` on `PcfGeneralCaso.casoMat`, which `Check.lean` does not print: the deposit's `Check.lean` prints 87 of the 124 declarations, while the bundle's `AXIOMS.md` uses `collectAxioms` over all 124). 'Twenty-six' fits neither population; the earlier wording compared it with the 124-row table only, which mixed denominators (follow-up pass, errata note E4, not included).
- **A5: the record contains no PDF** (the A1 and A4 papers were found in the follow-up pass, in records 19491768 and 23012568); the 3 A5 rows are tagged NO PAPER STATEMENT (the Lean statement is the deposited claim).

## Findings about the papers (not about the Lean)

1. **A2 paper, Proposition 1(i): the printed 'exact equality' |V - P_n/Q_n| = 1/(Q_n Q_{n+1}) is false.** It is the gap between adjacent convergents, not the error. Checked numerically (`scripts\s35_a2_equality_check.py`, mpmath at 60 digits, (A,C) in {(1,1),(5,1),(2,3),(1,10)}, n in {1,2,3,5,8}): the equality failed in 20 of 20 cases (relative difference 5e-6 to 2e-2); reader 2's separately implemented exact check gave ratios 0.911 to 0.9995, never 1. The strict bracket P_n/Q_n < V < P_{n+1}/Q_{n+1} held in 20 of 20 cases, and the Lean (`ManuscriptBracket`) states only the bracket, which is why A2-2 is NARROWER rather than MISMATCH. The same equality is used in the paper's irrationality proof and in its Section 5 hypothesis.
2. **A2: the paper says the machine-verified irrationality is conditional on an analytic input; the deposited `irrational_V` is unconditional** (`EvenQuadCFAnalytic` proves `ratio_tendsto_V`). The paper under-states the deposit.
3. **A3 paper, Theorem 2(A), prose:** with the paper's own W_n = p_n q_{n-1} - p_{n-1} q_n, the claim 'W_{n+1} = -d_n W_n' is off by one: the correct statement is W_{n+2} = -d_n W_{n+1} (checked in exact arithmetic on 300 random integer recurrence steps: the printed form fails in 242, the shifted form holds in all). The product formula the Lean states, p_{n+1} q_n - p_n q_{n+1} = (prod_{k<n} -d_k)(p_1 q_0 - p_0 q_1), is correct, so A3-2 is MATCH.
4. **A6 paper:** says the Lean was 'not re-run from a clean machine'; this audit's clean rebuild supersedes that (see `CHECKERS.md`).
5. **A4 paper, PDF pp. 6 and 7: 'd = 2-5' against the Lean's instances d = 2, 3, 5 (added in the follow-up pass).** The closing note of Lemma 4.4 (p. 6) says the gamma arithmetic is 'machine-checked d = 2-5' and the closing note of Lemma 5.1 (p. 7) says '(Machine-checked via omega, d = 2-5: EBR_uplift.lean.)'; the paper's Section 8 and p. 9 say 'd = 2, 3, 5', and the Lean file has gamma instances for d = 2, 3 and 5 only. Found by reader 2 and confirmed by reader 1 (errata note E5, not included). It does not change any row tag; the claim is in a closing note, not in the row statement.

## Disagreements

The readers differed on 6 of 31 rows. Each was resolved against the raw artefacts:

### A3-1 - Lemma 2 (Casoratian)

- Reader 1: **MATCH**; reader 2: **NARROWER**; final: **NARROWER**.
- Resolution: Reader 1 judged the shifted-index core identity (the Lean `pq_casoratian`) and set the scaled display aside; reader 2 counted the scaled display. Lemma 2 as printed has two displays: the Wronskian identity and, 'hence, in scaled variables', P^num_n R_{n-1} - P^num_{n-1} R_n = (-1)^{n-1}/(b_n (prod b_k)^2). Second read of the build tree (run when this file was generated): no Lean declaration in A3's PcfContinuant mentions the scaled P^num/R quantities. The core identity MATCHES; the scaled display is not formalized, so the row as labelled is NARROWER (mild).

### A3-5 - Lemma 1 (scaled recurrence; strict-increase sub-fact)

- Reader 1: **NARROWER**; reader 2: **MATCH**; final: **MATCH**.
- Resolution: Row-scoped. The row label names only the strict-increase sub-fact, which the paper itself tags as the proven part ('strict-increase sub-fact proven (rseq strictMono succ)'). Reader 1 marked NARROWER because boundedness, the limit, the O(1/n^3) tail and delta > 0 of the full Lemma 1 are not in this declaration; that is true and is recorded here, but it is outside the row's scope. On the row's scope the Lean says what the paper says and is proved. The full Lemma 1 is NARROWER.

### A6-2 - Theorem 1, T0 closed form for D>0

- Reader 1: **NARROWER**; reader 2: **MATCH**; final: **MATCH**.
- Resolution: Row-scoped. The row label is 'T0 closed form for D>0'. The Lean statement is that case (s = 1, D > 0, all n : N), proved by `T0_closed_form_proved`. Reader 1 marked NARROWER because the paper's printed closed form is for D != 0 (complex roots when D < 0) and n >= -1; those cases are not in this declaration and are recorded here as not formalized. The paper's own table says 'closed form for D > 0 only'; the D < 0 case belongs to other rows (A6-6).

### A7-2 - Theorem 8.1 (thm:main), the Delta=0 case

- Reader 1: **NARROWER**; reader 2: **MATCH**; final: **MATCH**.
- Resolution: Row-scoped. The row label is 'Theorem 8.1, the Delta=0 case'. `MainDelta0Statement` is exactly that case (B = -k^2, Eq. 7) and `main_delta0` proves it (sorry-free). Reader 1 marked NARROWER because the full Theorem 8.1 (Eq. 6, and Eq. 7 with k^2 + B != 0) is not proved; that is true and is row A7-4. Together with A7-1 this is the whole machine-checked scope of the A7 record.

### A7-3 - Theorem 6.2 (Theorem B)

- Reader 1: **NARROWER**; reader 2: **MATCH**; final: **NARROWER**.
- Resolution: Both readers agree the Lean `ThmBStatement` states Theorem 6.2 correctly (statement fidelity: MATCH). Reader 2 tagged MATCH on statement fidelity alone; reader 1 tagged NARROWER because nothing proves it. Second read (run when this file was generated): no theorem with type `ThmBStatement` exists in the A7 build tree. The record's machine-checked scope is Proposition 7.1 and the Delta = 0 case only, so the paper's claim is not machine-checked: NARROWER.

### A7-4 - Theorem 8.1 in full (Eq. 6 and Eq. 7); Remark 8.3 (degenerate case)

- Reader 1: **NARROWER**; reader 2: **MATCH**; final: **NARROWER**.
- Resolution: Same as A7-3 for `MainStatement` (Theorem 8.1 in full): the statement is faithful, no theorem proves it. Remark 8.3 (degenerate case, `degenerate_not_FR`) is proved and matches. The row combines a statement-only part and a proved part: NARROWER.

Second reads used for the resolutions (run when this file was generated): A3 sources scanned for the scaled P^num/R quantities (0 hits); A7 sources scanned for uses of `ThmBStatement` and `MainStatement` (only their own definitions; no declaration is typed by them); the only A7 theorems in the axiom table with 'main' in the name are `main_delta0` and `main_delta0_of_delta0`.

## Reader agreement (note from the follow-up pass)

Within-agent disagreement rate over all 31 rows (disagreement between two passes by the same agent): 6/31 = 19.4% (unchanged by the follow-up pass: the 7 rows assessed in it all agree). Over the 28 rows that both passes actually tagged it is 6/28 = 21.4%; the initial-pass figure over the 21 rows then assessed was 6/21 = 28.6%. The 25% threshold set for the follow-up pass is not exceeded on its 31-row basis. Seven agreements out of seven is weaker evidence than it looks. Two sequential reading passes by the same agent in one session; independence is procedural only. Reader 2's verdict rule was fixed after reader 1's file was sealed. Isolation between the passes (finding of the follow-up pass): no contact found in the saved record; isolation not proven. For the 24 rows assessed in the initial pass, the saved logs show no reader-2 script opening reader 1's output; unsaved commands leave no log, reader 1's output existed before the reader-2 verdict scripts were written, `ROWS.tsv` was shared by both passes, and both passes were the same agent. Reader 2 paired Lean declarations with the papers from the Lean docstrings, not from a row table.

## Rows

Each row: final tag, both readers' tags, the machine-check status as read from the source, the verbatim paper and Lean quotations (from reader 2's extraction; reader 1's quotations of the same statements are in `STATEMENTS_reader1.md`), and both readers' justifications.

## A1-1 | Lemma 6.2 (Casoratian recursion) | final **FINAL: MATCH**

Reader 1: MATCH. Reader 2: MATCH. Tag strength: VERIFIED-by-reading (follow-up pass: paper from record 19491768).

Machine-check status (read from the source / build tree, not run): `casoratian_step`: no `sorry` token in the proof body (by reading).

#### Paper

**PAPER STATEMENT (added in the follow-up pass)** record 19491768 (`pcf_unified_arxiv.pdf`), PDF page 7, label: Lemma 6.2 (Casoratian recursion). Anchor line as extracted by reader 1 (pdftotext -layout; the full statement is on that page):

~~~~
Lemma 6.2 (Casoratian recursion). The Casoratian
~~~~

The initial pass had no paper for this row (see `KNOWN_ISSUES.md` item 11); the follow-up assessment below supersedes the initial-pass 'NOT ASSESSED' justifications.

#### Lean

**LEAN STATEMENT** `builds\A1\Casoratian.lean`, starting line 80 (`casoratian_step`; the preceding docstring/comment is included)

~~~~
/-- **Lemma 6.2 (Casoratian recursion).**
    If both `h` and `g` solve the reduced recurrence (7), then
        (2n + 3) · W h g (n+1) = (n + 2) · W h g n.
    (Paper, in its indexing:  (2n-1) · W_n = n · W_{n-1}.)

    This is a pure ring identity after substituting the recurrence for
    `h (n+2)` and `g (n+2)`; no special structure of `h`, `g` is used. -/
-- [PROVEN] closed by `linear_combination (hg (n+1)) * eh - (hh (n+1)) * eg`.
theorem casoratian_step (hh hg : ℕ → ℚ)
    (Hh : IsSolution hh) (Hg : IsSolution hg) (n : ℕ) :
    (2 * (n : ℚ) + 3) * W hh hg (n + 1) = ((n : ℚ) + 2) * W hh hg n
~~~~

**LEAN supporting definition/lemma** `builds\A1\Casoratian.lean`, starting line 70 (`W`; the preceding docstring/comment is included)

~~~~
/-- The Casoratian of two sequences, indexed so that
    `W n = h (n+1) * g n - h n * g (n+1)` corresponds to the paper's
    `W_{n+1}`.  (Shift chosen to keep all subscripts in `ℕ`.) -/
def W (h g : ℕ → ℚ) (n : ℕ) : ℚ := h (n + 1) * g n - h n * g (n + 1)
~~~~

**LEAN supporting definition/lemma** `builds\A1\Casoratian.lean`, starting line 55 (`IsSolution`; the preceding docstring/comment is included)

~~~~
/-- A sequence `x : ℕ → ℚ` is a *solution of the reduced recurrence (7)*
    if, for every `n`, reading the recurrence at index `n+2`,
        (2(n+2) - 1) · x (n+2) = (3(n+2) + 1) · x (n+1) - (n+2) · x n.
    Equivalently `(2n+3) · x (n+2) = (3n+7) · x (n+1) - (n+2) · x n`. -/
def IsSolution (x : ℕ → ℚ) : Prop :=
  ∀ n : ℕ, (2 * (n : ℚ) + 3) * x (n + 2)
            = (3 * (n : ℚ) + 7) * x (n + 1) - ((n : ℚ) + 2) * x n
~~~~

Machine-check status (read from the source / build tree, not run): `casoratian_step`: no `sorry` token in the proof body (by reading).

#### Reader 1 justification (initial pass, no paper available; superseded by the follow-up assessment below)

No paper in the A1 record. The Lean file header quotes the paper (Theorem 6.3 and Lemma 6.2, April 2026 manuscript) but the manuscript itself is not in the record. In plain mathematics the Lean statement says: for two solutions hh, hg of the reduced recurrence (2n+3)x(n+2) = (3n+7)x(n+1) - (n+2)x(n) over Q, the Casoratian W(n) = hh(n+1) hg(n) - hh(n) hg(n+1) obeys (2n+3) W(n+1) = (n+2) W(n). The docstring says this is the paper recursion (2n-1) W_n = n W_{n-1} re-indexed (Lean W n = paper W_{n+1}); with m = n+2 the two agree. Consistent with its own docstring; docstring-vs-paper not checkable.

#### Reader 2 justification (initial pass, no paper available; superseded by the follow-up assessment below)

Plain mathematics: if two rational sequences h, g both satisfy (2n+3)x_{n+2} = (3n+7)x_{n+1} - (n+2)x_n, then W n = h(n+1)g(n) - h(n)g(n+1) satisfies (2n+3)W(n+1) = (n+2)W(n). I checked the algebra by hand (substitute the recurrence for h(n+2), g(n+2)); no hypotheses beyond the two recurrences, so not vacuous. The theorem docstring states the same identity and records the paper indexing ((2n-1)W_n = nW_{n-1}, with `W n` = paper W_{n+1}); that is consistent with the statement. No paper PDF exists in the record, so fidelity to a paper is not assessed.

#### Follow-up assessment (paper found in record 19491768; two readers, same agent)

Reader 1 (pdftotext -layout; `scripts\s07_stage2_reader1.py`): **MATCH**. Paper: W_n = n/(2n-1) W_{n-1} for n>=2, W_n = h_n g_{n-1} - h_{n-1} g_n, h and g both solving (7). Lean: W h g n = h(n+1) g n - h n g(n+1) is the paper's W_{n+1}; the Lean identity (2n+3) W(n+1) = (n+2) W(n) is the paper's W_{n+2} = (n+2)/(2n+3) W_{n+1}, i.e. the paper statement for n>=2. IsSolution at index n+2 reproduces (7) at n+2 (2n+3, 3n+7, n+2). The Lean states it for any two solutions over Q, which contains the paper's instance. Proved, no sorry.

Reader 2 (pypdf text with exact arithmetic; `scripts\s08_stage2_reader2.py`, verdict rule fixed in the script header): **MATCH**; anchor on the paper page: True; Lean declaration present with no sorry or extra axiom: True; statement tokens: True; exact arithmetic (120 items): True; no extra assumption binder: True.

Final: **MATCH** (readers agree). Two sequential reading passes by the same agent in one session; independence is procedural only.

## A1-2 | Theorem 6.3 (Casoratian closed form) | final **FINAL: MATCH**

Reader 1: MATCH. Reader 2: MATCH. Tag strength: VERIFIED-by-reading (follow-up pass: paper from record 19491768).

Machine-check status (read from the source / build tree, not run): `casoratian_closed_form`: no `sorry` token in the proof body (by reading).

#### Paper

**PAPER STATEMENT (added in the follow-up pass)** record 19491768 (`pcf_unified_arxiv.pdf`), PDF page 7, label: Theorem 6.3 (Casoratian closed form). Anchor line as extracted by reader 1 (pdftotext -layout; the full statement is on that page):

~~~~
Theorem 6.3 (Casoratian closed form). For all n ≥ 1, Wn = n!/(2n−1)!!
~~~~

The initial pass had no paper for this row (see `KNOWN_ISSUES.md` item 11); the follow-up assessment below supersedes the initial-pass 'NOT ASSESSED' justifications.

#### Lean

**LEAN STATEMENT** `builds\A1\Casoratian.lean`, starting line 107 (`casoratian_closed_form`; the preceding docstring/comment is included)

~~~~
/-- **Theorem 6.3 (Casoratian closed form).**
    For any two solutions `hh`, `hg` of the reduced recurrence (7) whose
    Casoratian has the base value `W₁ = 1` (our `W _ _ 0 = 1`),
        W n = (n+1)! / (2(n+1) - 1)!!     for all n,
    i.e. in the paper's indexing  `W_n = n! / (2n-1)!!` for `n ≥ 1`. -/
-- [PROVEN] succ case closed via Nat.factorial_succ + Nat.doubleFactorial_add_two
-- (omega-normalized indices) + field_simp. Axiom cone is sorryAx-free.
theorem casoratian_closed_form (hh hg : ℕ → ℚ)
    (Hh : IsSolution hh) (Hg : IsSolution hg) (Hbase : BaseValue hh hg) :
    ∀ n : ℕ, W hh hg n = ((n + 1)! : ℚ) / oddDoubleFact (n + 1)
~~~~

**LEAN supporting definition/lemma** `builds\A1\Casoratian.lean`, starting line 98 (`BaseValue`; the preceding docstring/comment is included)

~~~~
/-- The base Casoratian value, in the paper's normalization:
    with `g n = q n / (2n-1)!!` and `h n = n²+3n+1` one has `W₁ = 1`.
    Stated abstractly as a hypothesis so the theorem is about the
    recurrence, not about the convergent sequence `q`. -/
def BaseValue (hh hg : ℕ → ℚ) : Prop := W hh hg 0 = 1
~~~~

**LEAN supporting definition/lemma** `builds\A1\Casoratian.lean`, starting line 49 (`oddDoubleFact`; the preceding docstring/comment is included)

~~~~
/-- The odd double factorial `(2n - 1)!!`, as a rational.
    We use Mathlib's `Nat.doubleFactorial`, evaluated at `2*n - 1`.
    For `n = 0` this is `(-1)!! = 1` by the empty-product convention,
    matching the paper's `(2·0-1)!! = 1`. -/
def oddDoubleFact (n : ℕ) : ℚ := ((2 * n - 1)‼ : ℕ)
~~~~

Machine-check status (read from the source / build tree, not run): `casoratian_closed_form`: no `sorry` token in the proof body (by reading).

#### Reader 1 justification (initial pass, no paper available; superseded by the follow-up assessment below)

No paper in the A1 record. Lean: for solutions hh, hg with base hypothesis W(0) = 1 (BaseValue, an explicit hypothesis, stated abstractly), W(n) = (n+1)!/(2n+1)!! for all n, with oddDoubleFact (n+1) = (2(n+1)-1)!!. Docstring paper statement: W_n = n!/(2n-1)!! for n >= 1; Lean W n = paper W_{n+1}, so consistent. The base value is a hypothesis here; its discharge for the actual convergent sequence is in A1-3 (CasoratianConcrete).

#### Reader 2 justification (initial pass, no paper available; superseded by the follow-up assessment below)

Plain mathematics: for two solutions of the same recurrence whose Casoratian has base value W 0 = 1, W n = (n+1)!/(2n+1)!! for all n (oddDoubleFact (n+1) = (2(n+1)-1)!! with Mathlib's double factorial; the natural-number subtraction in `2 * n - 1` is only hit at n = 0, where it gives 0!! = 1 = (-1)!!, and the theorem only uses n+1 >= 1). The hypothesis `BaseValue` (W 0 = 1) is satisfiable (it is checked for the concrete h, g in A1-3: 5*1 - 1*4 = 1). The theorem docstring states the base-value hypothesis and the paper-indexed form W_n = n!/(2n-1)!!, consistent with the statement; the file-level header text I read does not itself mention the base value, but the theorem docstring does. No paper in the record.

#### Follow-up assessment (paper found in record 19491768; two readers, same agent)

Reader 1 (pdftotext -layout; `scripts\s07_stage2_reader1.py`): **MATCH**. Paper: W_n = n!/(2n-1)!! for n>=1. Lean: for solutions hh, hg with W 0 = 1 (paper W_1 = 1), W n = (n+1)!/(2(n+1)-1)!!, which is the paper's W_{n+1} = (n+1)!/(2n+1)!!. The base hypothesis is the paper's base case W_1 = 5*1-1*4 = 1; the paper's concrete h, g are handled in A1-3. Proved, no sorry.

Reader 2 (pypdf text with exact arithmetic; `scripts\s08_stage2_reader2.py`, verdict rule fixed in the script header): **MATCH**; anchor on the paper page: True; Lean declaration present with no sorry or extra axiom: True; statement tokens: True; exact arithmetic (80 items): True; no extra assumption binder: True.

Final: **MATCH** (readers agree). Two sequential reading passes by the same agent in one session; independence is procedural only.

## A1-3 | Theorem 6.3 for h_n = n^2+3n+1, g_n = q_n/(2n-1)!! | final **FINAL: MATCH**

Reader 1: MATCH. Reader 2: MATCH. Tag strength: VERIFIED-by-reading (follow-up pass: paper from record 19491768).

Machine-check status (read from the source / build tree, not run): `casoratian_concrete`: no `sorry` token in the proof body (by reading).

#### Paper

**PAPER STATEMENT (added in the follow-up pass)** record 19491768 (`pcf_unified_arxiv.pdf`), PDF page 7, label: Theorem 6.3 for h_n = n^2+3n+1, g_n = q_n/(2n-1)!!. Anchor line as extracted by reader 1 (pdftotext -layout; the full statement is on that page):

~~~~
Let hn = n2 +3n+1 (the polynomial solution from Theorem 4.2) and gn = qn /(2n−1)!!
~~~~

The initial pass had no paper for this row (see `KNOWN_ISSUES.md` item 11); the follow-up assessment below supersedes the initial-pass 'NOT ASSESSED' justifications.

#### Lean

**LEAN STATEMENT** `builds\A1\CasoratianConcrete.lean`, starting line 104 (`casoratian_concrete`; the preceding docstring/comment is included)

~~~~
/-- **Goal C.** Concrete closed form for the Casoratian of the PCF:
    `W h g n = (n+1)! / (2(n+1)-1)!!` for all `n`. -/
theorem casoratian_concrete :
    ∀ n, W h g n = ((n + 1)! : ℚ) / oddDoubleFact (n + 1)
~~~~

**LEAN supporting definition/lemma** `builds\A1\CasoratianConcrete.lean`, starting line 32 (`q`; the preceding docstring/comment is included)

~~~~
/-- Convergent denominator sequence `q` of the order-2 PCF
    `α(n) = -n(2n-3)`, `β(n) = 3n+1`, indexed in ℕ to avoid ℕ-subtraction:

      q 0 = 1
      q 1 = 4                       -- = β(1)·q0 + α(1)·q(-1) = 4·1 + 0
      q (n+2) = (3n+7)·q(n+1) - (n+2)(2n+1)·q n.

    Reproduces the Appendix D table  1, 4, 26, 224, 2392, 30432, … -/
def q : ℕ → ℚ
  | 0 => 1
  | 1 => 4
  | (n + 2) => (3 * (n : ℚ) + 7) * q (n + 1) - ((n : ℚ) + 2) * (2 * (n : ℚ) + 1) * q n
~~~~

**LEAN supporting definition/lemma** `builds\A1\CasoratianConcrete.lean`, starting line 45 (`g`; the preceding docstring/comment is included)

~~~~
/-- The reduced-recurrence solution `g n = q n / (2n-1)!!`. -/
def g (n : ℕ) : ℚ := q n / oddDoubleFact n
~~~~

**LEAN supporting definition/lemma** `builds\A1\Casoratian.lean`, starting line 43 (`h`; the preceding docstring/comment is included)

~~~~
/-- The polynomial solution `h n = n² + 3n + 1` (paper: Theorem 4.2),
    coerced to `ℚ`.  We keep it as a standalone function so the final
    theorem can be stated for the concrete `h` of the paper, while the
    recursion lemma is proved for an arbitrary solution. -/
def h (n : ℕ) : ℚ := (n : ℚ) ^ 2 + 3 * (n : ℚ) + 1
~~~~

Machine-check status (read from the source / build tree, not run): `casoratian_concrete`: no `sorry` token in the proof body (by reading).

#### Reader 1 justification (initial pass, no paper available; superseded by the follow-up assessment below)

No paper in the A1 record. Lean: for the concrete h(n) = n^2+3n+1 and g(n) = q(n)/(2n-1)!! (q the denominator sequence of the PCF defined in the file) the closed form W(n) = (n+1)!/(2n+1)!! holds, unconditionally (g_isSolution and g_baseValue are proved in the same file). Consistent with the docstring shift convention.

#### Reader 2 justification (initial pass, no paper available; superseded by the follow-up assessment below)

Plain mathematics: for h n = n^2+3n+1 and g n = q n / (2n-1)!! where q is the convergent-denominator sequence q0=1, q1=4, q(n+2) = (3n+7)q(n+1) - (n+2)(2n+1)q n (the PCF with alpha(n) = -n(2n-3), beta(n) = 3n+1; I checked alpha(n+2) = -(n+2)(2n+1) and beta(n+2) = 3n+7), the Casoratian W h g n equals (n+1)!/(2n+1)!!. This is the concrete instance of A1-2 (the base value 1 is discharged inside the proof, not assumed in the statement). The docstring ('Goal C', table 1, 4, 26, 224, ...) is consistent: q2 = 7*4-2 = 26 and q3 = 10*26-36 = 224. No paper in the record.

#### Follow-up assessment (paper found in record 19491768; two readers, same agent)

Reader 1 (pdftotext -layout; `scripts\s07_stage2_reader1.py`): **MATCH**. Lean instantiates the abstract theorem with h n = n^2+3n+1 and g n = q n / (2n-1)!!, q defined by q 0 = 1, q 1 = 4, q(n+2) = (3n+7) q(n+1) - (n+2)(2n+1) q n. This is the convergent-denominator recurrence of the paper's CF alpha(n) = -n(2n-3), beta(n) = 3n+1 (beta(n+2) = 3n+7, alpha(n+2) = -(n+2)(2n+1)), and reproduces the paper's table 1, 4, 26, 224, 2392, 30432 (p10). The identification of q with the CF's convergent denominators is by the defining recurrence, not by Lean CF machinery. Proved, no sorry.

Reader 2 (pypdf text with exact arithmetic; `scripts\s08_stage2_reader2.py`, verdict rule fixed in the script header): **MATCH**; anchor on the paper page: True; Lean declaration present with no sorry or extra axiom: True; statement tokens: True; exact arithmetic (130 items): True; no extra assumption binder: True.

Final: **MATCH** (readers agree). Two sequential reading passes by the same agent in one session; independence is procedural only.

## A1-4 | Proof of Theorem 6.4(iii): the ratio g_n/h_n telescopes | final **FINAL: MATCH**

Reader 1: MATCH. Reader 2: MATCH. Tag strength: VERIFIED-by-reading (follow-up pass: paper from record 19491768).

Machine-check status (read from the source / build tree, not run): `telescope`: no `sorry` token in the proof body (by reading).

#### Paper

**PAPER STATEMENT (added in the follow-up pass)** record 19491768 (`pcf_unified_arxiv.pdf`), PDF page 8, label: Proof of Theorem 6.4(iii): the ratio g_n/h_n telescopes. Anchor line as extracted by reader 1 (pdftotext -layout; the full statement is on that page):

~~~~
The ratio gn /hn telescopes
~~~~

The initial pass had no paper for this row (see `KNOWN_ISSUES.md` item 11); the follow-up assessment below supersedes the initial-pass 'NOT ASSESSED' justifications.

#### Lean

**LEAN STATEMENT** `builds\A1\CasoratianConcrete.lean`, starting line 117 (`telescope`; the preceding docstring/comment is included)

~~~~
/-- **Goal D.** Rational telescoping identity linking the Casoratian to the
    `g/h` partial-sum differences (paper §6.3):
    `g(n+1)/h(n+1) - g n/h n = - W h g n / (h n · h(n+1))`. -/
theorem telescope (n : ℕ) :
    g (n + 1) / h (n + 1) - g n / h n = - W h g n / (h n * h (n + 1))
~~~~

**LEAN supporting definition/lemma** `builds\A1\CasoratianConcrete.lean`, starting line 110 (`h_pos`; the preceding docstring/comment is included)

~~~~
/-- `h n = n² + 3n + 1 > 0` for all natural `n` (over ℚ). -/
lemma h_pos (n : ℕ) : 0 < h n
~~~~

Machine-check status (read from the source / build tree, not run): `telescope`: no `sorry` token in the proof body (by reading).

#### Reader 1 justification (initial pass, no paper available; superseded by the follow-up assessment below)

No paper in the A1 record. Lean: g(n+1)/h(n+1) - g(n)/h(n) = -W(n)/(h(n) h(n+1)) over Q, an exact rational telescoping identity linking the Casoratian to successive convergent differences. Pure algebra; nothing to compare against a paper.

#### Reader 2 justification (initial pass, no paper available; superseded by the follow-up assessment below)

Plain mathematics: g(n+1)/h(n+1) - g n/h n = - W h g n / (h n * h(n+1)) for the concrete h, g. Since h n > 0 (lemma `h_pos`, proved over Q) the divisions are genuine, so no junk-value x/0 = 0 effect; the identity is the elementary a/b - c/d = (ad-bc)/(bd) with W = h(n+1)g n - h n g(n+1). The docstring ('Goal D', rational telescoping, paper section 6.3) is consistent. No paper in the record.

#### Follow-up assessment (paper found in record 19491768; two readers, same agent)

Reader 1 (pdftotext -layout; `scripts\s07_stage2_reader1.py`): **MATCH**. Row-scoped to the telescoping identity g_n/h_n - g_{n-1}/h_{n-1} = -W_n/(h_n h_{n-1}). Lean at n+1: g(n+1)/h(n+1) - g n/h n = -W h g n/(h n h(n+1)) with W h g n = paper W_{n+1}: the same identity. Not covered: the rest of Theorem 6.4 (convergence rate, p_n formula, S = 4/pi, series (8)); that is outside this row. Proved, no sorry.

Reader 2 (pypdf text with exact arithmetic; `scripts\s08_stage2_reader2.py`, verdict rule fixed in the script header): **MATCH**; anchor on the paper page: True; Lean declaration present with no sorry or extra axiom: True; statement tokens: True; exact arithmetic (40 items): True; no extra assumption binder: True.

Final: **MATCH** (readers agree). Two sequential reading passes by the same agent in one session; independence is procedural only.

## A2-1 | Prop 1 proof, "Convergence and the error identity" (determinant identity); p4 Formal verification | final **FINAL: MATCH**

Reader 1: MATCH. Reader 2: MATCH. Tag strength: VERIFIED-by-reading.

Machine-check status (read from the source / build tree, not run): `determinant`: no `sorry` token in the proof body (by reading).

#### Paper
*Section 3 (proof of (i)-(iii)), paragraph "Convergence and the error identity"* (PDF page 2, extractor poppler pdftotext -layout, extracted lines 44-48 of `reports\stmt_work\r2\23309312_paper_nucleus\p02_pdftotext.txt`)

~~~~
Convergence and the error identity. Since an = 1 and bn = An2 + C ≥ A + C ≥ 2,
the Śleszyński–Pringsheim / Seidel–Stern criterion [3, Ch. 3] gives convergence. The determinant
identity Pn Qn−1 −Pn−1 Qn = (−1)n+1 yields gcd(Pn , Qn ) = 1 and the exact equality |V −Pn /Qn | =
1/(Qn Qn+1 ). From A(n+1)2 ≤ bn+1 ≤ Qn+1 /Qn ≤ bn+1 + 1 (using 0 < Qn−1 /Qn < 1/bn ) the
bracket of (i) follows.
~~~~

*Section 5 "Formal verification"* (PDF page 4, extractor poppler pdftotext -layout, extracted lines 1-15 of `reports\stmt_work\r2\23309312_paper_nucleus\p04_pdftotext.txt`)

~~~~
5    Formal verification
The finitary core of part (i) is formalized in Lean 4 / Mathlib. Specifically, the determinant identity
Pn+1 Qn − Pn Qn+1 = (−1)n , the unbounded growth of the convergent denominators Qn , and the
irrationality conclusion from the error identity are machine-checked, each with axiom cone exactly
{propext, Classical.choice, Quot.sound} and no sorryAx; the build reports zero sorry and zero
errors.
    The convergence-and-exact-error input — that the continued fraction converges to a real L
with |Qn L − Pn | = 1/Qn+1 for all n — is supplied to the verified core as a hypothesis, and is
established analytically in §1 above. A source survey of Mathlib (v4.29.0) found that its continued-
fraction convergence and error theorems are specialized to the regular-continued-fraction algorithm
GenContFract.of v for a pre-known real v, and do not apply to the recurrence bn = An2 + C;
no general (Seidel–Stern / Pringsheim) convergence criterion or exact-error identity for a user-
supplied generalized continued fraction is currently present. Consequently the machine-verified
statement is: irrationality of V (A, C) is formally verified conditional on the analytic input above,
the unconditional discharge of which remains a separate problem.
~~~~

#### Lean

**LEAN STATEMENT** `builds\A2\EvenQuadCF.lean`, starting line 37 (`determinant`)

~~~~
theorem determinant (A C n : ℕ) :
    (P A C n : ℤ) * prevQ A C n - (prevP A C n : ℤ) * Q A C n =
      (-1 : ℤ) ^ (n + 1)
~~~~

**LEAN supporting definition/lemma** `builds\A2\EvenQuadCF.lean`, starting line 12 (`b`)

~~~~
def b (A C n : ℕ) : ℕ := A * n ^ 2 + C
~~~~

**LEAN supporting definition/lemma** `builds\A2\EvenQuadCF.lean`, starting line 15 (`continuant`; the preceding docstring/comment is included)

~~~~
-- A state at index n stores the terms at indices n-1 and n, including n=0.
def continuant (A C u v : ℕ) : ℕ → ℕ × ℕ
  | 0 => (u, v)
  | n + 1 =>
      let s := continuant A C u v n
      (s.2, b A C (n + 1) * s.2 + s.1)
~~~~

**LEAN supporting definition/lemma** `builds\A2\EvenQuadCF.lean`, starting line 21 (`P`)

~~~~
def P (A C n : ℕ) : ℕ := (continuant A C 1 1 n).2
~~~~

**LEAN supporting definition/lemma** `builds\A2\EvenQuadCF.lean`, starting line 22 (`prevP`)

~~~~
def prevP (A C n : ℕ) : ℕ := (continuant A C 1 1 n).1
~~~~

**LEAN supporting definition/lemma** `builds\A2\EvenQuadCF.lean`, starting line 23 (`Q`)

~~~~
def Q (A C n : ℕ) : ℕ := (continuant A C 0 1 n).2
~~~~

**LEAN supporting definition/lemma** `builds\A2\EvenQuadCF.lean`, starting line 24 (`prevQ`)

~~~~
def prevQ (A C n : ℕ) : ℕ := (continuant A C 0 1 n).1
~~~~

Machine-check status (read from the source / build tree, not run): `determinant`: no `sorry` token in the proof body (by reading).

#### Reader 1 justification

Paper (p2) states the determinant identity P_n Q_{n-1} - P_{n-1} Q_n = (-1)^{n+1}; Lean `determinant` is P(n) prevQ(n) - prevP(n) Q(n) = (-1)^(n+1) with prevQ n = Q_{n-1}, prevP n = P_{n-1} (initial data P_0 = Q_0 = 1, P_{-1} = 1, Q_{-1} = 0). Same sign, same indexing, for all n >= 0 and all naturals A, C. Paper p4 states the shifted form P_{n+1}Q_n - P_nQ_{n+1} = (-1)^n, which is the same identity re-indexed. SPEC CORRECTION: ROWS.tsv gave page 3; the determinant sentence is on PDF page 2 (p4 for the Lean description).

#### Reader 2 justification

`determinant` states, for all natural A, C, n with no hypotheses, P_n*Q_{n-1} - P_{n-1}*Q_n = (-1)^(n+1) in Z, where P, Q come from `continuant` with P_{-1}=1, P_0=1, Q_{-1}=0, Q_0=1 and b(n) = A n^2 + C; this is exactly the determinant identity printed on PDF page 2 and the (-1)^n form of section 5 on page 4 (index shift n -> n+1). MATCH applies to the determinant identity only. The same paragraph of the paper also asserts gcd(P_n,Q_n)=1 (not in this declaration) and the 'exact equality' |V - P_n/Q_n| = 1/(Q_n Q_{n+1}); that equality is false: the exact rational check in logs\s41_checks_r2.txt (A=C=1, n=0..5) gives |V-P_n/Q_n| / (1/(Q_nQ_{n+1})) = 0.911, 0.982, 0.994, 0.998, 0.999, 0.9995, never 1, and equality would force V to be a convergent, hence rational. The Lean does not formalize that false equality (and contains `exact_error_impossible` refuting an all-index exact-error hypothesis). Section 5 (p4) calls the Lean core 'conditional on the analytic input'; see the version note in the header.

Extraction / ambiguity note: pdftotext shows exponents detached (e.g. "(-1)n+1"); the formula is unambiguous from the pypdf text and the Lean. The middle term "= 1/(Q_n Q_{n+1})" appears in both extractors, so it is not an extraction artifact.

## A2-2 | Prop 1(i) bracket | final **FINAL: NARROWER**

Reader 1: NARROWER. Reader 2: NARROWER. Tag strength: VERIFIED-by-reading.

Machine-check status (read from the source / build tree, not run): `ManuscriptBracket` (a definition): no `sorry` token in its own text; code `sorry` token lines in the whole file: none; `manuscript_bracket_V`: no `sorry` token in the proof body (by reading).

#### Paper
*Proposition 1 and part (i), pdftotext (absolute-value bars are lost in this extractor)* (PDF page 2, extractor poppler pdftotext -layout, extracted lines 3-13 of `reports\stmt_work\r2\23309312_paper_nucleus\p02_pdftotext.txt`)

~~~~
Proposition 1. Let A, C ∈ Z≥1 , put t =        C/A and ∆ = −4AC < 0, and let

                                                                   1
                                       V (A, C) = 1 + K                  .
                                                          n≥1 An2 + C

    (i) Irrationality with explicit bracket. V (A, C) is irrational, and for every n ≥ 1

                             1                                  Pn      1          1
                                      ¦     < V (A, C) −           =         <             .
                   A(n+1)2 + C + 1 Q2n                          Qn   Qn Qn+1   A(n+1)2 Q2n
~~~~

*Same, pypdf (the absolute-value bars survive as control characters, shown as U+00A6)* (PDF page 2, extractor pypdf (cross-check), extracted lines 2-21 of `reports\stmt_work\r2\23309312_paper_nucleus\p02_pypdf.txt`)

~~~~
Proposition 1.LetA, C∈Z ≥1, putt=
p
C/Aand∆ =−4AC <0, and let
V(A, C) = 1 + K
n≥1
1
An2 +C .
(i)Irrationality with explicit bracket.V(A, C)is irrational, and for everyn≥1
1¦
A(n+1)2 +C+ 1
¦
Q2n
<
V(A, C)− Pn
Qn
 = 1
QnQn+1
< 1
A(n+1)2 Q2n
.
~~~~

#### Lean

**LEAN STATEMENT** `builds\A2\EvenQuadCF.lean`, starting line 117 (`ManuscriptBracket`)

~~~~
def ManuscriptBracket (A C : ℕ) (L : ℝ) : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    1 / (((b A C (n + 1) : ℕ) + 1 : ℝ) * (Q A C n : ℝ) ^ 2) <
      |L - (P A C n : ℝ) / Q A C n| ∧
    |L - (P A C n : ℝ) / Q A C n| <
      1 / ((A * (n + 1) ^ 2 : ℕ) * (Q A C n : ℝ) ^ 2)
~~~~

**LEAN STATEMENT** `builds\A2\EvenQuadCFAnalytic.lean`, starting line 287 (`manuscript_bracket_V`)

~~~~
theorem manuscript_bracket_V {A C : ℕ} (hA : 1 ≤ A) (hC : 1 ≤ C) :
    ManuscriptBracket A C (V A C)
~~~~

**LEAN supporting definition/lemma** `builds\A2\EvenQuadCFAnalytic.lean`, starting line 18 (`V`)

~~~~
noncomputable def V (A C : ℕ) : ℝ := sSup (Set.range (lower A C))
~~~~

**LEAN supporting definition/lemma** `builds\A2\EvenQuadCFAnalytic.lean`, starting line 14 (`ratio`)

~~~~
def ratio (A C n : ℕ) : ℝ := (P A C n : ℝ) / Q A C n
~~~~

**LEAN supporting definition/lemma** `builds\A2\EvenQuadCFAnalytic.lean`, starting line 15 (`lower`)

~~~~
def lower (A C n : ℕ) : ℝ := min (ratio A C n) (ratio A C (n + 1))
~~~~

**LEAN supporting definition/lemma** `builds\A2\EvenQuadCFAnalytic.lean`, starting line 230 (`ratio_tendsto_V`)

~~~~
theorem ratio_tendsto_V {A C : ℕ} (hA : 1 ≤ A) (hC : 1 ≤ C) :
    Tendsto (ratio A C) atTop (𝓝 (V A C))
~~~~

**LEAN supporting definition/lemma** `builds\A2\EvenQuadCF.lean`, starting line 114 (`ExactError`)

~~~~
def ExactError (A C : ℕ) (L : ℝ) : Prop :=
  ∀ n : ℕ, |(Q A C n : ℝ) * L - P A C n| = 1 / (Q A C (n + 1) : ℝ)
~~~~

**LEAN supporting definition/lemma** `builds\A2\EvenQuadCF.lean`, starting line 222 (`exact_error_impossible`; the preceding docstring/comment is included)

~~~~
-- The manuscript's all-index exact identity is already inconsistent at n=0,1.
theorem exact_error_impossible {A C : ℕ} (hA : 1 ≤ A) (hC : 1 ≤ C)
    (L : ℝ) : ¬ ExactError A C L
~~~~

Machine-check status (read from the source / build tree, not run): `ManuscriptBracket` (a definition): no `sorry` token in its own text; code `sorry` token lines in the whole file: none; `manuscript_bracket_V`: no `sorry` token in the proof body (by reading).

#### Reader 1 justification

The two-sided inequalities match exactly: lower 1/((A(n+1)^2+C+1) Q_n^2) (Lean: b(n+1)+1 with b(n+1) = A(n+1)^2+C), upper 1/(A(n+1)^2 Q_n^2), strict, for n >= 1, A, C >= 1 (the Lean states it for the limit V A C = sSup of the lower convergent ratios; ratio_tendsto_V shows V is the limit of the convergents). NARROWER because the paper statement also asserts the middle equality |V - P_n/Q_n| = 1/(Q_n Q_{n+1}), which Lean `ManuscriptBracket` does not state. FINDING (checked numerically, s35, 20/20 cases): that equality is FALSE as printed (relative difference 5e-6 to 2e-2; it is the gap between ADJACENT convergents, the Lean lemma adjacent_gap, not the error |V - P_n/Q_n|); the strict bracket itself holds in all 20 cases. So the paper proof of the bracket is flawed as written but the bracket, and the Lean statement, are true.

#### Reader 2 justification

The Lean `ManuscriptBracket A C L` (n >= 1) is 1/((b(n+1)+1) Q_n^2) < |L - P_n/Q_n| < 1/(A(n+1)^2 Q_n^2) with b(n+1) = A(n+1)^2 + C, and `manuscript_bracket_V` proves it for L = V A C (V := sSup of the range of min(P_n/Q_n, P_{n+1}/Q_{n+1}); `ratio_tendsto_V` shows the convergents tend to V) for A, C >= 1. These are exactly the two outer inequalities of Prop 1(i). The paper's printed (i) also contains the middle term |V - P_n/Q_n| = 1/(Q_n Q_{n+1}), which is not in the Lean and is false (see A2-1: the ratio to the claimed value is < 1); so the Lean proves strictly less than the paper's printed statement, and what it omits is refutable. I chose NARROWER rather than MISMATCH because every inequality the Lean states is the paper's own and true; the omitted equality is contradicted by the Lean file itself (`ExactError`, `exact_error_impossible`). The irrationality claim of (i) is row A2-3.

Extraction / ambiguity note: pdftotext drops the absolute-value bars in (i); pypdf keeps them as control characters (shown as U+00A6). The bars are confirmed by the pypdf text and by the Lean statement.

## A2-3 | Prop 1(i) irrationality of V(A,C) | final **FINAL: MATCH**

Reader 1: MATCH. Reader 2: MATCH. Tag strength: VERIFIED-by-reading.

Machine-check status (read from the source / build tree, not run): `irrational_V`: no `sorry` token in the proof body (by reading).

#### Paper
*Section 3, paragraph "Irrationality"* (PDF page 2, extractor poppler pdftotext -layout, extracted lines 50-54 of `reports\stmt_work\r2\23309312_paper_nucleus\p02_pdftotext.txt`)

~~~~
Irrationality. From (i), |Qn V − Pn | = Qn |V − Pn /Qn | = 1/Qn+1 → 0 while Qn+1 → ∞. If
V = p/q then Qn V − Pn = (Qn p − Pn q)/q is a rational of denominator dividing q; were it nonzero
it would be ≥ 1/q in absolute value, contradicting 1/Qn+1 < 1/q for large n. Hence Qn p − Pn q = 0
for all large n, forcing p/q = Pn /Qn in lowest terms (as gcd(Pn , Qn ) = 1) for two consecutive such
n; but then Qn = Qn+1 = q, contradicting strict monotonicity of Qn . Thus V ∈     / Q.
~~~~

*Section 5, second paragraph (includes the Mathlib v4.29.0 survey sentence)* (PDF page 4, extractor poppler pdftotext -layout, extracted lines 7-15 of `reports\stmt_work\r2\23309312_paper_nucleus\p04_pdftotext.txt`)

~~~~
    The convergence-and-exact-error input — that the continued fraction converges to a real L
with |Qn L − Pn | = 1/Qn+1 for all n — is supplied to the verified core as a hypothesis, and is
established analytically in §1 above. A source survey of Mathlib (v4.29.0) found that its continued-
fraction convergence and error theorems are specialized to the regular-continued-fraction algorithm
GenContFract.of v for a pre-known real v, and do not apply to the recurrence bn = An2 + C;
no general (Seidel–Stern / Pringsheim) convergence criterion or exact-error identity for a user-
supplied generalized continued fraction is currently present. Consequently the machine-verified
statement is: irrationality of V (A, C) is formally verified conditional on the analytic input above,
the unconditional discharge of which remains a separate problem.
~~~~

#### Lean

**LEAN STATEMENT** `builds\A2\EvenQuadCFAnalytic.lean`, starting line 312 (`irrational_V`)

~~~~
theorem irrational_V {A C : ℕ} (hA : 1 ≤ A) (hC : 1 ≤ C) :
    Irrational (V A C)
~~~~

**LEAN supporting definition/lemma** `builds\A2\EvenQuadCFAnalytic.lean`, starting line 18 (`V`)

~~~~
noncomputable def V (A C : ℕ) : ℝ := sSup (Set.range (lower A C))
~~~~

Machine-check status (read from the source / build tree, not run): `irrational_V`: no `sorry` token in the proof body (by reading).

#### Reader 1 justification

Paper Prop 1(i): V(A,C) is irrational for A, C in Z>=1. Lean `irrational_V`: Irrational (V A C) for naturals A, C >= 1, with V the limit of the convergents (ratio_tendsto_V). Same hypotheses and conclusion, and unconditional. NOTE: paper p4 ("Formal verification") says the machine-verified statement is irrationality CONDITIONAL on an analytic input supplied as a hypothesis (|Q_n L - P_n| = 1/Q_{n+1}); the deposited Lean has no such hypothesis, it proves convergence itself in EvenQuadCFAnalytic.lean. So the paper under-states what the deposit proves; also that supplied input (the exact error identity) is the one that is false as printed (see A2-2).

#### Reader 2 justification

`irrational_V` proves Irrational (V A C) for all natural A, C >= 1, with no convergence or exact-error hypothesis; V is the sSup of the lower envelope of consecutive convergents and `ratio_tendsto_V` shows P_n/Q_n -> V, so V is the continued-fraction value. That is the claim 'V(A,C) is irrational' of Prop 1(i). Two caveats outside the statement: the paper's printed proof (p2) uses the false exact equality |Q_n V - P_n| = 1/Q_{n+1}, while the Lean goes through the (true) bracket; and Section 5 (p4) describes the machine-checked result as conditional on the analytic input, whereas the deposited Lean is unconditional, so that sentence of the manuscript is out of date relative to the deposit. Version note: the A2 PDF text mentions a Mathlib 'v4.29.0' survey on p4 (and no other Lean version), the deposited A2 lean-toolchain pin is v4.34.1, and '4.34' does not occur anywhere in the A2 PDF text (see the runtime scan in the header).

Extraction / ambiguity note: pdftotext: "V ∈/ Q" is the garbled "V is not in Q"; unambiguous in context.

## A2-4 | Prop 1(ii) growth law, (iii) measure, (iv)/Thm 1 effective constant | final **FINAL: NARROWER**

Reader 1: NARROWER. Reader 2: NARROWER. Tag strength: VERIFIED-by-reading.

#### Paper
*Proposition 1 (ii), (iii), (iv)* (PDF page 2, extractor poppler pdftotext -layout, extracted lines 15-40 of `reports\stmt_work\r2\23309312_paper_nucleus\p02_pdftotext.txt`)

~~~~
 (ii) Growth law with a sinh constant. For every n ≥ 1,

                   log Qn = 2n log n − 2n + log(2πn) + n log A + K(A, C) + θn ,           θn → 0,

       where                                     p
                                          sinh(π C/A)                   p    2
                         K(A, C) = log         p         = − log Γ(1 − i C/A) .
                                             π C/A
                             ¦
(iii) Measure. µ V (A, C) = 2, and V (A, C) admits an effective measure function: with q0 =
      QN0 (A,C) , where N0 (A, C) is the least index n such that

                                                          ¦¦ 2 log log Qn ¦2
                                    A(n+1)2 + C + 1                          ≤ 4A                   (∗)
                                                                log Qn

       holds for that n and all larger indices, one has, for all reduced p/q with q ≥ q0 ,
                                                            ¦                 ¦2
                                                p   1           2 log log q         1
                                     V (A, C) −   > 2                                 .
                                                q  q               log q           4A

       (Numerically N0 = 40, 4, 15, 34 for (A, C) = (1, 1), (5, 1), (2, 3), (1, 10).)

(iv) Effective constant on C ≤ A. If C ≤ A (so t ≤ 1), the approach to K(A, C) is controlled
     by exact coefficients down to O(n−4 ) with a rigorous remainder (Theorem 1).
~~~~

*Theorem 1 (Section 4)* (PDF page 3, extractor poppler pdftotext -layout, extracted lines 40-50 of `reports\stmt_work\r2\23309312_paper_nucleus\p03_pdftotext.txt`)

~~~~
Theorem 1. For t ≤ 1 and every n ≥ 1,
                                   t2     t2    t2 (t2 − 1)   t4
                            Ξn = −    + 2+             3
                                                            − 4 + R5 (n),
                                   n     2n         6n       4n
where the four displayed coefficients are exact, and the remainder obeys
                                       |c5 (t)|               t6    4   t2
                           |R5 (n)| ≤ E(t)  5
                                                ,  c5 (t) = − 15 + t6 + 30 ,
                                         n
with E(t) an explicit, monotone-increasing envelope satisfying E(t) ≤ E(1) ≤ 1.2193 on (0, 1].
~~~~

NOT FORMALIZED: there is no Lean statement for this row in the deposit (spec lean_file "-").

#### Lean

(no Lean statement)

#### Reader 1 justification

NOT FORMALIZED. Prop 1 (ii) the growth law log Q_n = 2n log n - 2n + log(2 pi n) + n log A + K(A,C) + theta_n, (iii) irrationality measure 2 with effective constant, (iv)/Theorem 1 (effective Stirling coefficients on C <= A) have no Lean statement in the deposit. The paper p4 says only the finitary core of (i) is machine-checked. Separate flag: p4 says the Mathlib source survey was of v4.29.0, while the deposited Lean pin is v4.34.1 (lean-toolchain).

#### Reader 2 justification

NOT FORMALIZED: there is no Lean declaration for the growth law (ii) (log Q_n asymptotics with the sinh constant K(A,C)), the measure statement (iii) (mu(V)=2 and the effective measure function with N0(A,C)), or the effective-constant Theorem 1 / (iv) on C <= A. The paper itself (section 5, p4) states that only the finitary core of part (i) is formalized. The paper claims more than the Lean does, hence NARROWER (policy: lean_file '-' rows).

Extraction / ambiguity note: pdftotext garbles the displayed formulas of (ii), (iii) and Theorem 1 (fractions, square roots and exponents are detached); I did not use any formula from them in a verdict, since the verdict only needs the fact that no Lean counterpart exists.

## A3-1 | Lemma 2 (Casoratian) | final **FINAL: NARROWER**

Reader 1: MATCH. Reader 2: NARROWER. Tag strength: VERIFIED-by-reading.

Resolution of the disagreement: Reader 1 judged the shifted-index core identity (the Lean `pq_casoratian`) and set the scaled display aside; reader 2 counted the scaled display. Lemma 2 as printed has two displays: the Wronskian identity and, 'hence, in scaled variables', P^num_n R_{n-1} - P^num_{n-1} R_n = (-1)^{n-1}/(b_n (prod b_k)^2). Second read of the build tree (run when this file was generated): no Lean declaration in A3's PcfContinuant mentions the scaled P^num/R quantities. The core identity MATCHES; the scaled display is not formalized, so the row as labelled is NARROWER (mild).

Machine-check status (read from the source / build tree, not run): `pq_casoratian`: no `sorry` token in the proof body (by reading).

#### Paper
*Lemma 2* (PDF page 3, extractor poppler pdftotext -layout, extracted lines 51-57 of `reports\stmt_work\r2\23072950_delta_characterization\p03_pdftotext.txt`)

~~~~
Lemma 2 (Casoratian; proven, Section 7). The discrete Wronskian of pn , qn is pn qn−1 − pn−1 qn =
(−1)n−1 ; hence, in scaled variables,

                                                          (−1)n−1
                                            num
                             Pnnum Rn−1 − Pn−1  Rn =       Qn−1 ¦2 .
                                                       bn   k=1 bk
~~~~

*Re-indexing remark after Lemma 2* (PDF page 4, extractor poppler pdftotext -layout, extracted lines 1-3 of `reports\stmt_work\r2\23072950_delta_characterization\p04_pdftotext.txt`)

~~~~
The initial data p−1 =1, p0 =1, q−1 =0, q0 =1 give p1 =b1 +1 and q1 =b1 , so Lemma 2 is exactly the
convergent Casoratian pn+1 qn − pn qn+1 = (−1)n of Theorem 1 re-indexed by n 7→ n + 1; the Lean
statement uses that shifted index and the equivalent sign (−1)n .
~~~~

#### Lean

**LEAN STATEMENT** `builds\A3\PcfContinuant\Basic.lean`, starting line 79 (`pq_casoratian`; the preceding docstring/comment is included)

~~~~
/-- The exact Casoratian identity for PCF convergents: with `p 0 = 1, p 1 = b 1 + 1`,
`q 0 = 1, q 1 = b 1`, both solving `s (n+2) = b (n+2) s (n+1) + s n`,
`p (n+1) * q n - p n * q (n+1) = (-1)^n`. -/
theorem pq_casoratian {b p q : ℕ → R}
    (hp : IsSol b p) (hq : IsSol b q)
    (hp0 : p 0 = 1) (hp1 : p 1 = b 1 + 1) (hq0 : q 0 = 1) (hq1 : q 1 = b 1) (n : ℕ) :
    p (n + 1) * q n - p n * q (n + 1) = (-1) ^ n
~~~~

**LEAN supporting definition/lemma** `builds\A3\PcfContinuant\Basic.lean`, starting line 49 (`IsSol`; the preceding docstring/comment is included)

~~~~
/-- A second-order linear recurrence `s (n+2) = c (n+2) * s (n+1) + s n`. -/
def IsSol (c s : ℕ → R) : Prop := ∀ n, s (n + 2) = c (n + 2) * s (n + 1) + s n
~~~~

Machine-check status (read from the source / build tree, not run): `pq_casoratian`: no `sorry` token in the proof body (by reading).

#### Reader 1 justification

Paper Lemma 2: p_n q_{n-1} - p_{n-1} q_n = (-1)^{n-1}; the paper (p4) says explicitly that Lean uses the shifted index and equivalent sign: p_{n+1} q_n - p_n q_{n+1} = (-1)^n. Lean `pq_casoratian` over any CommRing R with b arbitrary, p, q solutions of the continuant recurrence, p0 = 1, p1 = b1+1, q0 = 1, q1 = b1 (exactly the paper initial data p_{-1}=1, p_0=1, q_{-1}=0, q_0=1 after one step). Lean is at least as general (any commutative ring). The scaled-variable second display of Lemma 2 (with P^num_n, R_n) is not stated in Lean.

#### Reader 2 justification

The Lean `pq_casoratian` (over any CommRing, with IsSol b p, IsSol b q, p0=1, p1=b1+1, q0=1, q1=b1) gives p(n+1)q n - p n q(n+1) = (-1)^n for all n; with the paper's n -> n+1 shift this is the first formula of Lemma 2 (p_n q_{n-1} - p_{n-1} q_n = (-1)^{n-1}), and the paper itself says on p4 that Lemma 2 is this identity re-indexed ('the Lean statement uses that shifted index and the equivalent sign (-1)^n'); the n=0 case checks (b1+1) - b1 = 1. Lemma 2 also claims the scaled identity P^num_n R_{n-1} - P^num_{n-1} R_n = (-1)^{n-1}/(b_n (prod_{k<n} b_k)^2) (my reading of a garbled display); that scaled form is not stated in this Lean theorem, so the Lean proves strictly less than Lemma 2 as printed. NARROWER is therefore strict but mild: the core identity is formalized.

Extraction / ambiguity note: The denominator of the scaled identity is garbled in pdftotext ("bn Qn-1 ¦ 2 k=1 bk"); I read it as b_n (prod_{k=1}^{n-1} b_k)^2, which is what dividing (-1)^{n-1} by Pi_n Pi_{n-1} gives. Not used for the verdict beyond noting the scaled form is absent from the Lean.

## A3-2 | Theorem 2(A) (general Casoratian over a commutative ring) | final **FINAL: MATCH**

Reader 1: MATCH. Reader 2: MATCH. Tag strength: VERIFIED-by-reading.

Machine-check status (read from the source / build tree, not run): `pq_casoratianG`: no `sorry` token in the proof body (by reading).

#### Paper
*Theorem 2(A), pdftotext* (PDF page 9, extractor poppler pdftotext -layout, extracted lines 24-37 of `reports\stmt_work\r2\23072950_delta_characterization\p09_pdftotext.txt`)

~~~~
Theorem 2 (v1.3–v1.4 formal additions; proven). The following hold with clean axiom cones.
 (A) General Casoratian over a commutative ring. IsSol.isSolG, casoratian stepG,
     casoratian eqG, pq casoratianG: over any CommRing R, for arbitrary coefficient sequences
     c, d : N → R, every solution of the general second-order linear recurrence sn+2 =
             Q+ dn sn has
     cn+2 sn+1            ¦ Casoratian Wn = pn qn−1 −Q   pn−1 qn obeying
                                                                     ¦       Wn+1 = −dn Wn , hence
     Wn =       k<n (−dk ) W 0 and p    q
                                     n+1 n − p  q
                                               n n+1 =     k<n (−dk )  (p 1 0 − p0 q1 ). Specialized at
                                                                           q
     d ≡ 1 (casoratian eqG recovers classical), this is the (−1)n identity of Lemma 2: the
     v1.2 Casoratian results are exactly its unit-coefficient case (a faithfulness witness for the
     generalization).
~~~~

*Theorem 2(A), pypdf* (PDF page 9, extractor pypdf (cross-check), extracted lines 25-41 of `reports\stmt_work\r2\23072950_delta_characterization\p09_pypdf.txt`)

~~~~
Theorem 2(v1.3–v1.4 formal additions;proven).The following hold with clean axiom cones.
(A) General Casoratian over a commutative ring. IsSol.isSolG, casoratian stepG,
casoratian eqG, pq casoratianG: over any CommRingR , for arbitrary coefficient sequences
c, d : N→R , every solution of the general second-order linear recurrence sn+2 =
cn+2 sn+1 + dn sn has Casoratian Wn = pnqn−1 −p n−1qn obeying Wn+1 = −dn Wn, hence
Wn =
¦Q
k<n(−dk)
¦
W0 and pn+1qn −p nqn+1 =
¦Q
k<n(−dk)
¦
(p1q0 −p 0q1). Specialized at
d≡ 1( casoratian eqG recovers classical), this is the( −1)n identity of Lemma 2: the
v1.2 Casoratian results are exactly its unit-coefficient case (a faithfulness witness for the
generalization).
~~~~

#### Lean

**LEAN STATEMENT** `builds\A3\PcfContinuant\Basic.lean`, starting line 124 (`pq_casoratianG`; the preceding docstring/comment is included)

~~~~
/-- **General convergent Casoratian.** For two solutions `p`, `q` of the same general
recurrence, `p (n+1) q n - p n q (n+1) = (∏_{k<n} -(d k)) · (p 1 q 0 - p 0 q 1)`.
The classical `pq_casoratian` is the `d ≡ 1`, normalized-initial-data specialization. -/
theorem pq_casoratianG {c d p q : ℕ → R} (hp : IsSolG c d p) (hq : IsSolG c d q)
    (n : ℕ) :
    p (n + 1) * q n - p n * q (n + 1)
      = (∏ k ∈ Finset.range n, -(d k)) * (p 1 * q 0 - p 0 * q 1)
~~~~

**LEAN supporting definition/lemma** `builds\A3\PcfContinuant\Basic.lean`, starting line 54 (`IsSolG`; the preceding docstring/comment is included)

~~~~
/-- The **general** second-order linear recurrence
`s (n+2) = c (n+2) * s (n+1) + d n * s n`, with an arbitrary lower coefficient `d`.
The classical `IsSol` is the special case `d ≡ 1` (see `IsSol.isSolG`). -/
def IsSolG (c d s : ℕ → R) : Prop := ∀ n, s (n + 2) = c (n + 2) * s (n + 1) + d n * s n
~~~~

Machine-check status (read from the source / build tree, not run): `pq_casoratianG`: no `sorry` token in the proof body (by reading).

#### Reader 1 justification

Paper Theorem 2(A): over any commutative ring, c, d arbitrary, solutions of s_{n+2} = c_{n+2} s_{n+1} + d_n s_n have W_{n+1} = -d_n W_n and p_{n+1}q_n - p_n q_{n+1} = (prod_{k<n} (-d_k)) (p_1 q_0 - p_0 q_1). Lean `pq_casoratianG` is exactly the product formula. The companion items (casoratian_stepG, casoratian_eqG, IsSol.isSolG) are separate declarations not in this row.

#### Reader 2 justification

`pq_casoratianG` (over any CommRing R, arbitrary c, d : N -> R, p and q both solutions of s(n+2) = c(n+2)s(n+1) + d(n)s(n)) states p(n+1)q n - p n q(n+1) = (prod_{k<n} -(d k)) * (p1 q0 - p0 q1), which is the last displayed formula of Theorem 2(A) verbatim up to notation; the d = 1 specialization is the (-1)^n identity as the paper says. The prose in Theorem 2(A) has an indexing slip: with the paper's own W_n = p_n q_{n-1} - p_{n-1} q_n, the claim 'W_{n+1} = -d_n W_n' is off by one (it holds for the Lean-style V_n = p_{n+1} q_n - p_n q_{n+1}, or as W_{n+2} = -d_n W_{n+1}); the explicit product formula, which is what the Lean states, is correct. I count the row as MATCH because the product formula is the paper's claim for the formalized object.

Extraction / ambiguity note: Both extractors give the same text; the products and sums over k<n are garbled in pdftotext but clear in pypdf. The off-by-one remark is my reading of the printed W_n definition and recurrence (both extractors agree on them).

## A3-3 | Proposition 1 (independence-polynomial identity) | final **FINAL: NARROWER**

Reader 1: NARROWER. Reader 2: NARROWER. Tag strength: VERIFIED-by-reading.

Machine-check status (read from the source / build tree, not run): `indepPoly_eq_rseq`: no `sorry` token in the proof body (by reading).

#### Paper
*Proposition 1 and its proof* (PDF page 4, extractor poppler pdftotext -layout, extracted lines 20-43 of `reports\stmt_work\r2\23072950_delta_characterization\p04_pdftotext.txt`)

~~~~
Proposition 1 (Independence-polynomial identity; proven (Lean, Theorem 1)). For every n,
                                          X         Y
                               Rn =                    ui ,
                                               T ⊆{2,...,n}   i∈T
                                           no two consecutive

the independence polynomial of the path graph on the vertices {2, . . . , n} (edges between consecutive
integers), evaluated at vertex weights ui . Letting n → ∞,
                    X                                X                     X         Y
             R∞ =       σk ,    σ0 = 1, σ1 = S =        un , σk =                       ui .        (3)
                   k≥0                                 n≥2          T ⊆{2,3,... }, |T |=k i∈T
                                                                         gaps≥2

Because each non-consecutive k-subset is one of the unrestricted k-tuples (which double-count order,
repeats, and adjacency), 0 ≤ σk ≤ S k , so the series converges geometrically.

Proof. Both sides satisfy the same recurrence and initial data. The empty set gives the constant
term 1 (R1 = 1); a non-consecutive subset T ⊆ {2, . . . , n} either omits n (contributing to Rn−1 ) or
contains n, in which case it omits n − 1 and the rest is a non-consecutive subset of {2, . . . , n − 2}
with the factor un (contributing un Rn−2 ). This is exactly Rn = Rn−1 + un Rn−2 , and the n = 1, 2
base cases match. The bound σk ≤ S k is the stated over-count.

    The cluster identity (3) is verified exactly (subset dynamic-programming equals Rn for all tested
triples and all n) by the script continuant verify.py.
~~~~

*Section 7, Theorem 1 bullet for Proposition 1* (PDF page 8, extractor poppler pdftotext -layout, extracted lines 32-37 of `reports\stmt_work\r2\23072950_delta_characterization\p08_pdftotext.txt`)

~~~~
    • NoTwoConsec.erase,             indepPoly zero,         indepPoly one,         filter not mem top,
      sum filter mem top, indepPoly succ succ, indepPoly eq rseq:                    the independence-
      polynomial identity (Proposition 1), unconditionally. The   P Q weighted  independence  polynomial
      of the path graph on {2, . . . , n}, indepPoly(u, n) =        T   i∈T ui over no-two-consecutive
      T ⊆ {2, . . . , n}, equals Rn ; proved by the deletion–contraction split at the top vertex (over R,
      no positivity needed).
~~~~

#### Lean

**LEAN STATEMENT** `builds\A3\PcfContinuant\Indep.lean`, starting line 415 (`indepPoly_eq_rseq`; the preceding docstring/comment is included)

~~~~
/-- **`Rₙ` is the weighted independence polynomial of the path graph.**
For all `n`, `indepPoly u n = rseq u n`. -/
theorem indepPoly_eq_rseq (u : ℕ → ℝ) : ∀ n, indepPoly u n = rseq u n
~~~~

**LEAN supporting definition/lemma** `builds\A3\PcfContinuant\Indep.lean`, starting line 376 (`indepPoly`; the preceding docstring/comment is included)

~~~~
/-- The weighted independence polynomial of the path on `{2,…,n}`:
the sum over no-two-consecutive subsets `T ⊆ {2,…,n}` of `∏_{i ∈ T} u i`. -/
def indepPoly (u : ℕ → ℝ) (n : ℕ) : ℝ :=
  ∑ T ∈ (Icc 2 n).powerset.filter NoTwoConsec, ∏ i ∈ T, u i
~~~~

**LEAN supporting definition/lemma** `builds\A3\PcfContinuant\Indep.lean`, starting line 38 (`NoTwoConsec`; the preceding docstring/comment is included)

~~~~
/-- A finset of naturals has **no two consecutive** elements:
whenever `i ∈ T`, its successor `i+1` is not in `T`. -/
def NoTwoConsec (T : Finset ℕ) : Prop := ∀ i ∈ T, i + 1 ∉ T
~~~~

**LEAN supporting definition/lemma** `builds\A3\PcfContinuant\Basic.lean`, starting line 151 (`rseq`; the preceding docstring/comment is included)

~~~~
/-- The scaled denominator-type sequence `r (n+2) = r (n+1) + u (n+2) * r n`,
`r 0 = r 1 = 1`. With `u = 1/(b_{n-1} b_n) ≥ 0` this is `Rₙ` of the note. -/
def rseq (u : ℕ → ℝ) : ℕ → ℝ
  | 0 => 1
  | 1 => 1
  | (n + 2) => rseq u (n + 1) + u (n + 2) * rseq u n
~~~~

Machine-check status (read from the source / build tree, not run): `indepPoly_eq_rseq`: no `sorry` token in the proof body (by reading).

#### Reader 1 justification

Paper Proposition 1: R_n (= q_n/P_n, the scaled recurrence) equals the independence polynomial of the path on {2..n} at weights u_i = 1/(b_{i-1} b_i); R_inf = sum of sigma_k. Lean `indepPoly_eq_rseq` proves indepPoly u n = rseq u n for an ARBITRARY real sequence u, where rseq is DEFINED by the recurrence R_n = R_{n-1} + u_n R_{n-2}. So the combinatorial identity (independence polynomial = solution of the scaled recurrence) is fully proved; but the link R_n = q_n/P_n with u_n = 1/(b_{n-1} b_n) (Lemma 1, first line) and the n -> infinity sigma_k expansion with 0 <= sigma_k <= S^k are not part of this statement. A reader may argue MATCH for the identity itself; recorded NARROWER because the paper statement as printed is about R_n = q_n/P_n and R_inf.

#### Reader 2 justification

`indepPoly_eq_rseq` (u : N -> R) proves for every n that the sum over no-two-consecutive T in {2..n} of prod_{i in T} u_i equals R_n := rseq u n (R_0=R_1=1, R_{n+2} = R_{n+1} + u_{n+2} R_n; I checked n=2: 1+u_2 on both sides), with no positivity hypothesis; this is the displayed identity R_n = sum over T of prod u_i of Proposition 1 and its proof. Proposition 1 as printed also claims the limit form (3) R_inf = sum_k sigma_k with sigma_k over gap>=2 k-subsets of {2,3,...} and the bounds 0 <= sigma_k <= S^k; none of those infinite-series statements is in this declaration (the paper's section 7 bullet describes only the finite identity as formalized). So the Lean covers the finite identity only; NARROWER.

Extraction / ambiguity note: pdftotext lays out the double sum/product above/below the index; the finite identity is unambiguous.

## A3-4 | Proposition 2 (bracket) | final **FINAL: NARROWER**

Reader 1: NARROWER. Reader 2: NARROWER. Tag strength: VERIFIED-by-reading.

Machine-check status (read from the source / build tree, not run): `rinf_bracket`: no `sorry` token in the proof body (by reading).

#### Paper
*Proposition 2 (header garbled: "Proposition" and "2" are split by the extractor)* (PDF page 4, extractor poppler pdftotext -layout, extracted lines 47-53 of `reports\stmt_work\r2\23072950_delta_characterization\p04_pdftotext.txt`)

~~~~
Proposition
   P        2 (Bracket; proven (Lean, conditional core; Section 7), verified all triples). With
S = n≥2 un < 1,

                                 1
                1 + S ≤ R∞ ≤                ⇐⇒          log(1 + S) ≤ δ ≤ − log(1 − S).
                                1−S
~~~~

*Proof of Proposition 2 and Remark 1* (PDF page 5, extractor poppler pdftotext -layout, extracted lines 2-19 of `reports\stmt_work\r2\23072950_delta_characterization\p05_pdftotext.txt`)

~~~~
Proof. From R∞ = 1 + n≥2 un Rn−2 and Rn−2 ≥ 1 comes the lower bound R∞ ≥ 1 + S. For the
upper bound, by (3) and σk ≤ S k , R∞ = k σk ≤ k S k = 1/(1 − S) (using S < 1: each
                                             P         P
                                                                                             P bk =
Ak 2 + Bk + C is increasing in each of A, B, C for k ≥ 1, so un = 1/(bn−1 bn ) and hence S = n≥2 un
are maximized at the minimal admissible triple (1, 0, 1), giving S ≤ S(1, 0, 1) ≈ 0.1307 < 1).1 Apply
log.
The bracket is deliberately coarse: the lower bound keeps only σ0 + σ1 and the upper bound replaces
each σk by its geometric majorant S k . The exact cluster forms σ2 , σ3 of Section 5 (Appendix A)
sharpen it well past the bracket.
Remark 1 (Machine-checked, cluster-free route). The R∞ -form of the bracket is formalized in Lean
      P bracket (Section 7), conditional only on the elementary analytic input that the partial sums
as rinf
Sn = nk=2 uk are bounded above and S = supn Sn < 1. The formalization does not use the cluster
expansion
 Qn         (3): ¦it rests on the two finitary inequalities 1 + Sn ≤ Rn (rseq ge one add psum) and
    k=2 (1 + uk ) (1 − Sn ) ≤ 1 (rmaj mul one sub psum le one), the latter from the exact identity
(1 − Sn ) − (1 + u)(1 − Sn − u) = u Sn + u2 ≥ 0. The δ-form follows by monotonicity of log.
~~~~

*Section 7, Theorem 1 bullet for Proposition 2* (PDF page 8, extractor poppler pdftotext -layout, extracted lines 26-30 of `reports\stmt_work\r2\23072950_delta_characterization\p08_pdftotext.txt`)

~~~~
    • psum, psum nonneg, rseq ge one add psum, rmaj mul one sub psum le one, rinf bracket,
      rseq tendsto under psum bdd: the closed-form  Pn bracket 1 + S ≤ R∞ ≤ 1/(1 − S) (Proposi-
      tion 2), conditional on the partial sums SnQ= k=2 uk being      bounded above and S = supn Sn <
                                                  n             ¦
      1; the finitary core is 1 + Sn ≤ Rn and     k=2 (1 + u k )  (1 − Sn ) ≤ 1 (over R).
~~~~

*Section 7, "conditional-core pattern"* (PDF page 8, extractor poppler pdftotext -layout, extracted lines 44-50 of `reports\stmt_work\r2\23072950_delta_characterization\p08_pdftotext.txt`)

~~~~
   This is the conditional-core pattern: the finitary algebra and order structure are proved un-
conditionally, while the single analytic input — that the partialP           P bounded above — is
                                                                   products are
taken as an explicit labelled hypothesis (it is the convergence of   un = O( k −4 ), elementary but
analytic). Out of scope for the formalization, and proved by hand/numerics above, are: the value of
R∞ , the closed forms for S, the product constant KΓ and the Stirling/Gamma asymptotics of (1),
and the non-elementarity conjecture.
~~~~

#### Lean

**LEAN STATEMENT** `builds\A3\PcfContinuant\Bracket.lean`, starting line 98 (`rinf_bracket`; the preceding docstring/comment is included)

~~~~
/-- **The closed-form bracket (conditional core).** With `u ≥ 0`, the partial sums bounded
above (convergence of `Σ uₙ`) and `S := ⨆ n, psum u n < 1`, the scaled limit
`R∞ = ⨆ n, rseq u n` satisfies `1 + S ≤ R∞ ≤ 1/(1 - S)`. -/
theorem rinf_bracket (u : ℕ → ℝ) (hu : ∀ n, 0 ≤ u n)
    (hpb : BddAbove (Set.range (psum u))) (hS1 : (⨆ n, psum u n) < 1) :
    1 + (⨆ n, psum u n) ≤ (⨆ n, rseq u n) ∧
      (⨆ n, rseq u n) ≤ 1 / (1 - (⨆ n, psum u n))
~~~~

**LEAN supporting definition/lemma** `builds\A3\PcfContinuant\Bracket.lean`, starting line 36 (`psum`; the preceding docstring/comment is included)

~~~~
/-- Partial sum `S_n = Σ_{k=2}^n u k`, mirroring the `rseq`/`rmaj` indexing. -/
def psum (u : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | 1 => 0
  | (n + 2) => psum u (n + 1) + u (n + 2)
~~~~

**LEAN supporting definition/lemma** `builds\A3\PcfContinuant\Basic.lean`, starting line 151 (`rseq`; the preceding docstring/comment is included)

~~~~
/-- The scaled denominator-type sequence `r (n+2) = r (n+1) + u (n+2) * r n`,
`r 0 = r 1 = 1`. With `u = 1/(b_{n-1} b_n) ≥ 0` this is `Rₙ` of the note. -/
def rseq (u : ℕ → ℝ) : ℕ → ℝ
  | 0 => 1
  | 1 => 1
  | (n + 2) => rseq u (n + 1) + u (n + 2) * rseq u n
~~~~

Machine-check status (read from the source / build tree, not run): `rinf_bracket`: no `sorry` token in the proof body (by reading).

#### Reader 1 justification

Paper Prop 2 claims 1 + S <= R_inf <= 1/(1-S) with S = sum_{n>=2} u_n < 1 for the whole admissible family (A, C >= 1, B >= 0). Lean `rinf_bracket` is for an abstract u with u_n >= 0, BddAbove of the partial sums and sup of partial sums < 1 (explicit hypotheses), with the sup of the Lean rseq in place of the limit R_inf. The paper itself labels this "conditional core" (Remark 1, p5) and proves S < 1 separately by hand (monotonicity, S <= S(1,0,1) ~ 0.1307). So the Lean statement is exactly the conditional core and strictly narrower than Prop 2 as printed.

#### Reader 2 justification

`rinf_bracket` is generic in u: for u >= 0 with BddAbove of the partial sums psum u (S_n = sum_{k=2}^n u_k) and S := sup S_n < 1 it proves 1 + S <= sup_n rseq u n <= 1/(1 - S). That is exactly the R_inf-form of Proposition 2 under the 'conditional core' that the paper describes (Prop 2 header 'Lean, conditional core; Section 7' on p4, Remark 1 on p5, section 7 on p8: conditional only on partial sums bounded above and S < 1). It is NOT what Proposition 2 literally claims: the paper claims the bracket unconditionally for the admissible triples (S <= S(1,0,1) ~ 0.1307 < 1, which the Lean does not prove), for the specific u_n = 1/(b_{n-1} b_n), and also the delta-form log(1+S) <= delta <= -log(1-S); none of those is in the Lean (the paper says the log form follows by monotonicity and the value of R_inf is out of scope). The Lean hypotheses (BddAbove psum, S < 1) are the paper's own stated conditions, so the Lean is faithful to the conditional core but narrower than Proposition 2 as printed; NARROWER.

Extraction / ambiguity note: pdftotext splits the header ("Proposition" / "2") and garbles the sum/product signs; read together with the proof text and Remark 1, the statement is unambiguous.

## A3-5 | Lemma 1 (scaled recurrence; strict-increase sub-fact) | final **FINAL: MATCH**

Reader 1: NARROWER. Reader 2: MATCH. Tag strength: VERIFIED-by-reading.

Resolution of the disagreement: Row-scoped. The row label names only the strict-increase sub-fact, which the paper itself tags as the proven part ('strict-increase sub-fact proven (rseq strictMono succ)'). Reader 1 marked NARROWER because boundedness, the limit, the O(1/n^3) tail and delta > 0 of the full Lemma 1 are not in this declaration; that is true and is recorded here, but it is outside the row's scope. On the row's scope the Lean says what the paper says and is proved. The full Lemma 1 is NARROWER.

Machine-check status (read from the source / build tree, not run): `rseq_strictMono_succ`: no `sorry` token in the proof body (by reading).

#### Paper
*Lemma 1* (PDF page 3, extractor poppler pdftotext -layout, extracted lines 24-34 of `reports\stmt_work\r2\23072950_delta_characterization\p03_pdftotext.txt`)

~~~~
Let Rn := qn /Pn , so R0 = R1 = 1. The convergent numerators pn (p−1 = 1, p0 = 1) satisfy the
same second-order recurrence; set Pnnum := pn /Pn .

Lemma 1 (Scaled recurrence; structural (tail rate); strict-increase sub-fact proven (rseq strictMono succ,
Section 8), convergence core in Section 7). For all n ≥ 2,
                                                               1
                          Rn = Rn−1 + un Rn−2 ,        un :=        > 0.
                                                            bn−1 bn
                                                           Q
Consequently (Rn ) is strictly increasing, bounded above by k≥2 (1 + uk ) < ∞, and converges to a
limit R∞ ∈ (1, ∞) with R∞ − Rn = O(1/n3 ); thus δ = log R∞ > 0.
~~~~

#### Lean

**LEAN STATEMENT** `builds\A3\PcfContinuant\Basic.lean`, starting line 188 (`rseq_strictMono_succ`; the preceding docstring/comment is included)

~~~~
/-- `rseq` is *strictly* increasing on indices `≥ 1`: `rseq u (n+1) < rseq u (n+2)`
when all `u n > 0` (the genuine situation, since `u n = 1/(b_{n-1} b_n) > 0`).
The consecutive-step `rseq_mono` only gives `≤` (it needs merely `u ≥ 0`); strictness
is what the manuscript's "strictly increasing" actually asserts.  Note `rseq` is flat at
the very start (`rseq u 0 = rseq u 1 = 1`), so strictness begins at index `1`. -/
theorem rseq_strictMono_succ (u : ℕ → ℝ) (hu : ∀ n, 0 < u n) (n : ℕ) :
    rseq u (n + 1) < rseq u (n + 2)
~~~~

**LEAN supporting definition/lemma** `builds\A3\PcfContinuant\Basic.lean`, starting line 151 (`rseq`; the preceding docstring/comment is included)

~~~~
/-- The scaled denominator-type sequence `r (n+2) = r (n+1) + u (n+2) * r n`,
`r 0 = r 1 = 1`. With `u = 1/(b_{n-1} b_n) ≥ 0` this is `Rₙ` of the note. -/
def rseq (u : ℕ → ℝ) : ℕ → ℝ
  | 0 => 1
  | 1 => 1
  | (n + 2) => rseq u (n + 1) + u (n + 2) * rseq u n
~~~~

Machine-check status (read from the source / build tree, not run): `rseq_strictMono_succ`: no `sorry` token in the proof body (by reading).

#### Reader 1 justification

Paper Lemma 1: for n >= 2 R_n = R_{n-1} + u_n R_{n-2}, with u_n > 0; hence strictly increasing, bounded by prod(1+u_k), convergent to R_inf in (1, inf), R_inf - R_n = O(1/n^3), delta = log R_inf > 0. Lean `rseq_strictMono_succ`: for u > 0, rseq u (n+1) < rseq u (n+2). Only the strict-increase sub-fact is formalized (the paper itself tags Lemma 1 "structural (tail rate); strict-increase sub-fact proven"); the boundedness, limit, tail rate and delta > 0 parts are not in this statement.

#### Reader 2 justification

`rseq_strictMono_succ` (u > 0 everywhere) proves rseq u (n+1) < rseq u (n+2) for all n, i.e. R is strictly increasing from index 1 on (it is flat at R_0 = R_1 = 1), with rseq defined by exactly the paper's recurrence and initial data. The paper's Lemma 1 header tags only this 'strict-increase sub-fact' as proven (rseq strictMono succ) and the row label is scoped to that sub-fact; on that scope the Lean says what the paper says (the extra hypothesis u_0, u_1 > 0 is harmless since u is arbitrary and only u_{n+2} is used). The remaining claims of Lemma 1 (bounded above by prod (1+u_k), convergence, R_inf - R_n = O(1/n^3), delta = log R_inf > 0) are not in this declaration. MATCH is therefore row-scoped; see the list of uncertainties.

## A3-6 | Proposition 4 (sigma2 closed form); Theorem 2(B) sigma3 | final **FINAL: NARROWER**

Reader 1: NARROWER. Reader 2: NARROWER. Tag strength: VERIFIED-by-reading.

Machine-check status (read from the source / build tree, not run): `sigma2win_eq`: no `sorry` token in the proof body (by reading); `sigma3win_eq`: no `sorry` token in the proof body (by reading).

#### Paper
*Equations (8), (9) and Proposition 4, pdftotext (fractions garbled)* (PDF page 6, extractor poppler pdftotext -layout, extracted lines 23-41 of `reports\stmt_work\r2\23072950_delta_characterization\p06_pdftotext.txt`)

~~~~
                             σ2 = 21 p21 − p2 − a1 ,
                                              ¦
                                                                                                   (8)
                                   1 3
                                                       ¦
                             σ3 = 6 p1 − 3p1 p2 + 2p3 − a1 p1 + c + t,                             (9)

with power sums pj =P n≥m ujn (and P
                     P
                                   p1 = σ1 (m) = S(m) from Proposition
                                                               P          3, exact via ψ), and
adjacency sums a1 = n un un+1 , c = n un un+1 (un + un+1 ), t = n un un+1 un+2 .

Proposition 4 (Cluster closed forms; σ2 , σ3 inclusion–exclusion cores proven (Lean, Theorems 1, 2),
verified to ∼ 10−54 ). Equations (8)–(9) hold: the unrestricted elementary symmetric sums e2 =
 1 2                  1 3
 2 (p1 − p2 ), e3 = 6 (p1 − 3p1 p2 + 2p3 ) corrected for adjacency by inclusion–exclusion (Appendix A).
They agree with the brute-force enumeration of non-consecutive 2- and 3-subsets for (A, B, C) equal
to (1, 0, 1), (1, 1, 1), (2, 1, 3), (1, 2, 1) to better than 10−40 (absolute residuals ∼ 10−54 –10−55 ).
~~~~

*Same, pypdf (fractions resolved: sigma2 = 1/2 (p1^2 - p2) - a1, sigma3 = 1/6 (p1^3 - 3 p1 p2 + 2 p3) - a1 p1 + c + t)* (PDF page 6, extractor pypdf (cross-check), extracted lines 18-48 of `reports\stmt_work\r2\23072950_delta_characterization\p06_pypdf.txt`)

~~~~
p= 3 (∼12 digits/decade), for which exact closed forms are available:
σ2 = 1
2
¦
p2
1 −p 2
¦
−a 1,(8)
σ3 = 1
6
¦
p3
1 −3p 1p2 + 2p3
¦
−a 1p1 +c+t,(9)
with power sums pj =P
n≥m uj
n (and p1 = σ1(m) = S(m) from Proposition 3, exact via ψ), and
adjacency sumsa 1 =P
n unun+1,c= P
n unun+1(un +u n+1),t= P
n unun+1un+2.
Proposition 4(Cluster closed forms; σ2, σ3 inclusion–exclusion coresproven(Lean, Theorems 1, 2),
verifiedto ∼ 10−54).Equations (8)–(9) hold: the unrestricted elementary symmetric sums e2 =
1
2(p2
1 −p 2), e3 = 1
6(p3
1 − 3p1p2 + 2p3)corrected for adjacency by inclusion–exclusion (Appendix A).
They agree with the brute-force enumeration of non-consecutive2- and3-subsets for( A, B, C)equal
to(1,0,1),(1,1,1),(2,1,3),(1,2,1)to better than10 −40 (absolute residuals∼10 −54–10−55).
~~~~

*Section 7, bullet for sigma2win_eq* (PDF page 8, extractor poppler pdftotext -layout, extracted lines 39-43 of `reports\stmt_work\r2\23072950_delta_characterization\p08_pdftotext.txt`)

~~~~
    • sigma2win eq: the finite-window inclusion–exclusion core of the σ2 closed form (Proposition 4,
      Appendix A), unconditionally: over any window [m, M ], the no-two-consecutive pair sum equals
      σ2 = e2 − a1 (every ordered pair is consecutive or not). The Newton reduction e2 = 12 (p21 − p2 )
      is not yet formalized (see structural below); the σ3 inclusion–exclusion core is separately
      proven in Version 1.4 (sigma3win eq, Theorem 2).
~~~~

*Theorem 2(B)* (PDF page 9, extractor poppler pdftotext -layout, extracted lines 38-51 of `reports\stmt_work\r2\23072950_delta_characterization\p09_pdftotext.txt`)

~~~~
 (B) Degree-graded independence, the σ3 window object, and the σ3 closed
     form. indepKWin, indepKWin succ succ, indepPolyWin eq sum indepKWin, sigma3Win eq,
     sigma3Win succ succ, sigma3win eq, partition l: the independence polynomial      P       ofQPropo-
     sition 1 is split into its degree-k graded pieces indepKWin(u, k, a, b) =           |T |=k   i∈T ui
     over no-two-consecutive T ⊆ [a, b], each satisfying the deletion–contraction recurrence;
     summing over k returns indepPolyWin. The order-3 piece is the cluster window object
     sigma3Win = indepKWin(u, 3, ·, ·), whose recurrence is proved. Version 1.4 promotes the
     σ3 closed form (9) itself to proven: sigma3win eq (with helper partition l) proves
     σ3 = e3 − a1 p1 + c + t over any window, e3 being the unrestricted elementary-symmetric
     (all-ordered-triples) sum. The cross term a1 p1 is not a termwise identity; it is reconciled with
     σ3 via the bad-triple decomposition e3 = σ3 + Σ(B) and a1 p1 = Σ(B) + t + c (Appendix A),
     a finite Finset computation with no analytic input (clean cone). Only the classical Newton
     reduction e3 = 16 (p31 − 3p1 p2 + 2p3 ) is left unformalized ( structural); with it, (9) holds in
     full.
~~~~

#### Lean

**LEAN STATEMENT** `builds\A3\PcfContinuant\Sigma.lean`, starting line 55 (`sigma2win_eq`; the preceding docstring/comment is included)

~~~~
/-- **`σ₂ = e₂ − a₁` (finite window).**  Every unordered pair is either
non-consecutive (counted by `σ₂`) or consecutive (counted by `a₁`). -/
theorem sigma2win_eq : sigma2win u m M = e2win u m M - a1win u m M
~~~~

**LEAN supporting definition/lemma** `builds\A3\PcfContinuant\Sigma.lean`, starting line 44 (`e2win`; the preceding docstring/comment is included)

~~~~
/-- `e₂` over the window `[m,M]`: sum of `u_i u_j` over ordered pairs `i < j`. -/
def e2win : ℝ := ∑ i ∈ Icc m M, ∑ j ∈ Icc m M, if i < j then u i * u j else 0
~~~~

**LEAN supporting definition/lemma** `builds\A3\PcfContinuant\Sigma.lean`, starting line 48 (`sigma2win`; the preceding docstring/comment is included)

~~~~
/-- `σ₂` over the window `[m,M]`: sum over **non-consecutive** ordered pairs
(`j ≥ i+2`). -/
def sigma2win : ℝ := ∑ i ∈ Icc m M, ∑ j ∈ Icc m M, if i + 2 ≤ j then u i * u j else 0
~~~~

**LEAN supporting definition/lemma** `builds\A3\PcfContinuant\Sigma.lean`, starting line 51 (`a1win`; the preceding docstring/comment is included)

~~~~
/-- `a₁`, the adjacency sum over the window: consecutive pairs `j = i+1`. -/
def a1win : ℝ := ∑ i ∈ Icc m M, ∑ j ∈ Icc m M, if j = i + 1 then u i * u j else 0
~~~~

**LEAN STATEMENT** `builds\A3\PcfContinuant\Sigma3.lean`, starting line 124 (`sigma3win_eq`; the preceding docstring/comment is included)

~~~~
/-- **`σ₃ = e₃ − a₁·p₁ + c + t` (finite window).**  The inclusion–exclusion closed
form of Appendix A, PROVEN by finite `Finset` algebra with a clean axiom cone. -/
theorem sigma3win_eq :
    sigma3win u m M
      = e3win u m M - a1win u m M * p1win u m M + cwin u m M + twin u m M
~~~~

**LEAN supporting definition/lemma** `builds\A3\PcfContinuant\Sigma3.lean`, starting line 59 (`e3win`; the preceding docstring/comment is included)

~~~~
/-- `e₃` over the window `[m,M]`: `∑ u_i u_j u_k` over ordered triples `i<j<k`. -/
def e3win : ℝ :=
  ∑ i ∈ Icc m M, ∑ j ∈ Icc m M, ∑ k ∈ Icc m M,
    if i < j ∧ j < k then u i * u j * u k else 0
~~~~

**LEAN supporting definition/lemma** `builds\A3\PcfContinuant\Sigma3.lean`, starting line 65 (`sigma3win`; the preceding docstring/comment is included)

~~~~
/-- `σ₃` over the window `[m,M]`: ordered **non-consecutive** triples
(`j ≥ i+2`, `k ≥ j+2`). -/
def sigma3win : ℝ :=
  ∑ i ∈ Icc m M, ∑ j ∈ Icc m M, ∑ k ∈ Icc m M,
    if i + 2 ≤ j ∧ j + 2 ≤ k then u i * u j * u k else 0
~~~~

**LEAN supporting definition/lemma** `builds\A3\PcfContinuant\Sigma3.lean`, starting line 56 (`p1win`; the preceding docstring/comment is included)

~~~~
/-- `p₁` over the window `[m,M]`: the degree-1 power sum. -/
def p1win : ℝ := ∑ i ∈ Icc m M, u i
~~~~

**LEAN supporting definition/lemma** `builds\A3\PcfContinuant\Sigma3.lean`, starting line 70 (`cwin`; the preceding docstring/comment is included)

~~~~
/-- `c`, the adjacency diagonal: `∑_{j=i+1} u_i u_j (u_i + u_j)`. -/
def cwin : ℝ :=
  ∑ i ∈ Icc m M, ∑ j ∈ Icc m M, if j = i + 1 then u i * u j * (u i + u j) else 0
~~~~

**LEAN supporting definition/lemma** `builds\A3\PcfContinuant\Sigma3.lean`, starting line 74 (`twin`; the preceding docstring/comment is included)

~~~~
/-- `t`, the consecutive triples `∑_{j=i+1, k=j+1} u_i u_j u_k`. -/
def twin : ℝ :=
  ∑ i ∈ Icc m M, ∑ j ∈ Icc m M, ∑ k ∈ Icc m M,
    if j = i + 1 ∧ k = j + 1 then u i * u j * u k else 0
~~~~

Machine-check status (read from the source / build tree, not run): `sigma2win_eq`: no `sorry` token in the proof body (by reading); `sigma3win_eq`: no `sorry` token in the proof body (by reading).

#### Reader 1 justification

Paper Prop 4: sigma_2 = e_2 - a_1 and sigma_3 = e_3 - a_1 p_1 + c + t with e_2 = (p_1^2 - p_2)/2, e_3 = (p_1^3 - 3 p_1 p_2 + 2 p_3)/6 (Newton) and the adjacency sums a_1, c, t. Lean `sigma2win_eq`: sigma2win = e2win - a1win and `sigma3win_eq`: sigma3win = e3win - a1win p1win + cwin + twin, over a finite window [m, M] with e2win, e3win the UNRESTRICTED ordered/elementary sums defined combinatorially. The Newton power-sum reduction of e2, e3 and the infinite sums (and the digamma evaluation of p_1) are not formalized; paper p9 says so ("Only the classical Newton reduction is left unformalized"). The inclusion-exclusion cores match, the full closed forms as printed do not.

#### Reader 2 justification

`sigma2win_eq` proves sigma2win = e2win - a1win and `sigma3win_eq` proves sigma3win = e3win - a1win*p1win + cwin + twin over any finite window [m, M] (all sums over Icc m M; sigma_k = ordered tuples with gaps >= 2; e_k = ordered i<j(<k) sums; a1 = sum over j=i+1, c = sum u_i u_j (u_i+u_j), t = consecutive triples). These are the inclusion-exclusion cores of (8) and (9) in Proposition 4 / Theorem 2(B). Equations (8)-(9) as printed are statements about the infinite tails (n >= m) in terms of power sums p_j with the Newton reduction e2 = (p1^2-p2)/2, e3 = (p1^3-3p1p2+2p3)/6; the Lean does not contain the Newton reduction or the passage to infinite tails (the paper itself says the Newton reduction is 'not yet formalized'/'left unformalized'), and Proposition 4's numerical agreement claims are not formal. So the Lean is the finite-window core only: NARROWER.

Extraction / ambiguity note: pdftotext garbles the fractions in (8)-(9) ("21 p21 - p2"); pypdf resolves them as sigma2 = 1/2 (p1^2 - p2) - a1 and sigma3 = 1/6 (p1^3 - 3 p1 p2 + 2 p3) - a1 p1 + c + t. I used the pypdf reading and the paper text on p8/p9 that describes sigma2win_eq / sigma3win_eq.

## A4-1 | Lemma 4.1, root set of a_2d at d=2 | final **FINAL: MATCH**

Reader 1: MATCH. Reader 2: MATCH. Tag strength: VERIFIED-by-reading (follow-up pass: paper from record 23012568).

Machine-check status (read from the source / build tree, not run): `L2_root_imp`: no `sorry` token in the proof body (by reading).

#### Paper

**PAPER STATEMENT (added in the follow-up pass)** record 23012568 (`EBR-paper.pdf`), PDF page 5, label: Lemma 4.1, root set of a_2d at d=2. Anchor line as extracted by reader 1 (pdftotext -layout; the full statement is on that page):

~~~~
inite roots only at s = 0 and s = R = dᵈ/β_d
~~~~

The initial pass had no paper for this row (see `KNOWN_ISSUES.md` item 11); the follow-up assessment below supersedes the initial-pass 'NOT ASSESSED' justifications.

#### Lean

**LEAN STATEMENT** `builds\A4\EBR_uplift.lean`, starting line 104 (`L2_root_imp`; the preceding docstring/comment is included)

~~~~
/-- **(B) Root classification, d=2.**  For `β>0`, `a_4(s)=0 ↔ s=0 ∨ s=R` with
    `R=4/β=ξ₀²`.  (⇒ direction; the only one the assembly uses.) -/
theorem L2_root_imp (β s : ℝ) (hβ : 0 < β) (h : L2 β s = 0) : s = 0 ∨ s = 4 / β
~~~~

**LEAN supporting definition/lemma** `builds\A4\EBR_uplift.lean`, starting line 92 (`L2`)

~~~~
def L2 (β s : ℝ) : ℝ := 16 * s ^ 4 - 4 * β * s ^ 5          -- d=2: 2^2 s^4(2^2−βs)
~~~~

**LEAN supporting definition/lemma** `builds\A4\EBR_uplift.lean`, starting line 117 (`L2_zero_root`; the preceding docstring/comment is included)

~~~~
/-- s=0 and s=R are indeed roots (d=2). -/
theorem L2_zero_root (β : ℝ) : L2 β 0 = 0
~~~~

**LEAN supporting definition/lemma** `builds\A4\EBR_uplift.lean`, starting line 118 (`L2_R_root`)

~~~~
theorem L2_R_root (β : ℝ) (hβ : 0 < β) : L2 β (4 / β) = 0
~~~~

Machine-check status (read from the source / build tree, not run): `L2_root_imp`: no `sorry` token in the proof body (by reading).

#### Reader 1 justification (initial pass, no paper available; superseded by the follow-up assessment below)

No paper in the A4 record. Lean: for beta > 0 and real s, L2 beta s = 16 s^4 - 4 beta s^5 = 0 implies s = 0 or s = 4/beta. The file header calls L2 the CLAIMED d=2 leading coefficient a_4(s) = 2^2 s^4 (2^2 - beta s), and says explicitly that its identification with the ODE leading coefficient is not formalized. Consistent with its docstring.

#### Reader 2 justification (initial pass, no paper available; superseded by the follow-up assessment below)

Plain mathematics: for beta > 0 and real s, 16 s^4 - 4 beta s^5 = 0 implies s = 0 or s = 4/beta (the factorization 4 s^4 (4 - beta s)). Only this direction is stated in this theorem; the converse is in the neighbouring lemmas `L2_zero_root` and `L2_R_root`, which I list as supporting statements. The docstring says 'a_4(s)=0 <-> s=0 or s=R' for the heading but then states '(=> direction; the only one the assembly uses)', consistent with the statement, the equivalence being spread over three lemmas. No paper in the record.

#### Follow-up assessment (paper found in record 23012568; two readers, same agent)

Reader 1 (pdftotext -layout; `scripts\s07_stage2_reader1.py`): **MATCH**. Row-scoped to the claim the paper itself attributes to Lean (sec. 8: exhaustive root-set classification {0,R} at degree 2). Lean L2 beta s = 16 s^4 - 4 beta s^5 = 4 s^4 (4 - beta s), the d=2 case of d^d s^{2d}(d^d - beta s); for beta>0 a zero forces s = 0 or s = 4/beta = R. The converse is L2_zero_root and L2_R_root. Not formalised, as the file header and paper sec. 8 both say: that a_2d is the annihilator's leading coefficient, and general d.

Reader 2 (pypdf text with exact arithmetic; `scripts\s08_stage2_reader2.py`, verdict rule fixed in the script header): **MATCH**; anchor on the paper page: True; Lean declaration present with no sorry or extra axiom: True; statement tokens: True; exact arithmetic (7 items): True; no extra assumption binder: True.

Final: **MATCH** (readers agree). Two sequential reading passes by the same agent in one session; independence is procedural only.

## A4-2 | Lemma 5.1, example d=2, b=3n^2+n+1 | final **FINAL: MATCH**

Reader 1: MATCH. Reader 2: MATCH. Tag strength: VERIFIED-by-reading (follow-up pass: paper from record 23012568).

Machine-check status (read from the source / build tree, not run): `gamma_d2_branch`: no `sorry` token in the proof body (by reading).

#### Paper

**PAPER STATEMENT (added in the follow-up pass)** record 23012568 (`EBR-paper.pdf`), PDF page 7, label: Lemma 5.1, example d=2, b=3n^2+n+1. Anchor line as extracted by reader 1 (pdftotext -layout; the full statement is on that page):

~~~~
γ = 3/2 + 1/3 = 11/6, a branch point
~~~~

The initial pass had no paper for this row (see `KNOWN_ISSUES.md` item 11); the follow-up assessment below supersedes the initial-pass 'NOT ASSESSED' justifications.

#### Lean

**LEAN STATEMENT** `builds\A4\EBR_uplift.lean`, starting line 154 (`gamma_d2_branch`; the preceding docstring/comment is included)

~~~~
/-- **(C) Character split.**  d=2 (b=3n²+n+1): γ=11/6 ∉ ℤ ⇒ BRANCH point. -/
theorem gamma_d2_branch : ¬ ∃ k : ℤ, gammaFormula 2 1 3 = (k : ℚ)
~~~~

**LEAN supporting definition/lemma** `builds\A4\EBR_uplift.lean`, starting line 147 (`gammaFormula`)

~~~~
def gammaFormula (d bsub βd : ℚ) : ℚ := (d + 1) / 2 + bsub / βd
~~~~

**LEAN supporting definition/lemma** `builds\A4\EBR_uplift.lean`, starting line 149 (`gamma_d2_vquad`)

~~~~
theorem gamma_d2_vquad : gammaFormula 2 1 3 = 11 / 6
~~~~

Machine-check status (read from the source / build tree, not run): `gamma_d2_branch`: no `sorry` token in the proof body (by reading).

#### Reader 1 justification (initial pass, no paper available; superseded by the follow-up assessment below)

No paper in the A4 record. Lean: gammaFormula 2 1 3 = (2+1)/2 + 1/3 = 11/6 is not an integer. It is a fixed-instance arithmetic fact (d=2, b_{d-1}=1, beta_d=3), as the header says ("ARITHMETIC at fixed instances"); the general-d gamma law is explicitly not formalized in the header.

#### Reader 2 justification (initial pass, no paper available; superseded by the follow-up assessment below)

Plain mathematics: gammaFormula d b beta = (d+1)/2 + b/beta, and with (d, b, beta) = (2, 1, 3) it equals 3/2 + 1/3 = 11/6, which is not an integer; the theorem states exactly that 11/6 is not an integer (over Q). The docstring says 'gamma = 11/6 not in Z => BRANCH point': the implication 'non-integer exponent => branch point (non-polar singularity)' is not part of the Lean statement, only the arithmetic non-integrality, so the docstring/heading is slightly stronger than the formal content. No paper in the record.

#### Follow-up assessment (paper found in record 23012568; two readers, same agent)

Reader 1 (pdftotext -layout; `scripts\s07_stage2_reader1.py`): **MATCH**. Row-scoped to the arithmetic of the example: gammaFormula 2 1 3 = (2+1)/2 + 1/3 = 11/6 (gamma_d2_vquad) and 11/6 is not an integer (gamma_d2_branch, which is the statement). 'Branch point when gamma is not an integer' is the analytic content of Lemma 5.1 and is not defined in Lean. Paper sec. 8 restricts the Lean claim to this arithmetic split. The parenthetical in sec. 5.1 says 'd = 2-5' while Lean has instances d = 2, 3, 5 only.

Reader 2 (pypdf text with exact arithmetic; `scripts\s08_stage2_reader2.py`, verdict rule fixed in the script header): **MATCH**; anchor on the paper page: True; Lean declaration present with no sorry or extra axiom: True; statement tokens: True; exact arithmetic (4 items): True; no extra assumption binder: True.

Final: **MATCH** (readers agree). Two sequential reading passes by the same agent in one session; independence is procedural only.

## A4-3 | Corollary 4.2 (uniqueness on the circle), degree 2 | final **FINAL: NARROWER**

Reader 1: NARROWER. Reader 2: NARROWER. Tag strength: VERIFIED-by-reading (follow-up pass: paper from record 23012568).

Machine-check status (read from the source / build tree, not run): `ebr_d2_dominant_unique`: no `sorry` token in the proof body (by reading).

#### Paper

**PAPER STATEMENT (added in the follow-up pass)** record 23012568 (`EBR-paper.pdf`), PDF page 5, label: Corollary 4.2 (uniqueness on the circle), degree 2. Anchor line as extracted by reader 1 (pdftotext -layout; the full statement is on that page):

~~~~
Hence s = R is the unique singularity on |s| = R
~~~~

The initial pass had no paper for this row (see `KNOWN_ISSUES.md` item 11); the follow-up assessment below supersedes the initial-pass 'NOT ASSESSED' justifications.

#### Lean

**LEAN STATEMENT** `builds\A4\EBR_uplift.lean`, starting line 174 (`ebr_d2_dominant_unique`; the preceding docstring/comment is included)

~~~~
/-! ## (D) Conditional assembled fixed-d=2 statement.

    The two classical inputs absent from Mathlib (Step-0 audit) are EXPLICIT
    HYPOTHESES — `pringsheim` (the positive-coefficient dominant singularity sits
    at the radius R) and `localization` (every singularity is a root of the
    leading coefficient).  They are visible in the statement; NO axiom is used, so
    `#print axioms` stays clean.  Conclusion: the dominant singularity is unique on
    the radius circle (only candidates are 0 and R; no negative point), i.e. the
    transfer/uniqueness content at d=2 — CONDITIONAL on the named classical inputs. -/
theorem ebr_d2_dominant_unique
    (β : ℝ) (hβ : 0 < β)
    (Sing : ℝ → Prop)
    (pringsheim : Sing (4 / β))
    (localization : ∀ s, Sing s → L2 β s = 0) :
    Sing (4 / β) ∧ (∀ s, Sing s → s = 0 ∨ s = 4 / β) ∧ (∀ s, s < 0 → ¬ Sing s)
~~~~

**LEAN supporting definition/lemma** `builds\A4\EBR_uplift.lean`, starting line 92 (`L2`)

~~~~
def L2 (β s : ℝ) : ℝ := 16 * s ^ 4 - 4 * β * s ^ 5          -- d=2: 2^2 s^4(2^2−βs)
~~~~

**LEAN supporting definition/lemma** `builds\A4\EBR_uplift.lean`, starting line 127 (`L2_no_neg_root`; the preceding docstring/comment is included)

~~~~
/-- **(B) Parity / Cor-2.2 content, EVEN d=2.**  NO negative real is a root: for
    `s<0`, `a_4(s)>0`.  In particular `s=−R` (the formal edge image) is not a
    singularity — the odd/even worry resolved on the algebra, even degree. -/
theorem L2_no_neg_root (β : ℝ) (hβ : 0 < β) : ∀ s : ℝ, s < 0 → 0 < L2 β s
~~~~

Machine-check status (read from the source / build tree, not run): `ebr_d2_dominant_unique`: no `sorry` token in the proof body (by reading).

#### Reader 1 justification (initial pass, no paper available; superseded by the follow-up assessment below)

No paper in the A4 record. Lean: a CONDITIONAL fixed-d=2 statement; Pringsheim (Sing (4/beta)) and singularity localisation (Sing s -> L2 beta s = 0) are explicit hypotheses, and the conclusion is that the dominant singularity is unique among {0, 4/beta} with no negative singularity. Header says this openly (section D). The statement is not vacuous in form (hypotheses are satisfiable, e.g. Sing = {4/beta}), but its content is only the algebra of L2 plus the two classical inputs as hypotheses.

#### Reader 2 justification (initial pass, no paper available; superseded by the follow-up assessment below)

Plain mathematics: for beta > 0 and any predicate Sing on reals satisfying two assumed properties (pringsheim: Sing (4/beta); localization: every singular s is a root of L2), it follows that Sing (4/beta), every singular real s is 0 or 4/beta, and no negative real is singular. This is a conditional, real-line-only statement; the first conjunct is simply the hypothesis `pringsheim`, and the hypotheses are satisfiable (e.g. Sing s := (s = 4/beta)), so it is non-vacuous but its content beyond the root classification L2 is bookkeeping. The docstring describes it honestly as a 'CONDITIONAL assembled fixed-d=2 statement' with the two classical inputs as explicit hypotheses, though the phrase 'unique on the radius circle' is loosely supported (it only treats the real line). No paper in the record.

#### Follow-up assessment (paper found in record 23012568; two readers, same agent)

Reader 1 (pdftotext -layout; `scripts\s07_stage2_reader1.py`): **NARROWER**. Lean states the d=2 consequence with an abstract predicate Sing on the REAL line and two explicit hypotheses (pringsheim: Sing(4/beta); localization: Sing s -> L2 beta s = 0). Conclusion: Sing(4/beta), every Sing point is 0 or 4/beta, no negative point is Sing. Extra hypotheses (stated in paper sec. 8 as the conditional degree-2 assembly), real points only (the paper's circle |s| = R is in the complex plane), d = 2 only. So the Lean proves strictly less than Corollary 4.2.

Reader 2 (pypdf text with exact arithmetic; `scripts\s08_stage2_reader2.py`, verdict rule fixed in the script header): **NARROWER**; anchor on the paper page: True; Lean declaration present with no sorry or extra axiom: True; statement tokens: True; exact arithmetic (29 items): True; no extra assumption binder: False. Reader 2's rule gives NARROWER because the Lean statement carries extra assumption binders (`pringsheim`, `localization`) and the predicate `Sing`; reader 1 adds that it is real-line only and d = 2 only.

Final: **NARROWER** (readers agree). Two sequential reading passes by the same agent in one session; independence is procedural only.

## A5-1 | (no paper label) | final **FINAL: NO PAPER STATEMENT**

Reader 1: NO PAPER STATEMENT. Reader 2: NO PAPER STATEMENT. Tag strength: VERIFIED-by-reading (of the Lean statement; there is no paper statement to compare it with).

Machine-check status (read from the source / build tree, not run): `q_ekr`: proof body contains a `sorry` token => NOT MACHINE-CHECKED (depends on sorryAx).

#### Paper
(no paper statement; the Lean statement is the deposited claim)

#### Lean

**LEAN STATEMENT** `builds\A5\QEkr\PointPencilCounting\Basic.lean`, starting line 180 (`q_ekr`; the preceding docstring/comment is included)

~~~~
/--
The **q-Erdős-Ko-Rado theorem (t=1)** for k-dim intersecting families
of subspaces of `F_q^n`.

**Statement**: every intersecting family `𝒜` of k-dimensional subspaces
of `F_q^n` (with `1 ≤ k` and `2 * k ≤ n`) has cardinality bounded by
`|pointPencil V₀ k|` for any 1-dim subspace `V₀`. This bound equals the
q-binomial coefficient $\binom{n-1}{k-1}_q$, stated here
set-theoretically via point-pencil cardinality to avoid the q-binomial
substrate gap (M2.2 Fire 1 / M3.1 H10 sub-step 1 / U-MISSION-2-J).

**Hypothesis `2 * k ≤ n` (v1.1 correction).** v1.0 assumed only `k ≤ n`, under which
the statement is false: if `2 * k > n`, any two k-dimensional subspaces meet
nontrivially, so the whole Grassmannian is intersecting and has more elements than a
point-pencil. With `2 * k ≤ n` the bound is the Frankl–Wilson theorem. (Equality only
for point-pencils needs `n ≥ 2 * k + 1`: at `n = 2 * k` the k-subspaces of a fixed
hyperplane also attain the bound. Only the bound is stated here.)

**Proof status (Tier-2 — a documented capability gap, NOT a proof)**: the
statement above is formalized and type-checks; the proof is **not**
formalized. The body is a deliberate `sorry` marking an AEAL CAPABILITY
GAP — the Mathlib v4.29.0 substrate needed to discharge it (q-binomial /
Gaussian-binomial subspace counting + the q-analog Erdős–Ko–Rado extremal
argument) is **absent**. The direct point-pencil counting reframing
(U-MISSION-2-J option (iii) / M2.2 §3) dodges the missing q-binomial
*definition* (the bound is stated set-theoretically via `Set.ncard`), but
the extremal + counting substrate remains required. See
`capability/qekr_substrate.gap.md` for the full gap analysis and
dependency-ordered roadmap, and `targets/success_predicate.md` §2.2 for
the Tier-2 success-predicate form. This deposit is a formalized STATEMENT
of q-EKR with an explicitly documented capability gap; it is NOT a proof.
-/
theorem q_ekr {K : Type*} [Field K] [Fintype K]
    {n : ℕ} (k : ℕ) (_hk_pos : 1 ≤ k) (_h2k : 2 * k ≤ n)
    (𝒜 : Set (Submodule K (Fin n → K)))
    (_h_dim : ∀ V ∈ 𝒜, Module.finrank K V = k)
    (_h_int : IsDimIntersectingOf {d | 1 ≤ d} 𝒜)
    (V₀ : Submodule K (Fin n → K)) (_hV₀_dim : Module.finrank K V₀ = 1) :
    Set.ncard 𝒜 ≤ Set.ncard (pointPencil V₀ k)
~~~~

**LEAN supporting definition/lemma** `builds\A5\QEkr\IsDimIntersectingOf.lean`, starting line 94 (`IsDimIntersectingOf`; the preceding docstring/comment is included)

~~~~
/--
A family `𝒜` of `R`-submodules of `M` is `L`-dim-intersecting if the
`Module.finrank` of the intersection of every pair of distinct members of
`𝒜` belongs to `L ⊆ ℕ`.

That is, for all `V, W ∈ 𝒜` with `V ≠ W`, we have
`Module.finrank R (V ⊓ W) ∈ L`.

This is the q-analog of `Set.IsIntersectingOf` (which measures cardinality
of finset intersections), with `Module.finrank` as the size measure
replacing `Finset.card`. See the file docstring for the motivating H7 audit.
-/
def IsDimIntersectingOf (L : Set ℕ) (𝒜 : Set (Submodule R M)) : Prop :=
  𝒜.Pairwise fun V W ↦ Module.finrank R ((V ⊓ W : Submodule R M)) ∈ L
~~~~

**LEAN supporting definition/lemma** `builds\A5\QEkr\PointPencilCounting\Basic.lean`, starting line 96 (`pointPencil`; the preceding docstring/comment is included)

~~~~
/--
The **point-pencil** through a subspace `V₀ : Submodule K M` at dimension
`k : ℕ` is the family of all `k`-dimensional subspaces of `M` containing
`V₀`.

For the classical q-EKR scenario (`t = 1`), `V₀` is a 1-dimensional
subspace (a "point" in projective-geometric terms), `M = Fin n → F_q`,
and `k` is the uniform subspace dimension of the family being bounded.
The q-EKR bound is exactly the cardinality of any such point-pencil.
-/
def pointPencil (V₀ : Submodule K M) (k : ℕ) : Set (Submodule K M) :=
  {V : Submodule K M | V₀ ≤ V ∧ Module.finrank K V = k}
~~~~

Machine-check status (read from the source / build tree, not run): `q_ekr`: proof body contains a `sorry` token => NOT MACHINE-CHECKED (depends on sorryAx).

**NOT MACHINE-CHECKED**: `q_ekr` is closed by `sorry`; its axioms include sorryAx. The deposit contains only the formalized statement.

#### Reader 1 justification

No paper in the A5 record. QEkr.q_ekr is NOT MACHINE-CHECKED: its proof body is `sorry` and its axiom cone includes sorryAx (AXIOMS.md). The file docstring states this openly ("a formalized STATEMENT of q-EKR with an explicitly documented capability gap; it is NOT a proof"). The statement: for a finite field K, 1 <= k, 2k <= n, a family of k-dimensional subspaces of K^n pairwise meeting nontrivially (IsDimIntersectingOf {d | 1 <= d}), ncard <= ncard of the point-pencil of any 1-dimensional V0. This is the q-analogue Erdos-Ko-Rado bound (2k <= n is the needed range, as the docstring explains); statement looks correct, but it carries no proof.

#### Reader 2 justification

NOT MACHINE-CHECKED: the proof body of `q_ekr` is the tactic `sorry` (code sorry token at line 218 of this file), so the declaration depends on sorryAx; it is a formalized statement only. Plain mathematics: for a finite field K, 1 <= k, 2k <= n, any family of k-dimensional subspaces of K^n whose members pairwise meet in positive dimension (`IsDimIntersectingOf {d | 1 <= d}`), and any 1-dimensional subspace V0, the number of members is at most the number of k-dimensional subspaces containing V0 (Set.ncard of a possibly infinite set is 0 for infinite sets, but both sets are finite here since K is finite). This is the Frankl-Wilson q-Erdos-Ko-Rado bound (t=1) and is true under 2k <= n, non-vacuous. The docstring is consistent: it says 'Tier-2, NOT a proof', that the body is a deliberate sorry, and that 2k <= n was added in v1.1 because k <= n alone makes the statement false. No paper in the record.

## A5-2 | (no paper label) | final **FINAL: NO PAPER STATEMENT**

Reader 1: NO PAPER STATEMENT. Reader 2: NO PAPER STATEMENT. Tag strength: VERIFIED-by-reading (of the Lean statement; there is no paper statement to compare it with).

Machine-check status (read from the source / build tree, not run): `IsDimIntersectingOf` (a definition): no `sorry` token in its own text; code `sorry` token lines in the whole file: none.

#### Paper
(no paper statement; the Lean statement is the deposited claim)

#### Lean

**LEAN STATEMENT** `builds\A5\QEkr\IsDimIntersectingOf.lean`, starting line 94 (`IsDimIntersectingOf`; the preceding docstring/comment is included)

~~~~
/--
A family `𝒜` of `R`-submodules of `M` is `L`-dim-intersecting if the
`Module.finrank` of the intersection of every pair of distinct members of
`𝒜` belongs to `L ⊆ ℕ`.

That is, for all `V, W ∈ 𝒜` with `V ≠ W`, we have
`Module.finrank R (V ⊓ W) ∈ L`.

This is the q-analog of `Set.IsIntersectingOf` (which measures cardinality
of finset intersections), with `Module.finrank` as the size measure
replacing `Finset.card`. See the file docstring for the motivating H7 audit.
-/
def IsDimIntersectingOf (L : Set ℕ) (𝒜 : Set (Submodule R M)) : Prop :=
  𝒜.Pairwise fun V W ↦ Module.finrank R ((V ⊓ W : Submodule R M)) ∈ L
~~~~

Machine-check status (read from the source / build tree, not run): `IsDimIntersectingOf` (a definition): no `sorry` token in its own text; code `sorry` token lines in the whole file: none.

By reading, this declaration is sorry-free (no `sorry` token in its text; the only `sorry` in A5 code is the body of `q_ekr`, row A5-1).

#### Reader 1 justification

No paper in the A5 record. Sorry-free definition: IsDimIntersectingOf L A holds iff every pair of DISTINCT members V, W of A (Set.Pairwise) has finrank (V meet W) in L. With L = {d | 1 <= d} this is "pairwise nontrivially intersecting". Consistent with the docstring.

#### Reader 2 justification

Sorry-free by reading (the definition has no proof body; the file contains no sorry token in code). Plain mathematics: a family A of submodules is L-dim-intersecting if for any two distinct members V, W, finrank(V meet W) lies in L. Caveat: Module.finrank is 0 for infinite-dimensional submodules (junk value), which is harmless in the intended use (finite-dimensional K^n) but is not mentioned in the docstring. The docstring (pairwise distinct members, finrank of the intersection in L, q-analog of Set.IsIntersectingOf) is consistent with `Pairwise`. No paper in the record.

## A5-3 | (no paper label) | final **FINAL: NO PAPER STATEMENT**

Reader 1: NO PAPER STATEMENT. Reader 2: NO PAPER STATEMENT. Tag strength: VERIFIED-by-reading (of the Lean statement; there is no paper statement to compare it with).

Machine-check status (read from the source / build tree, not run): `pointPencil` (a definition): no `sorry` token in its own text; code `sorry` token lines in the whole file: [218]; `isDimIntersectingOf_ge`: no `sorry` token in the proof body (by reading).

#### Paper
(no paper statement; the Lean statement is the deposited claim)

#### Lean

**LEAN STATEMENT** `builds\A5\QEkr\PointPencilCounting\Basic.lean`, starting line 96 (`pointPencil`; the preceding docstring/comment is included)

~~~~
/--
The **point-pencil** through a subspace `V₀ : Submodule K M` at dimension
`k : ℕ` is the family of all `k`-dimensional subspaces of `M` containing
`V₀`.

For the classical q-EKR scenario (`t = 1`), `V₀` is a 1-dimensional
subspace (a "point" in projective-geometric terms), `M = Fin n → F_q`,
and `k` is the uniform subspace dimension of the family being bounded.
The q-EKR bound is exactly the cardinality of any such point-pencil.
-/
def pointPencil (V₀ : Submodule K M) (k : ℕ) : Set (Submodule K M) :=
  {V : Submodule K M | V₀ ≤ V ∧ Module.finrank K V = k}
~~~~

**LEAN STATEMENT** `builds\A5\QEkr\PointPencilCounting\Basic.lean`, starting line 140 (`isDimIntersectingOf_ge`; the preceding docstring/comment is included)

~~~~
/--
The point-pencil family through `V₀` is `{d | t ≤ d}`-dim-intersecting
whenever `t ≤ Module.finrank K V₀`.

For the classical q-EKR case (`V₀` is 1-dim, so `t = 1` is the relevant
threshold), this is the standard "every two subspaces of a pencil meet
in at least the centre" observation.

**Proof**: for `V, W ∈ pointPencil V₀ k` distinct, `V₀ ≤ V ⊓ W` (by
`le_inf_of_mem_mem`), so `finrank K V₀ ≤ finrank K (V ⊓ W)` by
`Submodule.finrank_mono`. Composing with `ht` via `le_trans` gives
`t ≤ finrank K (V ⊓ W)`, i.e., `finrank K (V ⊓ W) ∈ {d | t ≤ d}`.

The `[Module.Finite K M]` hypothesis is needed so that the
`Module.Finite K (V ⊓ W)` instance required by `Submodule.finrank_mono`
is synthesised (via `finiteDimensional_submodule` over a `DivisionRing`).
-/
theorem isDimIntersectingOf_ge [Module.Finite K M] {t : ℕ}
    (ht : t ≤ Module.finrank K V₀) :
    IsDimIntersectingOf {d | t ≤ d} (pointPencil V₀ k)
~~~~

Machine-check status (read from the source / build tree, not run): `pointPencil` (a definition): no `sorry` token in its own text; code `sorry` token lines in the whole file: [218]; `isDimIntersectingOf_ge`: no `sorry` token in the proof body (by reading).

By reading, this declaration is sorry-free (no `sorry` token in its text; the only `sorry` in A5 code is the body of `q_ekr`, row A5-1).

#### Reader 1 justification

No paper in the A5 record. Sorry-free. pointPencil V0 k = {V | V0 <= V and finrank V = k} (k-subspaces through V0). isDimIntersectingOf_ge: if t <= finrank V0 then the point pencil is dim-intersecting with L = {d | t <= d}: any two members contain V0, so their meet has dimension >= finrank V0 >= t. Matches the docstring.

#### Reader 2 justification

Both declarations are sorry-free by reading (the only sorry token in Basic.lean is at line 218, inside `q_ekr`, which is row A5-1). Plain mathematics: pointPencil V0 k = set of k-dimensional subspaces containing V0 (finrank K V = k); and isDimIntersectingOf_ge says that if t <= finrank V0 (and M is finite dimensional) then the pencil is {d | t <= d}-dim-intersecting, because V0 <= V meet W and finrank is monotone. The docstring proof sketch (le_inf_of_mem_mem, finrank_mono, the Module.Finite hypothesis) is consistent with the statement. No paper in the record.

## A6-1 | Theorem 1, T0 (convergents), s=+1 | final **FINAL: NARROWER**

Reader 1: NARROWER. Reader 2: NARROWER. Tag strength: VERIFIED-by-reading.

Machine-check status (read from the source / build tree, not run): `T0CoreStatement` is a `def ... : Prop`; proving theorem(s) in the build tree: `T0_core_proved` (PcfC6\T0.lean:144, sorry token in body: False); `T0RealStatement` is a `def ... : Prop`; proving theorem(s) in the build tree: `T0_real_proved` (PcfC6\T0.lean:148, sorry token in body: False).

#### Paper
*Conventions and the head of Theorem 1* (PDF page 2, extractor poppler pdftotext -layout, extracted lines 45-51 of `reports\stmt_work\r2\23581163_boundary-family-pcf-census\p02_pdftotext.txt`)

~~~~
Conventions. (c)k = c(c√+ 1) · · · (c + k − 1), (c)0 = 1. ρn = (r− + 1)n+1 /(r+ + 1)n+1 . When D < 0
write α = (m − 1)/2, β = −D/2 > 0 and r+ = α + iβ, r− = α − iβ. In all cases r+ + r− = m − 1
and r+ r− = −a0 . The fraction terminates if a(k) = 0 for some k ≥ 1; n0 is the least such k. A
convergent Kn is defined when Qn 6= 0. For s = −1 we use the same m and a0 as for s = +1; in a
census row written A[a0 , a1 , a2 ]B[b0 , b1 , b2 ] one has a2 = −1, b2 = 0, b1 = 2s, b0 = sm, a1 = 1 − m.

Theorem 1. Let s ∈ {±1} and m, a0 ∈ R.
~~~~

*T0 (pdftotext; primes lost as "0", exponents detached)* (PDF page 3, extractor poppler pdftotext -layout, extracted lines 1-12 of `reports\stmt_work\r2\23581163_boundary-family-pcf-census\p03_pdftotext.txt`)

~~~~
T0 (convergents). For s = +1 and any m, a0 , with r+ , r− as above (complex if D < 0): Pn −
     r− Qn = (r+ + 1)n+1 and Pn − r+ Qn = (r− + 1)n+1 for n ≥ −1. Hence (r+ − r− )Qn =
     (r+ + 1)n+1 − (r− + 1)n+1 , and for D 6= 0

                           (r+ + 1)n+1 − (r− + 1)n+1
                    Qn =                             ,       Pn = r+ Qn + (r− + 1)n+1 .
                                    r+ − r−

     For D = 0, with r := r+ = r− : Qn = dx d
                                              (x + 1)n+1 x=r , Pn = rQn + (r + 1)n+1 , and
     Qn = (r + 1)n+1 Hn with Hn = k=1 k+r whenever no factor k + r (1 ≤ k ≤ n + 1) vanishes.
                                 Pn+1 1
~~~~

*Section 6: the paper's own table of differences between the Lean statements and Theorem 1* (PDF page 11, extractor poppler pdftotext -layout, extracted lines 23-43 of `reports\stmt_work\r2\23581163_boundary-family-pcf-census\p11_pdftotext.txt`)

~~~~
        Lean statement              Content (with the differences from Theorem 1)
        T0CoreStatement             the T0 identities in any commutative ring, with free roots r, q
                                    (m = r +q +1, a0 = −rq); reaches D < 0 only through complex
                                    r, q (the passage from real (m, a0 ) is not stated)
        T0RealStatement             T0 for real m, a0 with D ≥ 0, s = 1
        T0ClosedFormStatement       closed form for D > 0 only (the division by r+ − r− )
        T0DoubleRootStatement       D = 0: derivative form, Pn = rQn + (r + 1)n+1 , and the Hn
                                    form when no factor vanishes
        T0PrimeStatement            the s = −1 reduction, as an identity of Lean quotients
        T1Statement                 termination iff, Qn0 −1 6= 0, Pn0 −1 = sσQn0 −1 and Kn0 −1 = sσ,
                                    case form; “terminates” means ∃k ≥ 1, a(k) = 0; the D3 value
                                    convention and constancy of later convergents are not stated
        T2Statement                 ρn → 0, Qn 6= 0 eventually, the error identity for ρn 6= 1 (at
                                    ρn = 1, Qn = 0 and Lean’s junk value would make it false),
                                    Kn → sr+ ; non-termination is given in root form

The statements are therefore, by design, weaker than the clauses of Theorem 1 in the ways listed;
the Lean statements were compared with Theorem 1 by the author-model and, independently, by the
operator’s AI assistant (Claude Opus 5.5; the operator’s review is recorded in the project’s handoff
log); no human has made this comparison. Hence “PROVEN in Lean” certifies the Lean
statements; their fidelity to the prose was checked by two AI models, not by a human.
~~~~

#### Lean

**LEAN STATEMENT** `builds\A6\PcfC6\Statements.lean`, starting line 17 (`T0CoreStatement`; the preceding docstring/comment is included)

~~~~
/-- T0, identities for any commutative ring: with `r + q = m - 1`, `r q = -a0` and `s = 1`,
`P_n - q Q_n = (r + 1)_{n+1}`, `P_n - r Q_n = (q + 1)_{n+1}`, and `(r - q) Q_n = (r+1)_{n+1} - (q+1)_{n+1}`. -/
def T0CoreStatement : Prop :=
  ∀ {R : Type} [CommRing R] (r q : R) (n : ℕ),
    cvP 1 (r + q + 1) (-(r * q)) n - q * cvQ 1 (r + q + 1) (-(r * q)) n = poch (r + 1) (n + 1) ∧
    cvP 1 (r + q + 1) (-(r * q)) n - r * cvQ 1 (r + q + 1) (-(r * q)) n = poch (q + 1) (n + 1) ∧
    (r - q) * cvQ 1 (r + q + 1) (-(r * q)) n = poch (r + 1) (n + 1) - poch (q + 1) (n + 1)
~~~~

**LEAN STATEMENT** `builds\A6\PcfC6\Statements.lean`, starting line 24 (`T0RealStatement`; the preceding docstring/comment is included)

~~~~
/-- T0 for real `m, a0` with `D ≥ 0` and `s = 1`: `P_n - r₋ Q_n = (r₊ + 1)_{n+1}`, `P_n - r₊ Q_n = (r₋ + 1)_{n+1}`. -/
def T0RealStatement : Prop :=
  ∀ (m a0 : ℝ), 0 ≤ disc m a0 → ∀ n : ℕ,
    cvP 1 m a0 n - rMinus m a0 * cvQ 1 m a0 n = poch (rPlus m a0 + 1) (n + 1) ∧
    cvP 1 m a0 n - rPlus m a0 * cvQ 1 m a0 n = poch (rMinus m a0 + 1) (n + 1)
~~~~

**LEAN supporting definition/lemma** `builds\A6\PcfC6\Defs.lean`, starting line 22 (`numer`; the preceding docstring/comment is included)

~~~~
/-- partial numerator `a(n) = -n² + (1 - m) n + a0` -/
def numer (m a0 : R) (n : ℕ) : R := -(n : R) ^ 2 + (1 - m) * (n : R) + a0
~~~~

**LEAN supporting definition/lemma** `builds\A6\PcfC6\Defs.lean`, starting line 25 (`denom`; the preceding docstring/comment is included)

~~~~
/-- partial denominator `b(n) = s (2 n + m)` -/
def denom (s m : R) (n : ℕ) : R := s * (2 * (n : R) + m)
~~~~

**LEAN supporting definition/lemma** `builds\A6\PcfC6\Defs.lean`, starting line 29 (`cvRec`; the preceding docstring/comment is included)

~~~~
/-- `cvRec b a y1 y2 k` is `y_{k-1}` for the recurrence `y_n = b n * y_{n-1} + a n * y_{n-2}`
with `y_{-1} = y1` and `y_0 = y2` (stored with the index shifted by one). -/
def cvRec (b a : ℕ → R) (y1 y2 : R) : ℕ → R
  | 0 => y1
  | 1 => y2
  | k + 2 => b (k + 1) * cvRec b a y1 y2 (k + 1) + a (k + 1) * cvRec b a y1 y2 k
~~~~

**LEAN supporting definition/lemma** `builds\A6\PcfC6\Defs.lean`, starting line 35 (`cvP`; the preceding docstring/comment is included)

~~~~
/-- numerator convergent `P_n` (`n ≥ 0`): `P_{-1} = 1`, `P_0 = b(0)` -/
def cvP (s m a0 : R) (n : ℕ) : R := cvRec (denom s m) (numer m a0) 1 (denom s m 0) (n + 1)
~~~~

**LEAN supporting definition/lemma** `builds\A6\PcfC6\Defs.lean`, starting line 38 (`cvQ`; the preceding docstring/comment is included)

~~~~
/-- denominator convergent `Q_n` (`n ≥ 0`): `Q_{-1} = 0`, `Q_0 = 1` -/
def cvQ (s m a0 : R) (n : ℕ) : R := cvRec (denom s m) (numer m a0) 0 1 (n + 1)
~~~~

**LEAN supporting definition/lemma** `builds\A6\PcfC6\Defs.lean`, starting line 41 (`poch`; the preceding docstring/comment is included)

~~~~
/-- Pochhammer symbol `(c)_k = c (c + 1) ⋯ (c + k - 1)` -/
def poch (c : R) : ℕ → R
  | 0 => 1
  | k + 1 => poch c k * (c + (k : R))
~~~~

**LEAN supporting definition/lemma** `builds\A6\PcfC6\Defs.lean`, starting line 48 (`disc`; the preceding docstring/comment is included)

~~~~
/-- discriminant `D = (m - 1)² + 4 a0` -/
def disc (m a0 : ℝ) : ℝ := (m - 1) ^ 2 + 4 * a0
~~~~

**LEAN supporting definition/lemma** `builds\A6\PcfC6\Defs.lean`, starting line 51 (`rPlus`; the preceding docstring/comment is included)

~~~~
/-- larger root `r₊ = (m - 1 + √D) / 2` (meaningful for `D ≥ 0`) -/
noncomputable def rPlus (m a0 : ℝ) : ℝ := (m - 1 + Real.sqrt (disc m a0)) / 2
~~~~

**LEAN supporting definition/lemma** `builds\A6\PcfC6\Defs.lean`, starting line 54 (`rMinus`; the preceding docstring/comment is included)

~~~~
/-- smaller root `r₋ = (m - 1 - √D) / 2` (meaningful for `D ≥ 0`) -/
noncomputable def rMinus (m a0 : ℝ) : ℝ := (m - 1 - Real.sqrt (disc m a0)) / 2
~~~~

Machine-check status (read from the source / build tree, not run): `T0CoreStatement` is a `def ... : Prop`; proving theorem(s) in the build tree: `T0_core_proved` (PcfC6\T0.lean:144, sorry token in body: False); `T0RealStatement` is a `def ... : Prop`; proving theorem(s) in the build tree: `T0_real_proved` (PcfC6\T0.lean:148, sorry token in body: False).

#### Reader 1 justification

Paper T0: for s = +1 and ANY real m, a0, with r+-, complex when D < 0: P_n - r_- Q_n = (r_+ + 1)_{n+1}, P_n - r_+ Q_n = (r_- + 1)_{n+1} for n >= -1. Lean has two statements. T0CoreStatement: over ANY commutative ring R with r, q in R and recurrence data (m, a0) = (r+q+1, -rq) the three identities hold for all n : N (n >= 0), which gives the complex case algebraically but only after the substitution r, q := roots in a ring containing them. T0RealStatement: m, a0 real with D >= 0, the identities with rPlus, rMinus real roots, n >= 0. Not covered by a single statement: the D < 0 case in terms of complex r+-, and n = -1 (trivial). So NARROWER (the D < 0 instance and n >= -1 are not stated for the paper own m, a0 parametrisation).

#### Reader 2 justification

`T0CoreStatement` is, over any commutative ring and free r, q with m = r+q+1, a0 = -rq, s = 1, n : N: P_n - q Q_n = (r+1)_{n+1}, P_n - r Q_n = (q+1)_{n+1} and (r-q) Q_n = (r+1)_{n+1} - (q+1)_{n+1}; `T0RealStatement` is the first two identities for real m, a0 with D >= 0 and s = 1 (r_+ = (m-1+sqrt D)/2, r_- = (m-1-sqrt D)/2). The paper's T0 claims the identities for any real m, a0 (complex roots if D < 0) and for n >= -1. Lean differences: n = -1 is not covered (the trivial case P_{-1}-r_-Q_{-1} = 1), the real-parameter form requires D >= 0, and D < 0 is reachable only through the ring statement with complex roots, 'the passage from real (m, a0) is not stated' (the paper's own table on p11 says so). Hence NARROWER.

Extraction / ambiguity note: pdftotext loses primes and detaches Pochhammer subscripts and exponents ("(r+ + 1)n+1" is (r_+ + 1)_{n+1}); the p11 table reproduces the same differences in the paper's own words.

## A6-2 | Theorem 1, T0 closed form for D>0 | final **FINAL: MATCH**

Reader 1: NARROWER. Reader 2: MATCH. Tag strength: VERIFIED-by-reading.

Resolution of the disagreement: Row-scoped. The row label is 'T0 closed form for D>0'. The Lean statement is that case (s = 1, D > 0, all n : N), proved by `T0_closed_form_proved`. Reader 1 marked NARROWER because the paper's printed closed form is for D != 0 (complex roots when D < 0) and n >= -1; those cases are not in this declaration and are recorded here as not formalized. The paper's own table says 'closed form for D > 0 only'; the D < 0 case belongs to other rows (A6-6).

Machine-check status (read from the source / build tree, not run): `T0ClosedFormStatement` is a `def ... : Prop`; proving theorem(s) in the build tree: `T0_closed_form_proved` (PcfC6\T0.lean:154, sorry token in body: False).

#### Paper
*T0, parts for D != 0* (PDF page 3, extractor poppler pdftotext -layout, extracted lines 1-7 of `reports\stmt_work\r2\23581163_boundary-family-pcf-census\p03_pdftotext.txt`)

~~~~
T0 (convergents). For s = +1 and any m, a0 , with r+ , r− as above (complex if D < 0): Pn −
     r− Qn = (r+ + 1)n+1 and Pn − r+ Qn = (r− + 1)n+1 for n ≥ −1. Hence (r+ − r− )Qn =
     (r+ + 1)n+1 − (r− + 1)n+1 , and for D 6= 0

                           (r+ + 1)n+1 − (r− + 1)n+1
                    Qn =                             ,       Pn = r+ Qn + (r− + 1)n+1 .
                                    r+ − r−
~~~~

#### Lean

**LEAN STATEMENT** `builds\A6\PcfC6\Statements.lean`, starting line 31 (`T0ClosedFormStatement`; the preceding docstring/comment is included)

~~~~
/-- T0, closed form for `D > 0` and `s = 1`:
`Q_n = ((r₊ + 1)_{n+1} - (r₋ + 1)_{n+1}) / (r₊ - r₋)`, `P_n = r₊ Q_n + (r₋ + 1)_{n+1}`. -/
def T0ClosedFormStatement : Prop :=
  ∀ (m a0 : ℝ), 0 < disc m a0 → ∀ n : ℕ,
    cvQ 1 m a0 n =
        (poch (rPlus m a0 + 1) (n + 1) - poch (rMinus m a0 + 1) (n + 1)) / (rPlus m a0 - rMinus m a0) ∧
    cvP 1 m a0 n = rPlus m a0 * cvQ 1 m a0 n + poch (rMinus m a0 + 1) (n + 1)
~~~~

**LEAN supporting definition/lemma** `builds\A6\PcfC6\Defs.lean`, starting line 51 (`rPlus`; the preceding docstring/comment is included)

~~~~
/-- larger root `r₊ = (m - 1 + √D) / 2` (meaningful for `D ≥ 0`) -/
noncomputable def rPlus (m a0 : ℝ) : ℝ := (m - 1 + Real.sqrt (disc m a0)) / 2
~~~~

**LEAN supporting definition/lemma** `builds\A6\PcfC6\Defs.lean`, starting line 54 (`rMinus`; the preceding docstring/comment is included)

~~~~
/-- smaller root `r₋ = (m - 1 - √D) / 2` (meaningful for `D ≥ 0`) -/
noncomputable def rMinus (m a0 : ℝ) : ℝ := (m - 1 - Real.sqrt (disc m a0)) / 2
~~~~

Machine-check status (read from the source / build tree, not run): `T0ClosedFormStatement` is a `def ... : Prop`; proving theorem(s) in the build tree: `T0_closed_form_proved` (PcfC6\T0.lean:154, sorry token in body: False).

#### Reader 1 justification

Paper T0 closed form: for D != 0, Q_n = ((r_+ + 1)_{n+1} - (r_- + 1)_{n+1})/(r_+ - r_-) and P_n = r_+ Q_n + (r_- + 1)_{n+1}. Lean T0ClosedFormStatement requires D > 0 (real roots, distinct) for all n : N. The D < 0 case (complex roots) is not stated; the ring-generic form (r - q) Q = poch(r+1) - poch(q+1) in T0CoreStatement gives the same for any ring with r != q invertible difference, but not as a closed form.

#### Reader 2 justification

`T0ClosedFormStatement` states, for real m, a0 with D > 0 and s = 1, Q_n = ((r_+ + 1)_{n+1} - (r_- + 1)_{n+1})/(r_+ - r_-) and P_n = r_+ Q_n + (r_- + 1)_{n+1} for all n : N. The row label is scoped to the D > 0 closed form, and on that scope the Lean says what T0 says; r_+ - r_- = sqrt D > 0, so there is no division-by-zero junk. The paper's closed form is claimed for all D != 0 (complex roots when D < 0) and n >= -1; the D < 0 case and n = -1 are not part of this declaration (the paper's p11 table says 'closed form for D > 0 only'). MATCH is row-scoped; see the list of uncertainties.

Extraction / ambiguity note: Same extraction garbling as A6-1.

## A6-3 | Theorem 1, T0' (double root / prime) | final **FINAL: MATCH**

Reader 1: MATCH. Reader 2: MATCH. Tag strength: VERIFIED-by-reading.

Machine-check status (read from the source / build tree, not run): `T0DoubleRootStatement` is a `def ... : Prop`; proving theorem(s) in the build tree: `T0_double_root_proved` (PcfC6\T0.lean:166, sorry token in body: False); `T0PrimeStatement` is a `def ... : Prop`; proving theorem(s) in the build tree: `T0_prime_proved` (PcfC6\T0.lean:206, sorry token in body: False).

#### Paper
*T0 for D = 0, and T0'* (PDF page 3, extractor poppler pdftotext -layout, extracted lines 9-17 of `reports\stmt_work\r2\23581163_boundary-family-pcf-census\p03_pdftotext.txt`)

~~~~
     For D = 0, with r := r+ = r− : Qn = dx d
                                              (x + 1)n+1 x=r , Pn = rQn + (r + 1)n+1 , and
     Qn = (r + 1)n+1 Hn with Hn = k=1 k+r whenever no factor k + r (1 ≤ k ≤ n + 1) vanishes.
                                 Pn+1 1

     (T00 ) For general s: Pn = sn+1 Pn+ , Qn = sn Q+
                                                    n , hence Kn = sKn (same m, a0 ).
                             (s)              (s)                   (s)
                                                                     +
~~~~

#### Lean

**LEAN STATEMENT** `builds\A6\PcfC6\Statements.lean`, starting line 40 (`T0DoubleRootStatement`; the preceding docstring/comment is included)

~~~~
/-- T0, double root: for `D = 0`, `s = 1`, `r = (m - 1) / 2`: `Q_n = d/dx (x+1)_{n+1} |_{x = r}`,
`P_n = r Q_n + (r + 1)_{n+1}`, and `Q_n = (r + 1)_{n+1} H_n`, `H_n = Σ_{k=1}^{n+1} 1/(k + r)`,
whenever no factor `k + r`, `1 ≤ k ≤ n + 1`, vanishes. -/
def T0DoubleRootStatement : Prop :=
  ∀ (m a0 : ℝ), disc m a0 = 0 → ∀ n : ℕ,
    cvQ 1 m a0 n = deriv (fun x : ℝ => poch (x + 1) (n + 1)) ((m - 1) / 2) ∧
    cvP 1 m a0 n = (m - 1) / 2 * cvQ 1 m a0 n + poch ((m - 1) / 2 + 1) (n + 1) ∧
    ((∀ k : ℕ, k ≤ n → ((k : ℝ) + 1 + (m - 1) / 2) ≠ 0) →
      cvQ 1 m a0 n = poch ((m - 1) / 2 + 1) (n + 1) *
        ∑ k ∈ Finset.range (n + 1), 1 / ((k : ℝ) + 1 + (m - 1) / 2))
~~~~

**LEAN STATEMENT** `builds\A6\PcfC6\Statements.lean`, starting line 50 (`T0PrimeStatement`; the preceding docstring/comment is included)

~~~~
/-- T0', reduction `s = -1` to `s = 1`: `P^{(s)}_n = s^{n+1} P^{+}_n`, `Q^{(s)}_n = s^n Q^{+}_n`,
`K^{(s)}_n = s K^{+}_n` (same `m`, `a0`). -/
def T0PrimeStatement : Prop :=
  ∀ (s : ℝ), (s = 1 ∨ s = -1) → ∀ (m a0 : ℝ) (n : ℕ),
    cvP s m a0 n = s ^ (n + 1) * cvP 1 m a0 n ∧
    cvQ s m a0 n = s ^ n * cvQ 1 m a0 n ∧
    cvK s m a0 n = s * cvK 1 m a0 n
~~~~

**LEAN supporting definition/lemma** `builds\A6\PcfC6\Defs.lean`, starting line 57 (`cvK`; the preceding docstring/comment is included)

~~~~
/-- convergent `K_n = P_n / Q_n` (Lean's `x / 0 = 0` is a junk value; statements say when `Q_n ≠ 0`) -/
noncomputable def cvK (s m a0 : ℝ) (n : ℕ) : ℝ := cvP s m a0 n / cvQ s m a0 n
~~~~

Machine-check status (read from the source / build tree, not run): `T0DoubleRootStatement` is a `def ... : Prop`; proving theorem(s) in the build tree: `T0_double_root_proved` (PcfC6\T0.lean:166, sorry token in body: False); `T0PrimeStatement` is a `def ... : Prop`; proving theorem(s) in the build tree: `T0_prime_proved` (PcfC6\T0.lean:206, sorry token in body: False).

#### Reader 1 justification

Paper D = 0 sentence: Q_n = d/dx (x+1)_{n+1} at x = r, P_n = r Q_n + (r+1)_{n+1}, and Q_n = (r+1)_{n+1} H_n with H_n = sum_{k=1}^{n+1} 1/(k+r) whenever no factor k+r (1 <= k <= n+1) vanishes; and T0 prime: P^(s)_n = s^{n+1} P^+_n, Q^(s)_n = s^n Q^+_n, K^(s)_n = s K^+_n. Lean T0DoubleRootStatement (disc = 0, r = (m-1)/2; the derivative form, the P formula, the harmonic-number form under the non-vanishing hypothesis, all n : N) and T0PrimeStatement (s = 1 or -1, all real m, a0, all n) say exactly this. cvK s m a0 n is the convergent P/Q (division by 0 = 0 junk when Q = 0, but the identity is multiplicative-safe: K^(s) = s K^+ holds with the same junk on both sides since Q^(s) = +-Q^+).

#### Reader 2 justification

`T0DoubleRootStatement` (D = 0, s = 1, r = (m-1)/2): Q_n = d/dx (x+1)_{n+1} at x = r, P_n = r Q_n + (r+1)_{n+1}, and, if no factor k+r (1 <= k <= n+1) vanishes, Q_n = (r+1)_{n+1} * sum_{k=1}^{n+1} 1/(k+r) (Lean: range (n+1), term 1/(k+1+r), guard on k <= n). The `deriv` is of a polynomial function so it carries no junk. `T0PrimeStatement` states P^(s)_n = s^{n+1} P^+_n, Q^(s)_n = s^n Q^+_n and K^(s)_n = s K^+_n for s = +-1 and all real m, a0, n; the K identity also holds when Q = 0 (both sides are 0 by x/0 = 0), so the junk value is consistent. Both match the paper's T0 (D = 0 clause) and T0' as printed, for n : N (the paper's n = -1 is irrelevant for T0').

Extraction / ambiguity note: pdftotext renders T0' as "(T00 )" and detaches superscripts ("(s) (s) (s) +"); the content is clear from the Lean docstring and the paper's p11 table.

## A6-4 | Theorem 1, T1 (termination) | final **FINAL: NARROWER**

Reader 1: NARROWER. Reader 2: NARROWER. Tag strength: VERIFIED-by-reading.

Machine-check status (read from the source / build tree, not run): `T1Statement` is a `def ... : Prop`; proving theorem(s) in the build tree: `T1_proved` (PcfC6\T1.lean:87, sorry token in body: False).

#### Paper
*T1* (PDF page 3, extractor poppler pdftotext -layout, extracted lines 20-27 of `reports\stmt_work\r2\23581163_boundary-family-pcf-census\p03_pdftotext.txt`)

~~~~
T1 (termination). The fraction terminates iff D ≥ 0 and r+ or r− lies in {−1, −2, . . . }. Let n0
     be the least k ≥ 1 with a(k) = 0. Then % := −n0 is a root, σ := m − 1 + n0 is the other root
     (σ = % for a double root), Qn0 −1 6= 0, Pn0 −1 = sσQn0 −1 , and

                                      Kn0 −1 = sσ = s(m − 1 + n0 ).

     In case form: the value is sr− if r+ ∈ {−1, −2, . . . }, and sr+ otherwise. For all n ≥ n0 − 1
     one has (Pn , Qn ) = cn (Pn0 −1 , Qn0 −1 ) for scalars cn , so Kn = Kn0 −1 whenever cn 6= 0.
~~~~

*Remark 1* (PDF page 3, extractor poppler pdftotext -layout, extracted lines 51-56 of `reports\stmt_work\r2\23581163_boundary-family-pcf-census\p03_pdftotext.txt`)

~~~~
Remark 1 (T1 and the earlier case split). An earlier version of the T1 value clause read “if r+ ≤ −1
the value is sr− , else sr+ ”. For integer m, a0 this is the same as the case form above, but it is
false for non-integer parameters: m = −5/2, a0 = −3 has roots r+ = −3/2, r− = −2, n0 = 2 and
K1 = −3/2 = r+ . The first AI reading (Section 7) found this; the statement above is the corrected
one. Also, the identity Pn0 −1 = σQn0 −1 holds as printed only for s = +1; for s = −1 it carries the
factor s.
~~~~

#### Lean

**LEAN STATEMENT** `builds\A6\PcfC6\Statements.lean`, starting line 60 (`T1Statement`; the preceding docstring/comment is included)

~~~~
/-- T1, termination, real `m, a0`, `s = ±1`.
(i) a numerator `a(k)`, `k ≥ 1`, vanishes iff `D ≥ 0` and `r₊` or `r₋` is in `{-1, -2, ...}`.
(ii) If `n0` is the least `k ≥ 1` with `a(k) = 0`: `Q_{n0-1} ≠ 0`, `P_{n0-1} = σ Q_{n0-1}` and
`K_{n0-1} = s σ` with `σ = m - 1 + n0`; case form: the value is `s r₋` if `r₊ ∈ {-1, -2, ...}`, else `s r₊`. -/
def T1Statement : Prop :=
  ∀ (s m a0 : ℝ), (s = 1 ∨ s = -1) →
    ((∃ k : ℕ, 1 ≤ k ∧ numer m a0 k = 0) ↔
      (0 ≤ disc m a0 ∧
        ((∃ k : ℕ, 1 ≤ k ∧ rPlus m a0 = -(k : ℝ)) ∨ (∃ k : ℕ, 1 ≤ k ∧ rMinus m a0 = -(k : ℝ))))) ∧
    ∀ n0 : ℕ, 1 ≤ n0 → numer m a0 n0 = 0 → (∀ k : ℕ, 1 ≤ k → k < n0 → numer m a0 k ≠ 0) →
      cvQ s m a0 (n0 - 1) ≠ 0 ∧
      cvP s m a0 (n0 - 1) = s * (m - 1 + (n0 : ℝ)) * cvQ s m a0 (n0 - 1) ∧
      cvK s m a0 (n0 - 1) = s * (m - 1 + (n0 : ℝ)) ∧
      ((∃ k : ℕ, 1 ≤ k ∧ rPlus m a0 = -(k : ℝ)) → cvK s m a0 (n0 - 1) = s * rMinus m a0) ∧
      ((¬ ∃ k : ℕ, 1 ≤ k ∧ rPlus m a0 = -(k : ℝ)) → cvK s m a0 (n0 - 1) = s * rPlus m a0)
~~~~

**LEAN supporting definition/lemma** `builds\A6\PcfC6\Defs.lean`, starting line 22 (`numer`; the preceding docstring/comment is included)

~~~~
/-- partial numerator `a(n) = -n² + (1 - m) n + a0` -/
def numer (m a0 : R) (n : ℕ) : R := -(n : R) ^ 2 + (1 - m) * (n : R) + a0
~~~~

Machine-check status (read from the source / build tree, not run): `T1Statement` is a `def ... : Prop`; proving theorem(s) in the build tree: `T1_proved` (PcfC6\T1.lean:87, sorry token in body: False).

#### Reader 1 justification

Paper T1: terminates iff D >= 0 and r+ or r- in {-1,-2,...}; with n0 the least k >= 1 with a(k) = 0: rho = -n0 is a root, sigma = m-1+n0 is the other root, Q_{n0-1} != 0, P_{n0-1} = s sigma Q_{n0-1}, K_{n0-1} = s sigma, case form of the value, and for n >= n0-1 (P_n, Q_n) = c_n (P_{n0-1}, Q_{n0-1}) so K_n = K_{n0-1} when c_n != 0. Lean T1Statement states the iff (numer m a0 k = 0 for some k >= 1 iff D >= 0 and r+- = -k), Q_{n0-1} != 0, P_{n0-1} = s (m-1+n0) Q_{n0-1}, K_{n0-1} = s (m-1+n0) and the two case-form implications. NOT stated: rho = -n0 is a root; the proportionality (P_n, Q_n) = c_n (P_{n0-1}, Q_{n0-1}) and K_n = K_{n0-1} for n >= n0-1. Hence NARROWER (two sentences of T1 are missing; the core is present). The value of the fraction as limit is not the subject of T1 in Lean.

#### Reader 2 justification

`T1Statement` (real s = +-1, m, a0) has (i) the existence of k >= 1 with a(k) = 0 iff D >= 0 and r_+ or r_- is in {-1, -2, ...}, and (ii) for the least such n0: Q_{n0-1} != 0, P_{n0-1} = s*sigma*Q_{n0-1}, K_{n0-1} = s*sigma with sigma = m-1+n0, plus the case form (s r_- if r_+ is in {-1,-2,...}, else s r_+). Remark 1 of the paper (the factor s for s = -1; the corrected case form) agrees with the Lean. Not in the Lean: the last sentence of T1 that for all n >= n0-1 (P_n, Q_n) = c_n (P_{n0-1}, Q_{n0-1}) for scalars c_n, so K_n = K_{n0-1} whenever c_n != 0 (the paper's p11 table lists 'constancy of later convergents are not stated' and the value convention for terminating fractions). So the Lean is strictly narrower.

Extraction / ambiguity note: The pdftotext output is clear for T1 apart from detached subscripts (Q_{n0-1} appears as "Qn0 -1").

## A6-5 | Theorem 1, T2 (D>0, non-terminating) | final **FINAL: NARROWER**

Reader 1: NARROWER. Reader 2: NARROWER. Tag strength: VERIFIED-by-reading.

Machine-check status (read from the source / build tree, not run): `T2Statement` is a `def ... : Prop`; proving theorem(s) in the build tree: `T2_proved` (PcfC6\T2.lean:133, sorry token in body: False).

#### Paper
*T2* (PDF page 3, extractor poppler pdftotext -layout, extracted lines 29-40 of `reports\stmt_work\r2\23581163_boundary-family-pcf-census\p03_pdftotext.txt`)

~~~~
T2 (D > 0, non-terminating). ρn → 0, Qn 6= 0 for all large n,
                                            ρn                                        √
                 Kn − sr+ = s(r+ − r− )             (ρn 6= 1),    Kn → sr+ = s m−1+
                                                                                  2
                                                                                    D
                                                                                      .
                                          1 − ρn
     For integer m, a0 the limit is rational iff D is a perfect square;
                                                                  √     otherwise it is a quadratic
                                                                                               √
     irrational. (T2 , rate; conditional on PS1) |Kn − sr+ | ∼ D Γ(r+ + 1)/Γ(r− + 1) n− D .
                    0
~~~~

#### Lean

**LEAN STATEMENT** `builds\A6\PcfC6\Statements.lean`, starting line 75 (`T2Statement`; the preceding docstring/comment is included)

~~~~
/-- T2, non-terminating with `D > 0` (neither root in `{-1, -2, ...}`), `s = ±1`:
`ρ_n → 0`; `Q_n ≠ 0` for all large `n`; `K_n - s r₊ = s (r₊ - r₋) ρ_n / (1 - ρ_n)` whenever `ρ_n ≠ 1`;
`K_n → s r₊`. -/
def T2Statement : Prop :=
  ∀ (s m a0 : ℝ), (s = 1 ∨ s = -1) → 0 < disc m a0 →
    (∀ k : ℕ, 1 ≤ k → rPlus m a0 ≠ -(k : ℝ) ∧ rMinus m a0 ≠ -(k : ℝ)) →
      Filter.Tendsto (rho m a0) Filter.atTop (nhds 0) ∧
      (∀ᶠ n in Filter.atTop, cvQ s m a0 n ≠ 0) ∧
      (∀ n : ℕ, rho m a0 n ≠ 1 →
        cvK s m a0 n - s * rPlus m a0 =
          s * (rPlus m a0 - rMinus m a0) * (rho m a0 n / (1 - rho m a0 n))) ∧
      Filter.Tendsto (cvK s m a0) Filter.atTop (nhds (s * rPlus m a0))
~~~~

**LEAN supporting definition/lemma** `builds\A6\PcfC6\Defs.lean`, starting line 60 (`rho`; the preceding docstring/comment is included)

~~~~
/-- `ρ_n = (r₋ + 1)_{n+1} / (r₊ + 1)_{n+1}` -/
noncomputable def rho (m a0 : ℝ) (n : ℕ) : ℝ :=
  poch (rMinus m a0 + 1) (n + 1) / poch (rPlus m a0 + 1) (n + 1)
~~~~

**LEAN supporting definition/lemma** `builds\A6\PcfC6\Defs.lean`, starting line 57 (`cvK`; the preceding docstring/comment is included)

~~~~
/-- convergent `K_n = P_n / Q_n` (Lean's `x / 0 = 0` is a junk value; statements say when `Q_n ≠ 0`) -/
noncomputable def cvK (s m a0 : ℝ) (n : ℕ) : ℝ := cvP s m a0 n / cvQ s m a0 n
~~~~

Machine-check status (read from the source / build tree, not run): `T2Statement` is a `def ... : Prop`; proving theorem(s) in the build tree: `T2_proved` (PcfC6\T2.lean:133, sorry token in body: False).

#### Reader 1 justification

Paper T2 (D > 0, non-terminating): rho_n -> 0, Q_n != 0 for all large n, K_n - s r_+ = s (r_+ - r_-) rho_n/(1 - rho_n) (rho_n != 1), K_n -> s r_+; plus a rationality statement (limit rational iff D perfect square for integer m, a0) and T2 prime (rate, conditional on PS1). Lean T2Statement states the four displayed assertions (rho -> 0; eventually Q != 0; the error identity whenever rho_n != 1; K_n -> s r_+) under D > 0 and the non-termination hypothesis (r+- not a negative integer). The rationality remark and T2 prime are not formalized (paper Section 6 says so). Tagged NARROWER only because of those two extra sentences of the theorem as printed; the displayed core is MATCH.

#### Reader 2 justification

`T2Statement` (D > 0, neither root in {-1,-2,...}, s = +-1) gives rho_n -> 0, Q_n != 0 eventually, K_n - s r_+ = s (r_+ - r_-) rho_n/(1 - rho_n) whenever rho_n != 1, and K_n -> s r_+; I checked the identity from P - r_+ Q = (r_- + 1)_{n+1} and Q = (r_+ + 1)_{n+1}(1-rho)/(r_+ - r_-). These are the four displayed claims of T2 (the restriction rho_n != 1 is the paper's own). The paper's T2 additionally states the rationality remark (for integer m, a0 the limit is rational iff D is a perfect square, else a quadratic irrational) and T2' (the rate |K_n - s r_+| ~ sqrt(D) Gamma(r_+ + 1)/Gamma(r_- + 1) n^{-sqrt D}, conditional on PS1); the paper says these are not formalized (p10). So NARROWER.

Extraction / ambiguity note: The sqrt D exponent and the Gamma-ratio display in T2' are garbled by pdftotext; this does not affect the verdict.

## A6-6 | Theorem 1, T3 (D=0) and T4 (D<0) | final **FINAL: NARROWER**

Reader 1: NARROWER. Reader 2: NARROWER. Tag strength: VERIFIED-by-reading.

#### Paper
*T3 and T4* (PDF page 3, extractor poppler pdftotext -layout, extracted lines 43-49 of `reports\stmt_work\r2\23581163_boundary-family-pcf-census\p03_pdftotext.txt`)

~~~~
T3 (D = 0, r ∈
             / {−1, −2, . . . }). Kn − sr = s/Hn → 0, and Hn ∼ ln n, so the convergence is loga-
    rithmic; Qn 6= 0 for all large n.

T4 (D < 0). With ϕk = arg(k + α + iβ) ∈ (0, π) and θn = ϕ1 + · · · + ϕn+1 (s = +1): Qn = 0 iff
    sin θn = 0, and Kn = α + β cot θn otherwise; θn ↑ ∞ with θn − θn−1 → 0. Every real number
    is a limit point of (Kn )Qn 6=0 , so the fraction has no limit. (For s = −1 multiply Kn by s.)
~~~~

*Section 6, scope sentence* (PDF page 10, extractor poppler pdftotext -layout, extracted lines 17-25 of `reports\stmt_work\r2\23581163_boundary-family-pcf-census\p10_pdftotext.txt`)

~~~~
Scope and claims. Theorems T0, T00 , T1 and T2 of Theorem 1 are stated in Lean 4 (toolchain
leanprover/lean4:v4.30.0, Mathlib commit c5ea00351c28e24afc9f0f84379aa41082b1188f)
and proved there. The default build of the project in the research environment completed suc-
cessfully (3013 jobs, no sorry warning). None of the whole words sorry, admit, axiom, opaque,
implemented_by, native_decide occurs in the eight project files (the ten #print axioms com-
mands aside). T20 , T3, T4, the rationality remark and the value convention for terminating fractions
are not formalized. We make no claim that this is the first formalization of anything. The build
record in the artifact (lean/BUILD_RECORD.md) was transcribed from the research log; the build
was not re-run while preparing this deposit.
~~~~

NOT FORMALIZED: there is no Lean statement for this row in the deposit (spec lean_file "-").

#### Lean

(no Lean statement)

#### Reader 1 justification

NOT FORMALIZED. T3 (D = 0 non-terminating: K_n - s r = s/H_n -> 0, H_n ~ ln n, logarithmic convergence) and T4 (D < 0: Q_n = 0 iff sin theta_n = 0, K_n = alpha + beta cot theta_n, every real is a limit point) have no Lean statement in the deposit. Paper p10-11 (Section 6) says only T0, T0 prime, T1, T2 are formalized.

#### Reader 2 justification

NOT FORMALIZED: the Lean build has no statement for T3 (D = 0: K_n - s r = s/H_n -> 0, H_n ~ ln n, Q_n != 0 for large n) or T4 (D < 0: the cot(theta_n) formula for K_n, Q_n = 0 iff sin theta_n = 0, every real number is a limit point so the fraction has no limit). The paper says so itself in Section 6 (p10: 'T2', T3, T4, the rationality remark and the value convention ... are not formalized'). The paper claims more than the Lean does, hence NARROWER (policy: lean_file '-' rows).

Extraction / ambiguity note: Greek letters and subscripts in T3/T4 are partly garbled in pdftotext ("T3 (D = 0, r ∈ / {-1, -2, ...})" is r not in {-1,-2,...}); not used for any claim beyond existence of the text.

## A7-1 | Proposition 7.1 | final **FINAL: MATCH**

Reader 1: MATCH. Reader 2: MATCH. Tag strength: VERIFIED-by-reading.

Machine-check status (read from the source / build tree, not run): `Delta0PropStatement` is a `def ... : Prop`; proving theorem(s) in the build tree: `delta0_prop` (PcfC7\Delta0Drise.lean:224, sorry token in body: False).

#### Paper
*Proposition 7.1* (PDF page 8, extractor poppler pdftotext -layout, extracted lines 65-67 of `reports\stmt_work\r2\23596311_if-direction-conjecture-1.4-arXiv-2111.04468\p08_pdftotext.txt`)

~~~~
Proposition 7.1. Let k, x1 , x2 ∈ Q with k ̸= 0, B = −k 2 , a(n) = k(2n − x1 − x2 + 1),
b(n) = B(n−x1 )(n−x2 ). Let (un )n≥0 be rational numbers with un+2 = a(n+2)un+1 +b(n+2)un
for all n ≥ 0. Then there is C ≥ 1 with den(u0 /0!, . . . , un /n!) ≤ C n+1 for all n ≥ 0.
~~~~

*Section 10 table row for Proposition 7.1* (PDF page 11, extractor poppler pdftotext -layout, extracted lines 18-21 of `reports\stmt_work\r2\23596311_if-direction-conjecture-1.4-arXiv-2111.04468\p11_pdftotext.txt`)

~~~~
Proposition 7.1     delta0_prop       As stated in this note: for rational k ̸= 0, x1 ,     PROVEN
                                      x2 , B = −k 2 and every rational sequence satis-
                                      fying the recurrence, there is a real C ≥ 1 with
                                      den(u0 /0!, . . . , un /n!) ≤ C n+1 for all n.
~~~~

#### Lean

**LEAN STATEMENT** `builds\A7\PcfC7\Statements.lean`, starting line 48 (`Delta0PropStatement`; the preceding docstring/comment is included)

~~~~
/-- Proposition `prop:delta0` (`Δ = 0`, closed form): `k ≠ 0`, `B = -k²`, `a(n) = k(2n - x₁ - x₂ + 1)`,
`b(n) = B (n - x₁)(n - x₂)`, `u` rational with the shifted recurrence. Conclusion: `DenBound u`. Unconditional. -/
def Delta0PropStatement : Prop :=
  ∀ (k x₁ x₂ : ℚ) (u : ℕ → ℚ),
    k ≠ 0 →
    RecHyp (eq7Poly x₁ x₂ k) (bPoly (-(k ^ 2)) x₁ x₂) u →
    DenBound u
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Statements.lean`, starting line 18 (`RecHyp`; the preceding docstring/comment is included)

~~~~
/-- `u_{n+2} = a(n+2) u_{n+1} + b(n+2) u_n` for all `n ≥ 0` (the shifted recurrence of Lemma `lem:Lprime` and
Theorem B, argument `n + 2` explicit). -/
def RecHyp (a b : ℚ[X]) (u : ℕ → ℚ) : Prop :=
  ∀ n : ℕ, u (n + 2) = a.eval ((n + 2 : ℕ) : ℚ) * u (n + 1) + b.eval ((n + 2 : ℕ) : ℚ) * u n
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Statements.lean`, starting line 23 (`DenBound`; the preceding docstring/comment is included)

~~~~
/-- the conclusion of Theorem B and of Proposition `prop:delta0`: there is `C ≥ 1` with
`den(u_0/0!, …, u_n/n!) ≤ C^(n+1)` for all `n ≥ 0`. -/
def DenBound (u : ℕ → ℚ) : Prop :=
  ∃ C : ℝ, 1 ≤ C ∧ ∀ n : ℕ, (denPrefix (fun j => u j / (j.factorial : ℚ)) n : ℝ) ≤ C ^ (n + 1)
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 100 (`eq7Poly`; the preceding docstring/comment is included)

~~~~
/-- (Eq. 7): `a(n) = k (2n - x₁ - x₂ + 1)` -/
noncomputable def eq7Poly (x₁ x₂ k : ℚ) : ℚ[X] := C k * (C 2 * X - C x₁ - C x₂ + 1)
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 94 (`bPoly`; the preceding docstring/comment is included)

~~~~
/-- `b(n) = B (n - x₁) (n - x₂)` as a polynomial over `ℚ` -/
noncomputable def bPoly (B x₁ x₂ : ℚ) : ℚ[X] := C B * (X - C x₁) * (X - C x₂)
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 82 (`denPrefix`; the preceding docstring/comment is included)

~~~~
/-- the note's `den(x_0, …, x_n)`: the least integer `d ≥ 1` such that every `d x_i`, `i ≤ n`, is an integer
(for rationals, algebraic integer = integer). The common denominator of the whole prefix. -/
noncomputable def denPrefix (x : ℕ → ℚ) (n : ℕ) : ℕ :=
  sInf {d : ℕ | 0 < d ∧ ∀ i ≤ n, ∃ z : ℤ, (d : ℚ) * x i = z}
~~~~

Machine-check status (read from the source / build tree, not run): `Delta0PropStatement` is a `def ... : Prop`; proving theorem(s) in the build tree: `delta0_prop` (PcfC7\Delta0Drise.lean:224, sorry token in body: False).

#### Reader 1 justification

Paper Prop 7.1: k, x1, x2 in Q, k != 0, B = -k^2, a(n) = k(2n - x1 - x2 + 1), b(n) = B (n - x1)(n - x2); (u_n) rational with u_{n+2} = a(n+2) u_{n+1} + b(n+2) u_n for n >= 0; then there is C >= 1 with den(u_0/0!, ..., u_n/n!) <= C^{n+1} for all n >= 0. Lean Delta0PropStatement: for all rational k != 0, x1, x2 and u with RecHyp (eq7Poly x1 x2 k) (bPoly (-(k^2)) x1 x2) u, DenBound u, with eq7Poly = k(2X - x1 - x2 + 1) and bPoly B x1 x2 = B (X - x1)(X - x2). (Hypothesis RecHyp and conclusion DenBound as defined in Defs.lean; the denominators are the lcm of Rat.den of u_i/i!, equal to the note den by denPrefix_eq_denLcm.) Proved: `delta0_prop` in Delta0Drise.lean.

#### Reader 2 justification

`Delta0PropStatement` quantifies over rational k, x1, x2 and u : N -> Q, with k != 0, RecHyp (eq7Poly x1 x2 k) (bPoly (-k^2) x1 x2) u (u_{n+2} = a(n+2) u_{n+1} + b(n+2) u_n for all n >= 0, a(n) = k(2n - x1 - x2 + 1), b(n) = -k^2 (n-x1)(n-x2)), and concludes DenBound u: there is a real C >= 1 with den(u_0/0!,...,u_n/n!) <= C^(n+1) for all n, where denPrefix is the least positive integer d with d*u_i/i! integral for i <= n. This is Proposition 7.1 as printed, hypothesis for hypothesis (B = -k^2 is substituted). The proof is machine-checked (`delta0_prop : Delta0PropStatement`, Delta0Drise.lean:224, no sorry token in its body).

Extraction / ambiguity note: pdftotext text is clean for this statement.

## A7-2 | Theorem 8.1 (thm:main), the Delta=0 case | final **FINAL: MATCH**

Reader 1: NARROWER. Reader 2: MATCH. Tag strength: VERIFIED-by-reading.

Resolution of the disagreement: Row-scoped. The row label is 'Theorem 8.1, the Delta=0 case'. `MainDelta0Statement` is exactly that case (B = -k^2, Eq. 7) and `main_delta0` proves it (sorry-free). Reader 1 marked NARROWER because the full Theorem 8.1 (Eq. 6, and Eq. 7 with k^2 + B != 0) is not proved; that is true and is row A7-4. Together with A7-1 this is the whole machine-checked scope of the A7 record.

Machine-check status (read from the source / build tree, not run): `MainDelta0Statement` is a `def ... : Prop`; proving theorem(s) in the build tree: `main_delta0` (PcfC7\Delta0Main.lean:12, sorry token in body: False).

#### Paper
*Theorem 8.1, pdftotext* (PDF page 9, extractor poppler pdftotext -layout, extracted lines 22-28 of `reports\stmt_work\r2\23596311_if-direction-conjecture-1.4-arXiv-2111.04468\p09_pdftotext.txt`)

~~~~
Theorem 8.1. Let B ∈ Q \ {0}, x1 , x2 ∈pQ and bn = B(n − x1 )(n − x2 ). Let an be given by
(Eq. 6) with k ∈ Q\{0} and m ∈ Q\{0, ± |B|}, or by (Eq. 7) with k ∈ Q\{0}. Assume bn ̸= 0
for all n ≥ 1. Let λ ∈ Z≥1 be such that λan ∈ Z[n] and λ2 bn ∈ Z[n]. Then PCF[λan , λ2 bn ] has
FR. More precisely, there is C ≥ 1 such that GCDn ≥ n!/C 2(n+1) for all n ≥ 0, so that
                          1    GCDn              1 GCDn
                lim sup     ln          ≥ lim inf ln    ≥ −2 ln C > −∞.
                 n→∞      n n!deg(λan )    n→∞ n     n!
~~~~

*Theorem 8.1, pypdf (square roots resolved)* (PDF page 9, extractor pypdf (cross-check), extracted lines 22-35 of `reports\stmt_work\r2\23596311_if-direction-conjecture-1.4-arXiv-2111.04468\p09_pypdf.txt`)

~~~~
Theorem 8.1.LetB∈Q\{0},x1,x 2∈Qandbn =B(n−x1)(n−x2). Leta n be given by
(Eq. 6) withk∈Q\{0}andm∈Q\{0,±
√
|B|}, or by (Eq. 7) withk∈Q\{0}. Assumebn̸= 0
for alln≥1. Letλ∈Z≥1be such thatλan∈Z[n]andλ2bn∈Z[n]. ThenPCF[λan,λ2bn]has
FR. More precisely, there isC≥1such thatGCDn≥n!/C2(n+1) for alln≥0, so that
lim sup
n→∞
1
n ln GCDn
n!deg(λan) ≥lim infn→∞
1
n ln GCDn
n! ≥ −2 lnC >−∞.
~~~~

*Section 10 table rows for Theorem 8.1 (Delta=0 only)* (PDF page 11, extractor poppler pdftotext -layout, extracted lines 22-30 of `reports\stmt_work\r2\23596311_if-direction-conjecture-1.4-arXiv-2111.04468\p11_pdftotext.txt`)

~~~~
Theorem      8.1,   main_delta0       For these members, with bn ̸= 0 for n ≥ 1 and         PROVEN
only for the                          any inflation λ ≥ 1: there is a real C ≥ 1 with
members        of                     GCDn ≥ n!/C 2(n+1) for all n, deg(λan ) = 1,
(Eq. 7) with                          the chain of inequalities for lim sup and lim inf
k2 + B = 0                            (in [−∞, ∞]), and FR.
(none; a step)      main_delta0_of_   The implication from the Lean statement of            PROVEN
                    delta0            Proposition 7.1 to the Lean statement of the          (the     im-
                                      previous row; it is how that row is obtained.         plication
                                                                                            only)
~~~~

#### Lean

**LEAN STATEMENT** `builds\A7\PcfC7\Statements.lean`, starting line 66 (`MainDelta0Statement`; the preceding docstring/comment is included)

~~~~
/-- `thm:main` restricted to (Eq. 7) with `k² + B = 0` (the `Δ = 0` members). -/
def MainDelta0Statement : Prop :=
  ∀ (k x₁ x₂ : ℚ) (lam : ℕ) (aZ bZ : ℤ[X]),
    k ≠ 0 →
    (∀ n : ℕ, 1 ≤ n → (bPoly (-(k ^ 2)) x₁ x₂).eval (n : ℚ) ≠ 0) →
    Inflated lam (eq7Poly x₁ x₂ k) (bPoly (-(k ^ 2)) x₁ x₂) aZ bZ →
    MainConclusion aZ bZ
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Statements.lean`, starting line 28 (`MainConclusion`; the preceding docstring/comment is included)

~~~~
/-- the conclusion of the main theorem for `PCF[aZ, bZ]`: `C ≥ 1`, `GCD_n ≥ n!/C^(2(n+1))` for all `n ≥ 0`,
`deg aZ = 1`, `-2 ln C ≤ liminf (1/n) ln(GCD_n/n!)`, that liminf `≤` the limsup of the FR expression, and FR. -/
def MainConclusion (aZ bZ : ℤ[X]) : Prop :=
  ∃ C : ℝ, 1 ≤ C ∧
    (∀ n : ℕ, (n.factorial : ℝ) / C ^ (2 * (n + 1)) ≤ (polyGCD aZ bZ n : ℝ)) ∧
    aZ.natDegree = 1 ∧
    (((-(2 * Real.log C) : ℝ) : EReal) ≤ Filter.liminf (frTerm 1 aZ bZ) Filter.atTop) ∧
    Filter.liminf (frTerm 1 aZ bZ) Filter.atTop ≤ Filter.limsup (frTerm aZ.natDegree aZ bZ) Filter.atTop ∧
    FR aZ bZ
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 116 (`Inflated`; the preceding docstring/comment is included)

~~~~
/-- the integer inflation: `aZ`, `bZ` are the integer polynomials `lam * a` and `lam² * b`
(they exist exactly when `lam a ∈ ℤ[n]` and `lam² b ∈ ℤ[n]`), with `lam ≥ 1`. -/
def Inflated (lam : ℕ) (aQ bQ : ℚ[X]) (aZ bZ : ℤ[X]) : Prop :=
  1 ≤ lam ∧ aZ.map (Int.castRingHom ℚ) = C (lam : ℚ) * aQ ∧
    bZ.map (Int.castRingHom ℚ) = C ((lam : ℚ) ^ 2) * bQ
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 100 (`eq7Poly`; the preceding docstring/comment is included)

~~~~
/-- (Eq. 7): `a(n) = k (2n - x₁ - x₂ + 1)` -/
noncomputable def eq7Poly (x₁ x₂ k : ℚ) : ℚ[X] := C k * (C 2 * X - C x₁ - C x₂ + 1)
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 94 (`bPoly`; the preceding docstring/comment is included)

~~~~
/-- `b(n) = B (n - x₁) (n - x₂)` as a polynomial over `ℚ` -/
noncomputable def bPoly (B x₁ x₂ : ℚ) : ℚ[X] := C B * (X - C x₁) * (X - C x₂)
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 59 (`polyGCD`; the preceding docstring/comment is included)

~~~~
/-- `GCD_n = GCD[p_n, q_n]`, with `gcd(0,0) = 0` (Lean's `Int.gcd`, as in the note's Remark on `b_n ≠ 0`) -/
def polyGCD (aZ bZ : ℤ[X]) (n : ℕ) : ℕ := Int.gcd (polyP aZ bZ n) (polyQ aZ bZ n)
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 53 (`polyP`; the preceding docstring/comment is included)

~~~~
/-- `p_n` of `PCF[aZ, bZ]` -/
def polyP (aZ bZ : ℤ[X]) (n : ℕ) : ℤ := pcfP (evalSeq aZ) (evalSeq bZ) n
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 56 (`polyQ`; the preceding docstring/comment is included)

~~~~
/-- `q_n` of `PCF[aZ, bZ]` -/
def polyQ (aZ bZ : ℤ[X]) (n : ℕ) : ℤ := pcfQ (evalSeq aZ) (evalSeq bZ) n
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 40 (`pcfP`; the preceding docstring/comment is included)

~~~~
/-- numerator convergent `p_n` (`n ≥ 0`): `p_{-1} = 1`, `p_0 = a_0` -/
def pcfP (a b : ℕ → R) (n : ℕ) : R := cvRec a b 1 (a 0) (n + 1)
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 43 (`pcfQ`; the preceding docstring/comment is included)

~~~~
/-- denominator convergent `q_n` (`n ≥ 0`): `q_{-1} = 0`, `q_0 = 1` -/
def pcfQ (a b : ℕ → R) (n : ℕ) : R := cvRec a b 0 1 (n + 1)
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 34 (`cvRec`; the preceding docstring/comment is included)

~~~~
/-- `cvRec a b y1 y2 k` is `y_{k-1}` for `y_n = a n * y_{n-1} + b n * y_{n-2}` (`n ≥ 1`),
with `y_{-1} = y1` and `y_0 = y2` (stored at positions `0` and `1`). -/
def cvRec (a b : ℕ → R) (y1 y2 : R) : ℕ → R
  | 0 => y1
  | 1 => y2
  | k + 2 => a (k + 1) * cvRec a b y1 y2 (k + 1) + b (k + 1) * cvRec a b y1 y2 k
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 67 (`frTerm`; the preceding docstring/comment is included)

~~~~
/-- the `n`-th term `(1/n) ln(GCD_n / n!^d)` of the note's FR expression, in `EReal`: `⊥` (= `-∞`, i.e. `ln 0`)
when `GCD_n = 0`, so that Lean's `Real.log 0 = 0` cannot make a vanishing `GCD_n` look harmless. -/
noncomputable def frTerm (d : ℕ) (aZ bZ : ℤ[X]) (n : ℕ) : EReal :=
  if polyGCD aZ bZ n = 0 then ⊥
  else (((1 : ℝ) / n * Real.log ((polyGCD aZ bZ n : ℝ) / ((n.factorial : ℝ) ^ d)) : ℝ) : EReal)
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 73 (`FR`; the preceding docstring/comment is included)

~~~~
/-- factorial reduction: `limsup (1/n) ln(GCD_n / n!^{deg a_n}) > -∞`, evaluated in `EReal`
(complete lattice, so `limsup` has no junk value for unbounded sequences). `deg a_n` is `natDegree aZ`. -/
noncomputable def FR (aZ bZ : ℤ[X]) : Prop :=
  ⊥ < Filter.limsup (frTerm aZ.natDegree aZ bZ) Filter.atTop
~~~~

Machine-check status (read from the source / build tree, not run): `MainDelta0Statement` is a `def ... : Prop`; proving theorem(s) in the build tree: `main_delta0` (PcfC7\Delta0Main.lean:12, sorry token in body: False).

#### Reader 1 justification

Paper Thm 8.1 for (Eq. 7) with k^2 + B = 0: with bn != 0 for n >= 1, lambda inflation: GCD_n >= n!/C^{2(n+1)} and FR. Lean MainDelta0Statement is that case only (B = -k^2, a = eq7Poly): hypothesis b(n) != 0 for n >= 1, Inflated lam a b aZ bZ, conclusion MainConclusion (exists C >= 1: n!/C^{2(n+1)} <= polyGCD for all n, natDegree aZ = 1, the liminf/limsup chain in EReal, and FR). The conclusion matches the paper wording. NARROWER because only the Delta = 0 case of the theorem is covered (Eq. 6 and Eq. 7 with k^2 + B != 0 are not). Machine-checked scope of this record: Proposition 7.1 and this Delta = 0 case only.

#### Reader 2 justification

`MainDelta0Statement` is Theorem 8.1 restricted to (Eq. 7) with k^2 + B = 0, i.e. B = -k^2: for rational k != 0, x1, x2, lam : N, integer polynomials aZ, bZ with `Inflated` (1 <= lam, aZ = lam*a, bZ = lam^2*b over Q) and b_n != 0 for all n >= 1, `MainConclusion aZ bZ` gives C >= 1 with GCD_n >= n!/C^(2(n+1)) for all n >= 0, deg aZ = 1, -2 ln C <= liminf (1/n) ln(GCD_n/n!) <= limsup (1/n) ln(GCD_n/n!^deg) in EReal, and FR (limsup > -infinity). frTerm uses EReal with GCD_n = 0 mapped to bottom, so Lean's log 0 = 0 cannot trivialise it. This matches the printed Theorem 8.1 for the Delta = 0 members of Eq. 7 (B != 0 follows from k != 0), as the paper's own section 10 table says; the Lean is proved (`main_delta0`, Delta0Main.lean:12). The full Theorem 8.1 (Eq. 6, and Eq. 7 with k^2 + B != 0) is row A7-4. A7 scope: the machine-checked scope of the deposit is Proposition 7.1 (`delta0_prop`) and the Delta = 0 case of the main theorem only (Theorem 8.1 for Eq. 7 with k^2 + B = 0, `main_delta0`); Theorem 6.2 (Theorem B), Theorem 9.1 (Theorem A) and Theorem 8.1 in full are NOT formalized or proved.

Extraction / ambiguity note: pdftotext garbles sqrt|B| in the hypothesis for Eq. 6 (not used in this row); pypdf resolves it. The displayed limsup/liminf chain is readable in both extractors.

## A7-3 | Theorem 6.2 (Theorem B) | final **FINAL: NARROWER**

Reader 1: NARROWER. Reader 2: MATCH. Tag strength: VERIFIED-by-reading.

Resolution of the disagreement: Both readers agree the Lean `ThmBStatement` states Theorem 6.2 correctly (statement fidelity: MATCH). Reader 2 tagged MATCH on statement fidelity alone; reader 1 tagged NARROWER because nothing proves it. Second read (run when this file was generated): no theorem with type `ThmBStatement` exists in the A7 build tree. The record's machine-checked scope is Proposition 7.1 and the Delta = 0 case only, so the paper's claim is not machine-checked: NARROWER.

Machine-check status (read from the source / build tree, not run): `ThmBStatement` is a `def ... : Prop`; NO theorem proving it exists in the build tree (excluding .lake): statement only, not proved.

#### Paper
*Theorem 6.2, pdftotext (square roots garbled)* (PDF page 8, extractor poppler pdftotext -layout, extracted lines 47-53 of `reports\stmt_work\r2\23596311_if-direction-conjecture-1.4-arXiv-2111.04468\p08_pdftotext.txt`)

~~~~
Theorem 6.2 (Theorem B). Let a(n) = An √     + K and b(n) = c2 (n − x1 )(n − x2 ) be in Q[n] with
c2 ̸= 0, x1 , x2 ∈ Q and ∆ ̸= 0. Assume that ∆ ∈ Q or E = 0 (notation (1)). Let (un )n≥0 be
rational numbers with un+2 = a(n + 2)un+1 + b(n + 2)un for all n ≥ 0. Then there is C ≥ 1
with                            ¦u u
                                  0   1     un ¦
                            den     , ,...,      ≤ C n+1   (n ≥ 0).
                                 0! 1!      n!
~~~~

*Theorem 6.2, pypdf* (PDF page 8, extractor pypdf (cross-check), extracted lines 51-63 of `reports\stmt_work\r2\23596311_if-direction-conjecture-1.4-arXiv-2111.04468\p08_pypdf.txt`)

~~~~
Theorem 6.2(Theorem B).Leta(n) =An+Kandb(n) =c 2(n−x1)(n−x2)be inQ[n]with
c2̸= 0,x1,x 2∈Qand∆̸= 0. Assume that
√
∆∈QorE= 0(notation(1)). Let(u n)n≥0be
rational numbers withun+2 =a(n+ 2)u n+1 +b(n+ 2)u n for alln≥0. Then there isC≥1
with
den
(u0
0!,u1
1!,...,un
n!
)
≤Cn+1 (n≥0).
~~~~

*Section 10: what is not formalized* (PDF page 11, extractor poppler pdftotext -layout, extracted lines 40-44 of `reports\stmt_work\r2\23596311_if-direction-conjecture-1.4-arXiv-2111.04468\p11_pdftotext.txt`)

~~~~
What is not formalized. Theorem 6.2, Proposition 6.1, Theorem 8.1 for (Eq. 6) and for
(Eq. 7) with k 2 + B ̸= 0 (the case ∆ ̸= 0), and Theorem 9.1 are not formalized. No pinned
statement of Section 3 is formalized, and none is assumed as an axiom in Lean. Hence neither
Theorem 6.2 nor the full Theorem 8.1 is machine-checked, and the status on page 1 is as in
version 1.0.0.
~~~~

#### Lean

**LEAN STATEMENT** `builds\A7\PcfC7\Statements.lean`, starting line 39 (`ThmBStatement`; the preceding docstring/comment is included)

~~~~
/-- Theorem B (`thm:B`, section 5 of the note). `a(n) = A n + K`, `b(n) = c₂ (n - x₁)(n - x₂)` with
`c₂ ≠ 0`, `Δ ≠ 0`, and (`Δ` a rational square, or `E = 0`); `c₁ = -c₂ (x₁ + x₂)`. `u` rational with the shifted
recurrence. Conclusion: `DenBound u`. -/
def ThmBStatement : Prop :=
  ∀ (A K c₂ x₁ x₂ : ℚ) (u : ℕ → ℚ),
    c₂ ≠ 0 → bigDelta A c₂ ≠ 0 →
    ((∃ r : ℚ, r ^ 2 = bigDelta A c₂) ∨ bigE A K (-(c₂ * (x₁ + x₂))) c₂ = 0) →
    RecHyp (C A * X + C K) (bPoly c₂ x₁ x₂) u →
    DenBound u
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Statements.lean`, starting line 18 (`RecHyp`; the preceding docstring/comment is included)

~~~~
/-- `u_{n+2} = a(n+2) u_{n+1} + b(n+2) u_n` for all `n ≥ 0` (the shifted recurrence of Lemma `lem:Lprime` and
Theorem B, argument `n + 2` explicit). -/
def RecHyp (a b : ℚ[X]) (u : ℕ → ℚ) : Prop :=
  ∀ n : ℕ, u (n + 2) = a.eval ((n + 2 : ℕ) : ℚ) * u (n + 1) + b.eval ((n + 2 : ℕ) : ℚ) * u n
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Statements.lean`, starting line 23 (`DenBound`; the preceding docstring/comment is included)

~~~~
/-- the conclusion of Theorem B and of Proposition `prop:delta0`: there is `C ≥ 1` with
`den(u_0/0!, …, u_n/n!) ≤ C^(n+1)` for all `n ≥ 0`. -/
def DenBound (u : ℕ → ℚ) : Prop :=
  ∃ C : ℝ, 1 ≤ C ∧ ∀ n : ℕ, (denPrefix (fun j => u j / (j.factorial : ℚ)) n : ℝ) ≤ C ^ (n + 1)
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 125 (`bigDelta`; the preceding docstring/comment is included)

~~~~
/-- `Δ = A² + 4 c₂` for `a(n) = A n + K`, `b(n) = c₂ n² + c₁ n + c₀` -/
def bigDelta (A c₂ : ℚ) : ℚ := A ^ 2 + 4 * c₂
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 128 (`bigE`; the preceding docstring/comment is included)

~~~~
/-- `E = A c₁ + A c₂ - 2 K c₂` -/
def bigE (A K c₁ c₂ : ℚ) : ℚ := A * c₁ + A * c₂ - 2 * K * c₂
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 94 (`bPoly`; the preceding docstring/comment is included)

~~~~
/-- `b(n) = B (n - x₁) (n - x₂)` as a polynomial over `ℚ` -/
noncomputable def bPoly (B x₁ x₂ : ℚ) : ℚ[X] := C B * (X - C x₁) * (X - C x₂)
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 82 (`denPrefix`; the preceding docstring/comment is included)

~~~~
/-- the note's `den(x_0, …, x_n)`: the least integer `d ≥ 1` such that every `d x_i`, `i ≤ n`, is an integer
(for rationals, algebraic integer = integer). The common denominator of the whole prefix. -/
noncomputable def denPrefix (x : ℕ → ℚ) (n : ℕ) : ℕ :=
  sInf {d : ℕ | 0 < d ∧ ∀ i ≤ n, ∃ z : ℤ, (d : ℚ) * x i = z}
~~~~

Machine-check status (read from the source / build tree, not run): `ThmBStatement` is a `def ... : Prop`; NO theorem proving it exists in the build tree (excluding .lake): statement only, not proved.

#### Reader 1 justification

Paper Theorem 6.2 (Theorem B): a(n) = An+K, b(n) = c2 (n-x1)(n-x2), c2 != 0, Delta != 0, sqrt(Delta) in Q or E = 0; u rational with the recurrence; then den(u_0/0!, ..., u_n/n!) <= C^{n+1}. Lean ThmBStatement states this correctly (Delta = A^2 + 4 c2, E = A c1 + A c2 - 2 K c2 with c1 = -c2 (x1 + x2); sqrt(Delta) in Q written as exists r, r^2 = Delta; hypotheses RecHyp, conclusion DenBound): statement MATCH. But the theorem is NOT PROVED/NOT FORMALIZED in the record: ThmBStatement is a Prop-valued definition without a `_proved` theorem (README and paper p11: neither Theorem 6.2 nor full Theorem 8.1 is machine-checked). Tagged NARROWER = the record claims it, the Lean does not prove it.

#### Reader 2 justification

STATEMENT ONLY, NOT PROVED: `ThmBStatement` is a def Prop and no theorem proving it exists in the build tree (no `theorem ... : ThmBStatement` found by the runtime scan; Sorried.lean is not part of the build), and the paper itself says Theorem 6.2 is not formalized (p11). As a statement it matches Theorem 6.2: a(n) = A n + K, b(n) = c2 (n-x1)(n-x2) over Q with c2 != 0, Delta != 0 (Lean bigDelta A c2 = A^2 + 4 c2), (Delta a rational square, i.e. exists r : Q with r^2 = Delta, or E = 0 with E = A c1 + A c2 - 2 K c2 and c1 = -c2 (x1+x2)), a rational sequence with the shifted recurrence, conclusion DenBound u (C >= 1 with den <= C^(n+1)). The hypotheses are satisfiable, so it is not vacuous. MATCH here means statement fidelity only; the theorem is neither proved nor machine-checked. A7 scope: the machine-checked scope of the deposit is Proposition 7.1 (`delta0_prop`) and the Delta = 0 case of the main theorem only (Theorem 8.1 for Eq. 7 with k^2 + B = 0, `main_delta0`); Theorem 6.2 (Theorem B), Theorem 9.1 (Theorem A) and Theorem 8.1 in full are NOT formalized or proved.

Extraction / ambiguity note: The square root in "sqrt(Delta) in Q" is garbled in pdftotext (appears on its own line in pypdf); I read it as sqrt(Delta) in Q, which the Lean renders as exists r : Q, r^2 = Delta (equivalent for r^2 = Delta). The definitions of Delta and E come from notation (1) of the paper (page 2), which I did not re-quote.

## A7-4 | Theorem 8.1 in full (Eq. 6 and Eq. 7); Remark 8.3 (degenerate case) | final **FINAL: NARROWER**

Reader 1: NARROWER. Reader 2: MATCH. Tag strength: VERIFIED-by-reading.

Resolution of the disagreement: Same as A7-3 for `MainStatement` (Theorem 8.1 in full): the statement is faithful, no theorem proves it. Remark 8.3 (degenerate case, `degenerate_not_FR`) is proved and matches. The row combines a statement-only part and a proved part: NARROWER.

Machine-check status (read from the source / build tree, not run): `MainStatement` is a `def ... : Prop`; NO theorem proving it exists in the build tree (excluding .lake): statement only, not proved; `MainConclusion` (a definition): no `sorry` token in its own text; code `sorry` token lines in the whole file: none; `DegenerateNotFRStatement` is a `def ... : Prop`; proving theorem(s) in the build tree: `degenerate_not_FR` (PcfC7\Sanity.lean:47, sorry token in body: False).

#### Paper
*Theorem 8.1, pdftotext* (PDF page 9, extractor poppler pdftotext -layout, extracted lines 22-28 of `reports\stmt_work\r2\23596311_if-direction-conjecture-1.4-arXiv-2111.04468\p09_pdftotext.txt`)

~~~~
Theorem 8.1. Let B ∈ Q \ {0}, x1 , x2 ∈pQ and bn = B(n − x1 )(n − x2 ). Let an be given by
(Eq. 6) with k ∈ Q\{0} and m ∈ Q\{0, ± |B|}, or by (Eq. 7) with k ∈ Q\{0}. Assume bn ̸= 0
for all n ≥ 1. Let λ ∈ Z≥1 be such that λan ∈ Z[n] and λ2 bn ∈ Z[n]. Then PCF[λan , λ2 bn ] has
FR. More precisely, there is C ≥ 1 such that GCDn ≥ n!/C 2(n+1) for all n ≥ 0, so that
                          1    GCDn              1 GCDn
                lim sup     ln          ≥ lim inf ln    ≥ −2 ln C > −∞.
                 n→∞      n n!deg(λan )    n→∞ n     n!
~~~~

*Theorem 8.1, pypdf* (PDF page 9, extractor pypdf (cross-check), extracted lines 22-35 of `reports\stmt_work\r2\23596311_if-direction-conjecture-1.4-arXiv-2111.04468\p09_pypdf.txt`)

~~~~
Theorem 8.1.LetB∈Q\{0},x1,x 2∈Qandbn =B(n−x1)(n−x2). Leta n be given by
(Eq. 6) withk∈Q\{0}andm∈Q\{0,±
√
|B|}, or by (Eq. 7) withk∈Q\{0}. Assumebn̸= 0
for alln≥1. Letλ∈Z≥1be such thatλan∈Z[n]andλ2bn∈Z[n]. ThenPCF[λan,λ2bn]has
FR. More precisely, there isC≥1such thatGCDn≥n!/C2(n+1) for alln≥0, so that
lim sup
n→∞
1
n ln GCDn
n!deg(λan) ≥lim infn→∞
1
n ln GCDn
n! ≥ −2 lnC >−∞.
~~~~

*Remark 8.3* (PDF page 9, extractor poppler pdftotext -layout, extracted lines 52-59 of `reports\stmt_work\r2\23596311_if-direction-conjecture-1.4-arXiv-2111.04468\p09_pdftotext.txt`)

~~~~
Remark 8.3 (the assumption bn ̸= 0). The assumption bn ̸= 0 for n ≥ 1 is the standing
assumption of [BN, App. B, p. 35] quoted in Section 2, and it cannot be dropped from The-
orem 8.1. For (Eq. 7) with x1 = 1, x2 = 2, i.e. an = k(2n − 2) and bn = B(n − 1)(n − 2),
one has a1 = b1 = b2 = 0, hence p1 = q1 = 0 and then pn = qn = 0 for all n ≥ 1, so
GCDn = gcd(0, 0) = 0; the expression defining FR is then not defined (with the conventions
gcd(0, 0) = 0 and ln 0 = −∞ the limsup is −∞), and in either reading the conclusion of The-
orem 8.1 fails. Such a PCF is finite and is excluded by [BN]. The denominator bounds of
Theorem 6.2 and Proposition 7.1 hold without this assumption.
~~~~

*Section 10 table row for Remark 8.3* (PDF page 11, extractor poppler pdftotext -layout, extracted lines 31-34 of `reports\stmt_work\r2\23596311_if-direction-conjecture-1.4-arXiv-2111.04468\p11_pdftotext.txt`)

~~~~
Remark 8.3          degenerate_not_   Sanity check of the Lean definition of FR: for        PROVEN
                    FR                integers k, B ̸= 0, an = k(2n − 2), bn = B(n −
                                      1)(n − 2), one has GCDn = 0 for n ≥ 1, and
                                      FR fails.
~~~~

#### Lean

**LEAN STATEMENT** `builds\A7\PcfC7\Statements.lean`, starting line 57 (`MainStatement`; the preceding docstring/comment is included)

~~~~
/-- the main theorem (`thm:main`, integer-inflated form): `B ≠ 0`, `a` in (Eq. 6) or (Eq. 7) (or both),
`b_n = B (n - x₁)(n - x₂) ≠ 0` for all `n ≥ 1` (exactly the note's hypothesis), `lam ≥ 1` with
`aZ = lam a ∈ ℤ[n]`, `bZ = lam² b ∈ ℤ[n]`. Conclusion: `MainConclusion aZ bZ`. -/
def MainStatement : Prop :=
  ∀ (B x₁ x₂ : ℚ) (aQ : ℚ[X]) (lam : ℕ) (aZ bZ : ℤ[X]),
    B ≠ 0 →
    InFamilies B x₁ x₂ aQ →
    (∀ n : ℕ, 1 ≤ n → (bPoly B x₁ x₂).eval (n : ℚ) ≠ 0) →
    Inflated lam aQ (bPoly B x₁ x₂) aZ bZ →
    MainConclusion aZ bZ
~~~~

**LEAN STATEMENT** `builds\A7\PcfC7\Statements.lean`, starting line 28 (`MainConclusion`; the preceding docstring/comment is included)

~~~~
/-- the conclusion of the main theorem for `PCF[aZ, bZ]`: `C ≥ 1`, `GCD_n ≥ n!/C^(2(n+1))` for all `n ≥ 0`,
`deg aZ = 1`, `-2 ln C ≤ liminf (1/n) ln(GCD_n/n!)`, that liminf `≤` the limsup of the FR expression, and FR. -/
def MainConclusion (aZ bZ : ℤ[X]) : Prop :=
  ∃ C : ℝ, 1 ≤ C ∧
    (∀ n : ℕ, (n.factorial : ℝ) / C ^ (2 * (n + 1)) ≤ (polyGCD aZ bZ n : ℝ)) ∧
    aZ.natDegree = 1 ∧
    (((-(2 * Real.log C) : ℝ) : EReal) ≤ Filter.liminf (frTerm 1 aZ bZ) Filter.atTop) ∧
    Filter.liminf (frTerm 1 aZ bZ) Filter.atTop ≤ Filter.limsup (frTerm aZ.natDegree aZ bZ) Filter.atTop ∧
    FR aZ bZ
~~~~

**LEAN STATEMENT** `builds\A7\PcfC7\Statements.lean`, starting line 76 (`DegenerateNotFRStatement`; the preceding docstring/comment is included)

~~~~
/-- sanity statement for the junk-value check (note, Remark `rem:degenerate`, not a theorem of the note's list):
(Eq. 7) with `x₁ = 1`, `x₂ = 2`, integer `a = k(2n - 2)`, `b = B (n-1)(n-2)`, `k, B ≠ 0`: `GCD_n = 0` for all
`n ≥ 1`, and `FR` fails. Shows that `FR` is not satisfied vacuously by Lean's `Real.log 0 = 0`. -/
def DegenerateNotFRStatement : Prop :=
  ∀ (k B : ℤ), k ≠ 0 → B ≠ 0 →
    (∀ n : ℕ, 1 ≤ n → polyGCD (C k * (C 2 * X - C 2)) (C B * (X - C 1) * (X - C 2)) n = 0) ∧
    ¬ FR (C k * (C 2 * X - C 2)) (C B * (X - C 1) * (X - C 2))
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 112 (`InFamilies`; the preceding docstring/comment is included)

~~~~
/-- "`a_n` belongs to one (or more) of the families": a disjunction, not a case distinction. -/
def InFamilies (B x₁ x₂ : ℚ) (a : ℚ[X]) : Prop := InEq6 B a ∨ InEq7 x₁ x₂ a
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 104 (`InEq6`; the preceding docstring/comment is included)

~~~~
/-- `a` is a member of (Eq. 6) for the given `B`: `k ≠ 0`, `m ≠ 0`, `m² ≠ |B|` (the note's
`m ∉ {0, ±√|B|}`, written without a square root since `√|B|` may be irrational). -/
def InEq6 (B : ℚ) (a : ℚ[X]) : Prop :=
  ∃ m k : ℚ, k ≠ 0 ∧ m ≠ 0 ∧ m ^ 2 ≠ |B| ∧ a = eq6Poly B m k
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 108 (`InEq7`; the preceding docstring/comment is included)

~~~~
/-- `a` is a member of (Eq. 7) for the given `x₁, x₂`: `k ≠ 0`. -/
def InEq7 (x₁ x₂ : ℚ) (a : ℚ[X]) : Prop :=
  ∃ k : ℚ, k ≠ 0 ∧ a = eq7Poly x₁ x₂ k
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 97 (`eq6Poly`; the preceding docstring/comment is included)

~~~~
/-- (Eq. 6): `a(n) = (B/m - m) n + k` -/
noncomputable def eq6Poly (B m k : ℚ) : ℚ[X] := C (B / m - m) * X + C k
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 116 (`Inflated`; the preceding docstring/comment is included)

~~~~
/-- the integer inflation: `aZ`, `bZ` are the integer polynomials `lam * a` and `lam² * b`
(they exist exactly when `lam a ∈ ℤ[n]` and `lam² b ∈ ℤ[n]`), with `lam ≥ 1`. -/
def Inflated (lam : ℕ) (aQ bQ : ℚ[X]) (aZ bZ : ℤ[X]) : Prop :=
  1 ≤ lam ∧ aZ.map (Int.castRingHom ℚ) = C (lam : ℚ) * aQ ∧
    bZ.map (Int.castRingHom ℚ) = C ((lam : ℚ) ^ 2) * bQ
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 73 (`FR`; the preceding docstring/comment is included)

~~~~
/-- factorial reduction: `limsup (1/n) ln(GCD_n / n!^{deg a_n}) > -∞`, evaluated in `EReal`
(complete lattice, so `limsup` has no junk value for unbounded sequences). `deg a_n` is `natDegree aZ`. -/
noncomputable def FR (aZ bZ : ℤ[X]) : Prop :=
  ⊥ < Filter.limsup (frTerm aZ.natDegree aZ bZ) Filter.atTop
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 67 (`frTerm`; the preceding docstring/comment is included)

~~~~
/-- the `n`-th term `(1/n) ln(GCD_n / n!^d)` of the note's FR expression, in `EReal`: `⊥` (= `-∞`, i.e. `ln 0`)
when `GCD_n = 0`, so that Lean's `Real.log 0 = 0` cannot make a vanishing `GCD_n` look harmless. -/
noncomputable def frTerm (d : ℕ) (aZ bZ : ℤ[X]) (n : ℕ) : EReal :=
  if polyGCD aZ bZ n = 0 then ⊥
  else (((1 : ℝ) / n * Real.log ((polyGCD aZ bZ n : ℝ) / ((n.factorial : ℝ) ^ d)) : ℝ) : EReal)
~~~~

**LEAN supporting definition/lemma** `builds\A7\PcfC7\Defs.lean`, starting line 59 (`polyGCD`; the preceding docstring/comment is included)

~~~~
/-- `GCD_n = GCD[p_n, q_n]`, with `gcd(0,0) = 0` (Lean's `Int.gcd`, as in the note's Remark on `b_n ≠ 0`) -/
def polyGCD (aZ bZ : ℤ[X]) (n : ℕ) : ℕ := Int.gcd (polyP aZ bZ n) (polyQ aZ bZ n)
~~~~

Machine-check status (read from the source / build tree, not run): `MainStatement` is a `def ... : Prop`; NO theorem proving it exists in the build tree (excluding .lake): statement only, not proved; `MainConclusion` (a definition): no `sorry` token in its own text; code `sorry` token lines in the whole file: none; `DegenerateNotFRStatement` is a `def ... : Prop`; proving theorem(s) in the build tree: `degenerate_not_FR` (PcfC7\Sanity.lean:47, sorry token in body: False).

#### Reader 1 justification

Paper Theorem 8.1 in full: B != 0, a_n from (Eq. 6) with k != 0 and m not in {0, +-sqrt|B|}, or (Eq. 7) with k != 0; b_n != 0 for n >= 1; lambda inflation; conclusion GCD_n >= n!/C^{2(n+1)} and the limsup/liminf chain, FR. Lean MainStatement states exactly this (InFamilies B x1 x2 aQ = InEq6 or InEq7, m^2 != |B| for the square-root exclusion, hypothesis eval b(n) != 0, Inflated, MainConclusion) but is NOT PROVED in the deposit (Prop-valued definition only). Remark 8.3 (the degenerate case x1 = 1, x2 = 2: a_n = k(2n-2), b_n = B (n-1)(n-2) gives GCD_n = 0 for all n >= 1 and FR fails): Lean DegenerateNotFRStatement states and PROVES it (degenerate_not_FR in Sanity.lean), for integer k, B nonzero: polyGCD = 0 for n >= 1 and not FR. The Lean FR is defined by limsup in EReal > bottom, matching the paper reading of ln 0 = -infinity.

#### Reader 2 justification

`MainStatement` matches Theorem 8.1 in full as a statement: B != 0, x1, x2 rational, a in (Eq. 6) with k != 0, m != 0, m^2 != |B| (Lean writes the square-root condition m not in {0, +-sqrt|B|} as m^2 != |B|) or in (Eq. 7) with k != 0 (a disjunction, `InFamilies`), b_n = B(n-x1)(n-x2) != 0 for n >= 1, Inflated lam, same `MainConclusion`. STATEMENT ONLY, NOT PROVED: `MainStatement` has no proof in the build (no theorem of this type), so the full Theorem 8.1 is not machine-checked; the paper's p11 says the same. `DegenerateNotFRStatement` matches Remark 8.3 (integers k, B != 0, a = k(2n-2), b = B(n-1)(n-2): GCD_n = 0 for all n >= 1 and not FR) and is proved (`degenerate_not_FR`, Sanity.lean:47). MATCH here concerns statement fidelity only. A7 scope: the machine-checked scope of the deposit is Proposition 7.1 (`delta0_prop`) and the Delta = 0 case of the main theorem only (Theorem 8.1 for Eq. 7 with k^2 + B = 0, `main_delta0`); Theorem 6.2 (Theorem B), Theorem 9.1 (Theorem A) and Theorem 8.1 in full are NOT formalized or proved.

Extraction / ambiguity note: pdftotext garbles the sqrt|B| in the Eq. 6 hypothesis; pypdf shows it as sqrt|B|. The Remark 8.3 text is clean.

## A7-5 | Theorem 9.1 (Theorem A) | final **FINAL: NARROWER**

Reader 1: NARROWER. Reader 2: NARROWER. Tag strength: VERIFIED-by-reading.

#### Paper
*Theorem 9.1* (PDF page 10, extractor poppler pdftotext -layout, extracted lines 1-7 of `reports\stmt_work\r2\23596311_if-direction-conjecture-1.4-arXiv-2111.04468\p10_pdftotext.txt`)

~~~~
9    Theorem A: the denominator bound forces rational roots
The following result is not used in the proof of Theorem 8.1.

Theorem 9.1 (Theorem A). Let a(n) = An + K and b(n) = c2 n2 + c1 n + c0 be in Q[n] with
c2 ̸= 0. Let (un )n≥0 be rational numbers, not all zero, with un+2 = a(n + 2)un+1 + b(n + 2)un
for all n ≥ 0, and assume there is C ≥ 1 with den(u0 /0!, . . . , un /n!) ≤ C n+1 for all n. Then
both roots of b are rational.
~~~~

*Section 10: what is not formalized* (PDF page 11, extractor poppler pdftotext -layout, extracted lines 40-44 of `reports\stmt_work\r2\23596311_if-direction-conjecture-1.4-arXiv-2111.04468\p11_pdftotext.txt`)

~~~~
What is not formalized. Theorem 6.2, Proposition 6.1, Theorem 8.1 for (Eq. 6) and for
(Eq. 7) with k 2 + B ̸= 0 (the case ∆ ̸= 0), and Theorem 9.1 are not formalized. No pinned
statement of Section 3 is formalized, and none is assumed as an axiom in Lean. Hence neither
Theorem 6.2 nor the full Theorem 8.1 is machine-checked, and the status on page 1 is as in
version 1.0.0.
~~~~

NOT FORMALIZED: there is no Lean statement for this row in the deposit (spec lean_file "-").

#### Lean

(no Lean statement)

#### Reader 1 justification

NOT FORMALIZED. Theorem 9.1 (Theorem A: if some nonzero rational u satisfies the recurrence with den(u_0/0!, ..., u_n/n!) <= C^{n+1} then both roots of b are rational) has no Lean statement in the deposit (and the paper says it is not used in the proof of Theorem 8.1).

#### Reader 2 justification

NOT FORMALIZED: Theorem 9.1 (Theorem A: for a(n) = An + K, b(n) = c2 n^2 + c1 n + c0 over Q, c2 != 0, a nonzero rational solution with den(u_0/0!,...,u_n/n!) <= C^(n+1) forces both roots of b to be rational) has no Lean statement or proof in the deposit; the paper says so in section 10 (p11, 'Theorem 9.1 ... not formalized'). It is also stated not to be used in the proof of Theorem 8.1. The paper claims more than the Lean does, hence NARROWER (policy: lean_file '-' rows). A7 scope: the machine-checked scope of the deposit is Proposition 7.1 (`delta0_prop`) and the Delta = 0 case of the main theorem only (Theorem 8.1 for Eq. 7 with k^2 + B = 0, `main_delta0`); Theorem 6.2 (Theorem B), Theorem 9.1 (Theorem A) and Theorem 8.1 in full are NOT formalized or proved.

Extraction / ambiguity note: pdftotext text of Theorem 9.1 is clean.

## Summary table

| row_id | verdict | tag |
|---|---|---|
| A1-1 | MATCH | VERIFIED-by-reading |
| A1-2 | MATCH | VERIFIED-by-reading |
| A1-3 | MATCH | VERIFIED-by-reading |
| A1-4 | MATCH | VERIFIED-by-reading |
| A2-1 | MATCH | VERIFIED-by-reading |
| A2-2 | NARROWER | VERIFIED-by-reading |
| A2-3 | MATCH | VERIFIED-by-reading |
| A2-4 | NARROWER | VERIFIED-by-reading |
| A3-1 | NARROWER | VERIFIED-by-reading |
| A3-2 | MATCH | VERIFIED-by-reading |
| A3-3 | NARROWER | VERIFIED-by-reading |
| A3-4 | NARROWER | VERIFIED-by-reading |
| A3-5 | MATCH | VERIFIED-by-reading |
| A3-6 | NARROWER | VERIFIED-by-reading |
| A4-1 | MATCH | VERIFIED-by-reading |
| A4-2 | MATCH | VERIFIED-by-reading |
| A4-3 | NARROWER | VERIFIED-by-reading |
| A5-1 | NO PAPER STATEMENT (Lean statement is the deposited claim) | VERIFIED-by-reading |
| A5-2 | NO PAPER STATEMENT (Lean statement is the deposited claim) | VERIFIED-by-reading |
| A5-3 | NO PAPER STATEMENT (Lean statement is the deposited claim) | VERIFIED-by-reading |
| A6-1 | NARROWER | VERIFIED-by-reading |
| A6-2 | MATCH | VERIFIED-by-reading |
| A6-3 | MATCH | VERIFIED-by-reading |
| A6-4 | NARROWER | VERIFIED-by-reading |
| A6-5 | NARROWER | VERIFIED-by-reading |
| A6-6 | NARROWER | VERIFIED-by-reading |
| A7-1 | MATCH | VERIFIED-by-reading |
| A7-2 | MATCH | VERIFIED-by-reading |
| A7-3 | NARROWER | VERIFIED-by-reading |
| A7-4 | NARROWER | VERIFIED-by-reading |
| A7-5 | NARROWER | VERIFIED-by-reading |

Counts: MATCH 14, NARROWER 14, MISMATCH 0, NO PAPER STATEMENT 3 (total 31).

Page-image views used: 0 of 10.

## Things I was unsure about

- A3-5 and A6-2 are MATCH on the sub-fact the row label scopes them to (strict increase of R_n; the D > 0 closed form). If the unscoped Lemma 1 / T0 were meant, both would be NARROWER.
- A3-1 is NARROWER only because the scaled identity P^num R - P^num R = (-1)^{n-1}/(...) of Lemma 2 is not in the Lean; the denominator is garbled in pdftotext and I reconstructed it (b_n (prod b_k)^2) rather than reading it directly.
- A3-3 is NARROWER because Proposition 1 as printed includes the infinite-series form (3) and sigma_k <= S^k; the finite identity itself is fully formalized. A reader who scopes the row to the displayed identity would call it MATCH.
- A2-2: NARROWER vs MISMATCH. The paper's printed (i) contains an equality |V - P_n/Q_n| = 1/(Q_n Q_{n+1}) that is false (exact rational check, logs\s41_checks_r2.txt); the Lean states only the true outer inequalities. I used NARROWER because nothing the Lean says contradicts the paper; the paper statement itself is the incorrect one. The same false equality is used in the paper's printed proof of irrationality (A2-3) and in the Section 5 hypothesis `|Q_n L - P_n| = 1/Q_{n+1}`.
- A2-3/A2-1: Section 5 of the manuscript describes the formalization as conditional on the analytic input, while the deposited Lean (irrational_V via the bracket) is unconditional; the text appears out of date relative to the deposit.
- A3-2: the prose of Theorem 2(A) has an off-by-one in "W_{n+1} = -d_n W_n" relative to its own definition of W_n; I compared the explicit product formula, which is correct and which the Lean states.
- A7-3 and A7-4 are MATCH as statements although `ThmBStatement` / `MainStatement` have no proof in the build; the verdict is about statement fidelity only. The Delta and E notation of Theorem 6.2 comes from notation (1) on PDF p2, which I did not re-quote in the row. (note from the follow-up pass: this is reader 2's statement-fidelity view; the reconciled final tag in the Row table and in Disagreements is NARROWER because nothing proves them, and the Summary table above now follows the reconciled tags. The earlier Summary table showed MATCH for both and its counts line read MATCH 10, NARROWER 11, which disagreed with the Counts block at the top: 8 / 13.)
- A6-1: I treated "n >= -1" in the paper versus n : N in the Lean as a narrowing; the n = -1 case is trivial but is a literal difference.
- A5 rows have no PDF in the record; they are tagged NO PAPER STATEMENT (the Lean statement is the deposited claim). For A1 and A4 the papers were found in the follow-up pass (records 19491768 and 23012568); the initial-pass statement that 'nothing was compared' for those rows is superseded by the follow-up assessment in each row's section.
- Extraction: the pdftotext output for A6/A7 mathematics is detached/garbled in places (primes, exponents, square roots); where it mattered I used the pypdf text and the Lean docstrings and said so.

## Provenance

- `reports\stmt_work\ROWS.tsv` sha256 `94402005478f615d1d618ef7c7fc04f6d81b0844fddd880ed7d991198982ab3b`
- `reports\STATEMENTS_reader1.md` sha256 `215224e830074bd2a00ca6e56bf257d2766764374017f35fe002464359857d73`
- `reports\STATEMENTS_reader2.md` sha256 `95bc9e198c2cf5600d6901ba3d8083f6ab80a436beeea91689f218ad44d8bc11`
- axiom table of the audit (not included in this folder) sha256 `641fa0a9513e54fe5731c625aadb066edaecc074970b47209d260e069cab8d33`
- `logs\s56_verdicts.json` (verdict table parsed by `scripts\s56_compare_readers.py`) sha256 `95e463cf0044e811f87594ea1ebab906657b2bc641ebc40360ac7bd1d04a6826`
- This file was written by `scripts\s57c_reconcile.py` (sha256 printed in its log) after validating the buffer; images viewed by the reconciliation: 0.
- Additions of the follow-up pass: the sections of A1-1..A1-4 and A4-1..A4-3, the Counts block, the Row table rows for those seven rows, the Summary table and the notes above were updated from these files; all other rows are unchanged from the initial reconciliation.
  - reader 1 table of the follow-up pass (not included) sha256 `d4f9d8855ae7a43552f332f9a0f5d35076177eb4441ef00531a7329fd5a2d6a1`; reader 2 table of the follow-up pass (not included) sha256 `a045faf4ea16f5917a44867f0d37d4f761cbf490374f17544b8930ef8a99c62a`; reconciled note of the follow-up pass (not included) sha256 `6679b04eaa7063a7f6f736d593e379f44db227df452de5b8ccd2ebc101775bc4`
  - scripts: `s06_stage2_extract.py` sha256 `f4d7a41404d87bb5917f8d46195191fab6a3c19bcf2045dc3b7e68962a44935e`; `s07_stage2_reader1.py` sha256 `c5726a9391adec105053491a501050c443b5ddece7525bfa3bfd2079d84f198a`; `s08_stage2_reader2.py` sha256 `623e8eb3348888114b2ffd9dfd3d4bb1fcedc5482cf69b595f16438b1b626e2e`; `s09_stage2_reconcile.py` sha256 `f6335e7cf93c24505e4cd0db8ad38cbccccf66e7fc0ab16d79beba886261a8c4`
  - A1 paper: record 19491768, `pcf_unified_arxiv.pdf` sha256 `f01e058565aaad706947dce961652fb7ad86aebfc9c19b9b8fc63f272d76d756`; A4 paper: record 23012568, `EBR-paper.pdf` sha256 `bd13ed0d2d89e2bf634fcb3588168e6c64bf964571780ff95b18bf80f9eea06c`. Page-image views in the follow-up pass: 0.
  - The Summary table rows A7-3 and A7-4 were corrected from MATCH to NARROWER (pre-existing inconsistency, see the note on A7-3/A7-4 above).
- Operator rulings in the follow-up pass (round 2): rows A5-1..A5-3 re-tagged from NOT ASSESSED to NO PAPER STATEMENT (the Lean statement is the deposited claim); reader-independence wording replaced in the header and in the Reader agreement note; the 19.4% figure is labelled within-agent disagreement. No A1-A4, A6 or A7 row tag changed.
- Operator rulings in the follow-up pass (round 3): the isolation finding recorded as 'no contact found in the saved record; isolation not proven' (header and Reader agreement note); the A3 coverage of the deposit's `Check.lean` (87 of 124 declarations; it misses the `[Quot.sound]` set on `PcfGeneralCaso.casoMat`) stated in the A3 bullet. No row tag changed.
