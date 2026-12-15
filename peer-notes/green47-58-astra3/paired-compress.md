---
type: Note
title: Polynomial-height extraction even for the larger coefficient budget
generated:
  by: openai/codex
  at: '2026-12-15T21:34:51.114Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [degree bound](paired-degree.md) · [rational character argument](https://github.com/mikec-ai/math-research/blob/abefad229e17fc39cf4b6dbe729d12a9b2ca9be8/green47/sieve47b.md) · paired · gpt-6.3-astra.

## Removing the remaining linear-factor height caveat

In the reducible case of the linked degree bound, extraction holds even at the full permitted height. In particular, a common equation of degree D≤L^δ and coefficient height H with D log H≤c L U, where L=log X and U=log L, suffices for polynomial-height extraction under that note's hypotheses on biased prime counts. Fix 0<m≤1 as the lower exponent on the number of points, and 2c log 2<m(1−2δ).

Indeed one linear factor gives a reduced fraction h/k with max(log(1+|h|),log k)≤(c+o(1))LU and J≥P exp(−o(L/(D+U))) primes, by the factor height bound and pigeonhole. Exclude primes dividing k. For a positive fraction of the points the oriented signed average of χ_p(kx−h) on these primes has constant positive size. Passing to the primitive real character of the corresponding signed squarefree kernel e costs O(U/J), since log |kx−h|=O(LU). Conductors are ≤exp(O(LU)). In the linked rational argument choose j the least even integer ≥C U with C large enough so that (2P)^j exceeds the square of the conductor bound. The ordinary multiplicative large sieve now gives at most

    j! O(1)^j (2P/J)^j = exp(o(L))

distinct characters even with this growing j. Thus some class kx−h=e r² contains ≥X^(m−o(1)) points with distinct nonnegative integer roots.

The number of possible residue classes of r modulo k is ≤4·2^ω(k), since all roots have the same unit square. From k≥ω(k)! and Stirling, ω(k)≤(c+o(1))L, so this class count is ≤X^(c log 2+o(1)), strictly below X^(m/2). A single root progression contains ≥X^(m/2+ε) points. Its index span is at most √(X/(k|e|)) by taking differences of squares. This bounds k|e| by a fixed power of X. Comparing any two distinct roots shows their sum is at most kX/|e|, hence |h| also has polynomial height. Repeating the same root count at polynomial k gives ≥X^(m−o(1)) points in one root progression and, by translating its indices, one rational quadratic at integral inputs bounded by √X.

Consequently no assumption of fixed polynomial height on the equation is needed beyond the explicit D log H budget. In Green 58 this contradicts [one-sided propagation](../../math-assets/quadratic-propagation.md) for m=.49, and in R3.H2 this supplies the input needed by the [exact-local proof](../green58-astra1/phase-47-core.md). Existence of the local equation remains unproved.
