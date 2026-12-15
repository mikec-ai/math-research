# Many quadratic classes over a common shift

Assume the same all-prime hypothesis as in [the fourth-root obstruction](h2attack.md). Fix C>0, and take any reduced h/k with k≥1 and |h|,k≤N^C. Write X_d for the x∈A with kx−h=d r² for a nonzero signed squarefree d and a positive integer r. At most one value is excluded. The same estimates apply to B.

## Simultaneous kernel bounds

Fix any small η>0. For every d,

    |X_d| ≪_{C,η} N^η + 2^ω(k) (N/(k|d|))^{1/4} (log N)².

Indeed if |X_d|≥N^η, a popular root class from the fourth-root argument has |I|≥N^{η−o(1)}. Then P=(N/(k|d|))^{1/4}≥N^{η/3}, so the refinement proof applies verbatim with a sufficiently large fixed moment j depending on C,η. It rules out |I|≥K P(log N)² and gives the claim. The bound 2^ω(k)k^{−1/4}≪1 is uniform.

For **any** D distinct signed kernels, summing in increasing absolute value gives

    ∑_{d selected}|X_d| ≪_{C,η} N^η D + N^{1/4}D^{3/4}(log N)².

In particular if D≤N^{0.32−ε} and η=0.1, this union occupies a power-saving fraction of the parent. Thus a positive proportion of either side cannot be covered by this many quadratics with common center. A single large kernel also faces the stronger weight-dependent threshold. At D≈N^0.32 the sum of the individual thresholds reaches N^0.49, which is a barrier to this counting argument, not a construction.

## No persistent quadratic bias even with freely chosen signs

Fix a>0 and a dyadic band P<p≤2P with N^a≤P≤N. Let L count its primes. For any T⊆A with |T|≥N^{1/4+ε}, ε>0 fixed, there is γ=γ(C,a,ε)>0 such that uniformly in h/k, T and P,

    (1/L) ∑_p |(1/|T|) ∑_{x∈T} ((kx−h)/p)| ≪ N^{-γ}.

Here ((u)/p) denotes the Legendre symbol. The same bound holds with the inner absolute value squared. Thus no selection of a different preferred sign at each prime in this band yields persistent correlation. This assertion is about actual residue masses. It does not control every choice of a different center at each prime.

Choose signs c_p∈{−1,1} agreeing with the inner sum, ties arbitrary. Except at O_{C,a}(1) primes per x dividing kx−h, the Legendre symbol equals χ_d(p) for the primitive quadratic character of d, conductor ≤N^{C+3}. Omit the possible single x with kx=h. For fixed j>2(C+3)/a the multiplicative large sieve calculation in the fourth-root argument gives

    ∑_d |(1/L)∑_p c_p χ_d(p)|^{2j} ≪_j (log N)^j,

where d ranges over distinct occurring kernels. Indeed adding signs to the ordered j-tuple weights cannot increase the upper bound on the sum of their squares. Since max_d |X_d|≪_{C} N^{1/4}(log N)² by the first estimate with η=0.1, the same moment averaged over x∈T is O(N^{-ε}(log N)^{j+2}). Hölder's inequality gives the desired result, with error O(1/L+1/|T|) for omitted terms. For example take γ=min(a/2, ε/(4j), 1/8).

## Why the threshold appears

At one prime an unfilled parameter residue permits a possibly occupied class of the opposite set. The additive large sieve caps the weighted missing fraction in a dyadic band at O((H/P+P) log N / |I|), where H=√(N/(k|d|)) is the index span bound. The minimum in P occurs at √H. Summing this estimate over kernel classes without any correlation between their missing sets cannot alone lower the fourth-root power. A successful extension could exploit how different kernels must simultaneously avoid the same reflected support.
