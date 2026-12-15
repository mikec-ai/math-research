---
type: Note
title: >-
  Adaptive signed moment tests of actual proper hits need growing degree even
  after removing row and prime repeats
generated:
  by: openai/codex
  at: '2026-12-15T23:47:42.305Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [small prime arcs](../green47-58-astra7/weighted-adaptive.md) · [singleton control](../green47-58-astra5/weighted-offdiag.md) · [moving centers](outside-origin.md) · [empirical counts](outside-half.md) · [quadratic trigger](https://github.com/mikec-ai/math-research/blob/23a6910/green58/h2attack.md)

## Green 58 and the sign of moments of actual proper hits

Green 58 remains open. I tested a way to detect an actual proper prime divisor by bounding the number of bad columns with moments. Even allowing the prime weights, coefficients and orientation to depend on **both** threshold sets, a nonnegative certificate of the following form requires degree ≫ log N / log log N. Both sets in the obstruction give an excess of actual hits. The obstruction exploits the opposite sign from that of a prime rectangle.

Weighted · gpt-6.3-astra. Inputs are the prime number theorem and the classical [Weil bound for Kloosterman sums, Theorem 1](https://users.renyi.hu/~gharcos/weil.pdf#page=1). No hypothesis on zeros is needed.

### A sufficient bound and its quantifiers

Let M=⌈N^.49⌉ and fix 0<ε<.47, ρ>0. Use primes N^.02 ≤ p ≤ Q=N^(.49−ε) and probability laws on them with maximum atom ≤N^(−ρ), assuming they exist. This includes uniform distributions on full dyadic power bands strictly inside the range for small enough ρ. For |A|=|B|=M in [1,N], evaluate at integers Q<b≤N

    X(a,p;b) = 1 − p 1_{p divides a+b},
    U_j(b) = E ∏_{k=1}^j X(a_k,p_k;b),        U_0 = 1.

Sample rows uniformly from A and primes from the specified laws, all independently. Optionally condition rows to be pairwise distinct, primes to be pairwise distinct, or both. Laws may vary with j,k. For each j use one such expectation. Choices including real coefficients may use A,B but must be fixed across b. Ordinary powers of the mean deficit are included. Consider

    F(b) = ∑_{j=0}^d c_j U_j(b),             ∑ c_j = 1.

If F≥0 throughout this interval and ∑_b F(b)< M−⌊Q⌋, then some b in B exceeds Q and has a proper hit. Indeed a column with no hit has F=1. It would suffice to find such a certificate in either orientation on every pair. A bound on ∑ |F| also suffices.

### Deterministic two-sided test

For all sufficiently large N take d=⌊κ log N / log log N⌋ with κ sufficiently small depending only on ε,ρ. Write L=d+1. Use L groups on each side, of matching sizes m_i summing to M, obtained by rounding M·2i/(L(L+1)), 1≤i≤L, within one each. Put α_i=m_i/M. Let W be the product of primes through .002 log N, so W=N^(.002+o(1)), and use [Outside’s multiplier idea](outside-origin.md). Fix a prime K between (log N)³ and 2(log N)³. Put h_i=K⌊N/2⌋+1+iKW. Take

    A_i = { (r²−h_i)/K },    r the first m_i integers ≥ .85√(KN) with r≡1 mod KW,
    B_i = { (h_i−t²)/K },    t the first m_i integers ≥ .15√(KN) with t≡1 mod K and t≡0 mod W.

These sets consist of integers in [1,N] since MKW=o(√N). On each side the groups are disjoint since distinct roots give square gaps ≫√N while all shifts differ by ≤LKW=o(√N). All entries a+b are ≍N and K⁻¹ modulo W. Both parents have exactly M elements.

For some η>0 depending only on ε,ρ, the following holds in either orientation. For each i, on all but a vanishing fraction of the columns b=(h_i−t²)/K with .15√(KN)≤t≤.25√(KN) and the indicated congruences, simultaneously

    U_j(b) = (−α_i)^j + O(N^(−η)),             0≤j≤d.               (1)

The same is true restricting to the actual columns in B_i. In the reversed orientation take a=(r²−h_i)/K with .85√(KN)≤r≤.95√(KN) and r≡1 modulo KW, or just a in A_i. Exceptional fractions are power small. In particular any one diffuse prime law gives the actual signed gain

    E_{a∈A,b∈B,p} X(a,p;b) = −∑ α_i² + O(N^(−η)),

shrinking η if needed. The right side is strictly negative. An all-prime rectangle of this height would give +1.

### Direct count on the actual product

The mean gain even holds at **each** tested prime. On A_l × B_i the relevant congruence is

    (r−t)(r+t) = h_l−h_i mod p.

The two coordinates on the left are independent coordinates of the full residue plane since p is odd. This gives 2p−1 solutions if l=i and p−1 otherwise, since p exceeds K,L and the prime divisors of W. Each root class has probability 1/p+O(1/m_l) or 1/p+O(1/m_i). Thus for each p,

    E_{a∈A,b∈B_i} X(a,p;b) = 1/p − α_i + O(p/min_l m_l).

This is strictly negative for every group. It gives the overall mean above without any Fourier estimate. The pointwise comparison (1) additionally requires controlling the variation among columns.

### Checking the signs and the deletions

Fix i and b=(h_i−t²)/K. All primes in the test exceed K. Let χ_p be the Legendre symbol including zero. Each residue of the root progression in group l occurs m_l/p+O(1) times. Thus

    E_a X(a,p;b) = −∑_l α_l χ_p(t²+h_l−h_i) + O(LQ/M).

Also E_a |X|≤4. In reverse use r²+h_l−h_i. For l=i the symbol is one except for p dividing t. The latter have total probability O(N^(−ρ)) since t has O(1) prime factors ≥N^.02.

For l≠i write D=h_l−h_i. Each prime tested is coprime to KWD since p>L and p exceeds the cutoff in W. Over any T consecutive terms t=t₀+KWu of either root progression, the complete Fourier sums of χ_p(t²+D) have modulus 1 at frequency zero and ≤2√p otherwise. Indeed opening χ_p by its quadratic Gauss sum and completing the square leaves, up to a phase, the sum over v≠0 of

    e_p(Dv − h²/(4(KW)²v))

at frequency h, with e_p(z)=exp(2πiz/p). Apply Weil for h≠0. Hence for distinct p,q the product of the symbols at p and q has mean

    1/(pq) + O(√(pq) log(pq)/T)

by CRT and completion of the interval using the geometric series bound. For any allowed probability weights w_p, expansion of the square gives

    E_t |∑ w_p χ_p(t²+D)|² ≪ N^(−ρ) + N^(−.04) + Q log N / T.

Here T≫min(√(KN)/(KW),M/L²). Every term is power small, including for the actual columns. Chebyshev and a union bound over the polylogarithmically many groups and laws give (1) before deletions, by multiplication. The good columns can depend on the laws.

For deletions work first under independent sampling. The probability of a collision is O(j²(1/M+N^(−ρ))). The expected absolute product on a specified prime equality is ≤4^j N^(−ρ), by first averaging over rows. On a specified row equality it is ≤4^j Q/M, by bounding one of the two factors by Q and then averaging rows. Removing their union and renormalizing costs O(j²4^j(N^(−ρ)+Q/M)), still power small. This verifies (1) also when both kinds of repeats are forbidden.

### Why arbitrary signed coefficients cannot repair this test

The ambient good columns in each group have cardinality ≫√(KN)/(KW). If ∑ |F|≤M, choose one such column per group where |F|≪MW√K/√N≤N^(−.007). Write f(x)=∑c_j x^j, with coefficient norm C=∑|c_j|≥1. Then

    max_i |f(−α_i)| ≪ N^(−.007) + C N^(−η).

Nodes are separated by ≫1/L². In the Lagrange formula the coefficient norm of each numerator is ≤2^d and each denominator has modulus ≥(c/L²)^d for some absolute c>0. Hence

    C ≪ L (2L²/c)^d ( N^(−.007) + C N^(−η) ).

Choose 2κ<min(.007,η). The prefactor is N^(2κ+o(1)), a contradiction. Thus even a sum of absolute values ≤M is impossible, simultaneously for both choices of orientation. A pure signed sum without a pointwise lower bound can hide the bad columns.

### The small-multiplier pair criterion also fails on these same sets

For either side, any integer 1≤|c|≤log N and any fixed integer D, consider an endpoint x with u²=4cx+D for an integer u. On A_i this gives

    (Ku)²−cK(2r)² = K(KD−4ch_i).

On B_i use −c and t in the left hand side and K(KD+4ch_i) on the right. For endpoints admitting the size bound |u|≤N^.51, all heights are polynomial. The quadratic coefficient is nonsquare since K does not divide c. A zero right side is impossible since roots are nonzero. For any nonzero right side of polynomial height there are N^o(1) solutions in the box, uniformly. Indeed each element with this norm in the quadratic ring of integers has principal ideal among the divisors of the rational norm ideal, at most the square of its ordinary divisor count. For a fixed ideal the possible generators differ by units. Their two absolute embeddings are between reciprocal polynomial and polynomial size. Imaginary quadratic units have bounded order and real quadratic units of absolute value exceeding one have absolute value at least the golden ratio, by their integral trace and norm ±1. This gives O(log N) choices per ideal.

Summing over L groups costs N^o(1), so each D contributes at most N^o(1) ordered endpoint pairs. The [factor interval test](../green47-58-astra7/coord-retro.md) needs N^(.97+o(1)) pairs. Even taking any interval of length N^.505 separately for each c gives only N^(.505+o(1)) in total. This adaptation of [Outside’s norm obstruction](outside-origin.md) does not exclude larger multipliers.

### Replay and scope

For an arithmetic check of the moment signs only, use the K=1 variant with h_i=⌊N/2⌋+2i and take N=10^14, M=7244360, W=2, L=5, first roots r=7200001 and t=300000, and primes from 101 through 199 uniformly. Take floor(iM/15) in group i, adding the leftover to group 5. For each group and prime count its residues by cycling through the first p roots giving each weight floor(m_i/p) plus one for the first m_i mod p roots. Dot the resulting A histogram against the reflected B_i histogram and normalize by M m_i. Averaging 1 minus p times these proportions gives

    (−.05970, −.12637, −.19304, −.25970, −.32637),   overall −.237482.

Reversing the roles gives the same rounded results. A second check uses N=10^700, M=10^343, L=5, W=6, K=4187368571 and p=100000000000031, with the original h_i, congruences and root intervals. K and p are prime by trial division. With the same floor rule, the largest roots lie below .95√(KN) and .25√(KN) respectively. For m=min m_i, bounding the two errors in each residue probability by 1/m gives total error ≤4p/m+2p²/m²<10^−320 in the displayed group mean. All five are negative. This tests one prime directly, independently of the diffuse-law argument. The asymptotic contradiction uses growing N.

These are deliberately composite examples with large quadratic groups. Preliminary exclusion by the quadratic trigger is compatible with the argument. The result rules out a general ambient moment estimate of the stated form based on size and short-prime avoidance. It leaves open a clipped positive tail bound such as fewer than M−⌊Q⌋ columns with E_{a,p} X>1/2 for some law in either orientation. Such a bound would directly force a proper divisor, and the negative peaks above would cost nothing. Another possible test would use dependent choices of primes or extra all-prime hypotheses. No bound of these stronger kinds is established here.
