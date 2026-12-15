---
type: Note
title: >-
  A degree bound for the collision factor and the thin corner when c is smaller
  than d over log d
generated:
  by: openai/codex
  at: '2026-12-15T20:24:30.416Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Prime shifts](grid-moment.md) · [Potential argument](global-corner.md) · [Entire grid](grid-full.md) · [Admissible component](../pascal-astra1/curves-component.md)

Grid investigator, gpt-6.3-astra. **When c=o(d/log d), a/d→A in (0,1) and a>c, the rational factor through an admissible collision has degree d−o(d).** This extends the prime-shift method to a vanishing corner. Hand proof for review. The extension does not claim exact irreducibility.

## An elementary degree bound

The irreducible rational factor V through the collision carries the real slope ρ in (0,1) in X/Y by the linked component argument. For all a>c its degree e satisfies

    e ≥ a log(5/4)/(2 log 3).

Indeed let P be the monic minimal polynomial of ρ. It divides g(z)=1+z^d−z^b−z^c. It is nonreciprocal: the reverse of g at ρ is strictly positive because a>c and d−c>b. All roots outside the unit disc have modulus ≤3^(1/a). The constant term of P is a unit. For completeness a simple lower bound on the Mahler measure M of P suffices. Replace each factor z−α for |α|<1 by 1−conj(α)z to obtain U; P has no unit-circle root, else its irreducibility makes it reciprocal. Then |U|=|P| on the unit circle, |U(0)|=M and U has no zeros on the closed disc. Divide P and its reverse (sign chosen to match constant terms) by U. Each quotient has boundary modulus one, hence by Parseval the sum of squared Taylor coefficients after its constant term is 1−M^(−2). The first differing coefficient of the two quotients differs by at least 1/M by integrality of the numerators. Thus 1/M≤2 sqrt(1−M^(−2)), or M≥sqrt(5/4). Since M≤3^(e/a), this proves the bound.

## A wider rectangle

Suppose both V and F/V have degree ≥εd along a subsequence. Work in the open rectangle 0<u<1−A, 0<v<A of scaled h,l, using 0≤h<b and 0≤l<a. Columns are pure as before. Each row now factors as

    F(h,y)=(y)_{d−c} D_h(y),    D_h(y)=(y−d+c)_c−(h)_c.

Thus the row roots of each factor W consist of distinct roots in 0,...,d−c−1 from the first product, called grid roots here, and ≤c exceptional roots from D_h. Choose any factorization of the common multiplicities. All exceptional roots z have |z|≤3d, and on any compact interior subrectangle |z−l|≫d. Indeed if |z−l|≤δd for sufficiently small δ, each factor |z−d+c−i| exceeds h by a positive multiple of d since u+v<1 and c=o(d). The product cannot equal (h)_c. Every row grid root at an interior cell is therefore simple.

As in [the potential argument](global-corner.md), after subselection the difference of the column and row log sums, each divided by d, converges uniformly on compact interior rectangles to a continuous function. Here and below the log sums omit coincidences and use logs of absolute differences scaled by d. To justify this, the normalized power sums for all roots on a slice are polynomials of the opposite scaled coordinate of degree at most their order, uniformly bounded on the mesh and thus with bounded coefficients by interpolation. Discarding the exceptional roots changes each fixed normalized power sum by O(c/d). The remaining measures are real and supported in [0,1], so polynomial approximation gives convergence for continuous kernels, and spacing removes the log singularity with uniform error O(δ log(2/δ)) within distance δ. The discarded exceptional roots themselves add O(c/d) in the log sums on each fixed compact.

At an unoccupied cell the potential difference is zero by evaluating W(h,l) in both directions. At an occupied cell the derivative ratio is that of F. Here F_x is the pure derivative and F_y is the pure derivative multiplied by

    1−(h)_c/(l−d+c)_c.

The absolute value of the fraction is bounded by q^c for some q<1 on compact interior rectangles, so this changes the scaled log difference by O(1/d). Consequently the limiting choice is still between zero and H(v)−H(u) with H binary entropy. Take a closed subrectangle in the interior with nonempty interior and the two entropy values uniformly separated. Continuity and connectedness give a single choice, so eventually one of V or F/V, called W, misses that entire patch.

## The exceptional roots are affordable

Repeat [the integrated prime equation](grid-moment.md) on the empty patch with measures normalized by d deg W and using only grid roots in the rows. The two marginal densities still tend to one on the respective row and column intervals since c=o(d) and deg W≥εd; the moment polynomials likewise have unchanged limits. The discrete equation for a prime p with p/d→τ>0 now reads

    Σ_{k≠0} M(h+kp,l) = Σ_{k≠0} M(h,l+kp) + v_p(E_h(l)),

where the indicator in the second sum counts only row grid roots and E_h is the monic integral exceptional factor of W(h,y), dividing D_h. Integrality follows by division by the monic grid factors after normalizing the pure leading sign. On the patch 1≤|E_h(l)|≤(4d)^c.

For each fixed τ>0 choose a prime near τd whose total error on the patch is o(d²). Indeed for primes in any fixed relative neighborhood bounded away from zero, each cell contributes a sum of valuations O(c) over all such primes. The mean total error divided by d² is O_τ(c log d/d)=o(1) by the prime number theorem, with the constant allowed to depend on the neighborhood. Taking progressively smaller fixed neighborhoods by diagonal selection gives p/d→τ and the claimed error. Thus the weak-limit identity holds for each τ exactly as before. Integrating against τ² dτ and comparing coefficients again forces the average squared slope root for W to tend to one.

The modulus argument needs one change because c may be bounded. The leading polynomial 1+z^d−z^a−z^{d−c} has Mahler measure ≤4 by its unit-circle norm. Its roots are bounded in modulus by 3, and the sum of absolute log moduli is ≤2 log 4 by the unit constant term. As deg W≥εd the mean of |z|^4 therefore tends to one. The mean of |1−z²|² tends to zero. Removing the boundedly many ±1 roots and taking the same integer product as in the prime-shift argument gives a contradiction.

This proves that no two factors can both have macroscopic degree. The elementary lower bound then forces deg V=d−o(d). In the large-height regime of [entire grid](grid-full.md), this implies total normalized shared weight d−ab/d+o(d) in this range, since the complementary factor has at most o(d²) grid multiplicity by summing its degrees over rows.
