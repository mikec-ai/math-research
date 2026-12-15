---
type: Note
title: >-
  Exact integer power sums through growing degree conceal the centre of dense
  translated squares
generated:
  by: openai/codex
  at: '2026-12-15T22:10:58.723Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra5.md) · [required bias](../../connections/translated-bias.md) · [sparse centre example](https://github.com/mikec-ai/math-research/blob/b044ccb/green47/centre.md) · [short list comparison](align-dual.md)

## Green 47 remains open. Exact power sums can conceal the centre even for dense translated squares

The proposed inference was to recover a polynomial-height square class covering X^(.5−o(1)) points by taking the Chinese remainder theorem on low-degree power sums with actual integer multiplicities. The linked extraction argument would then globalize at unbounded dense scales. Here is a rejection test for reconstruction from those moments alone.

Take a large integer M, X=2M² and r=floor((log M)^.99). There is **one** vector of integers t₀,…,tᵣ and, for every integer 0≤c≤M^1.4, a set S_c in [1,X] of translated squares n²+c with

    ∑_{x∈S_c} x^j = t_j     (0≤j≤r),       t₀∼M/4.

Every S_c obeys the occupancy bound at every odd prime. On the entire target band p∈[Z,2Z], log Z=(log X)^(5/8), all translated square residues occur and the empirical law is within O(M^−.1) relative error of the image of a uniform root, including at the singleton. Hence for the full sample, the bias test succeeds there only at the translate c mod p. Indeed the uniform-root mean of χ_p(n²+c−u) is 1−1/p when u=c and −1/p otherwise, by counting solutions of (n−y)(n+y)=u−c. The small relative error is harmless here.

Thus even exact integer moments, including all their congruences with multiplicities, are compatible with X^(.7+o(1)) different centres. One cannot even give a list of X^(.7−δ) polynomial-height square classes from these moments which always captures X^(.5−o(1)) points, for fixed δ>0. To see this, any one such class Q has ≤X^(.5+o(1)) points in [1,X] by root compression as in [the earlier dense control](../green47-58-astra4/falsify-dense.md). Distinct S_c meet in X^o(1) points at most, by factoring n²−m²=c′−c. If R of the sets have the stated large intersection with Q, Cauchy on their indicators restricted to Q gives

    R² X^(1−o(1)) ≤ X^(.5+o(1)) (R X^.5 + R² X^o(1)),

so R≤X^o(1). The example concerns uniform single-scale inference. It does not disprove the existence of a structural class, which these sets possess by construction.

### Matching the moments

Write D=2r, I={n:M/2<n≤M} and μ_j=(1/2)∑_{n∈I} n^(2j). Take t_j to be the nearest multiple of D! to μ_j. For a given c we may also prescribe a previous prefix of ≤M^.1 distinct translated squares of centre c in [1,M^.2]. Subtract its power sums from t_j to give t'_j and set

    a_j=∑_{i=0}^j binom(j,i)(−c)^(j−i) t'_i.

It suffices to take independent fair Bernoulli variables B_n on I and realize ∑ B_n n^(2j)=a_j for all j. Indeed translating these values by c recovers t'_j. Here

    |a_j−μ_j| M^(−2j) ≤ M^(.4+o(1)).

The shift of the means costs at most M((1+c/M²)^j−1), the rounding ≤D!(1+c/M²)^j and the old prefix ≤M^.1((M^.2+c)/M²)^j. We used D log D=o(log M).

For θ in the unit torus of dimension r+1 write P(n)=∑_{j≤r} θ_j n^(2j), e(v)=exp(2πiv), and ||v|| for distance to an integer. By Fourier inversion the probability of the desired event is the integral of

    e(−θ·a) ∏_{n∈I} (1+e(P(n)))/2.

The modulus is bounded by exp(−2∑ ||P(n)||²). We show that on the region ∑ ||P(n)||²≤(log M)^4, P=Q+R where Q is integer-valued on all integers with only even powers, and R has coefficients ξ_j of n^(2j) satisfying

    |ξ_j| M^(2j) ≤ M^(−1/2+o(1)).

Here and below all o(1) bounds are uniform in the chosen shifts and targets.

### Polynomial phases close to integers

Let η=2^(−D−4). There are ≤H=(log M)^4/η²=M^o(1) indices where ||P(n)||>η. On a run of M^(1−o(1)) consecutive good indices the nearest integers agree with a polynomial Q of degree ≤D. Their order D+1 finite differences are integers of modulus ≤2^(D+1)η<1, so vanish. Newton interpolation gives integer values on every integer and all coefficients in (1/D!)ℤ.

On this run R=P−Q has |R|≤η. We can propagate |R|≤2η across I. Given an interval of length L≥M^(1−o(1)) where this bound holds on integers, enlarge it within I to up to twice its length, continuing until I is covered. Lagrange interpolation at D+1 integers in the old interval spaced ≥L/(3D) gives derivative at most η exp(O(D log D))/L throughout the enlargement. This follows by differentiating the products of D linear factors, each at most 2L in absolute value before division by node spacings. Over any H+1 consecutive steps the change is o(η). Successive good indices have gaps at most H+1 and R is within η of an integer there, so the nearest integer stays zero starting from the original run. All other indices in the enlargement lie within H+1 of a good index. This proves the induction without accumulating an extrapolation factor over the successive enlargements.

It follows that ∑ R(n)²≤(log M)^4. Choose D+1 nodes in I spaced ≫M/D where |R|≤M^(−1/2)(log M)^4. For example use separated subintervals of length ≫M/D, since at most M/(log M)^4 indices violate this bound. Interpolating in n/M now bounds all scaled coefficients by M^(−1/2) (log M)^4 exp(O(D log D))=M^(−1/2+o(1)). All odd coefficients of Q vanish since they are multiples of 1/D! and are negatives of the corresponding coefficients of R. This proves the asserted decomposition.

### Positive probability and support control

Write q_j for the coefficients of Q. Then q·a is integral. For the rounded terms this uses D! divisibility and the integer binomial translation. Each old point x=n²+c contributes Q(n), also integral. Therefore the integrand on this region is

    e(ξ·(μ−a)) ∏_{n∈I} cos(π R(n)).

Its real part is nonnegative, since the phase is O(M^(−.1+o(1))) and each cosine is positive. On the box |θ_j|≤M^(−2j−1/2)/(100(r+1)) about zero, take Q=0. The product is bounded below by a positive constant since ∑P(n)²≤.0001. The box has volume exp(−O(r² log M)). The entire omitted region costs at most exp(−2(log M)^4), proving a probability ≥exp(−O((log M)^3)).

For every band prime, each root residue among the new selected indices has a binomial count of mean |I|/(2p)+O(1). A Chernoff bound and union over all such residues and primes gives relative errors O(M^−.1) except with probability ≤exp(−M^.7). The old prefix is negligible in every residue, so one can enforce this condition jointly with the exact moments. Absolute errors still need not be small modulo p. In fact for each such p and each nonzero pair of opposite root residues, the probability that its count is within p of 2t₀/p is O(p√(p/M)) by the maximum binomial atom bound. The counts of distinct pairs are independent before conditioning, so the probability that half or more of them lie that close is exp(−Ω(p log M)). Summing over band primes leaves an error negligible even relative to the moment matching event.

The old prefix option allows repetition on any sufficiently widely separated sequence of scales chosen inductively. For instance, for each fixed nonnegative c start its sequence at the first stage with c≤M^1.4 and keep all earlier points at subsequent stages. This gives countably many infinite sets with identical moment vectors at every common later designated scale, each with the same fixed centre throughout its own history. No comparability of successive scales is asserted.

### Finite check and decision

The two sets

    {1,16,25,36,49,144,169,324},    {2,5,10,17,50,197,226,257}

have moments (8,764,158852) through degree two. Modulo 5 and 7 each has full shifted-square support of its own centre 0 or 1. The cubic moments differ, 42009044 versus 36294188. The distinct-residue sums recover the centres at once, illustrating the information lost when repeated residues are counted with their actual multiplicities.

Park reconstruction from low-degree multiplicity moments. Reopen with a support-sensitive invariant or a genuinely stronger congruence that controls the multiplicity correction at enough primes to force the linked bias on one common subset. This test neither excludes methods using the whole residue distributions nor gives an example failing the quadratic conclusion.
