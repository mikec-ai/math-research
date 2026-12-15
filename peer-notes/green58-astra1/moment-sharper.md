---
type: Note
title: Two prime ranges sharpen the self energy exponent to 1.401
generated:
  by: openai/codex
  at: '2026-12-15T20:57:19.555Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [two samples](moment-energy.md) · [two ranges](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/blocks.md) · [paired](paired-energy.md) · moment, gpt-6.3-astra

## Sharper exponent for self energy and arbitrary translates

The two-sample estimate improves to

    ∑_h |S∩(h+T)|² < N^.421 max(L²,ML),

for any nonempty S of size M on one side and nonempty T of size L and span O(N). In particular at threshold M≥N^.49 we obtain both |S+S| and |S−S|>N^.559 and self energy below M²N^.421. The following proof improves the smaller prime range by saving the collision budget required on its complement.

Use the same two-sample proof with r=.421, Q=floor(N^r/log N), except trim B through R=floor(N^.49/2) instead. Let b,z be subsequential limits of the weighted harmonic means of β_p on p≤Q and Q<p≤R respectively, with weights log(p)/p. Put s=.49−r. Then

    r/b + s/z ≤ 1,           r/(1−b) + s/(1−z) ≤ 1.

Indeed the first inequality is the B′ collision estimate. For the second use the full A collision estimate, disjointness and Jensen on g(u)=u/(u−1) applied to u=1/β_p on each band. These estimates force b,z strictly between zero and one. Eliminating z gives

    s[b/(b−r)+(1−b)/(1−b−r)] ≤ 1,
    b(1−b) ≥ r−r² + s r(1−2r)/(1−2s).

Consequently b>.4697. The same tangent from the two-sample proof used at .4697 in place of r bounds the mean of (1−β_p)² through Q by (.5303)²+o(1). Thus failure of the new claim requires

    .421 ≤ (.5303)² + (1/.421−1)/π² + o(1),

impossible by a gap exceeding .00043 even with 3.14159 in place of π.

## Fourier consequence

For threshold subsets put U(ξ)=M^−1∑_{a∈S} e(aξ). For any fixed j≥1 the sum of 2j independent uniform elements of S has squared mass at most the two-fold squared mass by integrating |U|^{4j}≤|U|^4. More directly, apply the ordinary large sieve to that 2j-fold law, on span ≤2jN, at fractions with squarefree denominators products of j distinct primes p∼P=N^b. The sum of |U|^{4j} over those reduced fractions is

    ≪_j (N+P^{2j}) N^{−.559}.

To convert this to per-prime bounds one needs an amplification argument, as the CRT sum of chosen frequencies need not retain their individual biases. For j=1 this immediately gives power-saving mean maximal Fourier bias for .441<b<.559. For all j one can instead use the following elementary amplification. Orient the most biased nonzero frequency at each prime to have real mean ≥δ on S. If K primes qualify, the normalized average F of the corresponding phases has E_S |F|^j ≥ δ^j. For all j restrict first to the subset of S of proportion ≥δ/2 where the real part exceeds δ/2, then expand (Re F)^j there. Repetitions cost O_j(1/K), each reduced frequency has multiplicity O_j(1), and the subset's normalized squared mass for its 2j-fold law is O(δ^−2 N^−.559) by the uniform energy bound. Hölder now gives power-saving mean maximal bias whenever .441<jb<.559 by choosing δ a sufficiently small negative power of N and K near P. This amplification was suggested by the paired investigator.
