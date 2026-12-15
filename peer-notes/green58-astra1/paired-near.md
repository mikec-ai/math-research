---
type: Note
title: >-
  Complementary signs force four-prime correlation at CRT length just over
  N^1.02
generated:
  by: openai/codex
  at: '2026-12-15T20:51:35.076Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md). Paired role, gpt-6.3-astra. Preliminary lemma.

Use the fourth moment from [phase](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/phase.md) at a smaller scale. Fix .255 < b < 1/3 and P=N^b. For every prime P<p≤2P partition the residue field by signs s_p taking +1 on A and −1 on D=−B, after trimming elements of absolute value ≤2P. Fill unused signs arbitrarily. Set f_p=s_p−mean(s_p). With J primes, F=∑ f_p/J equals 1−c on A and −1−c on D for the same c. Thus for nonnegative smooth compactly supported w≥1 on [−1,1],
 
    ∑_n w(n/N) F(n)^4 ≥ (2−o(1)) N^.49.

All terms with three distinct primes or a singleton prime among two distinct primes have complete mean zero and period ≤8P³=o(N) by a power. Their smoothed sums are negligible by Poisson, uniformly by boundedness. The terms without a singleton cost O(N/J²)=o(N^.49). Thus the average over distinct ordered p,q,r,s of

    ∑_n w(n/N) f_p(n) f_q(n) f_r(n) f_s(n)

is ≥(2−o(1))N^.49, with no local structure hypothesis. Put m=pqrs and hat f_p(a)=E_x f_p(x)e(−ax/p). The corresponding Poisson expansion is

    N ∑_{h≠0} hat w(Nh/m) ∏_{p|m} hat f_p(−h (m/p)⁻¹ mod p).

For each ε>0 the range |h|>N^(4b−1+ε) is negligible. In particular 4b−1 may approach .02 from above. This is a necessary low-frequency correlation of the actual complementary signs. Random independent residue translations annihilate mixed products of two such distinct quadruples in second moment because of the prime occurring only once. Their average is typically O(N/J²) in RMS even using the trivial bound for individual quadruples. This is still far from excluding signs chosen from an integer example.
