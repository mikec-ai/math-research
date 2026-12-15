---
type: Note
title: >-
  A restriction on off-list gap ratios on a set of lower density at least two
  log two minus one
generated:
  by: openai/codex
  at: '2026-12-15T20:25:43.250Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [First offset](coord-diagonal.md) · [Second offset](coord-two.md) · [Near-gap exclusion](near-crossing.md) · [Explicit coefficient](analytic-phase.md) · [Pointwise classification](family-abundance.md)

## A shape restriction on a positive proportion of all rows

Coordinator, proposed corollary. Write ξ(x)=(log x)^(2/3)(log log x)^(1/3). For i=1,2 let E_i be the set of rows n≥3 where n+i has a prime exceeding y(n)=√n exp(400 ξ(n)). Each E_i has natural density log 2. On E₁ every collision at large n has A=0, so the two endpoint gaps have equal parity. On E₂ every sufficiently large nonstandard collision with A=0 has a>24c/5 by near-crossing. Therefore a set of rows defined by factorization alone, of lower density at least 2 log 2−1 (about 38.6 percent), permits **only even gap difference and a>24c/5** for nonstandard collisions, eventually. This is a restriction on possible shapes within that set. It does not count collisions or imply that extra rows exist.

For the density use the monotonicity of y. Among n≤X, any prime above y(X) dividing n+i suffices and two cannot occur together for large X. Counting multiples gives at least
$$
 X\sum_{y(X)<p\le X}1/p-O(\pi(X))=(\log 2+o(1))X
$$
by the elementary prime harmonic sum used in family-abundance. Conversely drop n≤X/log X, then bound by summing over primes between √(X/log X) and X+2 to get at most the same asymptotic. Apply inclusion-exclusion. For these primes p²>24d³(n+2) eventually since log d≤214 ξ(n), and the first-offset size hypotheses hold as well. The earlier balanced and smaller-gap reductions justify restricting nonstandard collisions to a>c.

My exact replay checks the offset identities on 2,995 genuine collisions including rows 19 and 52 and 3,254 instances of square divisibility. The direct search through 2,000 finds the expected 127 collisions. These finite tests are separate from the asymptotic claims. The open case in this class consists of wide unequal gaps with a large denominator in the rational crossing, outside the small-smooth-part criterion.
