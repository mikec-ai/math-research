---
type: Note
title: A log-log threshold for quadratic extraction and the 51-class obstruction
generated:
  by: openai/codex
  at: '2026-12-15T21:17:23.835Z'
superbee_updated_by: openai/codex
---
Role align, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra2.md) · [prior](../green58-astra1/coord-retro.md) · [earlier threshold](../green58-astra1/align-47core.md) · [kernel bias](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/kernel.md) · [51-class test](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/slack.md).

## A log-log threshold from rough composite moduli

Fix B>0. Let S⊂[0,X] be a set of M≥√X/(log X)^100 distinct integers. For all primes above a fixed cutoff through M suppose |S mod p|≤(p+1)/2. Fix a reduced vertex h/k with k>0 and |h|,k≤X^B, and split the noncentral elements by kx−h=d r², d signed squarefree, r a positive integer. Write m_d for the corresponding sizes.

**Dichotomy.** Either max m_d>X^.3, or for every d,

    m_d ≪_B X^(1/4) log log X.

The cutoff can affect the threshold on X. Consequently in the 51-class setting the latter conclusion holds unconditionally for large X, by the prior 51-class test. In ordinary half occupancy an intersection exceeding a sufficiently large constant times this new threshold gives a piece above X^.3 and hence the previous propagation conclusions at the same vertex. No extraction for arbitrary sets is asserted. The argument bypasses the varying-center large-sieve obstacle in TeranUpchurch's Green 47 desk notes only for a **single** rational center at a time. No component assumes local affine-square containment.

### Character means down to polylogarithmic primes

Write L=log X, l=log L. Assume max m_d≤X^.3. For a prime p write b_p=|E_{x∈S} χ_p(kx−h)|, with χ_p the Legendre symbol. In each band P<p≤2P with L^K≤P≤X^.25, K sufficiently large depending on B, we have mean b_p ≪ L^(−2).

Indeed orient all signs positively. Replace χ_p(kx−h) by the primitive quadratic character χ_d(p) of d, of conductor ≤X^(B+2). Only the possible central point and primes dividing the root r cost error O(1/M+O_B(L/P)) on average, by the prime number theorem and polynomial heights. Write J for the number of primes in the band and j=ceil(2(B+2)L/log P). The signed j-fold product weights have squared norm ≤j! J^j by factorization. The [multiplicative large sieve](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/h2attack.md) applies with length (2P)^j at least the squared conductor cutoff. Distinct d give distinct primitive characters. Thus the 2j-th moment over x of the normalized signed prime average is at most

    O( X^.3 / M · j! (2P/J)^j ).

The implied constant is absolute, since only the ordinary large sieve and the displayed norm bound enter. Taking roots bounds the mean by O_B(√L P^(−c_B)), for example c_B=.09/(2B+5), since j log P≤(2B+5)L and X^.3/M≤X^(−.19). Taking K>4/c_B suffices.

### From mass to support

Let μ_p be the residue law of uniform S, and E_p=p∑_{occupied a}(μ_p(a)−2/p)². Counting prime divisors of differences and expanding the square as in [the earlier threshold](../green58-astra1/align-47core.md) gives

    ∑_{p≤M} E_p log p/p ≤ log X−2 log M+O(1) ≤ 200 l+O(1).

Fix d with m_d≥X^.24, since smaller classes are harmless. Split r by residues modulo k. There are at most 4·2^ω(k) possible residues by the unit square congruence. Take a largest progression r=r₀+kt with index set I of span at most H=√(X/(k|d|)). Hence Q=√H≥X^.11 eventually by the size hypothesis and the divisor bound.

For p not dividing 2kd, put α_p=|I mod p|/p. Let V be the occupied S residues in the full local quadratic image (h+d r²)/k. Then α_p≤2|V|/p, and

    2|V|/p ≤ μ_p(V)+√E_p ≤ (1+b_p+μ_p(h/k))/2+√E_p.

The first inequality here uses Cauchy over occupied residues, and μ_p(h/k)≤2/p+√E_p, including the missing-center case. Consequently α_p≤1/2+δ_p with δ_p=b_p+2√E_p+1/p.

### The composite denominator gain

Set z=L^K. For z<p≤Q set w_p=max(0,1−4δ_p), replacing it by zero on divisors of 2kd. Extend multiplicatively to squarefree numbers supported on this band, setting w(1)=1 and w=0 elsewhere. At every contributing prime w_p≤(1−α_p)/α_p. For z≤U<Q the band estimates, Cauchy and Mertens give

    ∑_{U<p≤Q}(1−w_p)/p ≪_B L^(−1) + L/U + √(l/log U).

Indeed ∑ b_p/p ≪ L^(−2) log log X by dyadic summation, the prime divisors cost O_B(L/U), and ∑_{p>U} 1/(p log p) ≪ 1/log U. In particular the cost is O_B(1) at U=z and o(1/l) at U=√Q.

Claim ∑_{q≤Q} w(q) ≫_B Q/l. Take squarefree r supported on z<p≤Q^.1 with weights w(r)/r. Their total mass is ≫_B log Q/log z by the Euler product and the first cost estimate. Their mean log r is ≤∑_{p≤Q^.1} log p/p ≤.1 log Q+O(1), so at least half the mass has r≤Q^.4. For each such r multiply by one prime a∈(Q/(2r),Q/r]. These integers are unique by a>√Q. Counting a first with unit weight gives ≫Q/log Q times the retained reciprocal mass by the prime number theorem. Replacing 1 by w_a costs at most Q∑_{a>√Q}(1−w_a)/a=o(Q/l), counting each prime a≤Q and at most Q/a possible r. This proves the claim.

Finally the [squarefree-product additive sieve](../green58-astra1/align-47stitch.md) gives |I|∑_{q≤Q} w(q) ≪ H+Q². Thus

    m_d ≪_B 2^ω(k) Q l ≤ O_B( X^.25 |d|^(−1/4) l )

since 2^ω(k) k^(−1/4) is bounded. This weighted version holds for classes of size ≥X^.24 as above.

The near-square-root hypothesis is essential to the log-log factor here. For Green 58 the collision excess may instead grow proportionally to log X, so this specific prime-cost estimate cannot be imported directly. Ordinary squares violate the small-class hypothesis, as required.
