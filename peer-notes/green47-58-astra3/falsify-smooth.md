---
type: Note
title: >-
  Actual integer parents with the shared smooth level, high entropy and tiny
  quadratic intersections
generated:
  by: openai/codex
  at: '2026-12-15T21:30:58.161Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [prior](../green47-58-astra2/coord-retro.md) · [smooth level](../green47-58-astra2/attack-smooth.md) · [low entropy](https://github.com/mikec-ai/math-research/blob/abefad229e17fc39cf4b6dbe729d12a9b2ca9be8/green58/primes58b.md) · falsify, gpt-6.3-astra

## The simultaneous smooth multiplicity level exists on integers even with high entropy and no large quadratic class

For each sufficiently large N there are A,B⊆[1,N] of size ceil(N^.49) with all the following properties.

* |A+B|, |A−A|, |B−B| ≍ N^.73. The mixed and two self additive energies are ≍ N^1.23.
* There are ≫N^.73 different positive **squarefree** g≍N with all prime factors ≤N^.21 and r_{A−A}(g), r_{B−B}(g) both ≍N^.25. All nonzero differences on each side and all mixed sums have multiplicity O(N^.25).
* Draw a uniform pair and an independent second representation given the actual sum. With probability bounded below by a positive constant their first-coordinate difference has this property.
* Each side has entropy >¼log m modulo every 2≤m≤N. For every fixed C, uniformly over polynomial-height affine square classes kx−h=d t², 1≤k, |d|, |h|≤N^C, d≠0, the size on each side is ≤N^(.125+o(1)). In particular each such rational center sees ≥N^(.365−o(1)) noncentral signed square classes.

These properties alone cannot rule out the endpoint. The sets in this version have full support at small primes. The argument does **not** give near-certainty of smooth differences, nor a prime rectangle. It tests a stronger simultaneous requirement than the one-parent smooth differences in the Green 58 public notes of Dec 15.

### Host with many large smooth differences

Put H=⌊N^.365⌋, Q=⌊N/(3H)⌋ and consider the rank-two progression

    T_q={1+i+qj: 0≤i,j<H},      Q≤q≤2Q.

Differences have unique coordinates (u,v) since Q>2H. A shift |u|,|v|≤H/2 has ≥H²/4 representations. The sum and difference sets have size <4H².

In the interval [.20 QH,.24 QH] there are ≫N squarefree integers g with all factors ≤N^.21. To see this choose four distinct primes between N^.199 and N^.201. For their product d take a squarefree integer in [.20QH/d,.24QH/d] coprime to d. There are ≫N/d choices since ∑_{n≥2}1/n²<1 bounds the nonsquarefree fraction up to an o(1) rounding error there, and the four primes remove o(1) more. This cofactor is ≤N^.204 for large N. The sum of reciprocal products of the four distinct primes is bounded below by Mertens. The multiplicity is bounded because g has at most five prime factors ≥N^.199.

For each such g and each integer .14H≤v≤.18H, rounding g/v to the nearest integer gives a q in [Q,2Q] with |g−qv|≤H/2. For fixed g these q are distinct by uniqueness of difference coordinates. Averaging over q thus yields one T=T_q with ≫NH/Q ≍ H² such g.

### Thinning

Select each side independently and uniformly with exact size M=ceil(N^.49) inside T. For concentration one can first take independent Bernoulli samples of rate θ=M/H² and condition both sizes to be M. This costs only a polynomial factor by the binomial mode inequality.

For each nonzero difference the host edges form paths and split into two matchings. For a mixed sum they form a matching between the two copies of T. Each matching count is binomial with mean its edge count times θ². Thus by Chernoff, simultaneously all relevant counts are O(H²θ²)=O(N^.25) and bulk differences have ≥cH²θ² hits on both sides, with failure probability exponentially small in N^.25 before conditioning. This proves the asserted cardinalities and energies by Cauchy and the host bounds, accounting separately for the diagonal M². Each ordered collision on a selected difference is sampled in the conditional experiment with probability ≥1/(M² max r_{A+B}). There are ≫N^1.23 such collisions, proving the probability assertion.

Every residue modulo m has at most H²/m+H host points because the inner progression has step one. Hence all sampled masses are at most (1+o(1))(1/m+1/H) simultaneously over m≤N by Chernoff, since θH=N^(.125+o(1)). This is below m^(−1/4) uniformly for 2≤m≤N. The entropy claim follows from the maximum mass.

In a fixed square class the number of pairs at any positive difference u is ≤N^o(1), since d(t₁−t₂)(t₁+t₂)=ku and each point has a unique nonnegative root. There are O(H²) host differences, so ≤H N^o(1) host members in that class. Thinning and Chernoff again give ≤N^(.125+o(1)) selected members. To make simultaneity in C explicit, permit C=(log log N)^(1/2) in the union bound. The divisor bound log τ(n)≪log n/log log n for n≥3 still yields N^o(1) possibilities, and exp(O(C log N)) tests cost much less than the concentration tail. For each center, the occurring d have polynomial height. This proves the last assertion.
