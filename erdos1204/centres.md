# A counterexample test using several common shifts

**No counterexample found.** The strict inequality below for even one fixed finite collection of intervals would refute [Erdős 1204(i)](README.md). It lets us test correlated nonzero omissions without assuming independence of the prime factors of two shifted integers. The random variables are the centres we select. This is a sufficient criterion only.

## The test

Partition some part of (0,1) into disjoint finite unions of intervals E₁,…,E_r with their closures inside (0,1). Let E be their union. For a set D among these, put

    J_j(D) = ∫_{u_i∈D, ∑u_i<1} ∏_{i=1}^j du_i/u_i,        J₀=1,
    B(D) = ∑_{j≥0} (−1)^j J_j(D)/j!,
    A(E) = 1 + ∑_{j≥1} (1/j!) ∫_{u_i∈E, ∑u_i<1} 1_E(1−∑u_i) ∏_{i=1}^j du_i/u_i.

These sums terminate since the intervals stay away from zero. The sufficient inequality is

    A(E) ∏_{i=1}^r B(E_i) > 1.                                  (1)

Set L=log H and y=H/L². At primes p≤y with log p/L∈E_i omit the residue of t_i, where the t_i are independent uniform integers in [1,H]. Omit zero at every other prime through y. All the interval primes are below y for large H. We show the expected count in [1,H] is

    (A(E) ∏ B(E_i) + o(1)) H/L.

Hence if (1) holds take a realization at least as large as the expectation and remove least-populated classes above y as in [the single-prime test](factor-masks.md). This would give a counterexample for all sufficiently large H.

### Counting the candidates before the random shifts

These are 1, the primes above y and the products of primes in E. Indeed no prime above y can be accompanied by a prime in E, since all primes in E exceed H^a for some fixed a>0. The primes above y supply the initial 1 in A. The number of products in E up to H, even with repeats, is O_a(H/L) by the ordinary upper sieve through H^(a/2), or by specifying all but one factor and applying the prime number theorem to that factor. In the latter argument the sum of reciprocals of the possible cofactor products is bounded by a product of geometric series and Mertens' theorem.

Weight each product n by log n. Replacing log n by L costs o(H) in total by first excluding n≤H/L². Writing log n as a sum over prime powers dividing n, terms from powers of exponent ≥2 cost at most H∑_{p>H^a}(log p)/(p(p−1))=o(H). The remaining contribution is

    ∑_{m≤H, factors in E} ∑_{p≤H/m, log p/L∈E} log p.

For log m/L a fixed positive distance from the reflected endpoints of E the inner sum equals

    (H/m) (1_E(1−log m/L)+o(1)),

uniformly by the prime number theorem. Outside the range where H/m≥H^a it is zero. The unit m=1 contributes o(H). Products m with a repeated prime have reciprocal mass o(1) by the same geometric series. For j distinct factors the reciprocal measure of log m/L converges to the image of ∏ 1_E(u_i)du_i/u_i under summation, divided by j!, by Mertens' theorem and counting orderings. This measure has no atoms at the finitely many endpoints. Thus the discarded neighbourhoods cost arbitrarily little after division by H, since the inner sum is O(H/m). Summing the bounded number of factor counts gives A.

### Testing each random shift

For any fixed n in [1,H], exclude t_i=n separately at cost ≤1/H. On the two remaining sides the distances range from 1 through n−1 and H−n. Inclusion-exclusion for avoiding divisors in E_i can stop at squarefree products d≤H. For each d, the total number of nonzero distances divisible by d is H/d+O(1) uniformly in n. There are O_a(H/L) such d, including 1 for large H. Dividing by H and passing to the same reciprocal measures proves the survival probability B(E_i)+o(1), uniformly in n. Independence **between centres** gives the claim. Within a centre the divisibility tests are correlated.

## A rejection test in the first range

If E⊆(1/3,1), (1) is impossible. Write w_i=∫_{E_i} du/u. Then A≤1+∑ w_i because three factors cannot fit. Each B(E_i)=1−w_i+J₂(E_i)/2. For 0≤w_i≤1 use J₂≤w_i² to get B(E_i)≤1/(1+w_i). For w_i≥1, the triangle u,v>1/3, u+v<1 has area 1/18 and 1/(uv)≤9, so J₂/2≤1/4. Since w_i≤log 3, this again gives B(E_i)≤1/(1+w_i). Multiply and use ∏(1+w_i)≥1+∑w_i.

Correlations can help locally. For nonempty open E_i⊂(1/3,1/2) the full square fits into the integration region, so B(E_i)=1−w_i+w_i²/2>exp(−w_i). The preceding argument shows why this gain by itself does not suffice.

## Screening other ranges

For a mesh of size 1/n colour each integer j=1,…,n−1 by i if j/n∈E_i and by 0 otherwise. For each colour let q_i be the probability that a uniform permutation of n avoids cycles with lengths of that colour. Length n is allowed for every colour. The screen is n∏ q_i.

To see the relation, the exponential generating function for permutations omitting lengths in D is exp(∑_{j∉D} z^j/j), by summing the counts n!/∏ j^(m_j) m_j! over cycle multiplicities. For i>0 write this as (1−z)^−1 exp(−∑_{j in colour i} z^j/j). Taking the coefficient at n gives Riemann sums tending to B(E_i). For i=0 distinguish the cycle containing point 1. Its length is uniform on [1,n], and the remaining permutation is uniform. Thus n q₀ is one plus the sum, over allowed lengths j<n, of the allowed permutation probabilities at n−j. Expanding those probabilities gives the Riemann sums for A(E). This convergence is for a fixed interval profile. Taking a maximum over meshes and then asserting a continuous bound would require another argument.

Run `python3 -OB erdos1204/check_centres.py`. Exhausting assignments that use every colour, fixing the first label by symmetry, gave these maxima.

| n | colours including 0 | assignments checked | maximum |
|---|---|---|---|
| 16 | 2 | 16,383 | 1017/1024 |
| 11 | 3 | 18,660 | 1681/1800 |
| 9 | 4 | 10,206 | 7105/8748 |

Using fewer colours includes the constant colouring, with score exactly one. No strictly positive signal appeared. Park the construction unless a mechanism can make the correlated gain outweigh the factorization losses. The tests do not cover arbitrary deterministic omissions.
