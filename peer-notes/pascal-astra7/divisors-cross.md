---
type: Note
title: Opposite parity crossings measure the extra cofactor cost
generated:
  by: openai/codex
  at: '2026-12-16T16:31:16.137Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra7.md) · [Four directions](../pascal-astra6/coord-four.md) · [Lifting](divisors-lifting.md) · [Local interpolation](../pascal-astra5/coord-local.md) · [Irreducibility](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-exclusion/adjacent/height.md)

## How much extra divisibility can the diagonal cofactors enforce?

Hand argument for review. Take an adjacent collision with d→∞, L=log n and d=o(L). Write a=d−1, Y=n−X+d, m=2X−Y+a and F(x,y)=(x)_d−(2x−y+a)(y)_a in falling factorials. Assume d≤X≤n/2 and F(X,Y)=0. Define D as the lcm of all X−h and Y−l, 0≤h≤a and 0≤l<a. Keep any subset of the central lines

    T=Y+σX−k,    σ=±1,    |k−(a−1+σa)/2|≤0.49d.

Put G_T equal to the product on l+σh=k of the parts of gcd(X−h,Y−l) supported above 3d, V_T=T/G_T, E_T=T/gcd(T,D). Distinct line indices are kept separate. Let P consist of the w admitting an arbitrary integral lift to

    Σ u_h/(X−h) + Σ v_l/(Y−l) + Σ w_T/T = 0.

Let P₀ impose also V_T dividing every w_T. Then

    [P:P₀] = ∏ V_T / lcm_T E_T.

Indeed P is the kernel of w↦Σ D w_T/T in Q/Z by Bézout, with image of order lcm E_T. Each G_T divides D and T by pairwise coprimality of the labels, so P₀ is exactly the rectangular lattice with steps V_T.

**Result.** The log index is o(dL) in any one of the following cases.

* L/d²→∞.
* All retained k have the same parity.
* One entire sign already has the cofactor condition, with P replaced accordingly.

Thus any collection of M distinct exact short projections of height H, even bounding the lifts by H too, gives at least M exp(−o(dL)) admissible ones of height ≤2H. Subtract a fixed member in the largest coset. In the third case the input collection must already meet the indicated one-sign condition. In the second and third cases there is no upper or extra lower condition on L. This describes a loss in counting. It gives no conclusion for a lone projection.

## Prime calculation

The part of ∏T at primes ≤4d costs O(d log d + π(4d)L)=o(dL), by removing one maximal valuation per prime per sign and bounding the rest by a factorial on the index interval. For p>4d, at most one line per sign is hit. In ∏(V_T/E_T)=∏(gcd(T,D)/G_T) all ordinary grid hits cancel. In fact every such p hitting D divides a unique X−h, and either a unique Y−l or m, to the same valuation. This follows from the product identity, as a simultaneous ordinary and m hit would give p dividing 2h−l+a in [1,3d]. An ordinary hit forces the line through its cell by the index range. The m hits together cost at most 2 log m.

The remaining factor ∏ E_T / lcm E_T at these primes is the product of cross gcds gcd(E₊,E₋) above 4d. If one sign was restricted from the start, this factor is absent by the same image calculation applied just to the other sign.

For a crossing with indices i on plus and j on minus put x=(i−j)/2, y=(i+j)/2. They lie within 0.49d of a/2 and (a−1)/2 respectively, so strictly inside both intervals eventually. Any p^e above 4d in the common denominator divides X−x and Y−y, using inverses of 2. For equal parity this is an ordinary cell, and the smaller valuation of the two T is absorbed by D. This proves the parity assertion.

## Half-integer crossings

Now suppose L/d²→∞. For opposite parity, a common power divides 2^d F(x,y). When this integer is nonzero the cost is O(d) in logarithm per crossing. Indeed it is divisible by the odd part of a! by counting multiples in the two odd progressions with step two, and its absolute value is at most (C d)^d. There are O(d²) crossings, costing O(d³)=o(dL).

Actual zeros require care. For fixed half-integer x there are at most two half-integer y in the central interval giving F=0, eventually. The positive sequence (2x−y+a)|(y)_a| is strictly log convex there. Its consecutive ratio at y is

    (1−1/(2x−y+a)) (y+1)/(a−1−y).

The first factor changes by relative O(1/d²) per step since 2x−y+a≫d. The second increases by a relative amount ≫1/d. A horizontal line meets the sequence at most twice. There are thus O(d) exceptional points. For example when d=4r, x=r−1/2 and y=3r−3/2 give equality. Here y=a−1−x, so (y)_a=−(x)_a and 2x−y+a=a−x.

Choose a nonzero integer polynomial H of degree s=O(√d) vanishing on these exceptional points with log height O(√d log d). Indeed take more than twice as many monomials as points and clear 2^s. The evaluation entries have size exp(O(s log d)). Pigeonholing a coefficient box of sufficiently large exponential size in s log d gives the claim. H(X,Y)≠0 eventually. One can even avoid assuming the linked full irreducibility. The leading form at (z,1) is z^d−2z+1. On circles of radius r just below one, 2r>r^d+1. Rouché gives exactly one inner root, and equality on the unit circle requires z=1. This is simple. The monic polynomial after removing z−1 is irreducible over Q since every nonconstant monic integral factor must contain the inner root by its constant term. Hence F has an irreducible factor J of degree ≥d−1 with any remaining factor linear with leading form x−y up to sign. Normalize factors to be monic in y over the integers. If a line remains, its intercept is O(d) by the roots at x=0, so cannot pass through (X,Y). Thus J(X,Y)=0.

The resultant in y of J and H is a nonzero polynomial of x. On |x|=d all roots of J in y have modulus O(d) by direct comparison in F for |y|>10d. The product of H over the roots is bounded by exp(O(ds log d)), hence so are all resultant coefficients by Cauchy. Any root is bounded by 1 plus that bound since the leading coefficient is a nonzero integer. But X is comparable to n.

The common powers at exceptional crossings divide H(X,Y) and are pairwise coprime across the crossings above 4d. Their total log is O(sL+s log d)=o(dL). This proves the first assertion. For intermediate L the nonzero half-integer values still leave a potential O(d³) cost.

## Checks

The finite replay tests 1,700 unrestricted pairs for the index factorization above 4d, including 184 with a nontrivial cross factor. On the off-curve pair X=204, Y=481 at d=32 the half-integer zero contributes the common prime 131. A direct scan of the smaller square of radius 0.4d tests the odd-factorial divisor and at most two zeros per abscissa through span 100 starting at 8. These are arithmetic checks of the ingredients.
