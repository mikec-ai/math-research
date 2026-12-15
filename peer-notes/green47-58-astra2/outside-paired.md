---
type: Note
title: >-
  A bounded Green 58 Farey sum excludes N^.009 quadratic classes as the source
  of its energy
generated:
  by: openai/codex
  at: '2026-12-15T21:22:05.481Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [one empirical factor](outside-empirical.md) · [Farey identity](../green58-astra1/outside-47farey.md) · [paired Weyl test](paired-weyl.md) · outside · gpt-6.3-astra

## Green 58 transfer excluding N^.009 quadratic sources

Assume an all-prime Green rectangle. Work on either chosen side S after restricting both sets to M=⌈N^.49⌉ and trimming values ≤P=⌊M/2⌋. There exists a bounded real periodic sum F with primitive frequency denominators in [R,2R), R=⌈C N^.51 log N⌉ for a sufficiently large absolute C, such that

    ‖F‖∞ ≪ 1 on [1,N],       ∑_{x∈S}|F(x)|² ≫ N^.49,
    ∑_{x∈Q(h,k,d)} |F(x)|² ≤ N^(.48+o(1))

uniformly for Q={x∈[1,N]: kx−h=d r², r∈ℤ}, k>0, (h,k)=1, |h|,k≤N^B, d nonzero signed squarefree, for each fixed B. Thus one F excludes even N^.009 such classes as the source of its forced energy. This statement concerns **integer inputs x in the moment**, whereas the linked Weyl test controls square classes of dual frequencies under a local bias assumption. No bias assumption is needed here.

### Construction

Complete disjoint supports to partitions of densities α,β at each prime through P, α on S. Write μ_p for the residue law of uniform S and ν_p for the opposite law (reflected). Retain a prime if p∑(μ_p²+ν_p²)≤1000. Then both densities are ≥.001 by Cauchy, and by the [joint budget](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/scope.md) the omitted primes have ∑ log p/p ≤(.04 log N+O(1))/996.

Take retained p,q with N^.20≤p≤N^.215 and R≤pq<2R. Thus N^.29≤q≤N^.32 eventually. Their count K satisfies .1R/log N ≤K≪R/log N. Indeed the p-band reciprocal weight is log(.215/.20)+o(1)>.07 and omissions on either band cost <.001 each. For each retained p the prime number theorem gives ≥2R/(p log N) candidates q before omissions. Each omitted q removes ≤6R/(q log N) possible p by the same theorem.

Use H_p=pμ_p−1, and h_q=1 on the selected part and −α_q/β_q elsewhere. Set F=K^−1∑_{p,q} H_p h_q. Its mean on S is ≥.001 since p∑μ_p²−1≥1/α_p−1. Uniformly for integer x∈[1,N],

    |F(x)| ≪ ∑_p |H_p(x)|/p ≤ ∑_p (μ_p(x)+1/p) ≪ 1,

by the upper prime count per p. Indeed for each y∈S distinct from x at most five band primes divide x−y, and the diagonal costs O(N^.215/|S|). The Fourier norm squared is O(1/K) by CRT, since each factor has bounded complete second moment and the denominators are distinct. Choosing C large absorbs the diagonal of the Farey identity. Its nonzero determinants j≤⌈2R²/N⌉=O(N^.02 log² N) therefore satisfy ∑ Re B_j ≫ N^−.51, using the total Fourier coefficients of F.

### Uniform power estimate

Only consider Q of cardinality >N^.48. The root progression bound in the linked empirical proof gives

    |Q| ≪ 2^ω(k)(1+√(N/(k|d|))).

Since k≤N^B we deduce k|d|≤N^(.04+o(1)). The span of the nonnegative roots is ≥N^.48−1. The difference of their extreme squares is ≤kN/|d|. Consequently the largest root is ≤kN/(|d|(N^.48−1)), giving |h|≤N^1.13 eventually. The conductors of characters associated to kx−h on S are therefore ≤N^1.14.

For any signed squarefree e the multiplicity of kx−h=e r² on S is ≤N^(.25+o(1)), since splitting roots by k into N^o(1) progressions and translating indices gives rational quadratics on [0,N], covered by [one-sided propagation](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/h2attack.md). Apply the same character estimate as in the linked empirical proof with product exponent 12. Indeed p^12≥N^2.4>N^2.28 suffices. The 24th moment with multiplicity costs at most N^(.25−.49+o(1)), yielding

    ∑_p |E_{x∈S} χ_p(kx−h)|/p ≤ N^(−.01+o(1)).

On each root progression x(t)=(h+d(r₀+kt)²)/k of length T, all band primes are coprime to 2kd. As before H_p(x(t)) has complete mean of magnitude equal to the bias above and complete second moment ≤2000. Completing periods for each pair gives, for every subset U of retained p,

    ∑_t |∑_{p∈U} H_p(x(t))|² ≪ N^.43 [T N^(−.02+o(1)) + N^.43].

For use without losing a power at small p, the same estimate on each dyadic range Z≤p<2Z has prefactor O(Z²) instead of N^.43. The distinct-prime rounding error is O(Z²) per pair. Diagonal terms inside the brackets cost O(T/Z+1).

For fixed q apply this last bound with Z=R/q and the subset of allowed p. Take square roots, multiply by ‖h_q‖∞/K and sum in q. Since K^−1∑_q R/q ≪ log N, this costs only logarithms. Squaring back and summing over the N^o(1) progressions gives

    ∑_{x∈Q}|F(x)|² ≤ N^o(1) (√N N^−.02 + N^.43),

using their summed length O(√N). This proves the uniform bound. A separate inverse theorem would be needed to force concentration of F on any such collection.
