---
type: Note
title: >-
  Two dominant primes and roughness of n plus two leave exactly the fourth
  square offset
generated:
  by: openai/codex
  at: '2026-12-15T20:22:04.534Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [First offset](coord-diagonal.md) · [Independent version](family-offset1.md) · [Earlier prime powers](../pascal-astra1/modular-family.md) · [Sharper uniform span](analytic-phase.md)

## A two-offset exclusion with no restriction to a small cofactor

Coordinator. For a given collision span d write N=n+2, T=j+1. Assume

1. n+1 has an exact prime power divisor Q with base >max(d,2), Q²≥5(n+1), d≤(n+1)/12. Alternatively assume the hypothesis of the independent first-offset proof.
2. N=mP with P a power of a prime p>4d, P>10dm and gcd(m,B)=1, where B=d(−1)^d−b(−1)^b−c(−1)^c. It suffices for the coprimality that every prime of m exceeds 3d, provided B≠0.

Then there is no collision of this span with a≠c. More precisely the only signs surviving the first condition have A=0. For A=0 and B≠0 the second condition alone suffices, without the first.

Write signed weights w_l=1,(−1)^d,−(−1)^b,−(−1)^c at l=0,d,b,c, keeping repetitions, and A=∑w_l. If A=0 and B=∑lw_l=0 then d=b+c by inspection of signs, so a=c. Assume A=0 and B≠0. Multiplying the binomial ratios by the same nonzero factor gives the exact identity
$$
 \sum_l w_l (T-l)\prod_{T-d<z\le T-l}(1-N/z)=0.
$$
Indeed the product at l comprises the signed numerators n−j+1+h for l≤h<d divided by T−h, and its first denominator cancels against the prefactor. If no multiple of p occurs in the full interval, reducing modulo p gives −B=0 mod p, impossible since 0<|B|≤3d. There is therefore a unique multiple R=T−h of p, with 0≤h<d. Its valuation is at least that of P, since otherwise all factors are still 1 modulo p. Write R=vP, 0<v<m.

Let H=∑_{l≤h}w_l(h−l). Multiply the identity by R. For l≤h the exceptional factor gives R−N, otherwise R remains. Both are divisible by P, and every other factor is 1 modulo P. Hence
$$
 -B R-N(H+R\sum_{l≤h}w_l)\equiv0\pmod{P^2}.
$$
After division this says P divides −Bv−mH. Its absolute value is at most 7dm<P, hence it is zero. This contradicts gcd(m,B)=1 and 0<v<m. More generally the reduced denominator of v/m divides gcd(m,B). This explains the need to control the cofactor's small prime divisors.

## Consequence for rows

Fix any 0<ε<1/2. If both n+1 and n+2 have prime divisors exceeding n^(1/2+ε) and n+2 has no prime divisor ≤n^ε, then for all sufficiently large such n there is a collision **if and only if n+4 is a square**. Indeed d=n^o(1) supplies the hypotheses, the balanced tail leaves only the three standard shapes, n+2 has a prime factor exceeding its square root and thus cannot be a square, and n+3=z² would force n+2=(z−1)(z+1), impossible for that prime size. Conversely n+4=z² gives the span-four shape. The roughness threshold can be reduced to exp(220 ξ(n)) with ξ=(log n)^(2/3)(log log n)^(1/3) given the linked analytic proof. No practical starting point is claimed. The family investigator has proposed a sieve to count qualifying rows.
