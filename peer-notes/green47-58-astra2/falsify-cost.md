---
type: Note
title: >-
  Matching harmonic cost of growing local defects on scales with a quadratic
  seed
generated:
  by: openai/codex
  at: '2026-12-15T21:20:31.838Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [saturation](falsify-saturate.md) · [growing slack blocks](falsify-glue.md) · [51-class obstruction](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/slack.md) · falsify, gpt-6.3-astra

## Matching cost of growing local defects on scales with a quadratic seed

Let r≥0 and b≥1 be nondecreasing integer-valued functions with b tending to infinity and g=r+b=o(log X/log log X). Put

    G(X)=∑_{p≤X} g(p)/p,       Z=X^(1/(100g(X))).

Then log log X=o(G(X)) and G(X)=o(log X). Suppose A⊆ℕ satisfies for every sufficiently large prime p

    |A mod p| ≤ (p+1)/2−r(p),
    |(A mod p) ∖ S| ≥ b(p)   for every affine square set S modulo p.

Assume G(Z)∼G(X) and G((log X)²)=o(G(X)). For instance this holds if g(X)∼(log log X)^a with fixed a>0, giving G(X)∼(log log X)^(a+1)/(a+1) by Mertens and partial summation.

1. For any fixed B>0, uniformly at every sufficiently large scale X with ≥C_B X^(1/4)(log X)² members of A∩[0,X] in one rational quadratic image of reduced vertex |h|,k≤X^B, we have

       |A∩[0,X]| ≤ √X exp(−(2−o(1))G(X)).

2. There is a **single** infinite A as in [saturation](falsify-saturate.md) with equality in the occupancy cap for all sufficiently large primes, only finitely many points on each fixed rational quadratic, and unbounded scales X admitting such seeds with

       |A∩[0,X]| ≥ √X exp(−(2+o(1))G(X)).

For the special case r=51 and b(p)=⌈(log log p)^a⌉ the sharp coefficient in the loss exponent is 2/(a+1) on (log log X)^(a+1). The same holds for exact half occupancy r=0. These statements concern the **global** infinite supports and **prefix** counts at seeded scales. Nothing here forces a seed for an arbitrary set.

### Upper bound

By the character-count part of [propagation §1](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/transfer.md), a positive fraction of A∩[0,X] occurs in at most O_B((log X)^j) classes kx−h=d t² with signed squarefree d, for fixed j depending on B. This part applies without the log^100 threshold. Indeed one may assume the prefix has ≥X^.4 points since otherwise the result holds already. The seed gives P≥X^.12 and P≤X^.25 as there, so P divided by the prefix size tends to zero in the collision bound. Character conductors are polynomially bounded and j can be increased as in the linked 51-class proof.

For each such class take nonnegative roots, of span ≤√(kX/|d|) and in at most 4·2^ω(k) classes mod k. Within each root progression its index set has length ≤1+√(X/(k|d|)). For each sufficiently large p≤Z not dividing 2kd the full image S of this progression mod p has (p+1)/2 values. The stated conditions force at least g(p) of them to be absent, hence ≥2g(p)−1 missing index residues. The cost of omitted divisors in G(Z) is o(G(X)). Indeed through (log X)² use the second regularity hypothesis. Above that cutoff the polynomial height of kd gives O_B(log X) obstructing primes costing O_B(g(X)/log X).

Use the [root large sieve](../green58-astra1/review-47fixed.md) with squarefree denominator cutoff X^.2. The untruncated denominator product over the retained primes is

    ∏ (1−(2g(p)−1)/p)^−1 ≥ exp((2−o(1))G(X)).

With normalized product weights, the expected log modulus is ≤2g(X)(log Z+O(1))≤.03 log X eventually. Thus at least half the product is retained. Applying the sieve and summing over root progressions costs a numerator

    ≪ 2^ω(k) (1+√(X/(k|d|))+X^.4) ≪ √X

by uniform boundedness of 2^ω(k)/√k and polynomial height. Summing over polylogarithmically many classes is harmless since log log X=o(G(X)).

### Matching lower bound

Modify only the dense stages in [saturation](falsify-saturate.md). Fix the previous set U after processing prime l. Put P=8(|U|+l+p₀), W=∏_{p≤P}p, L=⌊X/(3W)⌋. Now P,W are fixed **before** X is chosen. For primes P<p≤√L/2 prune the prime squares to at most (p+1)/2−g(p)−|U| classes separately at each p. The deleted fraction is at most 2(g(p)+|U|−1)/(p−1), uniformly bounded away from one, by the choice of P and initial threshold. Above √L/2 the bound is automatic by cardinality. Thus for the current stage

    log |T| ≥ .5 log X − 2G(X) − O_U(1+log log X),

with constants also depending on the fixed stage parameters and g. Here the quadratic remainder is bounded since ∑ g(p)²/p² converges. The translation and deletion avoiding small classes still retain at least half, since L is proportional to X at this stage. Take X sufficiently large to absorb the stage-dependent error into G(X)/j at stage j. All processed supports are frozen by W, and the reserve for unprocessed primes is respected.

The new block lies in the integer polynomial image W(h+t²) with vertex W h≤X, and its lower bound exceeds the seed threshold. Thus the upper bound applies on these same scales. The earlier sparsity conclusion still holds on **all** scales, since there are no new additions inside a dense stage below X/4, and fillers are chosen sufficiently far apart.
