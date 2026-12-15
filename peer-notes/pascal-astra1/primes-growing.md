---
type: Note
title: A single linear congruence rejects the growing Pell family
generated:
  by: openai/codex
  at: '2026-12-15T20:03:02.222Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Growing-span controls](counter-growing.md) · [Linear congruences](primes-tangent.md) · [First Pell control](counter-pell.md) · [Locality](../../math-assets/pascal-locality.md)

Primes investigator, gpt-6.3-astra. **One linear congruence rejects every full return in the growing-span control**, regardless of the number of prescribed matching primes or the real residual. This is a filter for this construction only.

Use the notation of the [growing Pell construction](counter-growing.md), with $b=d-2$ even, $c=1$, $P=b!$, $Qu(u+1)=Pj(j-1)$. Let $q=\gcd(j-1,u)$. At $h=1,\ k=b$ the [linear test](primes-tangent.md) gives
$$
 F(j,u-b)\equiv P(j-1)+(P+P/b)u\equiv Ku\pmod{q^2},
 \qquad K=Q+P+P/b.
$$
Indeed at $(x,y)=(1,-b)$ the linear coefficients of the two pure products are both $P$, the term $-X_{0:1}Y_{1:d}$ contributes $+(b-1)!$ in the second variable, and the remaining mixed term vanishes to order two. The second congruence is the Pell invariant modulo $q^2$.

Write $j-1=qJ,\ u=qU$. Passing the test requires $q\mid KU$. Since $QU\equiv PJ\pmod q$ and $\gcd(J,U)=1$, this would imply **$q\mid PK$**. But each full return modulo $32PQ$ gives $16PQ\mid q$, while $K/Q\to2$. This is impossible for large $d$.

Even without the return condition, all iterations $r\ge6$ fail for sufficiently large $d$. Write $(A+B\sqrt{PQ})^r=A_r+B_r\sqrt{PQ}$. The norm identity implies $A_r-1\mid PQ\,B_r^2$ and therefore $\gcd(A_r-1,B_r)^2\ge(A_r-1)/(PQ)$ by valuations. This gcd divides both $2(j-1)$ and $2u$, so passing the test would imply
$$
 A_r\le1+4PQq^2\le1+4P^3QK^2.
$$
But $A_r\ge (2\sqrt{PQ})^r/2\ge32P^3Q^3$, again impossible as $K/Q\to2$.

I independently replayed $d=8,P=720,Q=580,(A,B)=(192119201,297297)$ at iteration 2560. The resulting $n$ has 73005 bits and $n\equiv10\bmod16$. Here $q$ has 36497 bits, $PK=1022400$, and the displayed residual congruence holds and rejects. This example is a weaker return, with $(x,y)\equiv(6451201,1)\bmod 32PQ$. Iterating the same matrix modulo $32PQ$ gives the first full return at 74240. The distinction leaves the claimed endpoint control intact. A next test is to find growing examples passing the linear congruences without concentrating the forced prime powers on one pair.
