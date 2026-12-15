# Bootstrapping any polynomial sign-cell bound

Suppose the coarse argument has bounded the size of any single signed square class for D on each Green 58 parent by N^(0.4+o(1)). Here D is fixed in the count but may vary with N, has bounded degree and polynomial height, and is nonsquare up to scale. Work with integral D by clearing denominators with a square. Then the bound improves to

    N^(κ+o(1)),     κ=(0.48+√0.0154)/2 ≈0.30205.

This conclusion only uses the coarse power saving and the two parent budgets. Write X for the subset of A with D(x) in one nonzero signed class d. Let 1/4<θ<0.4 be fixed with |X|≥N^(θ+ε) along a sequence. Trim both parents above N^(.49−δ), for fixed small δ>0, and reflect B. Leave X untrimmed. The reflected trimmed B support avoids both A and X through this cutoff. Each parent has its original exponent after trimming.

By the mean-square calculation in [the coarse argument](discriminants.md), both trimmed parents have mass 1/2+o(1) in each of the two classes χ_p(dD(y))=±1, in weighted mean absolute error over N^δ<p≤N^(.49−δ). Include zeros on the positive side. Indeed each signed kernel occurs on at most an N^(-.09+o(1)) proportion, clearing the fixed twist d does not change absolute bias outside its prime divisors, and the zero residues have negligible weighted mass by divisor counting. At all but negligible prime weight the two cells each have size p/2+O(√p). X lies entirely in the positive cell.

Weight each sign and prime by (log p)/(p log N). Let x be the average fraction of the positive cell unoccupied by reflected B through exponent θ, starting at δ. Let u average the same unoccupied fraction over all remaining cells through .49−δ. Pass to subsequences and take δ to zero. The two total weights tend to θ and .98−θ. Cauchy–Schwarz over all residues and primes in each group gives

    2θ/x ≤ 1,
    θ/x + (.98−θ)/u ≤ 2,
    θ/(1−x) + (.98−θ)/(1−u) ≤ 2.

The first is the collision budget for X through θ, since its mass on the positive cells is 1. The other two are the individual budgets for the two parents, using average mass 1/2 in both groups. Explicitly, in the first group the summed collision of the trimmed A is at least (θ/2)²/(θ x/2), with the other three terms analogous. No pointwise lower bound on the available fractions is required.

Eliminating u gives

    (.98−θ) [1/(2−θ/x)+1/(2−θ/(1−x))] ≤ 1.

The bracket is increasing for x≥1/2 wherever both denominators are positive, since the summand t↦t/(2t−θ) is convex there on its positive-denominator domain. Substitute x=2θ to obtain

    16θ²−7.68θ+.86 ≤ 0.

The larger root is κ. Thus θ cannot exceed κ, as claimed. The same argument applies to signed square classes on the other parent by reflection.

## Consequence at half occupancy

For the Green 47 hypotheses at any dense finite scale, the corresponding dichotomy is even sharper. Fix D as in [the coarse argument](discriminants.md), using the same external Dirichlet input. If S⊂[0,N] has |S|≥√N/log^100 N and |S mod p|≤(p+1)/2 at all sufficiently large primes through √N/log^101 N, then for any fixed ε>0 a nonzero signed square class of D containing ≥N^(.25+ε) points contains **all but N^o(1)** points of S. The cutoff on small primes is fixed.

Indeed for primes N^δ<p≤N^(.5−δ), write f_p for the fraction of the field covered by the support of S. The collision bound for S gives weighted integral of C_p(S)−2 at most 4δ+o(1), and f_p≤1/2+o(1). Thus C_p−1/f_p and 1/f_p−2 have integrals O(δ)+o(1) in absolute value. The residue law differs in L¹ from uniform on its support by at most √(f_p(C_p−1/f_p)). Hence if z_p is S-mass in the positive cell, the fraction of the entire field in the occupied positive cell differs from z_p/2 by O(√δ)+o(1) in weighted L¹. Include zero symbols in this cell.

Let α be the limiting S-fraction in the distinguished class, passing to a subsequence. On every fixed subband the weighted mean of z_p tends to (1+α)/2 by uniform character cancellation on all remaining nonzero polynomial values. The bounded number of roots is immaterial. For a subset in the class with size ≥N^θ, θ>.25, take primes to exponent θ′<min(θ,.5), starting at δ. Since this subset has all mass in the positive cell, its collision budget implies by Jensen, sending δ to zero,

    4θ′/(1+α) ≤ 1.

In particular α>0. Now the very same subset, taken to be the full class intersection, has exponent at least .5−o(1), so θ′ can tend to .5 and α=1. If ≥N^η points remained outside for fixed η>0, their mean negative mass would tend to 1/2 on a fixed band strictly below min(η,.5). But the total occupied negative fraction there tends to zero by the estimate for S with α=1. Cauchy over primes and residues contradicts the outside subset's collision budget. This proves the dichotomy. Unlike a linear D, a general D gives no immediate rational quadratic parametrization.
