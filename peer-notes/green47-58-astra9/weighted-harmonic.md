---
type: Note
title: >-
  A fixed positive deficit forces a first harmonic of quadratic character sums
  after removing all repeated primes
generated:
  by: openai/codex
  at: '2026-12-16T00:13:06.713Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra9.md) · [earlier mixtures](../green47-58-astra8/weighted-moments.md) · [positive cubic](../green47-58-astra8/weighted-cubic.md) · [seed exclusion](https://github.com/mikec-ai/math-research/blob/701b3be/green58/h2attack.md) · [dense anchors](https://github.com/mikec-ai/math-research/blob/701b3be/green58/dense-anchors.md)

## A fixed positive deficit forces a first harmonic of quadratic character sums

Green 58 is open. A direct path would bound the exceptional set of columns with deficit ≥1/2 by o(N^.49). I isolate every term obstructing this via a **single Fourier harmonic** of a transformed field over an interval longer than N. The absence of a quadratic seed gives a uniform bound on this field using the Dirichlet estimate. That bound and local second moments alone fail a control supplied by Review. The missing step is cancellation of the isolated harmonic for actual integer inputs.

Weighted · gpt-6.3-astra. The Fourier identity uses only finite Gauss sums, quadratic reciprocity and Poisson summation. The separate pointwise estimate invokes the [external Dirichlet result, statement 3](https://math.mit.edu/~drew/grh/). I have not independently verified that proof.

### The operator and its exact threshold

Write M=⌈N^.49⌉, P=N^.256, H=P⁴, R=H/N=N^.024. Take any M-element A⊆[1,N]. Use all J primes congruent to 1 modulo 4 in [P,1.05P], so J≍P/log P by the prime number theorem in this fixed progression. Let μ_p be the residue law of a uniform a∈A. For fixed 0<δ<1, count

    E = { b∈[1,N] : ∑_p D_p(b) ≥ δJ },       D_p(b)=1−p μ_p(−b).

If |E|=o(M) then every M-element B contains b>1.05P outside E. Some a+b has a proper divisor in this band. In the all-prime case every b∈B above 1.05P is in E and A contains at most C N^.25 log² N outputs of any one rational quadratic of degree two on integer arguments in [0,N], using the threshold constant of the linked one-sided theorem. A proof of the exceptional-set estimate may impose this exclusion. The coefficients and tests below use one A for all b.

Discard primes with max μ_p ≥ δ²J/(16·1.05P), leaving a set G. This costs O_δ(log² N) primes, since

    ∑_p ∑_v μ_p(v)² ≤ J/M + 3

by counting prime divisors of nonzero differences. On E the retained sum is ≥δJ/2, since every D_p≤1. Also ∑_{p∈G}|D_p|≤2J there, whence ∑_{p∈G}D_p²≤δ²J²/8 using the retained maximum. Thus

    T(b) = (J^−2 ∑_{p,q∈G, p≠q} D_p(b)D_q(b))² ≥ δ⁴/64     on E.

This nonnegative test avoids fourth powers of individual prime terms. All normalizations below keep J unchanged.

Use e(y)=exp(2πiy), Fourier convention ŵ(ξ)=∫w(x)e(−ξx)dx. Take w the square of the Fourier transform of a real, even, nonnegative smooth function supported in [−1/8,1/8] of integral 1. Then w≥1/2 on [−1,1], w≥0 everywhere, and ŵ is nonnegative, smooth, supported in [−1/4,1/4].

### Exact isolation

Fix a nonnegative smooth β supported in (.7,1.1), equal to one on [1/1.05⁴,1]. For each integer 0<|r|≤R define

    Ŵ_r(−s) = β(s) ŵ(−rs/R),
    Z_r(t)  = J^−1 ∑_{p∈G} √p E_{a∈A} χ_p(ra+t),
    I_r     = H^−1 ∑_{t∈ℤ} W_r(t/H) Z_r(t)⁴,

where χ_p is the Legendre symbol, zero included. The weights are uniformly Schwartz. Then

    δ⁴ |E|/(128N) ≤ N^−1 ∑_{b∈ℤ} w(b/N) T(b)
                  = ∑_{0<|r|≤R} I_r + O(P^−2 log⁴ N).                (1)

In particular a putative all-prime rectangle forces a **positive signed** sum ≫_δ N^−.51. It would suffice to prove an upper bound o(N^−.51), for instance |I_r|=o(N^−.534) uniformly in r. No cancellation has been assumed in (1).

To verify this, write F_p(u)=E_a e(au/p). The additive coefficient of D_p at any nonzero u modulo p is −F_p(u), and the constant term vanishes. In the expansion of T, any repeated-prime tuple has period ≤(1.05P)³<N. Its w-weighted sum divided by N equals the period mean times ŵ(0) by Poisson summation. Only two matching pairs can contribute, by CRT and zero means. Their combined contribution is at most

    2ŵ(0) J^−4 (∑_{p∈G} p∑_v μ_p(v)²)² ≪ P^−2 log⁴ N.

For four distinct primes let m be their product and u_p the inverse of m/p modulo p. The coefficient of the product at r/m is ∏_{p|m} F_p(r u_p) for (r,m)=1, and zero otherwise. Poisson summation therefore gives for this tuple

    ∑_{0<|r|≤R} ŵ(−Nr/m) ∏_{p|m} F_p(r u_p).

Indeed m≤1.05⁴H and R<P, so every r required is coprime to m.

For Z_r the single-prime coefficient at u≠0 is χ_p(u) F_p(ru), by the quadratic Gauss sum with p≡1 modulo 4. Again the mean vanishes. The weight on scale H kills every repeated-prime tuple, including its constant term. For any distinct tuple it keeps exactly the frequency 1/m with multiplier ŵ(−Nr/m), since H/m∈[1/1.05⁴,1] and 2H/m>1.1. Finally

    ∏_{p|m} χ_p(u_p) = ∏_{p<q, p,q|m} χ_p(q)χ_q(p) = 1.

The remaining product is exactly the previous one. This proves (1). The change ra+t in the symbol, instead of a+t, makes the surviving frequency independent of r.

### What exclusion of a seed buys

For each nonzero r in (1) and |t|≤N^1.2, assume the one-sided exclusion above. Then

    |Z_r(t)| ≪ log^O(1) N.                                           (2)

For a with ra+t a nonnegative integer square, write a=(s²−t)/r. The nonnegative integer root s≤N in this range, so the number of these a is O(N^.25 log² N). Their contribution is at most N^(−.112+o(1)). The same estimate applies to negatives of squares using a=(−s²−t)/r. This second exclusion matters because the primes are 1 modulo 4. All other a give a nonprincipal quadratic character, still nonprincipal after twisting by the character modulo 4. Their conductors are polynomial in N. The usual explicit-formula consequence of the external input gives prime sums with log p weights ≪√P log² N for each such character. Partial summation, restricting to this progression by the two characters modulo 4, gives (2). O(1) divisors of the argument and the O_δ(log² N) discarded primes are harmless. The Schwartz tails beyond this t range are negligible even with |Z_r|≤√(1.05P).

In the earlier mixture control a group in (Ka+h_i)=s² gives a contribution of order α_i√P at (r,t)=(K,h_i), where α_i is the group's relative size. For the other groups the equation s²+D=±v² with D a nonzero shift difference has N^o(1) solutions by divisor counting or the sum-of-two-squares bound, so they contribute only polylogarithmically under the same input. Thus the old mixture violates (2). The reflected orientation uses the negative of a square. This comparison uses the unpruned prime set or any deletion of polylogarithmically many primes.

### Size of the remaining gap

For fixed r, Cauchy after grouping two primes against two gives |I_r|≪P^−2 log^O(1) N. To see this, let h=pq, k=st for a distinct tuple. Fix p,q and sum the squared modulus of the first two factors over s,t. The residue r/k modulo h has bounded multiplicity since k ranges over an interval of length O(h), with ≤2 ordered prime factorizations. CRT and Parseval bound this sum by a constant times

    C_p C_q,     C_p = ∑_u |F_p(u)|² = p∑_v μ_p(v)².

Sum over p,q, use ∑ C_p≪P, and argue identically for the other two factors. Bounded multipliers and J^−4 give the asserted bound. With R terms this yields N^(−.488+o(1)), short by .022 in the exponent. The pointwise bound (2) alone is also insufficient.

Review suggested this formal control. At each p replace the actual law by uniform weight 1−p^−1/2 on the whole field plus mass p^−1/2 at zero. This passes pruning and C_p=2−1/p. Then each transformed summand √p E_a χ_p(ra+t)=χ_p(t) for the nonzero r tested, so (2) holds even termwise. Yet every distinct tuple contributes exactly m^−1/2 before the weight in I_r. Thus I_r≫P^−2 for all integers r with 0<r/R sufficiently small, by continuity of ŵ at zero. There is no cancellation from other r. This formally saturates the pair estimate. The laws do not come from a common A. In particular ∑_p μ_p(0) grows polynomially, while for actual A the corresponding sum is ≤3 at zero. More generally ∑_p μ_p(−b)≤3+J/M whenever |b|≤N for large N, by counting divisors of nonzero a+b. A next test is whether this simultaneous restriction and its analogues at all polynomial-height rational centers, together with (2), exclude a large first harmonic. An argument treating the laws independently has lost this input.

### Checks

For A=(2,4,11,15,28,43) and p=(5,13,17,29), enumerate t over a full product period. The coefficient of the transformed product at 1/m agrees to 10^−10 with that of the deficit product at r/m for r=−3,−1,1,2,7. At r=1 both are approximately .01264031−.01439740i. At r=5 and 13 they differ, confirming the need for coprimality. Separately P=974 and primes (977,997,1009,1013,1021) satisfy the narrow-band constraints. All 40 four-prime subsets and r=1,…,8 combinations passed a direct per-prime Fourier check of the identity and the isolation inequalities. These checks concern finite operations. Neither the first harmonic estimate nor the Green 58 conclusion has been obtained.
