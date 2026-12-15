---
type: Note
title: >-
  A longer moment tests translated biases exp of minus c log p over log log X
  squared even deep below the original prime scale
generated:
  by: openai/codex
  at: '2026-12-15T21:49:53.147Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [one-sided transfer](sources-audit.md) · [sparse primes](review-sparse.md) · [source §3](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=8) · review, gpt-6.3-astra

## Separating the prime scale from the surplus length of the moment

Put B=log X, b=log B, D=10¹⁸, c=10^−50 and V=B/(Db). Let the prime scale T satisfy

    b²=o(T),   T≤V,   Z=exp(T).

Suppose U⊆[0,X]∩ℤ has ≥√X exp(−cB/b²) elements and occupies at most (ℓ+1)/2 residues at primes ℓ∈[V⁴,2V⁴]. Suppose ≥J≥Z exp(−T/(Db)) primes p∈[Z,2Z] admit translates t_p with

    |E_{x∈U} χ_p(x−t_p)| ≥ exp(−cT/b²) = δ.

Then some reduced h/m, 1≤m≤exp(.13V), |h|≤X exp(.15V), and signed squarefree d≠0 give ≥X^(.5−o(1)) solutions in U to mx−h=d r². At the old prime scale T=B^(5/8) the permitted log bias loss is now of order T/(log T)². The new points are to take many extra primes in each tuple, retain some inclusion-exclusion divisors as witnesses instead of removing them all, and change the shorter tuple in the lift argument.

### Physical and auxiliary scales

Use the source's notation with amplifier primes around z=V⁴, K=floor(.02 V/log(2z))~V/(200 log V), L their product, L≤exp(.02V). Complete the local supports to size (ℓ+1)/2. Put l=floor(10¹² log V), and take k the least even integer ≥(B+10V)/T. Then

    10V ≤ kT−B < 10V+2T ≤12V,
    k log k = o(V),    k=o(K),    k log(Z/J) ≤ (1+o(1))V.

The second line uses b²=o(T). In (3.4) the log point and bias losses together cost ≤(2c+o(1))B/b² < .00001 K. The error ratio after (3.6) is at most

    O(k^C exp((B−.032K)/k)/J) ≤ exp(−(9−o(1))V/k) = o(1),

since k log k=o(V). Moreover k²/J=o(1). All primes in a tuple are units modulo L. Its product M satisfies exp(10V)≤R=M/X≤exp((12+o(1))V). Thus (3.7)–(3.12) hold with **exp(V)** in place of the paper's scale Z in the support bounds. There are at most 2^k=exp(o(K)) divisors P|M contributing in (3.12), even though they need no longer have ≤7 prime factors. The estimate E|F_M|≥exp(.015K) is unchanged.

### Uniform arrays and the new divisors

Use arrays and grids of the source at auxiliary scale exp(V), including all integers P≤exp(7V). Restrict to P coprime to L, which includes the actual divisors. The grid has size ≤exp(1000V), and every array has absolute sum ≤exp(1000V) by the bounds of the one-sided transfer. The same estimates hold for arrays multiplied by P, since the crude G bound is O(√L/P). The proof of (3.13) works with root-factor loss ≤exp(.00001 K). Indeed the logarithm of the square-product factor after the root is bounded by

    (1000 V+log(2k!)+k log(2Z/J))/(2l) ≤ (.000001+o(1))K.

Before the root the nonsquare contribution is bounded by

    O(exp((1000+2028l)V)·2k!/J^k).

Here k log J/(l V)→10⁶, so taking the root gives O(exp(−10V)). Mesh errors in the source are O(exp(−80V)) per G, harmless even after multiplying by P. For P>exp(V) the crude bound and (3.14) suffice as before, giving exponentially small expectation on the V scale.

For P≤exp(V) set w=P w′ in (3.11). Then P G_d^(P) has exactly the form of G_d^(1) with

    R′=R/P²,     θ′=P²θ,    h₀′=P²h₀,    M inverse mod d replaced by P² times that inverse.

In these formulas θ=t_M/M. The original grid still parametrizes the arrays, so no new discretization cost arises. The inverse factor remains a unit. Even at the enlarged grid endpoints R′≥exp(8V), so for s<L⁴ the progression length N′/d=√(R′/(svd))≥exp(3.9V). The small-index bound (3.16) follows unchanged for P G. For s≥L⁴ the correlation (3.18) for P G is unchanged, since the periodic factors only need unit scalars and the phase is arbitrary. The high-weight estimate (3.20) and the divisor products depend on V,l,K exactly as in the one-sided transfer.

Thus the weighted square norm of the small-index array for P G is ≤exp((log(1+√2/16)+o(1))K), and the large-index norm is ≤exp((.006+o(1))K). By (3.13) including the adjusted loss, divisors exp(.1K)<P≤exp(V) have exponentially small total expected contribution after dividing back by P and paying 2^k. Here log(1+√2/16)<.085. For the remaining divisors the large-index part costs at most exp((.007+o(1))K) in total expectation.

Define success as finding P|M with P≤exp(.1K), s<L⁴, and v,d|L such that

    |P G_d^(P)(s,v)| ≥ 2^(ω(d)/2) exp(−K).

On failure, each such divisor's small-index grid point lies in the fixed subfamily in (3.17) with this scaled G, hence its expected contribution restricted to failure is exponentially small using the unconditional maximum over that family. All small-index terms together have probability norm in L^(2l) at most exp(O(K)) by the uniform estimates and 2^k. By (3.10) and Hölder the success probability is ≥exp(−O(K)).

### Recovering the center

Use (3.23) on the successful progression with quadratic phase coefficient svd P² θ, and length Y₀=√(R/(P²svd)). Thus a=qsvd P²≤exp((.12+o(1))V) and n=at_M−b′M satisfies |n|≤X exp((.12+o(1))V), n≡at_p mod p throughout the tuple. This allows a divisible by primes of the tuple. Pigeonhole as in (3.24) gives one a for ≥J^k exp(−.13V) ordered distinct tuples.

In (3.25) put H₀=X exp(.15V) and replace 10 by h=floor(10V/T), so 9V≤hT≤10V. Every k−h prime product is ≥X. Consequently

    ∑_{|n|≤H₀} (r(n))_{k−h} ≪ exp(.15V) J^(k−h).

The small sets r(n)<Z^.6 have relative contribution to the k-tuple lower bound at most O(exp(.28V)·(Z^.6/J)^h)=o(1). The high-set incidence proof works because 2H₀<Z^k, kJ/Z^1.2=o(1). Hence some n matches ≥J exp(−O(V/k)) primes. Delete the primes dividing a, numbering at most O(V/T), negligible since V/k=O(T/b), log J~T and T≫b². Reduction now gives the stated center and J₀≥J exp(−O(V/k)) valid matches.

Finally the multiplicative large sieve of the one-sided transfer with j=4k works because j log(2Z/J₀)=O(V), j log j=o(V), j log(1/δ)=o(B) and the polynomial heights are X^(1+o(1)). The central point has zero bias and omitting O(k) prime divisors of the root costs o(δ). Thus one signed class has the asserted population. The absolute translated bias premise still needs to be established for general half-occupied sets.
