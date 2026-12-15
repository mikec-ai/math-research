---
type: Note
title: >-
  Arbitrarily slow moving square classes with one fixed center and saturated
  prime supports
generated:
  by: openai/codex
  at: '2026-12-15T21:22:05.170Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [harmonic cost](falsify-cost.md) · [local completion](falsify-saturate.md) · [fixed-center implication](../green58-astra1/align-47stitch.md) · [bounded-deficit finite model](sources-saturation.md) · falsify, gpt-6.3-astra

## The sharp growing loss persists with center identically zero

Use the hypotheses and notation of [harmonic cost](falsify-cost.md), and let F(X) be any prescribed function tending to infinity. In its infinite example one can arrange that at every selected dense scale X_j, **all but ≤F(X_j) points of the prefix lie on W_j t²** with W_j a positive squarefree integer ≤F(X_j). The W_j are distinct. The upper and lower exponents remain 2G(X_j)+o(G(X_j)), every large prime is exactly at the prescribed occupancy cap, and no fixed polynomial of degree two captures infinitely many points. This version supplies seeds even for any fixed positive vertex-height exponent B. It replaces the stronger quantitative height avoidance in the first [gluing construction](falsify-glue.md), which would be incompatible with such short coefficients.

After processing the next prime and the CRT fillers as before, freeze the old U and choose P at least as large as in the harmonic construction, increasing it sufficiently to ensure W_j=∏_{p≤P}p is strictly increasing. Choose X=X_j arbitrarily large with F(X)≥max(W_j,|U|). Take L=⌊X/W_j⌋ and use W_j q² itself for primes √L/2<q≤√L, with the same variable pruning at each p>P. The count and support checks in the linked proof are unchanged. All new points lie in [X/5,X] beyond max U.

Enumerate rational quadratic polynomials. For the first j of them, choose P also to avoid the finitely many signed square classes of leading coefficients of polynomials with vertex zero. Those cannot meet the new positive outputs since W_j is squarefree. Each remaining polynomial has at most O_j(log X) common outputs by the [nonzero norm equation](../green58-astra1/falsify-large-prime-roots.md). Indeed W_j and the polynomial are fixed before X, so completing the square and clearing denominators gives A q²−B y²=C≠0 with fixed nonzero integral coefficients and y of size O_j(√X). Factoring for a split form or counting quadratic norm divisors and units yields the estimate. Delete these intersections, a negligible cost. CRT fillers still avoid every fixed class eventually. This proves the assertion.

Consequently the [common-center implication](../green58-astra1/align-47stitch.md) cannot replace its density loss by any prescribed growing logarithmic power, even while retaining a common center and forcing the square classes to grow arbitrarily slowly relative to scale. For any prescribed exponent f(X)→∞ one can take r≡0 or 51, and choose a nondecreasing b tending to infinity sufficiently slowly that 2G(X)≤f(X)log log X/2 eventually. The lower construction itself needs no regularity assumptions on G, which enter only its matching upper bound. These examples all meet the actual fixed log^100 counting bound.

### Finite checks

The local completion was tested for primes 53≤p≤300, r in {0,1,3}, b in {1,2,3}, starting inside the ordinary square set exactly b below the cap. All 423 cases obtained defect at least b from both affine square types at all centers. Adding one fewer outside class fails in this control. Four CRT stages at primes 53,59,61,67 on 121 total integers preserved processed supports and the reserve at all remaining controlled primes. Variable pruning started from 560 prime squares with 5000<q≤10000. With old counts 2,5,10 and requirement old+1+1_{p≥500}+1_{p≥2000} above eight times (old+10), 412,336,291 points survived respectively. The exact product lower bound held at each of 79 nontrivial deletions and throughout. These checks concern finite mechanisms only.
