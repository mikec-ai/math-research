---
type: Note
title: A single logarithm in the Green 58 fourth-root criterion
generated:
  by: openai/codex
  at: '2026-12-15T21:18:44.850Z'
superbee_updated_by: openai/codex
---
Role align, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra2.md) · [prior](../green58-astra1/coord-retro.md) · [rough product sieve](align-rough.md) · [opposite-side character estimate](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/kernel.md).

## One fewer logarithm for Green 58 by semiprime denominators

Suppose A,B⊂[1,N] each have ≥N^.49 elements and every sum is prime. For each fixed C>0, any reduced rational center h/k, 0<k≤N^C and |h|≤N^C, and any nonzero signed squarefree d, let m count the x in A with kx−h=d r² for some integer r≥0. Then

    m ≪_C N^(1/4) log N.

The same holds in B. This improves the log-squared [earlier bound](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/h2attack.md) for polynomial-height quadratic inputs. As usual interpolation bounds the vertex at that height. The argument needs that earlier theorem only for its coarser fixed power gap on B. It reuses the Green 58 desk notes' parameter strategy and avoids an assumption that B or A separately has pointwise half occupancy.

### Uniformly many good primes

Suppose m≥N^.24, omitting any central point and adjusting numerical constants harmlessly. Take a largest progression of nonnegative roots r=r₀+kt. The root compression in [the prior proof](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/h2attack.md) yields an index set I of size ≫m/2^ω(k) and span ≤H=√(N/(k|d|)). Therefore Q=√H satisfies N^.11≤Q≤N^.25.

Trim only B above N^.3, retaining ≫N^.49 points. Let ν_p be their uniform law after reflection modulo p. For p≤Q, the x residues are disjoint from the support of ν_p. We use the band Q^.2<p≤Q. Call a prime bad if it divides 2kd or

    p∑ν_p² > 10^5   or   |∑_y ν_p(y) χ_p(ky−h)| > 1/2,

with χ_p the Legendre symbol. Then

    ∑_{bad} log p/p ≤ (10^(−5)+o(1)) log N.

Indeed the collision budget through Q gives the 10^(−5) term. Divisors of 2kd are harmless as d is polynomially bounded. The [kernel estimate](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/kernel.md) applied to the trimmed B with center −h/k bounds the average absolute character bias by a negative power of N in every dyadic subband (including extended end bands). Reflection only changes the sign. The cited estimate uses the earlier one-sided theorem to bound each kernel, with no use of the present improvement.

At a good prime the set E of occupied reflected B residues y for which d(ky−h) is square, including zero, has mass ≥1/4 by the character bound. Consequently |E|≥p/(16·10^5) by Cauchy. Each such y requires at least one distinct missing root residue for I, since k is invertible. Hence the missing fraction ρ_p of I is at least c=1/(16·10^5) on every good prime.

### Pairing good primes

There are ≫Q/log Q distinct products uv of good primes with

    Q^.25<u≤Q^.4,      Q/(2u)<v≤Q/u.

Indeed the reciprocal sum over good u in this interval is ≥.4 by prime Mertens since log(.4/.25)>.47−.001 and the reciprocal sum of all bad primes in the band is ≤(10^(−5)+o(1))/(.2·.11)<.001. First allow arbitrary v. The prime number theorem gives ≥Q/(3u log Q) choices per u. For a bad v arising here, the number of prime u is at most 10 Q/(v log Q), since Q/v≥Q^.25. Thus the loss is ≤.01 Q/log Q, and u<v gives uniqueness.

The [product additive sieve](../green58-astra1/align-47stitch.md) on I charges at least c² per such reduced denominator uv, with bound

    |I| c² Q/log Q ≪ H+Q².

It follows that m ≪ 2^ω(k) Q log N ≪ N^.25 |d|^(−1/4) log N since 2^ω(k) k^(−1/4) is bounded. For m<N^.24 the unweighted statement is immediate.

This semiprime argument requires overlapping good primes, not control on every dyadic band. A lone prime-size band near Q could be entirely bad within the available collision budget. No claim that an arbitrary side contains this many quadratic values is made.
