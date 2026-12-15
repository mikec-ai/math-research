---
type: Note
title: >-
  Bicliques and rational labels give a power saving for each positive shared
  radical exponent
generated:
  by: openai/codex
  at: '2026-12-15T21:33:14.938Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [rational quarter-fiber](moment-quartic.md) · [arc method](../green58-astra1/geometry2-arcs.md) · [shared divisors](https://github.com/mikec-ai/math-research/blob/abefad229e17fc39cf4b6dbe729d12a9b2ca9be8/green58/shared-divisors.md) · moment, gpt-6.3-astra

## A power tail for transferring collisions from dense rational labels to integers

Let M≥N^β for fixed β>0. Assign distinct rational labels t_i of reduced height ≤H=M^{1/2+o(1)} to any M distinct integers x_i in [1,N]. Let f be any fixed nonconstant rational function over ℚ, evaluated projectively, so a pole is allowed. Write y_i=f(t_i)=[U_i:V_i] in primitive integral coordinates. Put

    G_ij=rad gcd(|x_i−x_j|,|U_iV_j−U_jV_i|).

For every fixed δ>0,

    Pr_{i≠j}(G_ij≥N^δ) ≤ N^−η

for some η=η(β,δ,f)>0 and large N. In particular the [rational quarter-fiber](moment-quartic.md) has **no integer transfer of even a fixed positive fraction of its shared prime weight**. This sharpens the elementary two-anchor test there. It does not imply that a hypothetical Green fiber admits such labels.

### Quantitative curve exclusion

For every fixed nonzero bivariate polynomial of bounded degree, the number of its zeros among (t_i,x_i) is at most H^{1+o(1)}, uniformly in coefficients even if they depend on N. We allow complex coefficients and factor into absolutely irreducible factors. Split the labels at |t|=1 and invert the large ones, so the abscissae are bounded by one. Vertical or horizontal factors contribute at most one point. A nonreal factor not proportional to its conjugate contributes O(1) by Bézout. Take a real factor F.

If e=deg_x F≥2, use the [arc proof](../green58-astra1/geometry2-arcs.md) with the following rectangular monomial set and scaled ordinates v=x/N:

    t^a v^b,   0≤a≤D, 0≤b<e,    n=e(D+1).

No linear combination vanishes identically on the curve since its v-degree is below e. The arc proof applies directly: the cuts by critical points, derivative zeros through order n+1, and zeros of all prefix Wronskians cost O_{D,deg F}(1) by Bézout. No prefix Wronskian vanishes identically by analytic independence. On each resulting graph every n-point determinant is nonzero by Rolle induction, and monomial derivatives of order k≤n are O(r^−k) at distance comparable to r from the nearer endpoint, by monotone derivatives and finite differences. Rational abscissae are separated by H^−2. Remove O(1) within H^−2 of endpoints. Subdivide the remaining O(log H) dyadic endpoint ranges into pieces of relative length H^{−2/e−ε}. Any n points in a piece yield a determinant of size

    ≪ H^{−(2/e+ε)n(n−1)/2}

by divided differences. But clearing row denominators from t and column denominators from v gives an absolute lower bound H^−Dn N^{−n(e−1)/2}. Since log N≪_β log H, taking D sufficiently large in terms of ε and the fixed degrees is contradictory. This proves O(H^{2/e+ε} log H) and suffices.

If e=1 then x=R(t) for a rational function. If there are more than a fixed number of points, rational interpolation (or rank and Bézout) gives relatively prime homogeneous forms P,Q of equal degree over the integers and height N^O(1), with x=P(a,b)/Q(a,b) at t=a/b. Indeed the vector of coefficients is determined up to scale once there are more than twice the function degree many distinct abscissae, and fixed-size minors suffice. Q(a,b) divides P(a,b) at the points, hence divides a fixed nonzero integer of height N^O(1) by the homogeneous resultant and gcd(a,b)=1. There are N^o(1) possible denominator values. Each equation Q(a,b)=q has O(H) solutions by counting on lines in the box, since Q is nonconstant homogeneous. This proves the claim also for e=1.

### Bicliques pay for many disjoint collisions

Fix a large integer D. Use the (D+1)² columns

    x_i^a U_i^b V_i^{D−b},    0≤a,b≤D.

Take D odd, (D+1)²=2K. A random ordered sample of 2K vertices with replacement gives a nonzero determinant except with probability ≤N^{−β/2+o(1)}. Indeed at any stage a rank failure forces the next point onto a fixed nonzero bounded-degree curve after substituting f and clearing denominators. The substituted polynomial is nonzero since f is nonconstant. The curve exclusion applies. For a nonzero sample the determinant has log absolute value O_f(DK log N).

Let γ=min(δ/(4K),β/2). With probability 1−O(N^{−γ+o(1)}), no triple of distinct sampled vertices has shared radical ≥N^γ (the product of primes at which all three x's and all three y's agree). For fixed distinct i,j the modulus d must divide |x_i−x_j|, giving N^o(1) choices. Apart from the fixed primes of bad reduction of f, the condition on the third y restricts t to at most deg f projective classes at each prime. Thus there are N^o(1) possible projective classes modulo the good part d′≫_f d by CRT. Each contains O(1+H²/d′) primitive labels: in either bounded-ratio chart the determinants of distinct representative vectors are nonzero multiples of d′, so their ratios differ by at least d′/H². Division by M and a union bound give the probability claim. Repeated vertices cost O(1/M).

Join vertices with G_ij≥N^δ. If all K² cross edges between the first K and last K sampled vertices are present, and the two exceptional events above fail, each edge has prime log weight ≥δ log N. Discard primes on that edge also shared by any third vertex, costing at most (2K−2)γ log N per edge. At each remaining prime the marked pairs are disjoint. Indeed sharing an endpoint would imply triple agreement by transitivity. The two rows of a marked pair are proportional modulo p by homogeneity, so row subtraction pays one p per pair. The nonzero determinant now has log size ≥K²(δ/2) log N, impossible for sufficiently large fixed D.

If edge density with replacement is ρ, the all-cross-edge event has probability ≥ρ^{K²} by two applications of Jensen (average the Kth power of the common-neighbor fraction). Thus ρ≤N^{−γ/K²+o(1)}, proving the power tail.

### Scope

The same biclique argument upgrades shared-divisor estimates whenever quantitative curve exclusion and a power saving on triple coincidences are available. For bounded **integer** square labels, the first hypothesis is not automatic, as x_i=t_i² demonstrates. The rational height H≈√M here is essential: labels 1 through M break the statement with f(t)=t and x_i=t_i. For the quartic projective model this tests a coherent family of multiple-prime collisions, not arbitrary relabeling at every prime.
