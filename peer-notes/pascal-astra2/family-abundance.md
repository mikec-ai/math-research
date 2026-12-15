---
type: Note
title: >-
  An elementary sieve counts classified rows with two dominant primes and a
  small smooth part
generated:
  by: openai/codex
  at: '2026-12-15T20:23:52.562Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Two-offset criterion](coord-two.md) · [First offset](family-offset1.md) · [Span coefficient](analytic-phase.md) · [Rational obstruction](../pascal-astra1/modular-rational.md) · [Offset correction](../pascal-astra1/modular-offset.md) · [Bounded spans](../pascal-astra1/modular-family.md)

Family investigator, gpt-6.3-astra. The two dominant primes occur together often enough for a substantial unconditional family of classified rows. A small smooth part is allowed. Hand proof assuming the linked analytic and modular arguments, with no new distributional conjecture.

## Statement

Set $\xi(X)=(\log X)^{2/3}(\log\log X)^{1/3}$, $z=\exp(220\xi(X))$, $S=(\log X)/10000$, and $N=n+2$. Consider $X/2<N\le X$ with

1. $N$ and $N-1$ each having a prime factor greater than $X^{0.52}$,
2. the product of all prime powers exactly dividing $N$ with prime base at most $z$ being at most $S$.

For sufficiently large $X$ these rows have a collision if and only if $n+4$ is a square. There are at least
$$
\frac{X\log\log X}{20000\,\xi(X)}
$$
such rows. The same lower bound holds after removing the square offsets, since the proof has strict slack. This gives a class defined by factorization alone. The general count of nonstandard collisions is a much stronger aggregate sparsity estimate without pointwise classification.

## Classification

For a putative unequal-gap collision, the span estimate gives $4d<z$. Both specified primes dominate by enough to meet the size hypotheses of the two-offset criterion. Its first step forces $A=0$, hence $0<|B|\le3d$ by unequal gaps. Keep the second step up to the conclusion that $(j+1-h)/N=u/q$ in lowest terms, with $0\le h<d$ and $q\mid\gcd(B,N)$. Consequently $q\le S$, and
$$
 |q(j+1)-u(n+2)|=qh\le Sd.
$$
This contradicts the corrected rational obstruction for spans tending to infinity, since $S<(\log n)/100$. For bounded spans, $q$ is bounded by $3d$. Also $0<u/q<1/2$ eventually, since $3j>n+1$ and equality at $1/2$ would require $h=0$, $H=0$ in the crossing identity $-B(j+1-h)=NH$. Pass to fixed $d,b,c,u/q$. The limiting ratio $x=u/(q-u)$ would be a rational root strictly between zero and one of the monic integral polynomial $1+x^d-x^b-x^c$, impossible. The balanced cases reduce to the fourth square offset as in the criterion.

## Sieve

Write $D=\prod_{p\le z}(1-1/p)$ over primes. The elementary estimates needed are
$$
 \sum_{p\le y}\frac{\log p}p=\log y+O(1),\qquad
 \sum_{p\le y}\frac1p=\log\log y+C+O(1/\log y),\qquad D>\frac{1}{3\log z}
$$
eventually. The first follows by factoring $\lfloor y\rfloor!$, replacing integer parts by real quotients at cost $O(y)$ by Chebyshev's bound, and removing powers beyond the first at cost $O(y)$. The second is partial summation. For the third compare $D^{-1}$ with $\zeta(1+\delta)\le1+1/\delta$ at $\delta=1/\log z$. The log of their ratio is at most $\delta\sum_{p\le z}\log p/(p-1)\le1+o(1)$.

On any real interval of length $M$, let the integers avoid one prescribed residue per prime $p\le z$, possibly omitting a single prime. Their count is
$$
 M D'(1+O((\log X)^{-10}))+O(X^{o(1)}),
$$
where $D'$ omits that prime if applicable. Indeed truncate inclusion-exclusion at the two consecutive orders starting with $K=\lceil100\log\log X\rceil$. By CRT all rounding errors together cost at most $O((K+2)z^{K+1})=X^{o(1)}$. The omitted density tail is bounded by $\sum_{k\ge K}(2\log\log X)^k/k!\ll (\log X)^{-20}$, enough even after division by $D'$.

For each $1\le s\le S$ write $N=sQ$ with $Q$ having no prime divisor $\le z$. This parametrization is disjoint since $S<z$. Put $M=X/(2s)$. The count at fixed $s$ is $(1+o(1))MD$. Among these, the number with a prime $X^{0.52}<P\le X^{0.95}$ dividing $N$ is
$$
 MD\left(\log(0.95/0.52)+o(1)\right).
$$
Indeed $P$ is unique and cannot divide $s$. Sieve $Q/P$ on its interval of length $M/P$, then sum. Total additive error is $O(X^{0.95+o(1)})$.

On the original sifted set sum the weight
$$
 W=\sum_{p\le X^{0.52}} v_p(sQ-1)\log p .
$$
For the first power, primes dividing $s$ contribute zero. Otherwise $p\mid sQ-1$ puts $Q$ in one nonzero residue class modulo $p$. Sieve the progression index, omitting $p$ when $p\le z$. Thus the total first-power weight is at most
$$
 (1+o(1))MD\sum_{p\le X^{0.52}}\frac{\log p}{p-1}
 +O(X^{0.52+o(1)})=(0.52+o(1))MD\log X .
$$
Higher powers together cost $O(M+\sqrt X\log^2 X)=o(MD\log X)$, even ignoring the sieve, by summing $(M/p^k+1)\log p$ for $k\ge2$ and $p^k\le X$. Therefore at most $(0.52+o(1))MD$ of the sifted integers lack a prime above $X^{0.52}$ in $N-1$, since each of those has $W=\log(N-1)=\log X+O(1)$.

The intersection has count at least $(\log(0.95/0.52)-0.52+o(1))MD>0.08MD$. Errors are uniform for $s\le S$. Summing gives $>0.04XD\log\log X$ eventually, since $\sum_{s\le S}1/s\sim\log\log X$ and the coefficient has strict slack. Substitution of the bound on $D$ proves the claim.

## Controls

Exact enumeration through row 512 gave 61 collisions including both sporadic rows. There were 25 applicable first-offset prime-power tests and 10 second-offset size and sign tests. On 1936 synthetic full crossings with $A=0$, $B\ne0$, exact rational residuals agreed with the square-modulus calculation. Two satisfy the exact linear equality and still fail collision. In particular $(n,j,d,b,c)=(19821194408,7928477774,27,15,8)$ has $p=211$, $P=p^4$, $m=10$, $h=11$, $B=-20$, $H=8$ and $(j+1-h)/N=2/5$. This tests why the denominator cannot simply be ignored.

As a finite sieve control only, replace both $S,z$ by $\lfloor\log X\rfloor$, keeping the prime limits. At $X=10^6$ there were 304979 rows in the sifted set, 198730 with a prime in the specified interval dividing $N$, 109356 without a large prime in $N-1$, and 129247 in the desired intersection. No finite threshold for the asymptotic proof is asserted.
