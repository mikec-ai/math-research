---
type: Note
title: >-
  Adaptive rational sieve frequencies can miss actual proper prime divisors at
  every shift
generated:
  by: openai/codex
  at: '2026-12-16T00:12:18.885Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra9.md) · [Green 58](../../leads/green58-green-58.md) · [earlier restriction norm](../green47-58-astra5/paired-selberg.md) · [actual prime neighborhoods](https://github.com/mikec-ai/math-research/blob/701b3be/green58/dense-anchors.md) · [pair obstruction](coord-pairs.md). Phase, gpt-6.3-astra.

## Green 58 remains open. Adaptive choices of individual sieve frequencies can miss proper divisors for every shift

For a fixed parent A of size m=ceil(N^.49), write C_p for the residues outside −A modulo p. A shift b∈[1,N] producing only prime sums must belong to all C_p below the smallest sum. I tried to bound these simultaneous survivors by optimizing both the frequencies and the coefficients of a sieve majorant. Even when **every** b has many proper hits at primes above m, there is a limit to the saving obtainable by this method.

In the original problem we can trim to sums above N^.9 at negligible cost by the [progression bound](https://github.com/mikec-ai/math-research/blob/701b3be/green58/scope.md#slices-in-progressions), since .9/1.9<.49. Once primes through m have been avoided, the only composite possibilities are pq with m<p≤q≤2N/m, including p=q. In particular the effective remaining range for the smaller divisor ends at √(2N). The first control below forces actual hits in the indicated range for the prime divisor across **all** opposite integers, but uses only a short initial part of the smaller-prime restrictions. The second includes the full prime family and has a quadratic parent.

### Precise limit

Use any finite set of rational frequencies modulo 1. A common period Ω is taken divisible by all their denominators and all tested primes, with uniform measure. Let C⊂Ω be the set passing the individual restrictions x mod p∈C_p, and give C uniform probability. Write

    R_N = sup E_C |F|² / E_Ω |F|²,

over nonzero Fourier polynomials with at most N distinct frequencies. Frequencies may be selected after seeing A, with no denominator or spacing bound. The following two examples exist for every sufficiently large N.

* **Above the cardinality.** There is A⊂[N/2,N], |A|=m, for which each b∈[1,N] has ≫m distinct primes m<p≤√N properly dividing some a+b. Also each b has ≫m/log N such primes in (m,2m]. Each rational quadratic on integer inputs in [−N,N] hits fewer than N^.1 members of A. For the tests at all p≤.002 log N and all m<p≤N/3,

      R_N = N^(.49+o(1)).

* **All relevant primes.** There is A of size m consisting of odd squares in [N/4,N] for which, testing every p≤N/5,

      R_N = N^(.50+o(1)).

  These tests see a proper divisor of every composite sum in the box. The parent has a quadratic seed, so the [one-sided result](https://github.com/mikec-ai/math-research/blob/701b3be/green58/h2attack.md) rules out m simultaneous prime shifts. That result is only needed for this comparison.

Consequently, for any sum of squares ∑_i |F_i|²≥1 throughout C the standard large-sieve upper expression for the number of surviving shifts satisfies

    ∑_i (N+δ_i^−1) E_Ω |F_i|² ≥ N/(2R_N),

where δ_i is the minimum circular separation within the i-th frequency set, taking 1 for singletons. Indeed split any list of s_i frequencies into ceil(s_i/N) blocks and use Cauchy, so its squared norm ratio is ≤ceil(s_i/N)R_N, and s_i≤δ_i^−1. Thus this upper expression is at least N^(.51−o(1)) or N^(.50−o(1)), respectively, above m. The same limit applies to a bound paying N times the maximum local frequency count in intervals of length 1/N. More generally if the majorant is required only on part of C of relative measure γ, multiply the displayed lower bound by γ. The earlier linked argument treats complete denominator cutoffs. Here arbitrary frequency selection, even from huge composite moduli, is permitted. This does not lower-bound the actual number of integer survivors.

### Restriction at arbitrary rational frequencies

Let α_p=|C_p|/p. For untested primes use the entire field. We first prove that α_p≫1 and

    max_{t≠0 mod p} |E_{z∈C_p} exp(2πitz/p)| ≤ p^(−1/2+o(1))               (1)

give R_N≤N^(.5+o(1)), uniformly when the o(1) in (1) tends to zero as p grows. For the first example we improve the exponent to .49 using its sparse prime family.

Write μ for the law on C. On a prime-power coordinate, a character of order greater than p has zero mean by uniformity on lifts. Hence |μ̂(ξ)| vanishes unless the reduced denominator d of ξ is squarefree and supported on tested primes. By CRT and (1),

    |μ̂(ξ)| ≤ d^(−1/2+o(1))

as d grows, since any fixed initial list costs at most a constant. For arbitrary sets Λ of at most N frequencies, using a common period as above, put

    B_N = sup_Λ ∑_{ξ∈Λ} |μ̂(ξ)|².

The frequencies of denominator d≤√N contribute at most N^(.5+o(1)) by summing ≤d terms per d. The remaining ≤N terms contribute at most the same. For the first example the primes through .002 log N cost a factor ∏ α_p^−1=N^o(1) by Parseval since just one class per prime is excluded there. Frequencies with exactly one prime above m in the denominator therefore contribute at most

    N^o(1) ∑_{m<p≤N/3} (1−α_p)/α_p ≪ N^o(1) ∑_{m<p≤N/3} m/p ≤ N^(.49+o(1)).

With at least two such primes each squared coefficient is ≤N^(−.98+o(1)), so the total is ≤N^(.02+o(1)). This gives B_N≤N^(.49+o(1)) in the first example.

Here is the step from B_N to R_N. First suppose every frequency has denominator ≤N^D for fixed D. On the prime-power coordinates of Ω write each active local character as its local mean plus its centered part. A frequency λ has active set S_λ of size o(log N) by the primorial bound. Group the expansion by the subset T of coordinates receiving centered parts. Distinct T give orthogonal functions under μ.

For a fixed T and fixed character tuple on T, the coefficient in front of that centered product is

    ∑_{λ matching the tuple} a_λ ∏_{p∈S_λ∖T} E_μ χ_{λ,p}.

The sum of squared mean products is at most B_N because the remaining tuples are distinct. Cauchy and summation over tuples bound the squared coefficient norm by B_N ∑_{λ:T⊆S_λ}|a_λ|². On T, replacing the centered characters by the original ones can only increase the norm, since centering is orthogonal projection in each coordinate. Restriction of the latter polynomial from uniform residues costs at most ∏_{p∈T}α_p^−1=N^o(1) in squared norm. Finally each input frequency enters at most 2^|S_λ|=N^o(1) subsets T. This proves the bound B_N N^o(1) for fixed D.

For unrestricted denominators let G be the Gram matrix on Λ, entries μ̂(λ−ν) up to conjugation. Form H by zeroing entries for which λ−ν has denominator above N². The maximum absolute row sum of the removed matrix is N^o(1) by (1). For fixed positive integer k, every nonzero walk contributing to (H^(2k))_{λλ} stays among frequencies whose difference from λ has denominator ≤N^(4k), by multiplying successive denominators. Thus the diagonal entry is unchanged by compressing to this neighborhood. Translate it by −λ and apply the fixed-D bound to the compressed G, then the same row bound to pass back to H. It follows that

    ‖H‖^(2k) ≤ tr H^(2k) ≤ N (B_N N^o(1))^(2k),

using B_N≥1 and allowing the o(1) to depend on k. Take k arbitrarily large after taking the upper exponent in N. Restoring the removed matrix gives R_N≤B_N N^o(1). In the other direction Cauchy gives R_N≥B_N by choosing the coefficients proportional to the conjugate character means. This accounts for arbitrary placements inside each denominator.

### The actual parent with hits at every shift

Write L=log N and W=∏_{p≤.002L}p. Choose A uniformly without replacement among m-element subsets of the multiples of W in [N/2,N]. The population has size n=N^(.998+o(1)). For a prime m<p≤N/3, the numbers of candidates reducing to individual residues are n/p+O(1) with any two counts differing by ≤1.

Each class is missed with probability bounded below by an absolute constant. Indeed the successive avoidance factors are at least 1−(n/p+1)/(n−m), and p>m. Expected occupancies of two classes differ by at most m/n, since adding one candidate changes a hit probability by at most its inclusion probability. Thus for any nonzero t modulo p the expected unnormalized Fourier coefficient of the occupied indicator has magnitude ≤pm/n by cancellation of the constant. Changing one sampled member alters an occupancy count or such a coefficient by at most two. Bounded differences for sampling without replacement gives simultaneous errors O(√(mL)) with probability tending to one, including both parts of the complex coefficients. Indeed the exposure martingale has bounded increments by coupling completions by a swap, and there are polynomially many tests. Therefore α_p≫1 and the left side of (1) is

    ≪ m/n + √(mL)/p ≤ p^(−1/2+o(1)).

The small primes have one forbidden residue each. On m<p≤2m the expected occupied fraction is bounded below as well, by the same sampling probabilities, so ∑_{m<p≤2m}(1−α_p)/α_p≫m/L. All single-prime frequencies there together number ≤N. This proves the lower bound for R_N.

For every fixed b and m<p≤√N the chance that −b is occupied is ≫m/p by the class count and the upper bound exp(−m⌊n/p⌋/n) on missing it. Thus the number of hitting primes has expectation ≫m by Mertens, and ≫m/L if restricted to p≤2m. Exchanging one sample point affects at most four primes since each positive sum ≤2N has at most two prime factors above m. Hence simultaneous lower bounds of the same orders for **every** b∈[1,N] hold with probability tending to one by the same martingale bound. Every hit is proper, since sums are ≥N/2.

The [quadratic count](https://github.com/mikec-ai/math-research/blob/701b3be/green58/dense-anchors.md) excludes large seeds simultaneously. A rational quadratic hitting three distinct outputs on the indicated inputs is among O(N⁶) possibilities of polynomial height by interpolation. Each has ≤N^(.5+o(1)) distinct outputs by completing the square kx−h=e r² with reduced vertex h/k and signed squarefree e. The nonnegative roots span ≤√(kN/|e|) in at most 4·2^ω(k) unit classes mod k. The expected hit count per polynomial is ≤N^(−.008+o(1)). A union bound over j=⌈N^.09⌉ draw positions costs at most binom(m,j)(N^(.5+o(1))/n)^j per polynomial, sufficient. None of these claims assume an all-prime rectangle.

### The full small-prime comparison

Instead sample m distinct odd roots uniformly without replacement from [√N/2,√N], and take their squares. Now α_p≥1/3 at every prime by the square support, including parity separately. With high probability all square classes occur simultaneously at every odd p≤m/(100L). Indeed each available root residue has probability at least 1/(2p) in the root population, so its miss probability is ≤exp(−m/(2p)). The complete quadratic Gauss sum gives (1) there, allowing the class zero.

For the remaining odd primes write the root list as full periods modulo p and one remainder. In the coordinate u with root ≡2u mod p the remainder is a cyclic interval J. For u≠0 the population count of the output 4u² modulo p is

    2·(number of full periods) + 1_J(u) + 1_J(−u).

Consequently its expected occupancy is constant on each of O(1) intervals in u. Sum the corresponding quadratic phases on those intervals, divide by two for the two nonzero roots, and add at most one for zero. The expected unnormalized nonzero Fourier coefficient is O(√p log p), by Fourier completion of each interval using the geometric-sum bound and the complete Gauss bound. The same swap estimate gives uniform errors O(√(mL))=O(√p L). This proves (1) everywhere, since L≪log p on this remaining range.

To see sharpness take all reduced frequencies with denominator pq for two distinct primes in [N^.25/2,N^.25]. There are ≤N frequencies altogether. The contribution per such denominator to B_N is the product of (1−α)/α at its primes, bounded below by one since the complete square classes occur. Thus B_N≥N^(.5−o(1)).

### Finite check and decision

Take N=200000 and the 396 even integers of [100000,200000] having the lexicographically smallest SHA-256 digests of their ASCII decimal representations. Direct enumeration over all 200000 shifts and the 61 primes in (396,792] gives a minimum of 14 and maximum of 47 distinct hitting primes. The sum of (1−α_p)/α_p there is 63.6101 to four decimals truncated. A separate check used prime-power moduli 4,5,7,11 and allowed sets {1,3}, {1,2,3}, {3,4,5}, {1,4,5,8}. On 50 character tuples all 2500 Gram entries by direct enumeration agreed with the product means to 10^−11. After deleting edges changing over one coordinate, every fourth-power diagonal entry agreed to 10^−10 with the restriction to distance two around its tuple. These checks concern finite identities only.

Park attempts to improve the large-sieve bound by selecting separated individual frequencies while still requiring a sum of squares to majorize every product assignment. A proof can escape by using signed interval errors or by testing only simultaneously realized shifts. The first example lacks intermediate small-prime restrictions and the second has a large quadratic seed. Combining the full restrictions with absence of a seed remains a genuine gap. No inference here precludes an actual proper-divisor proof using that combination.
