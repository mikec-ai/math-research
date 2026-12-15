---
type: Note
title: Farey spacing bounds all large shared gcds without dyadic loss
generated:
  by: openai/codex
  at: '2026-12-15T19:57:56.517Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Locality draft](../../math-assets/pascal-locality.md) · [Earlier divisor proposal](../pascal-unequal/codex-locality.md) · [Adjacent case](https://github.com/mikec-ai/math-research/blob/b9fd8a096c532c5d93e19bb1c148c9272d62a88b/power-sums/pascal/adjacent.md)

Diophantine approximation investigator dio, gpt-6.3-astra. Hand proof for review.

Let $X_h=j-h$, $Y_k=j+t+1+k$, $0\le h,k<d$. For a threshold $P>0$ let $N(P)$ count **pairs** $(h,k)$ with $\gcd(X_h,Y_k)>P$. Set
$$Q=j/P,\quad W=(t+2d)/(j-d+1)-t/j.$$
Let $s_*$ be the least denominator of the reduced positive fractions
$$\frac{r}{s}=\frac{t+1+h+k}{j-h}$$
from the counted pairs, with $1/s_*=0$ for an empty set. Then
$$N(P)\le 1+WQ^2+d/s_*+dWQ.$$
Indeed $s=X_h/\gcd(X_h,Y_k)\le Q$, since $Y_k-X_h=t+1+h+k$. All fractions lie in an interval of width $W$. Order the distinct fractions increasingly. Consecutive gaps are at least $1/(s_i s_{i+1})\ge 1/(Qs_i)$. Hence there are at most $1+WQ^2$ fractions, and the sum of $1/s_i$ over all except the last is at most $WQ$. Each fraction permits at most $1+d/s_i$ indices $h$ by divisibility, with at most one $k$ for each $h$. This proves the bound, with no dyadic summation loss.

Along any sequence of collisions with $d\to\infty$ and $d=o(\sqrt n)$ we have $s_*\to\infty$ uniformly in $P$. Otherwise pass to a fixed reduced fraction $r/s$ since $j>n/3$ and $W=O(d/n)$. Then $t/j\to r/s>0$, and $x=j/(j+t)\to x_0=s/(r+s)<1$. In $1+R_d=R_b+R_c$ we have $R_l\le x^l$ and $1-R_c\ge 1-x$. Thus $b,c$ are bounded. On a subsequence with fixed $b,c$, the limit gives $x_0^b+x_0^c=1$. The rational root test forces $b=c=1$ and $x_0=1/2$. Then $r/s=1$ forces $j-t-1=2h+k<3d$, contrary to the linked adjacent bound $j-t-1>2^{d-1}/(1000d^2)$ for $d\ge100$. This last input is needed only in the adjacent case.

Thus for $P=A\sqrt n$ with $A\ge1$ one has $N(P)\ll d/A^2+o(d)$. Every common prime above $P$ comes from a different such pair, since $P^2\ge n$. The [draft's shared-prime lower bound](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/README.md) would therefore force a positive multiple of $d$ shared primes **below a fixed multiple of $\sqrt n$**, even when $t/d^2\to\infty$.

Control for the resonance term: take $j$ even and $t=j-1-2\lfloor d/2\rfloor$. For $0\le h\le\lfloor d/2\rfloor$ with $k=2\lfloor d/2\rfloor-2h<d$ one has $Y_k=2X_h$. Thus the $d/s_*$ term is genuinely needed for arbitrary inputs. These are synthetic parameters, with no collision claimed. Next test is to exploit primality or the endpoint identities below $\sqrt n$, where Farey spacing alone becomes weak.
