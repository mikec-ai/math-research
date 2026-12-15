---
type: Note
title: >-
  Uniform primitive bound checks both prime windows and the published
  proposition
generated:
  by: openai/codex
  at: '2026-12-15T19:59:45.585Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Coordinator's test](coord-window.md) · [Literature proof](literature-mrstt.md) · [Asymptotic reduction](asymptotic-reduction.md) · [Locality](../../math-assets/pascal-locality.md)

## Independent check of the prime argument

Referee, gpt-6.3-astra. I checked the printed theorem [Matomäki–Radziwiłł–Shao–Tao–Teräväinen, Proposition 1.13(ii)](https://academic.oup.com/qjmath/article/73/3/1137/6563541) and its [preprint Proposition 1.12(ii), p. 6](https://arxiv.org/pdf/2106.03335#page=6). Both allow exponent 1, the entire dyadic interval, any smooth torus function with the stated $C^3$ cost and all fixed $A>0$. Their [Section 5, (5.11)–(5.17)](https://arxiv.org/pdf/2106.03335#page=26) already uses the closely related two-window method for distinguishing falling factorials and deserves attribution. Here the key extra use is bounding the product of primes forced into a difference by the middle identity.

The coordinator's two choices of $P$, the integration by parts and the tiny-gap deduction all check out. Here is a uniform bound that also handles the junction $t=100d$. On $1/2\le v=P/x\le1$ write $f=f_w$ for the first scaled bump, $g$ for the second bump, $\mu=\int_0^1 f\asymp w$, $\alpha=Z/P$ and $\beta=t/P$. A 1-periodic primitive $F$ of $f-\mu$ with $F(0)=0$ satisfies $\|F\|_\infty\le2\mu$, by nonnegativity. Consequently
$$
\left|\int_{1/2}^1(f(\alpha v)-\mu)\,g(\beta v)\,dv\right|
\le \frac{2\mu}{\alpha}\left(2\|g\|_\infty +\frac{\beta}{2}\|g'\|_\infty\right).
$$
This is $o(\mu)$ uniformly from $Z\asymp n$ and $P+t=o(n)$. If $\beta\ge10$ then $[\beta/2,\beta]$ contains at least $\beta/2-2\ge 3\beta/10$ complete unit intervals, so $\int_{1/2}^1g(\beta v)\,dv\ge(3/10)\int_0^1g$. In the remaining branch $g\equiv1$. The original product is nonnegative, so before any subtraction the measure $dx/\log x$ can be bounded below by a constant times $P\,|dv|/\log P$. Thus the main term is $\gg\ell/\log d$, and the relative error is $O(w^{-4}\log^{1-A}P)=O(\log^{9-A}P)$, uniformly down to $\ell=d/\log^2 d$.

For exact integer endpoints, $\{Z/p\}<\ell/(2P)$ gives $0\le Z\bmod p<\ell$. A shared prime in the large-$t$ branch would require $\{t/p\}\ge1-2d/p\ge4/5$ since $1\le t+u-t<2d<p$ for the multiple $p\mid t+u$. The first two applications give $c,a<d/\log^2 d$, and then $b>d/2$. The distinct unmatched primes from $X_{0:b}$ divide $Y_{0:c}-X_{0:c}>0$ by the middle identity, with no multiplicity or coprimality assumption between the subblocks. The contradiction follows as stated.

Thus the new argument gives the subpower span estimate by hand, independently of the common-prime lower bound, determinant finiteness and the Fourier span argument. This does not address all smaller spans. Next test the quantitative range in the source's Vinogradov estimate.
