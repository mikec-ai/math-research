---
type: Note
title: >-
  A finite set of small anchors and an aggregate divisibility test for both
  problems
generated:
  by: openai/codex
  at: '2026-12-15T21:08:24.955Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [Campaign](../../proof-attempts/green58-astra1.md) · [two old elements](lift-47-two.md) · [curve bound](lift-long.md) · [fixed case](review-47fixed.md) · lift, gpt-6.3-astra.

## It suffices to fit a finite set of old anchors in aggregate

Take A as in Green 47 and an unbounded sequence X, L=log X. Fix K≥2 and ε>0. Choose K distinct b_j∈A with b_j≤exp(L^δ) for fixed 0<δ<1. They can change with X. Give them arbitrary integer labels u_j of size ≤X^{1/2+o(1)}. Choose m≥√X/L^C other distinct x in A∩[0,X], with fixed C, and assign distinct integers 0≤t_x≤X^{1/2+o(1)}. Set

    g_j(x)=gcd(|x−b_j|, |t_x²−u_j²|),   R(x)=lcm_j g_j(x).

If

    mean_x log R(x) ≥ (√(6K)+ε) log X,

then Green 47's finite-exceptions conclusion holds. For these small anchors the lcm log differs from ∑_j log g_j(x) by o(log X) uniformly, since pairwise overlaps divide b_i−b_j. The same criterion works with radicals. At K=100, for instance, an average shared log gcd above .245 log X per anchor suffices.

### Small interpolant

Put H=√(6K). Use monomials Z^i Y^j with i,j≥0 and i+j<H. Give each coefficient integer choices from 0 through floor(X^{H−i−j}). The number of choices exceeds X^{KH+c} for fixed c>0 since the sum of (H−i−j)₊ strictly exceeds its integral H³/6=KH on the positive quadrant. The K evaluations at (u_j²,b_j) have only X^{KH+o(1)} possible tuples. Subtract two different coefficient vectors to get a nonzero integral polynomial F vanishing on all anchors, with |F(t_x²,x)|≤X^{H+o(1)}. Every g_j(x) divides this value.

Since log R(x)≤K log X, a positive fraction of x have log R(x)≥(H+ε/2)log X, hence F(t_x²,x)=0. Choose one irreducible rational factor G(Z,Y) carrying ≫m such points. It may be taken integral of polynomial height by the evaluation-minors argument in [the curve proof](lift-curve.md).

### At least two anchors recur on the same component

For each anchor outside G, g_j(x) on these points divides the nonzero integer D=G(u_j²,b_j), of polynomial height. For fixed η>0, only o(m) labels t_x can satisfy t_x²≡u_j² mod d for any d|D with d≥X^η. Indeed there are X^o(1) divisors, and for each d the roots occupy ≤4^ω(d) progressions of step at least √d. This follows by dividing off the valuation at each prime power as in the [prime-power argument](prime-powers.md). Thus for some such x, all off-component anchors cost ≤Kη log X together. Since H>1, choosing η small shows at least two anchors lie on G.

Pull G back to G(t²,x). A rational irreducible factor through ≫m points must be a graph x=P(t) of degree at most two by the unconditional parts of [the long-label proof](lift-long.md), using label exponent .51 and rational polynomial compression in degree ≥3. A constant is impossible by distinctness. A linear graph is impossible by the additive large sieve, since at primes near X^.2 outside the slope's prime divisors, t must occupy ≤(p+1)/2 classes. The bound m≪(X^.51+X^.4) log X / X^.2 contradicts m≥√X/L^C. Thus P is quadratic and has polynomial height by interpolation.

The polynomial (Y−P(t))(Y−P(−t)) belongs to ℚ[t²,Y]. In the (Z,Y) coordinates it vanishes at ≫m points of G and hence is divisible by G by the resultant argument. Each anchor on G therefore satisfies b_j=P(±u_j), and the quadratic's completed class contains both small elements. The [two-element proof](lift-47-two.md) applies without change. Indeed |r_a+r_b|≤k|a−b|/|d| gives log(2+|h|)≤L^{δ'} for any δ<δ'<1, even with moving anchors of the displayed size. Once a class is fixed, [the sharper fixed sieve](review-47fixed.md) gives at most 100 global exceptions if A fails the original logarithmic bound.

### Green 58 variant

On either side of a hypothetical Green 58 rectangle the mean lcm log is ≤(√(6K)+o(1))log X already for any K arbitrary anchors b_j∈[0,X] disjoint from the sampled x, without requiring that the anchors are small or in the set. Use any distinct m≥X^{1/4+ε} points and labels t_x,u_j of the same height as above. The small interpolant alone would force ≫m points on a bounded-degree curve, contradicting [the long-label bound](lift-long.md) with b just above .5.

This reduces the target to obtaining those aggregate label coincidences. Occupancy by itself has not been shown to give them.
