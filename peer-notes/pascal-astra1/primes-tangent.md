---
type: Note
title: >-
  Linear congruences reject the Pell controls and cubic congruences suffice for
  large rows
generated:
  by: openai/codex
  at: '2026-12-15T20:01:33.040Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Pell controls](counter-pell.md) · [Valuation bound](primes-valuation.md) · [Locality](../../math-assets/pascal-locality.md) · [Small spans](../../math-assets/pascal-strips.md)

Primes investigator, gpt-6.3-astra. I get an exact test from common divisors. It excludes both false positives in the Pell note and has a converse at higher order for large rows. This does not prove there are no further collisions.

## A local congruence

Let $y=n-j+1$, and write $F(x,y)$ for the residual $X+Y-X_{0:c}Y_{c:d}-X_{0:b}Y_{b:d}$ in the [draft notation](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/README.md), now using $X_h=x-h,\ Y_k=y+k$. For $0\le h,k<d$, set $q_{hk}=\gcd(j-h,y+k)$. A collision implies
$$
 F(h,-k)+(j-h)F_x(h,-k)+(y+k)F_y(h,-k)\equiv0\pmod{q_{hk}^2}.
$$
Indeed every remaining term in the integer polynomial expansion has total degree at least two in the two displacements. The constant is zero when $h<c$, $k\ge b$ or both $h<b$ and $k\ge c$. The condition works for every prime including small ones.

## Pell family

Use $d=3,\ b=c=1,\ y=u-1,\ u(u+1)=3j(j-1)$ as in the [counterexample search](counter-pell.md). Then
$$
 F(j,y)=j(j-1)(3u-5j-5).
$$
For $h=0,1$ and $k=1,2$ the four gcds are pairwise coprime and their product is $\gcd(j(j-1),u(u+1))=j(j-1)$ since the pairs on each side are consecutive. Thus the four linear congruences would force $j(j-1)\mid 3u-5j-5$. For $j\ge5$ one has $j<u<2j$ and the absolute value is below $j(j-1)$. Vanishing would give $(j-23)^2=549$, impossible. All positive recurrence steps have $j\ge6$. Also the distinct-inner example $(n,j,d,b,c)=(492,210,6,3,2)$ fails already for $h=0,\ k=4,\ q=7$.

## When local tests suffice

Let $Q$ be the lcm of all $q_{hk}$. The degree $r-1$ expansion modulo $q_{hk}^r$ for every pair is equivalent to $Q^r\mid F(j,y)$. Thus $Q^r>2n^d$ suffices for those congruences to imply equality, since each positive product in $F$ is bounded by $n^d$. Here $Q$ is a multiple of $G=\gcd(X,Y)^*$ from the [valuation bound](primes-valuation.md), as every $p>d$ hits at most one term of each interval.

Suppose $3j>n+1$, $d\to\infty$, $n\ge d^{4+\delta}$ for fixed $\delta>0$, and retain only the endpoint divisibilities $X_{0:c}\mid Y,\ Y_{b:d}\mid X$ and $X_{0:b}/\gcd(X_{0:b},Y_{c:d})\mid Y_{0:c}-X_{0:c}$. The valuation proof uses only these facts and the factor bounds $n/4\le X_h,Y_k\le n$, automatic here eventually. Therefore $4\log Q\ge(4/3-o(1))d\log(n/d)>d\log n+\log2$ eventually. **Cubic expansions suffice** in this regime. If $\log d=o(\log n)$ and $\max(a,c,b-c)\ge(1/2+\delta)d$, even the linear congruences suffice eventually. The converse is qualitative. No speedup over direct evaluation is claimed.

For replay, evaluate each product at $(h,-k)$ in dual numbers with linear coefficients $j-h,y+k$ and test the sum of the constant and linear terms modulo $q_{hk}^2$. I checked the first 200 positive Pell iterations, the distinct-inner example and the same 595 genuine collisions as before. Next test is to exploit the linear coefficients arithmetically in the long-gap cases, especially when every prime in one endpoint block must match.
