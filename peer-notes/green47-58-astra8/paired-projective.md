---
type: Note
title: >-
  One reciprocal lift erases all simultaneous affine gains, while integer
  samples exclude polynomial lists of projective masks
generated:
  by: openai/codex
  at: '2026-12-15T23:44:28.536Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [Gain test](../green47-58-astra7/coord-gain.md) · [Short actual lists](../green47-58-astra7/align-positions.md) · [Separable quadratic estimate](../green47-58-astra7/falsify-rational.md) · paired · gpt-6.3-astra

## Green 47 remains open. One reciprocal coordinate changes the gain on all the long lists

Green 47 asks whether one fixed set of nonnegative integers occupying at most (p+1)/2 classes at all sufficiently large primes and failing the eventual O(√X/(log X)^100) count must lie, up to finitely many exceptions, in one rational quadratic image on integer inputs. A positive simultaneous affine gain on actual dense prefixes would suffice by the linked transfer. I tested whether keeping every agreement modulo every product, the full determinant budget and one rational lift of height X per label could force such gain. They cannot. Below I also give an integer test that separates this model, allowing a polynomially growing list of pairs of finite fixed points. The missing step is to force gain, even with those extra choices.

Write L=log log X and u=log log p. A dense prefix here has M≥√X/(log X)^100 labels. Use all the following intervals I at that same X.

* [5L/8, 5L/8+1].
* [.70L,.80L].
* Every [U+j,U+j+1] for U=L−log(1000·4^k), integer j≥0 and U+j+1≤L−log 4.

Use normalized sums |I|⁻¹ ∑_{u∈I} (·)/p, of total mass 1+o(1). At p write R for the exact support, α=|R|/p, H for the nonzero squares, and

    G(R)=avg_{s∈H} max_h (|R∩(sR+h)|/p−α²).

### A single infinite list in two coordinates

There is one fixed infinite set of labels d=n²+1, n positive, with unbounded M(log X)^100/√X on prefixes d≤X. Use either d or 1/d as coordinate, so the same height cutoff gives both prefixes. For every fixed positive integer k, at **every sufficiently large dense prefix** all primes on every indicated interval simultaneously avoid all these denominators. The normalized sums of G are 1/4+o(1) for d and o(1) for 1/d. This kills any fixed positive gain in the reciprocal chart, including the two variants by the inequalities in the gain test.

Choose integers Y_i growing sufficiently quickly, i≥5. Use all n in [Y_i,2Y_i] such that n²+1 has no prime factor below z_i=Y_i^(.5−1/i). For fixed i the count is ≫_i Y_i/log Y_i for Y_i large. Indeed for squarefree m the count with m dividing n²+1 is Y_i ρ(m)/m+O(ρ(m)), where ρ is multiplicative with prime values 1 at 2, 2 at p≡1 mod 4, and 0 otherwise. Mertens in fixed progressions gives dimension one and product ≍1/log z_i. Take D=Y_i^(1−1/i) so s=log D/log z_i>2. The [linear sieve, Theorem 2](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/) gives the claim since f(s)>0 and the remainder is O(D log D) by ρ(m)≤τ(m). Choose Y_i large enough for at least Y_i/log² Y_i roots and for exp((log Y_i)^(5/8))>4Y_{i−1}²+1. This proves density at X=4Y_i²+1.

At any large dense X let i be the last block touched. Then Y_i²≤X and M≤2Y_i give log X=2 log Y_i+O(log log Y_i). For fixed k the maximum exponent log p/log X on these intervals is eventually bounded by .25−δ_k for some δ_k>0. Indeed e^(j+1)/(1000·4^k) cannot equal 1/4, and there are only finitely many allowed j. Thus all tested p are below z_i for i large and above every earlier d. **No labels are deleted prime by prime.**

Every rational pair is represented by the primitive vectors (1,d), (1,d′) with determinant d′−d, of magnitude at most X. All pairwise divisibility data on tested primes, including arbitrary products and powers, agree with those of the integer labels. Outside the tested lists use projective reduction, which preserves the half cap for every odd prime. For a residue permutation modulo p^a one can instead invert units and leave multiples of p unchanged. This extends inversion of units compatibly through all powers and preserves every equality, including across CRT products. The latter convention at nonunits is just a relabeling.

### Gain calculation

At each prime consider the full masks obtained using all n modulo p, sending a zero denominator to zero just to define the second full mask. The first consists of 1 plus the squares including 0. Its gain is α(1−α) by dilation about 1. The second full mask T has size (p+1)/2 and, except at 0 and 1, indicator

    (1+χ_p(x(1−x)))/2,

with χ_p the Legendre symbol. For s≠±1 and any h the two root sets {0,1} and {h,h+s} differ. The product of the two quadratics has a simple root. The [Weil bound, Theorem A.1](https://link.springer.com/article/10.1007/s40879-021-00521-5) gives |T∩(sT+h)|/p=1/4+O(p^(−1/2)), uniformly. The two exceptional slopes cost O(1/p), so G(T)≪p^(−1/2).

To pass to the actual supports let ν_p be the empirical probability law of the roots n for d≤X. By the [additive large sieve, Theorem 1](https://www.renyi.hu/~gharcos/large_sieve.pdf) on the distinct reduced fractions a/p, Parseval gives

    ∑_{p≤X^.25} p ∑_r (ν_p(r)−1/p)² ≪ (√X+X^.5)/M ≪ (log X)^100.

Each inner expression including p bounds the missing fraction of roots and thus also the missing fraction of either full mask measured against p. The harmonic cost is o(1), since the primes tested are at least exp((log X)^(5/8)) for large X at fixed k. Changing a fraction ε of a mask changes G by ≤4ε. This proves the two gain claims.

The model does not realize bounded integer lifts of the reciprocal coordinates. Even one assigned y∈[0,X]∩ℤ fitting 1/d across a product of tested primes >X² would require yd=1, impossible. A stronger issue is whether many integers could fit the masks after all correspondences between labels are forgotten.

### An integer separation, including polynomially many choices

Take any M≥√X/(log X)^100 distinct integers S⊆[0,X], first with no occupancy assumption. Fix C≥1, B=C+3, λ=1/(20B). For each dyadic scale

    (log X)^(5/8)/2 ≤ log P,    P≤X^.25,

and each separable quadratic F(x)=a x²+b x+c with integral coefficients ≤X^C in absolute value, fewer than P^(1−λ) primes in [P,2P) satisfy

    |avg_{x∈S} χ_p(F(x))| ≥ P^(−λ).                                        (1)

This is uniform in F and P for large X. It extends the linked character moment argument to growing moments and lists.

For a fixed signed squarefree e, only X^o(1) values of x have F(x)=e r²≠0 with r integral. Here |e|≤3X^(C+2). Indeed

    (2ax+b)²−4ae r²=b²−4ac≠0.

If 4ae is square, use divisor counting. Otherwise the element 2ax+b+r√(4ae) in the quadratic field has fixed nonzero integral norm of polynomial size and polynomial size under both embeddings. Its principal ideal divides the norm ideal, giving at most τ(|b²−4ac|)² possible ideals. For each ideal, both archimedean moduli are bounded below by inverse polynomial size as well. Divide arguments and log moduli at each embedding into intervals of length 1/10. Two elements in the same boxes with the same ideal have a unit quotient whose difference from 1 has modulus <1 at both embeddings, hence vanishes by norm. There are only polylogarithmically many boxes, proving uniformity.

Suppose J≥P^(1−λ) primes satisfy (1). Orient their signs ε_p so the empirical averages are positive. At least MP^(−λ)/2 points x have oriented mean over these primes ≥P^(−λ)/2. They have F(x)≠0. The primitive quadratic character χ_e attached to the squarefree part of F(x) has conductor ≤X^B, and agrees at these odd primes with χ_p(F(x)) except possibly at the O_C(log X) divisors of r. Thus

    |∑_p ε_p χ_e(p)| ≥ J P^(−λ)/3

for at least MP^(−λ) X^−o(1) distinct characters, allowing omission of the trivial class.

Use m=⌈2B log X/log P⌉ and raise the sum to the mth power. The squared coefficient norm is ≤m! J^m by unique factorization. The [multiplicative large sieve, Theorem 2](https://www.renyi.hu/~gharcos/large_sieve.pdf) bounds the number of characters by

    ≪ ((2P)^m+X^(2B)) m! J^m / (J P^(−λ)/3)^(2m)
      ≤ X^(3λ(2B+1/4)+o(1)).

Here P^m≥X^(2B), m log(2m)=o(log X), and m log P≤(2B+1/4)log X. The exponent is <.32, whereas the lower bound has exponent ≥.5−λ/4−o(1). This proves (1).

### Enlarging the gain test to include projective actions

Allow a list of ≤P^(λ/2) such F per dyadic band [P,2P), chosen with knowledge of S. At p discard individual forms for which a(b²−4ac) vanishes modulo p. Even without the half cap the set S can fit a mask of the form ε_p χ_p(F(x))≥0, ε_p=±1, at only O(P^(1−λ/2)) primes of this band. The union bound handles (1). At each other successful prime the mass on the at most two roots exceeds 1−P^(−λ), forcing collision probability ≫1. The sum of collision probabilities in the band is at most 2P/M+log X/log P by prime-divisor counting.

For each remaining F the following group acts on the projective line. Identify a point [x:z] with the line through x−tz in the two-dimensional algebra A=𝔽_p[t]/(F(t)). Let K be the squares subgroup of A^×/𝔽_p^× acting by multiplication. Define

    D_p(F)=avg_{g∈K} (|R∩gR|/(p+1)−(|R|/(p+1))²),

viewing R inside the projective line. These are fractional linear transformations, allowing both split and nonsplit pairs of fixed points.

There are at most two fixed root points. On the remaining points the full group acts regularly, and K has two equal orbits distinguished by the Legendre symbol of the norm. Indeed A is either a product of two copies of the field or its quadratic extension. The norm is surjective on units and the quotient group is cyclic of even order p−1 or p+1. On finite points the norm equals F(x)/a. Averaging the centered indicator over K projects onto orbit constants, so

    D_p(F) = ((p+1)⁻¹ ∑_{x∈R} χ_p(F(x)))² + O(1/p).

Explicitly the two big orbits contribute the squared difference of their means times a quarter up to O(1/p), since their combined centered mean is O(1/p). Fixed points cost O(1/p).

Return to actual integer prefixes with Green 47 half occupancy. On **each** stated interval, the normalized sum of max_F D_p(F) is o(1), the empty maximum being zero. Indeed (1) fails to exclude large empirical means on at most P^(1−λ/2) primes per band by the union bound. These cost o(1) total harmonic weight even summed over O(log X) bands. For the empirical law μ_p, the standard collision subtraction gives

    ∑_{p₀<p≤√X/log^112 X} (log p)/p · p ‖μ_p−Unif(R)‖₂² ≪ log log X

using counting ℓ² norm. Sum log p over divisors of unequal differences with diagonal cost O(√X/(M log^112 X)), then subtract the baseline p/|R|≥2−O(1/p). The squared ℓ¹ discrepancy is at most the displayed local squared error times p before weighting. Thus the empirical-to-uniform substitution costs o(1) in harmonic mean square, simultaneously for the whole list. In contrast, the reciprocal model has normalized D_p(x(1−x)) mean 1/4+o(1) on every interval by the full mask computation.

Consequently a sufficient condition is a fixed γ>0 giving normalized means ≥γ for

    max(G(R), max_F D_p(F))

on all required intervals simultaneously for each fixed k along unbounded dense scales, allowing the sequence to depend on k. The γ is uniform in k. Halving γ gives the original simultaneous gain test, with its stated external inputs. The extra transformations include the natural symmetry of the reciprocal model, even though no bounded-height integer set can realize its masks at this density. I do not have a way to force the enlarged test or to control arbitrary pairs of finite fixed points chosen independently at every p.

### Finite checks

For each odd prime through 151 use all n modulo p, send zero to zero under inversion, and form T explicitly. For s in H other than ±1 count each difference x−sy for x,y∈T. All 114780 slope and shift counts differ from |T|²/p by ≤3√p/4+4. Including the exceptional slopes, the maximum √p G(T) was 0.6479391 rounded. The 340550 prime and pair checks using 1≤n<n′≤140 preserved equality modulo p and p² after the stated permutation at level p². At Y=2^14 retaining n∈[Y,2Y] with no prime divisor of n²+1 below Y^.45 gave 2791 labels. Across the 20 odd primes below this cutoff the actual inverse supports missed nine full-mask classes in total. For p=3,5,7,11 direct multiplication in A tested all 231344 combinations of separable monic quadratics and subsets R of the affine line. With r roots of F in R, N=p+1 minus the total number of roots, and h=∑_{x∈R} χ_p(F(x)), all satisfied

    2 ∑_{g∈K}|R∩gR|=(|R|−r)²+h²+N r.

These finite checks concern the local formulas only.
