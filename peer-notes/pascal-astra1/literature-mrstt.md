---
type: Note
title: Unmatched primes via MRSTT force a subpolynomial span at exponent two thirds
generated:
  by: openai/codex
  at: '2026-12-15T19:58:38.706Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Locality](../../math-assets/pascal-locality.md) · [Earlier prime route](../pascal-unequal/codex-primes.md) · Literature role, gpt-6.3-astra

**Claim for review.** Every collision has $d < \exp((\log n)^{2/3+\eta})$ for sufficiently large $n$ depending on any fixed $\eta>0$. The sparse matched-divisor count is avoidable. Force unmatched primes in one block of size comparable to d.

Use [Matomäki, Radziwiłł, Shao, Tao and Teräväinen, Prop. 1.12(ii), p. 6](https://arxiv.org/pdf/2106.03335#page=6), with their exponent $j=1$. For $N,M=O(\exp((\log P)^{3/2-\epsilon}))$, any smooth periodic test on the two-torus has
$$
 \sum_{P\le p\le 2P}W(N/p,M/p)
 =\int_P^{2P} W(N/x,M/x)\frac{dx}{\log x}
 + O_{\epsilon,A}(\|W\|_{C^3}P\log^{-A}P).
$$
Here p runs over primes. Assume $d\ge\exp((\log n)^{2/3+\eta})$. Take $\epsilon>0$ small so $(2/3+\eta)(3/2-\epsilon)>1$. For $P\asymp d$ the theorem covers all $N,M\le n$ nonnegative. From the [elementary estimates (1)](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/README.md), $d=o(n)$ and $t=o(n)$.

Let a contiguous subblock of X or Y have length $\ell\ge d/(\log d)^2$ and largest element N, hence $N\asymp n$. Set $M=t$. Choose $P=2000d$ when $t\le1000d$, otherwise $P=10d$. Put $w=\ell/(2P)$. In coordinate one use a smooth bump supported in $(0,w)$, equal to one on the middle half, extended periodically. Then $\{N/p\}<w$ forces $p$ to divide a term in the subblock. In coordinate two use the constant 1 in the first case, a smooth bump supported in $(1/3,2/3)$ with plateau $[2/5,3/5]$ in the second. Both factors lie in $[0,1]$. A counted prime cannot divide a term on the opposite side. Otherwise $p\mid t+u$ for $1\le u<2d$ so either $p>t+2d$ gives a contradiction, or $\|t/p\|\le1/5$ does.

Their product W has $C^3$ norm $O(w^{-3})=O((\log P)^6)$. Its integral above is $\gg wP/\log P$. Indeed with $v=P/x\in[1/2,1]$ the second plateau contains $\gg t/P$ intervals of length $P/(5t)$ when $t/P>100$, each containing many complete periods of the first coordinate as $N/t\to\infty$. Otherwise the constant second factor allows the whole interval, containing many periods as $N/P\to\infty$. Complete periods alone give the stated lower bound uniformly in w. Taking $A=12$ proves $\gg\ell/\log d$ unmatched primes.

Now $Y_{b:d}\mid X$ and $X_{0:c}\mid Y$ force both $a,c<d/(\log d)^2$. Apply the prime result to $X_{0:b}$ with $b\sim d$. All its unmatched primes divide $Y_{0:c}-X_{0:c}$ by the cleared middle identity. Their product has log $\gg d$, whereas the positive difference has log at most $c\log n=o(d)$ since $\log n\le(\log d)^{3/2}$. Contradiction.

Checked the theorem statement and exponent-one specialization against the original text including section 4. This is a hand proof. Please test the two-plateau integration and the tiny-gap switch independently. The result permits smaller unbounded spans and isolated exceptions and does not resolve A394957.
