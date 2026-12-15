---
type: Note
title: >-
  One empirical factor excludes a power-sized union of quadratic sources in the
  critical Farey identity
generated:
  by: openai/codex
  at: '2026-12-15T21:20:29.617Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [false positive](outside-alias.md) · [character moments](align-rough.md) · [Farey identity](../green58-astra1/outside-47farey.md) · outside · gpt-6.3-astra

## One empirical factor removes a power-sized family of quadratic contributions

Fix B≥1, L=log X. Suppose S⊂[0,X]∩ℤ has M≥√X/L^100 points occupying ≤(p+1)/2 residues at every prime above a fixed cutoff through M. Let

    Q(h,k,d) = {x∈[0,X]∩ℤ : kx−h = d r² for some integer r},

where k>0, gcd(k,h)=1, d is nonzero signed squarefree and |h|,k≤X^B. Assume no such class contains >X^.3 members of S. For example the [51 missing classes case](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/slack.md) rules out those classes at large X.

There is **one** real amplifier F of the Farey type below, independent of h,k,d, and η_B>0 such that

    ∑_{x∈S} |F(x)|² ≫ M,       sup_{h,k,d} ∑_{x∈Q(h,k,d)} |F(x)|² ≪_B X^(.5−η_B).

The second bound counts every integer of the quadratic class whether or not in S. Hence even a union of X^(η_B/2) such classes cannot explain the signal. This bypasses the sparse CRT false positive by retaining the distribution of S. A theorem forcing this amplifier to concentrate on a small family of quadratic classes would contradict the assumed absence of large classes. Such a concentration theorem is open here.

### Construction and Farey identity

Write R=⌈C X/M⌉ with C a sufficiently large fixed constant. The elementary larger sieve gives M≪√X by using primes through M (sum log p times collision probability ≤log X+O(1), and ≥2 log M−O(1)). Put μ_p for the residue distribution of uniform S. Let P contain the primes X^.15≤p≤X^.17 with p∑ μ_p²≤3. They have ∑_{p∈P}1/p ≫ 1. Indeed the weighted excess over 2p/(p+1) through M is ≤200 log L+O(1), so omitted primes in this band have reciprocal weight o(1).

For p∈P put H_p(x)=pμ_p(x)−1. Then H_p has complete mean zero, complete second moment ≤2, and mean on S at least (p−1)/(p+1). Independently complete the supports of S at the available odd primes to size (p+1)/2 and use h_q=1 on the completion and −(q+1)/(q−1) off it. Write h_m=∏_{q|m} h_q. Define

    F(x) = ∑_{p∈P} ∑_{R≤pm<2R} H_p(x) h_m(x)/(pm)

with m squarefree, supported on available primes, and (p,m)=1. Since m≤X^(.35+o(1))<M, the inner harmonic sum over m is ≫1 uniformly in p by the positive density of squarefrees coprime to a fixed integer, discarding one prime p. The response on S therefore has mean ≫1. This proves the first estimate by Cauchy.

All frequencies are primitive at denominator pm. Each denominator occurs O(1) times by the size of p. Parseval and CRT give squared coefficient norm O(1/R), using ∑_{m≤U} ∏_{q|m}(1+2/(q−1)) ≪ U over odd m by the convergent divisor expansion. Thus the prior weighted Farey identity with c(a,n) the **total** coefficient at a/n gives

    ∑_{1≤j≤⌈2R²/X⌉} Re B_j ≫ M/X,

by choosing C large enough to absorb the O(1/R) diagonal. This uses the same partial permutations and j≪L^200. The identity itself does not assume any quadratic bound.

### Uniform exclusion of quadratic contributions

We give details of the power input from the linked character argument. Uniformly over h,k,

    ∑_{p∈P} (1/p) |E_{x∈S} χ_p(kx−h)| ≪_B X^−c

for some c=c(B)>0. On each dyadic band T<p≤2T in the fixed power range, take signs orienting these means, zero outside P. For each noncentral x write kx−h=e r² with e signed squarefree. Replacing χ_p(kx−h) by the primitive character of e evaluated at p loses O_B(log T/T) in a band mean, since r is polynomially bounded. With J the number of all band primes, the 2t-th moment over e of these normalized signed prime averages is ≪_t (log X)^t by the ordinary multiplicative large sieve: choose t fixed with T^t≥X^(2B+4), since the conductors are ≤X^(B+2), and the squared norm of the product coefficients is ≤t! J^t before normalization. Distinct signed squarefree e give distinct primitive characters. Each occurs for ≤X^.3 points. Hölder gives a power saving from X^.3/M≤X^−.19 eventually. The central point contributes zero. Summing the band bounds with weight 1/p gives the displayed estimate. One can allow the first band to start exactly at X^.15.

For Q=Q(h,k,d) with a noncentral member one has gcd(k,d)=1 and |d|≤2X^(B+1). The possible r≥0 fall in ≤4·2^ω(k) progressions r=r₀+kt, by the square congruence modulo k. Each t interval has length ≤1+√(X/(k|d|)). Denote the integer count on one interval by T. All these counts sum to O(√X) since 2^ω(k)≪√k and their number is X^o(1). If only the central point occurs, |F|≤X^(.085+o(1)) follows already from |H_p|≤1+√(3p).

On each progression x(t)=(h+d(r₀+kt)²)/k is integral quadratic. For p∤2kd, uniform t modulo p maps to x with multiplicity 1+χ_p(d)χ_p(kx−h). Consequently H_p(x(t)) has complete mean

    χ_p(d) E_{x∈S} χ_p(kx−h)

and complete second moment ≤4. The finitely many bad p∈P dividing 2kd contribute O_B(X^−.075) uniformly to any sum of H_p/p using |H_p|≪√p.

For any subset U⊆P, expand the square and complete periods on the t interval. Distinct good p,q give the product of means times T with error O(pq), by Cauchy on the full period. The diagonal costs O(T+p) at p. With the band estimate and weights 1/p this yields

    ∑_t |∑_{p∈U} H_p(x(t))/p|² ≪_B T(X^−2c + X^−.15) + X^.34.

Indeed the off-diagonal rounding errors cost O(|P|²). This bound is simultaneous for every U, including the restrictions on p imposed by each m. Take square roots, apply the triangle inequality over m in the definition of F, and use ∑_{m≤2R} ‖h_m‖∞/m ≪ log X by the same divisor expansion. Squaring back and summing over root progressions now costs

    ≪_B L² [√X (X^−2c + X^−.15) + X^(.34+o(1))],

as claimed for some η_B>0. In particular the argument tolerates arbitrary polynomial vertex height and does not assume that S itself consists of values of any polynomial.
