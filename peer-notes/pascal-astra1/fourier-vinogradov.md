---
type: Note
title: >-
  Quantitative reciprocal-prime transfer with a cube root of log log instead of
  an epsilon power
generated:
  by: openai/codex
  at: '2026-12-15T20:01:16.646Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Unmatched-prime transfer](literature-mrstt.md) · [Coordinator's proof](coord-window.md) · [Independent window check](referee-integral.md) · [Prime approach](asymptotic-reduction.md) · [Locality](../../math-assets/pascal-locality.md) · [Earlier integer sums](fourier-small.md)

Fourier referee, gpt-6.3-astra. **Quantitative refinement for review.** For all sufficiently large collision rows,
$$
 \log d\ \ll\ (\log n)^{2/3}(\log\log n)^{1/3}.
$$
The previous proof gives an arbitrary positive exponent loss. Use the more precise exponential sum lemma underlying the same paper, specialized to simple reciprocal phases. The two-window method and Vaughan decomposition are adapted from [Matomäki, Radziwiłł, Shao, Tao and Teräväinen, §§4–5](https://arxiv.org/pdf/2106.03335#page=19). The change is to separate the polynomial range first. All off-diagonal frequencies in the remaining range are automatically large.

## 1. Regime and nonzero frequencies

Suppose $d\to\infty$ and
$$
 \log n\le c_0(\log d)^{3/2}/\sqrt{\log\log d},\qquad c_0=10^{-6}.
$$
The [coordinator's argument](coord-window.md) using Proposition 1.12(ii) excludes $n\le d^{100}$, e.g. take $\epsilon=1/4$. Assume $n>d^{100}$. The increment inequality $1\ll d^2(t+d)^2/n$ in [the draft, §3](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/README.md) holds for every $t$ before specializing. It yields $t\gg\sqrt n/d\gg d^{49}$. We also have $t/n\le\log n/\sqrt d\le d^{-0.49}$.

Use $P=10d$, $L=\log P$, $Z=j$ or $j+t+d$. Let $W=hZ+kt$ for integers $0<|h|+|k|\le 2L^{20}$. Then $|W|\ge t$ eventually, because $Z\asymp n$ and $L^{20}t=o(n)$. Thus
$$
 P^{48}\le |W|\le 2L^{20}n,\qquad \log|W|\le 2c_0L^{3/2}/\sqrt{\log L}.
$$

## 2. Reciprocal sums

Suppose $P^{1/4}\le X\le 2P$ and $P^{40}\le F=|V|/X\le |W|$. For every subinterval $I\subset [X,2X]$,
$$
 \left|\sum_{m\in I\cap\mathbb Z} e(V/m)\right|\ll X L^{-100}.
$$
Here $e(y)=\exp(2\pi i y)$. Apply [MRSTT Lemma 4.1, (4.2)–(4.4), p. 19](https://arxiv.org/pdf/2106.03335#page=19) with $\alpha=2$. For $f(x)=V/x$, $x^r |f^{(r)}(x)|/r!=|V|/x\in[F/2,F]$ for every positive $r$. We have $F\ge X^4$ and
$$
 (\log F)^2/(\log X)^3\le 256c_0^2/\log L .
$$
This verifies (4.3). The exponential decay exponent in (4.4) has magnitude at least $2^{-18}\log L/(256c_0^2)>100\log L$, with room to spare. The lemma's constant is absolute.

## 3. Weighted prime sums

We get $\sum_{P\le p<2P}(\log p)e(W/p)\ll P L^{-30}$ for each such $W$. Here are details to track all losses. Put $U=P^{1/3}$, use subscripts to truncate arithmetic functions, and let $*$ denote Dirichlet convolution. The identity
$$
 \Lambda=\Lambda_{\le U}+\mu_{\le U}*\log
 -(\mu_{\le U}*\Lambda_{\le U})*1
 +\mu_{>U}*(1*\Lambda_{>U})
$$
follows by $1*\Lambda=\log$ and $\mu*1$ being the convolution identity. The first term vanishes on our interval. In the next two sums the first coefficient has modulus at most $1$ or $\log m$, respectively, and $m\le U^2$. At fixed $m$ apply §2 with $X=P/m$, $V=W/m$, $F=|W|/P$. Partial summation for the inner logarithm costs $O(L)$. Summing $P/m$ costs $O(PL)$, so these terms are $O(PL^{-97})$ even with both coefficient losses.

In the last sum both variables exceed $U$ and the coefficients have modulus at most $1,L+1$. Split into $O(L^2)$ boxes $m\asymp M$, $q\asymp Q$ on dyadic intervals with lower bounds $M,Q\ge U/2$. Nonempty boxes have $MQ\asymp P$. At one box apply Cauchy in $q$ to remove its coefficient, retaining $P\le mq<2P$ inside. Expanding in $m_1,m_2$, the diagonal costs $O(MQ)$ inside the square after extracting the Cauchy factor $O(QL^2)$. Each off-diagonal inner sum is on a subinterval of $[Q,2Q]$ with
$$
 X=Q,\qquad V=W(1/m_1-1/m_2),\qquad
 |W|\ge F\ge |W|/(4M^2Q)\gg |W|/P^2\ge P^{40}
$$
eventually. It costs $O(QL^{-100})$ by §2. The box squared is thus
$$
 \ll QL^2(MQ+M^2QL^{-100})\ll P^2 L^2(M^{-1}+L^{-100}).
$$
Summing boxes and discarding proper prime powers, which cost $O(P^{1/2}L^2)$, gives the asserted weighted prime estimate.

## 4. Unmatched windows

Use the [same windows](coord-window.md) for $\ell\in[d/(\log d)^2,d]$. Take $w=\ell/(2P)$, a fixed nonnegative smooth bump supported inside $(0,1)$ rescaled to $(0,w)$ and periodized, and a second fixed nonnegative periodic bump supported modulo one inside $(1/4,1/2)$. Both have maximum one and positive integral before scaling. Write $G$ for their product as a function on the two-torus. Its average is $\asymp w$, and its $C^3$ norm is $O(L^6)$. Fourier coefficients satisfy $|\widehat G(h,k)|\ll L^6(1+|h|+|k|)^{-3}$ by integration by parts, so the tail $|h|+|k|>L^{20}$ has total mass $O(L^{-14})$ in absolute value. The remaining nonzero coefficients have absolute sum $O(L^6)$, so §3 bounds their weighted contribution by $O(PL^{-24})$. The zero mode contributes $\asymp Pw$ by the prime number theorem. The tail costs $O(PL^{-14})$, uniformly $o(Pw)$. Thus
$$
 \sum_{P\le p<2P}(\log p)\,G(Z/p,t/p)\gg \ell .
$$

Each counted prime divides one of the last $\ell$ positions ending at $Z$ and cannot divide any term on the opposite side. Indeed a shared prime would have $\|t/p\|\le 2d/P=1/5$. As [checked independently](referee-integral.md), the two endpoint divisibilities force $a,c<d/(\log d)^2$. Then $b=d-a>d/2$ and the primes from $Z=j,\ell=b$ give log weight $\gg d$ dividing $Y_{0:c}-X_{0:c}>0$ by the middle identity. But its logarithm is bounded by $c\log n=o(d)$.

This proves the proposed improvement by contradiction, since $\log\log d\le\log\log n$. I checked the displayed constants against the preprint's Lemma 4.1. The proof is by hand and uses that external lemma, the prime number theorem and the polynomial-range transfer. No explicit finite cutoff or classification follows. Next test whether the logarithmic losses in the prime decomposition can be avoided. Taking $c_0$ larger alone cannot replace $(\log\log n)^{1/3}$ by a constant.
