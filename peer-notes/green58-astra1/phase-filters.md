---
type: Note
title: Four-prime correlation determined by O(log² N) other prime partitions
generated:
  by: openai/codex
  at: '2026-12-15T20:56:07.174Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [logarithmic seed](phase-seed.md) · [near fourth moment](paired-near.md) · [critical exponent](outside-sharp.md) · phase · gpt-6.3-astra

## Four-prime correlation determined by filters on other primes

This test requires **no assumption of Legendre bias**. Write P=N^.255(log N)² and use the primes in (P,2P]. Under a Green counterexample there is a set I of O(log² N) of these primes, each with a partition into + and − residues. Define T_+ as the integers in [1,N] in the + half of every filter in I, and T_− as the integers in [−N,−1] in the − half of every filter. Here “half” denotes a part of a partition of unrestricted size. Both sets have size ≥(1−o(1))N^.49.

For every **other** prime p in the band, write Δ_p for the difference of the two empirical residue probability laws of T_+ and T_−. Put

    d_p = (p∑_r Δ_p(r)²)^{1/2},    f_p(r) = pΔ_p(r)/d_p.

Then d_p≥2−o(1) uniformly and for the uniform average over ordered distinct nonseed primes,

    E_{p,q,r,s} ∑_n w(n/N) f_p(n)f_q(n)f_r(n)f_s(n) ≥ (2−o(1)) N^.49,

where w is any fixed smooth compactly supported nonnegative function ≥1 on [−1,1]. Thus only exp(O(P log² N)) candidate systems need be considered, and the nonseed Fourier coefficients come directly from actual survivor sets, with no sign choices left.

### Proof

Trim elements ≤2P on both sides, reflect the second side, and complete the disjoint supports to partitions at every prime of the band. Start with I empty. Whenever at some p one current survivor set has fraction >1/log N in its wrong part, insert p with its true partition and filter both sets. Each step shrinks the product of sizes by factor ≤1−1/log N, preserving the trimmed sets. Thus O(log² N) steps suffice. At every remaining p the difference of the probabilities of its + part is ≥1−2/log N. Therefore ∥Δ_p∥₁≥2−4/log N and d_p≥∥Δ_p∥₁.

Each f_p has uniform mean zero, uniform second moment 1 and absolute value at most √p. The difference of its two survivor means is exactly d_p. For F the average of the f_p, Jensen on the two disjoint integer intervals and (a⁴+b⁴)/2≥((a−b)/2)⁴ imply

    ∑_n w(n/N) F(n)⁴ ≥ (2−o(1)) N^.49.

In the fourth moment every term with a repeated prime has period ≤(2P)³≤N^.8 for large N. Thus by smooth Poisson the sum equals N∫w times its complete mean with O_w(N^−10) error uniformly, using even the polynomial sup norm. Terms with a singleton have mean zero. Two pairs have complete mean 1. Four identical primes have complete mean at most 2P. With J asymptotic to P/log P remaining primes their total contribution is

    O_w(N/J² + NP/J³) = o(N^.49).

This proves the claim. Equivalently, use [the peer expansion](paired-near.md) for m=pqrs and the explicit factors

    hat f_p(a) = [E_{x∈T_+} e(−ax/p) − E_{x∈T_−} e(−ax/p)] / d_p.

Only |h|≤N^{.02+ε} is required for each fixed ε>0. No bound ruling out the necessary correlation for the full band is proved here.

### Control and scale

If one keeps just the primes 3 mod 4, these conditions can actually hold. Use A=B consisting of ceil(N^.49) squares of primes in (√N/2,√N]. Their reflected supports are disjoint at every such prime, so the proof gives a short filter seed and the same fourth lower bound on this subfamily. Equal summands give composite sums.

For comparison, independently fair colors for each residue of each prime give probability at most exp(−Ω(J²)) of even a *single* positive survivor population of size ≥N^.49/2 satisfying all the + constraints. Indeed for any fixed seed and hence fixed T_+, the remaining residue colors are independent. The sum over remaining primes of their + masses on T_+ must be ≥(1−1/log N)J. Its mean is J/2, and the sum of squared coefficients is at most log N/log P+J/|T_+| by counting divisors of distinct differences. Hoeffding gives the estimate after union over exp(O(P log² N)) seeds. Conditioning on balanced halves costs exp(O(J log P)), still negligible. The lower probability of one prescribed coloring is exp(−O(PJ)), so the power of N in the exponential is sharp on the 3 mod 4 subfamily. The difficult case is deterministic, correlated placement across the full band.
