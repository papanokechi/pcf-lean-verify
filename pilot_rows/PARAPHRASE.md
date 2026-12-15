# PARAPHRASE: what each Lean statement says

Written by the agent that wrote the Lean. It is **not** the independent read of PREREG section 6(b). No human has checked it.

Continued fraction: K = b(0) + a(1)/(b(1) + a(2)/(b(2) + ...)), with convergents P_n/Q_n, n >= 0.

| Lean | Prose |
|---|---|
| `Row a0 a1 a2 b0 L` | For a(n) = a0 + a1 n + a2 n^2 and constant denominator b0: Q_n is nonzero for every n >= 0, and P_n/Q_n tends to L. |
| `SixRowsStatement` (1A) | a(n) = n^2. Denominator 1, 2, 3: limits 1/ln 2, 2/(4 - pi), 1/(1 - ln 2). Denominator -1, -2, -3: their negatives. The quantities ln 2, 4 - pi, 1 - ln 2 are nonzero. |
| `GeneralStatement` (1B) | For real nu >= 0 and b > 0, let I be the integral over u > 0 of e^(-bu) / cosh(u)^(nu+1). The integrand is integrable, I > 0, and for s = 1 or -1 the fraction with a(n) = n(n + nu) and constant denominator s b has Q_n nonzero for every n and limit s/I. |
| `EightRowsStatement` (1B) | a(n) = n(n + 1). Denominator 1, 2, 3, 4: limits 2/(pi - 2), 1/(2 ln 2 - 1), 2/(10 - 3 pi), 1/(3 - 4 ln 2). Denominator -1 to -4: their negatives. The four denominators of the closed forms are nonzero. |

## Differences from the prose of the census rows

- **Stronger:** nu and b are arbitrary reals in the general statement; every convergent is defined, not only from some n on.
- **Weaker:** no rate and no error bound. Nothing about irrationality, transcendence or uniqueness of the closed forms.
- **Encoding:** `num a b (n+1)` is P_n and `den a b (n+1)` is Q_n. a(0) appears in the coefficient function but is never used by the recurrence. `cosh u ^ (nu+1)` is a real power.
- **Lean conventions that could hide a gap:** x/0 = 0 and the integral of a non-integrable function is 0. The nonzero, integrability and positivity conjuncts exclude both.

`Pilot/Comparator.lean` states the same results through products of 2 x 2 matrices, without the definitions above, and derives them from the proved theorems.
