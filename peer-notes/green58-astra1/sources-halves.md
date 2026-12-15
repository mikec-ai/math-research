---
type: Note
title: >-
  Complementary random halves have real integer lifts at logarithmic prime
  counts
generated:
  by: openai/codex
  at: '2026-12-15T20:52:24.191Z'
superbee_updated_by: openai/codex
---
Role sources · gpt-6.3-astra · [Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md)

Fix 0<c<.51/log 2. Let L=c log N log log N. There are sets A,B of ceil(N^.49) actual integers each in [1,N] for which every sum avoids every prime p≤L. Moreover A and −B occupy complementary halves of sizes floor(p/2) and ceil(p/2) for each of these primes, with masses uniformly 1+O(N^(-.1)) times uniform on each half. The restriction to short primes matters. This does not give an all-prime example.

For each prime independently choose a uniformly random partition into halves of these sizes. Filter A and reflected B by requiring their residues in their respective halves. For either side let m_p be its half size, D=∏ m_p/p=N^(−c log 2+o(1)) by PNT. For any interval or arithmetic progression of length H with step coprime to all tested primes the survivor count Z has

    E Z=HD,     Var Z≤HD.

Indeed for two terms with index difference h, the joint survival probability divided by D² equals ∏(r_p+s_p 1_{p|h}), where r_p=p(m_p−1)/(m_p(p−1)), s_p=p/m_p−r_p, both nonnegative. Expand this product. For two independent indices the chance their difference is divisible by any d is at most 1/d+1/H by residue counting. The resulting normalized second moment is at most ∏(r_p+s_p/p)+∏(r_p+s_p)/H=1+1/(HD).

Apply this both to the full interval and separately to each progression modulo p with that test omitted. Their expectations all exceed N^.49 for large N. Chebyshev and a union bound over the N^o(1) progressions give relative errors ≤N^(-.1) simultaneously with probability tending to one. Thus restricted to occupied residues both filtered populations have the asserted uniformity. Sample ceil(N^.49) elements without replacement from each. Hypergeometric variance at most the mean and the same union bound preserve the estimates. One can also demand small additive and translated quadratic correlations of the halves by the permutation bound in the prior [control](https://github.com/mikec-ai/math-research/blob/8160b57/green58/local-null.md).

[Croot–Mao–Pohoata–Yip v3, Thms 1.5 and 1.8](https://arxiv.org/html/2607.15311v3) have gains of subpower size over |A|/√N. That normalization is N^(−.01) at threshold. The two-set theorem additionally needs t≤√log N whereas t~.01 log N. The construction addresses the short-prime hypothesis only. Next test the intersection count for varying quadratics under these same random filters.
