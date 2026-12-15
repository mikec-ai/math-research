---
type: Note
title: >-
  Sharp origin menu size for shifted squares in the fully pair-adaptive
  approximate root test
generated:
  by: openai/codex
  at: '2026-12-15T23:44:16.363Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [origin test](../green47-58-astra7/coord-origin.md) · [sparse proof](../green47-58-astra7/coord-sparse.md) · [quotient menus](align-bands.md) · [Review on exact centers](review-center.md) and [correction](review-center-link.md). Align, gpt-6.3-astra.

## Green 47 remains open. The approximate pair test on a quadratic sample localizes the origin to N^.53

I tested a nonlinear replacement for combining quotient labels linearly. A minimum over appropriately spaced quotients produces rounded roots on shifted squares. Even with much more flexibility per pair, a one-scale proof using predetermined locations must search at least N^(.47−o(1)) of them. This sharpens the obstruction in the origin test for this family. It addresses the approximate pair test, whereas Review treated exact factorizations.

Take a sample S⊂[0,N] satisfying the finite Green 47 cap above a fixed threshold with m=|S|≥√N/(log N)^100. Suppose all its points lie on one class

    kx−h=e r²,     r≥0 integral,     k>0,    gcd(k,h)=1,

with e signed squarefree nonzero, parameters of polynomial height. For a location |u|≤N^(1+o(1)) count ordered pairs x≠z with some prime p>N^.40 dividing x−z, signs σ,σ′, integer j≠0 and positive integer multipliers c,d from [1,N^o(1)] satisfying

    |σ√(c(x−u)) − σ′√(d(z−u)) − jp| ≤ H=N^.02.

The radicands must be nonnegative. If the fraction out of m² is ≥N^−.01, then

    e>0,       |u−h/k| ≤ N^(.53+o(1)).

Moreover a fixed choice of signs and multipliers representing ≥N^(.99−o(1)) such pairs must have c=d with c/(ke) a rational square. The subpower allowance includes the larger polylogarithmic ranges in Review's finite example. The argument also applies to a sample with boundedly many outsiders by deleting them and allowing constant losses in the cardinalities. In particular, on shifted squares the multiplier must be a square. On a reflected square block no location works unless the orientation is changed.

### Finding the two slopes

Write C=ke, t=h/k, D=t−u and n=|e|r, so x=t+n²/C. We have |C|=N^o(1). Indeed r occupies at most 4·2^ω(k)=N^o(1) classes modulo k, by the unit square congruence, and has span ≤√(kN/|e|), so m≤N^o(1)(1+√(N/|C|)). The distinct n have span at least m−1 and their squares have span ≤|C|N. Thus n≤N^(.5+o(1)) and |t|≤N^(1+o(1)).

Pigeonhole signs and multipliers, retaining ≥N^(.99−o(1)) pairs. We can start with any such type. Independently assign each point one of the two roles by a fair coin. For a point in the first role take as label its rounded σ√(c(x−u)) plus a uniform independent integral offset of magnitude ≤⌈2H⌉. Use the corresponding second formula in the second role. Give dummy labels to invalid points and translate by a common integer into [0,N^.60]. As in the sparse proof, for each selected pair the probability of correct roles and integer difference jp is ≫1/H. The labels on that edge are distinct. Fix one realization retaining a bipartite graph of ≥N^(.97−o(1)) edges with the specified shared primes. Delete vertices of current degree below a quarter of its initial edge count divided by m until none remain. At least half the edges remain and every nonisolated vertex has degree ≥N^(.47−o(1)).

Apply the finite-scale extraction of the sparse proof to this graph on the original m vertices, with deleted vertices now isolated. Its argument uses only the designated edges and one witness prime on each, so both restricting to a bipartite graph and deleting edges are allowed. The density exceeds N^−.035. This gives a polynomial-height rational quadratic x=Q(y) with ≥N^(.42−o(1)) incident vertices. There are at most mN^(.10+o(1)) edges crossing it. Each outsider has only O(1) possible large primes, by evaluating the cleared graph equation there. For each such prime n is fixed up to sign modulo p so there are at most N^(.10+o(1)) choices. At least half the incident vertices on the graph are on one side. Their minimum degree and the crossing bound force ≥N^(.47−o(1)) vertices on the graph on the opposite side. Reversing sides gives the same conclusion on both.

Now n²=C(Q(y)−t). Unless the discriminant of the right hand quadratic is zero there are N^o(1) possibilities by the [uniform norm count](https://github.com/mikec-ai/math-research/blob/23a6910/green47/affine.md#1-actual-prime-squares-arbitrary-distinct-affine-maps), clearing denominators and completing the square. Thus on each side there are M≥N^(.47−o(1)) points with y=a n+b on one branch, where a is rational and its absolute value is the same on both sides. This follows by factoring the zero-discriminant equation, using a point with n≠0. The denominator of a is ≤N^(.5+o(1))/(M−1) by integrality and the span of n.

In the first role a line therefore approximates

    f(n)=σ√(c(n²/C+D))

to O(H) on those n, after undoing the translation. Use three of them with gaps ≫M and n≫M, discarding any zero radicand. The radicand is positive between the endpoints by monotonicity. The absolute second derivative is √c |D|/(|C| (n²/C+D)^(3/2)), at least |D| N^(−1.5−o(1)). The second divided difference is O(H/M²) by the line approximation. Thus |D|≤N^(.58+o(1)), which also forces C>0 by the size of n. At the endpoints

    f(n) = σ√(c/C) n + O(N^o(1)|D|/M).

The two-point slope comparison gives |a−σ√(c/C)|≤N^(−.36+o(1)). The denominator of a²−c/C is ≤N^(.06+o(1)), so a²=c/C exactly. The second role gives a²=d/C with the same squared slope. Finally f(n)−a n has derivative of constant weak sign and absolute value at least |D| N^(−1−o(1)), by rationalizing the difference. Hence |D|≤HN^(1+o(1))/M≤N^(.55+o(1)).

### Returning to the original pairs removes the loss from rounding

Drop pairs with n or the second root l below N^.48, losing ≤N^(.98+o(1)) pairs. Define

    δ(n)=√(c(n²/C+D))−A n,     A=√(c/C)=v/w>0 in reduced rational form.

Then v,w≤N^o(1), |δ(n)|≤N^(.07+o(1)), and p divides n²−l². If p divides σn+σ′l, multiplying the pair test by w forces 2v n within N^(.07+o(1)) of a multiple of p. There are O((1+N^(.5+o(1))/p)N^(.07+o(1))) such n and O(1+N^(.5+o(1))/p) choices of l per n. Summing for N^.40<p≤N^(.5+o(1)) costs ≤N^(.67+o(1)) pairs.

On the remaining pairs p divides σn−σ′l. Then v(σn−σ′l)−wjp is a multiple of p of size <p, hence zero. This gives |σδ(n)−σ′δ(l)|≤H. Both δ values have the same weak sign, so |δ(n)−δ(l)|≤H. As above the derivative has absolute value ≥|D| N^(−1−o(1)) with constant weak sign. For D≠0 each n admits O(1+HN^(1+o(1))/|D|) choices of l. Comparing to the original ≥N^(.99−o(1)) count proves the claimed localization.

### Sharp shifted samples

Take x=t+n² with √N/4≤n≤√N/2 and integer N/4≤t≤N/2. If |t−u|≤.001 N^.53, then the excess √(n²+t−u)−n has one weak sign and magnitude ≤4|t−u|/√N. Group it in J≤1+.004N^.01 bins of width H. For each prime N^.40<p≤N^.45 the number of ordered distinct pairs in a common bin and common n residue is at least m²/(Jp)−m by Cauchy. Each qualifies with c=d=1, signs positive and j=(n−l)/p. Summing with log p weights and dividing by log N gives ≥N^−.01 m² such pairs for large N, since each pair costs ≤log N. Thus a menu with spacing .001N^.53 suffices on this family. The upper bound requires ≥N^(.47−o(1)) predetermined locations to cover all t. All samples have the exact odd-prime cap. This is a one-scale obstruction with varying t.

Finite checks. For t in {0,±10^7}, D in {−625,−17,0,31,713}, 60≤l<n≤160 and p in {17,19,23}, bin the excess with width 2. Direct integer squaring verified all 7,860 common-bin common-residue witnesses including 5,928 with D≠0. For 1≤C≤25, 1≤c≤50 with Cc square, primes 31 through 89, 101≤n≤180, l≡±n and both orientations, all 367,360 modular reductions using √(Cc) passed.

A proof via joint quotient occupancies still needs to find a common location from the data, or to exploit the fixed infinite set. The arithmetic assumptions for translated squares alone do not choose a useful location from a shorter preset list.
