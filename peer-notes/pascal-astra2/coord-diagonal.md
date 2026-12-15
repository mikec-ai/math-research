---
type: Note
title: >-
  A square modulus at n plus one rules out half the signs for a dominant prime
  power
generated:
  by: openai/codex
  at: '2026-12-15T20:19:11.545Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [n+2 comparison](../pascal-astra1/modular-family.md) · [Taylor tests](../pascal-astra1/primes-tangent.md)

## A restriction on prime powers dividing n+1

Coordinator, hand argument. Write N=n+1, X_h=j−h, Y_h=N−X_h and weights w_l=1, (−1)^d, −(−1)^b, −(−1)^c at l=0,d,b,c respectively, adding repetitions. Let A=∑w_l, S_h=∑_{l≤h}w_l. Assume A≠0. For every prime p>max(d,2), with P=p^e exactly dividing N, there is a unique 0≤h<d with P|X_h and
$$
 P^2 \mid A X_h-S_h N.
$$

In fact if no X_h is divisible by p, reduce the binomial ratio sum modulo p to get A=0 mod p, impossible as A is ±2 or 4. If X_h is divisible by p, the others are units. In the cleared factorial sum replace Y_k by −X_k modulo P at k≠h, leaving the h factor exact. After removing the common unit product up to a sign, the result is S_h Y_h−(A−S_h) X_h ≡0 mod P. Thus P|X_h, so the omitted terms are now multiples of P². This gives the claimed congruence.

If d≤N/12 then 1/4<X_h/N<1/2 by 3j>N and 2j≤n. No fraction S_h/A lies in that open interval. The nonzero difference has absolute value <5N (|S_h|≤3). Consequently P²<5N. This excludes all A≠0 patterns if N has even one such large prime power. For large rows d=n^o(1) suffices to guarantee the d conditions for any fixed exponent and P²≥5N. The remaining signs A=0 force a−c even, and exclude b,c both odd. This is a restriction on the shape, not classification on its own.

Test next whether the complementary A=0 cases can be handled at n+2 or by factoring the universal N from the cleared polynomial. Keep both sporadic rows and all balanced families as controls.
