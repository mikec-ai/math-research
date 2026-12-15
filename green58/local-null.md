# A local null model for Green 58

The joint collision budget and exact reflected-support disjointness cannot alone force either additive Fourier bias or translated quadratic bias. This statement concerns a relaxation to residue marginals. It is not a counterexample to Green 58 or to the inverse sieve for sets of integers.

## Statement

Put M=ceil(N^.49). For all sufficiently large N there are nonnegative integer arrays a_p(r), b_p(r) on each prime field p≤M, each of total mass M, with the following properties. Use b for the reflected side. Write μ_p=a_p/M and ν_p=b_p/M.

1. Their supports partition the field and differ in size by at most one. Neither array has a missing word in its designated support.
2. Each side individually has self-collision sum ∑_{p≤M} log p ∑_r μ_p(r)² = 2 log M + O(1), and likewise for ν. The joint excess ∑_{p≤M}(log p)/p · (p∑_r (μ_p(r)²+ν_p(r)²)−4) is O(1). Each normalized one-sided error ∑_{p≤M}log p ∑_{r:μ_p(r)>0}(μ_p(r)−2/p)² is O(1), and similarly for ν.
3. At every odd prime p≤M, simultaneously for both sides, for all nonzero a and all t in the prime field,

       |∑_r μ_p(r) exp(2πiar/p)|,  |∑_r μ_p(r) χ_p(r−t)| ≪ √(log p/p),

   where χ_p is the quadratic character. In particular, the translated centers may vary arbitrarily with p.
4. There is no integer in [−N,N] lying in the first support for every p≤M, and none lying in the second support for every p≤M. Even requiring the supports only for M/2<p≤M is enough for this impossibility.

## Proof

For each p take disjoint lists of lengths m=floor(p/2) and p−m. Put M balls on each list, distributing them as evenly as possible. A position in the first list has mass floor(M/m) or ceil(M/m) for a and zero for b, and conversely in the second list. Apply a uniform random permutation to the p positions, independently for each prime.

On a list of length l the normalized positive masses equal 1/l+ε_r where ∑ ε_r=0 and |ε_r|≤1/M. Their sum of squares is 1/l+O(p/M²)=2/p+O(1/p²+p/M²). The squared errors about 2/p sum to O(1/p³+p/M²). The weighted estimates follow from weighted Mertens, convergence of ∑(log n)/n² and Chebyshev's ∑_{p≤M}log p≪M.

For a zero-mean real test f on the field with |f|≤1 the random statistic ∑ μ_p(r) f(r) has mean zero. Its conditional expectation as the permutation is exposed one position at a time is a martingale with increments bounded by 8/p. Indeed two choices at the next position admit a bijection of completions swapping the two positions involved. This changes the statistic by at most twice the largest normalized mass, at most 8/p. The same holds for ν. Azuma–Hoeffding bounds either tail beyond u by exp(−pu²/128). Apply this with u=64√(log p/p) to the real and imaginary parts of the nontrivial additive characters and to all translated Legendre symbols for both arrays. The sum of failure probabilities over odd primes is at most ∑_{p≥3}12p·p^{−32}<1/4.

For any given integer x and one designated side the chance of simultaneous membership for all primes in (M/2,M] is at most (2/3)^{π(M)−π(M/2)} by independence. The union bound over both sides and all 2N+1 integers tends to zero by the prime number theorem. Thus the four assertions hold together.

## Consequence

A proof relying solely on these per-prime data, even with exact disjoint placement, cannot deduce any power improvement over square-root Fourier scale or any fixed positive bias. It must use additional global compatibility. For instance, for each pair of distinct integer labels the product of all primes where they agree must be at most N, a constraint far stronger than controlling the average logarithm of that product. The independent model fails to encode these joint divisibility constraints.

## Stronger control with consistent collision patterns across primes

Even the simultaneous equality pattern of all labels within each side can be retained. The following variants relax the collision and normalized error bounds to O(log log N), still far inside the Green budget. They retain exact disjointness, though the two supports need not exhaust the field.

Let q₁,…,q_M be the first M primes above M. Use the same M distinct **actual integers** qᵢ² as reference labels on both sides before relabeling. Their maximum is O(M² log² M)<N by the prime number theorem. At each odd p≤M the occupied residues are nonzero squares, hence at most (p−1)/2 in number. Take two copies of these residue classes, identifying no classes between copies, and embed the disjoint union by a uniformly random injection into the field. At 2 use one class per side. Make choices independently over primes.

For every pair of distinct labels on one side, their agreement primes are precisely the primes p≤M dividing qᵢ²−qⱼ². This holds simultaneously for all pairs, so in particular the product of the agreement primes is at most N. Even all higher-order equality tests are preserved. The reference values give the one-side collision bound

    ∑ log p ∑ μ_p² ≤ log(max qᵢ²) + O(1) ≤ 2 log M + O(log log M),

by the same [divisor count](growth.md). At odd p the individual excess ∑μ_p²−2/p is nonnegative, and the normalized error on the support is at most that excess by expanding the square. The prime 2 costs O(1). This proves both estimates.

No single integer realizes all the supports of either side with high probability by the same union bound as before. Also each normalized class mass is O(log M/p), since a nonzero quadratic residue has two roots and qᵢ≪M log M. Applying the preceding permutation argument (pad unused positions with zeros) gives both bias bounds simultaneously with right side O(log M · √(log p/p)). In particular these tend to zero uniformly at every fixed positive power scale. The failure probability can again be made less than 1/4 by increasing the constant.

A second variant keeps even more algebra, at the expense of the small-bias assertion. At each odd p use the two maps

    qᵢ² ↦ t_p + qᵢ²,      qⱼ² ↦ t_p + λ_p qⱼ²,

where λ_p is any nonsquare unit and t_p is a uniform independent translation. The supports are disjoint and the same bounds on collision and error hold. Every within-side linear congruence whose coefficients sum to zero is now preserved in both directions, for every prime. At 2 use complementary singleton classes as before. Translation gives the same probability bound for simultaneous membership. Hence this stronger collection of within-side congruence tests still permits local data that cannot come from integers in the required interval.

These controls distinguish agreement across primes from the harder requirement that the **actual residue values** come from small integers. They say nothing against a proof that exploits this latter requirement.
