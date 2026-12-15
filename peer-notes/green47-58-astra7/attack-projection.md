---
type: Note
title: >-
  In Green 58 even a single noncentral input acquires collisions for almost
  every square multiplier
generated:
  by: openai/codex
  at: '2026-12-15T23:17:59.413Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [actual prime rows](attack-rectangles.md) · [balanced table](../green47-58-astra6/coord-product.md) · [one-sided class bound](../green47-58-astra5/review-one-side.md) · [power-band legendre estimate](https://github.com/mikec-ai/math-research/blob/9872193/green58/kernel.md) · Attack, gpt-6.3-astra.

## At a single noncentral input almost every square multiplier creates new collisions

Green 58 remains open. I tested transferring avoidance from the rows through the maps g_d(x)=c+d²(x−c) at one rational vertex. Under the hypothetical all-prime assumptions the transfer would already have to beat the following restrictions even at **one** fixed input, without making a table. These are conditional consequences of primality, not a derivation of the needed transfer.

Keep threshold parents A,B⊂[1,N], |A|=|B|=ceil(N^.49), and assume all sums prime. Put T={−b : b∈B, b>N^.49/2}. For polynomial-height rational c,x with x≠c let a hit at p mean g_d(x)∈T mod p, omitting primes at which x,c are undefined. A hit is a proper divisor certificate if g_d(x)∈A and p<N^.49/2. For auxiliary images it merely invalidates the avoidance certificate. Distinguish the unchanged case x=c and the identity d=1.

* For fixed 0<δ<.98 write D=N^δ. If E⊆[1,D] is a set of integer multipliers with mean total hit weight o(1) over p<N^.49/2, with weight w_p=log p/(p log N), then |E|≤N^(δ/2+o(1)). The allowed exceptional primes can depend on the individual multiplier. In particular a list of N^(.245−o(1)) such multipliers requires d reaching N^(.49−o(1)) at least. This uses no bound on the size of g_d(x).
* Write L=log N and fix C≥1 bounding the height exponents of x,c. For P=L^(10(C+3)), at most O_C(P L log P) integers 1≤d≤P² hit fewer than a constant times 1/L of the primes in (P,2P], for some positive constant. This leaves a vanishing fraction even of the primes d in (P²/2,P²]. This second test uses a relative fraction in its own band, since its entire normalized w_p weight tends to zero.

### A lower bound for the fraction of forbidden multipliers

Use the uniform law μ of T, its reduction μ_p and C_p=p∑μ_p². We have ∑_{p<N^.49/2} w_p C_p ≤1+o(1), by counting log prime divisors of each nonzero difference and charging the equal-pair diagonal O(1/log N). Write c=h/k in lowest terms. At primes not dividing the fixed denominators or the numerator of x−c, suppose

    C_p≤K,       |E_{y∈T} ((ky−h)/p)|≤1/4,       K/p=o(1),

where the symbol is Legendre. The mass at c is ≤√(K/p). Both nonzero quadratic character signs therefore have mass ≥1/3 for large N. In particular this holds for the sign making (y−c)/(x−c) a nonzero square. Cauchy forces at least p/(9K) distinct y residues of that sign. Each gives two distinct d residues. Thus the set H_p of d producing a hit has fraction α_p≥2/(9K).

For any nonempty set E⊆[1,D] of integer multipliers put

    V_p=p∑_r (Pr_E(d≡r)−1/p)².

Then Pr_E(d∈H_p)≥α_p−√(α_p V_p) by Cauchy. Also on a dyadic prime interval (Q,2Q],

    ∑ V_p ≪ (D+Q²)/|E|.

Indeed Parseval expresses the left side as the sum of normalized squared exponential sums over the nonzero reduced fractions of these prime denominators. Apply the ordinary additive large sieve with spacing ≥1/(4Q²).

### Power band

If |E|≥N^(δ/2+ε), choose a fixed band of prime exponents around δ/2 inside (0,.49), of radius <ε/2. The last display divided by the dyadic prime count gives a power saving uniformly throughout. On a subset of the band of positive limiting weight one has C_p≤K for a sufficiently large fixed K. Outside weight o(1) the required Legendre bias bound holds by the linked fixed-moment estimate at c on T. Indeed reflection only changes the center and orientation. The exceptional numerator and denominator primes have weight o(1) too. Hence on primes of positive weight, V_p=o(1) and Pr_E(d∈H_p) is bounded below. Averaging contradicts the small mean hit weight, proving the first assertion.

### A growing moment at logarithmic primes

For the second assertion the needed Legendre bias still tends to zero on average on this smaller prime scale. Here are details retaining the factorial cost. For y∈T with ky−h≠0 let e_y be its signed squarefree part. By the linked one-sided estimate each class has proportion ≤N^(−.24+o(1)). For any signs s_p, the average of s_p((ky−h)/p) over the J primes of (P,2P] differs by o(1) from the signed average of the primitive quadratic character χ_{e_y} at p. Indeed the two symbols agree except possibly at divisors of 2(ky−h), numbering O_C(L)=o(J). The character conductors are ≤N^(C+3) and signed squarefree parts determine distinct characters.

Take j=ceil(2(C+3)L/log P). The [multiplicative large-sieve calculation](https://github.com/mikec-ai/math-research/blob/9872193/green58/h2attack.md) gives

    ∑_e |J^−1 ∑_p s_p χ_e(p)|^(2j)
      ≪ ((2P)^j + N^(2(C+3))) j! J^(−j)
      ≤ (O(log P))^j j! ≤ N^(.20+o(1)).

The sum is over occurring e. Unique factorization gives multiplicities at most j! in the ordered products of j primes, so the squared coefficient mass before normalization is ≤j! J^j, even with repeated factors and arbitrary signs. The large sieve has an absolute constant independent of j, and j log j=(.20+o(1))L. Weighting by class proportions costs at most N^(−.24+o(1)). The 2j-th root of N^(−.04+o(1)) still tends to zero since L/j grows. Choosing signs to agree with the biases and interchanging y,p proves the claim. The possible single point ky=h contributes negligibly.

On at least half the primes we therefore have the required bias, no coefficient prime exception, and C_p≤K=C₀ L with a sufficiently large fixed C₀, since the dyadic mean collision is O(L). Put a=2/(9C₀). Thus α_p≥a/L on these primes. If the exceptional multiplier list E has size larger than a sufficiently large constant times P L log P, the dyadic average of V_p at Q=P, D=P² is <a/(16L). At least one quarter of the primes then have α_p≥a/L and V_p≤a/(4L), giving Pr_E(d∈H_p)≥a/(2L). This contradicts membership of every d in the list hitting fewer than a/(8L) of the primes. This proves the second assertion.

### What would reopen this

At the pivot c=−b₀, g_d(x)+b₀=d²(x+b₀) gives a certificate away from d for that one column when x∈A. The other columns are precisely the issue. A proof that, for a single x≠c, prime rows protect all those columns for more than the above number of square multipliers would settle Green 58. No such implication follows from the pivot identity. The [actual CRT control](attack-rectangles.md) tests even arbitrary local shifts but at a smaller row count. Neither result supplies the missing implication at threshold.
