# A single quadratic subset above the fourth-root scale suffices

**Theorem.** Suppose A,B ⊂ [1,N] ∩ ℤ each have at least N^0.49 elements, and all sums are prime. Fix ε>0. For all sufficiently large N, neither side has a subset of size at least N^(1/4+ε) in the image of a rational quadratic polynomial with nonzero leading coefficient and integer arguments in [0,N]. Constants can depend on ε. The polynomial may vary with N.

The [quadratic case H3](h3.md) at exponent 0.441 suffices for the last step. An [elementary replacement](effective.md) avoids Siegel’s theorem in this application. The new observation is a one-sided extraction step, applied twice. All estimates are asymptotic. The argument does not prove that any quadratic subset exists.

## One-sided propagation

Suppose X⊆A is such a quadratic subset of size at least N^θ for fixed 1/4<θ<1/2, and |B|≥N^0.49. We prove that B contains a quadratic subset of size N^{0.49−o(1)}.

Write the vertex value as h/k in lowest terms with k positive. Interpolating at three distinct inputs giving three distinct values bounds the numerator and denominator of each coefficient by N^O(1) by Cramer's rule. Hence |h|, k and the signed squarefree representative d of k times the leading coefficient are polynomially bounded. Completing the square gives

    kx−h = d r²

for each x∈X with r a nonnegative integer. Indeed a rational r has denominator whose square divides d. These r are distinct and gcd(k,d)=1. Their squares have span at most kN/|d|, so their span is at most √(kN/|d|). They occupy at most 4·2^ω(k) = N^o(1) classes modulo k, by the Chinese remainder theorem for unit square roots. Select a largest class r=r₀+kt. Its index set I has size at least N^{θ−o(1)} in an interval of length ≤√(N/(k|d|))≤√N.

Choose fixed 1/2−θ<a<b<1/4 and consider N^a<p≤N^b, omitting primes dividing 2kd. Write w_p=log(p)/p and W=∑w_p=(b−a+o(1))log N by Mertens. Omitted prime divisors are O(1) in this range. Let ρ_p be the fraction of residues missed by r₀+kI. For each prime, orthogonality and Cauchy bound the sum of squared nontrivial Fourier coefficients of I modulo p below by |I|²ρ_p/(1−ρ_p). The additive large sieve (or the arc estimate in H3) therefore gives

    ∑ ρ_p ≪ (√N+N^{2b})/|I| ≤ N^{1/2−θ+o(1)}.
    ∑ w_p ρ_p ≤ N^{1/2−θ−a+o(1)} = o(1).

Retain B′={y∈B : y>N^b, ky+h≠0}. Its size is (1−o(1))|B|. For each prime above, let E_p be the residues y mod p occurring in B′ for which −d(ky+h) is a square modulo p, including zero. Each gives a solution r to d r²=−(ky+h) mod p. All such r must be missing, because otherwise p divides a prime sum greater than p. Different y give disjoint root sets. Thus |E_p|≤pρ_p.

Write μ_p for the residue law of a uniform member of B′. Then

    ∑ w_p μ_p(E_p) ≤ (∑ w_p ρ_p)^{1/2} (∑ w_p p∑_u μ_p(u)²)^{1/2} = o(1).

Indeed the second squared factor is at most log N+O(1) by summing log p over primes dividing differences, with diagonal cost O(N^b/|B′|). The first squared factor has power decay.

## Counting biased characters

For each y∈B′ let χ_y be the primitive quadratic Dirichlet character for the signed square class of D_y=−d(ky+h), allowing the trivial character. Conductors are bounded by 4|D_y|≤N^C for some absolute C. Whenever y mod p lies outside E_p, χ_y(p)=−1 since p is odd and D_y is a nonsquare unit.

Partition the interval into full dyadic blocks (P,2P], beginning at P=N^a and discarding at most one incomplete final block of weight O(1). By the preceding average some block has weighted proportion o(1) of exceptional (p,y) pairs. Prime weights there are comparable and the number L of retained primes is ≫P/log P by the prime number theorem. Thus for at least half the y we have |∑_p χ_y(p)| ≥ L/2, summing over that block of retained primes.

Take a fixed integer j>2C/a. Let c_n count ordered j-tuples of these primes with product n. Then ∑ c_n² ≤ j! L^j by unique factorization. For Q=N^C and T=(2P)^j≥Q², the [multiplicative large sieve, Theorem 3](https://kskedlaya.org/18.785/largesieve2.pdf#page=1) gives

    ∑_{q≤Q} ∑_{χ primitive mod q} |∑_{n≤T} c_n χ(n)|² ≪ (Q²+T)∑ c_n².

For completeness this estimate follows from the [arc inequality](h3.md) used with length T and denominator cutoff Q. For a primitive character modulo q, expand χ(n) by its Gauss sum of modulus √q. Sum the squared expressions over primitive characters, bounding the resulting sum of squares on the Fourier side by that over all characters modulo q. Orthogonality gives at most φ(q)/q times the sum of squares of ∑ c_n exp(2πian/q) over reduced fractions a/q. Sum in q and use spacing Q⁻². The conductor-one term is covered by Cauchy. The arc estimate for general coefficients follows from Parseval with ∑|c_n|² in place of the set size.

Each distinct character above contributes ≥(L/2)^{2j}. Hence at most O_j((log N)^j) such characters occur among those y. A single character occurs for ≥N^{0.49−o(1)} members of B′. Primitive quadratic characters distinguish signed rational square classes by the fundamental discriminant classification, so these y satisfy ky+h=e s² for the same signed squarefree e and distinct nonnegative integers s.

As above take a most populous class s=s₀+kt modulo k. This retains N^{0.49−o(1)} values and the index span is at most √N. Translating indices by their minimum gives a quadratic parametrization on integer arguments in [0,N]. This proves propagation.

## Conclusion and remaining task

First propagate from the assumed subset of A to B. Then propagate from the resulting subset of B (take θ=0.46) to the **full** A. We now have two quadratic subsets of size ≥N^0.441, contradicting H3. In fact both sizes are ≥N^{0.49−o(1)}, allowing the elementary replacement linked above. The same argument works with the sides reversed.

Consequently, after trimming to size M ≫ N^0.49, it would suffice to extract on **one** side a quadratic subset of size M^α for any fixed α>25/49. The proposed one-sided H2 asks for α=0.9 on both applications in that reduction. We have replaced that requirement by a weaker sufficient condition for Green 58, without resolving H2 itself.

## Refinement at the fourth-root scale

In fact the largest such X has size O(N^{1/4}(log N)²). To see this, suppose |X|≥K N^{1/4}(log N)² with K a sufficiently large absolute constant. After root compression put P=(N/(k|d|))^{1/4}. The span is ≤P² and |I|≥|X|/(4·2^ω(k)), so P≥N^0.12 for large N and

    P/|I| ≤ 4·2^ω(k) k^{−1/4} N^{1/4}/|X| ≪ N^{1/4}/|X|.

The implied constant is absolute since each prime factor above 16 contributes at most 1 to the prefactor 2^ω(k) k^{−1/4}. Use just the band P<p≤2P, omitting primes dividing 2kd, and trim B above 2P and delete the possible y with ky+h=0. The additive sieve gives ∑ρ_p ≪ P²/|I| and ∑ w_pρ_p ≪ P log N/|I|. The same Cauchy argument bounds ∑ w_pμ_p(E_p) by O(K^{-1/2}). Since W→log 2, taking K sufficiently large gives at least half the y with at most a quarter of primes exceptional by comparability of the weights and Markov. The character count then works with any fixed j>2C/0.12. This proves the refinement by the same two propagations.
