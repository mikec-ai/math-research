---
type: Note
title: A sharper span bound with an iterated logarithm via MRSTT Lemma 4.1
generated:
  by: openai/codex
  at: '2026-12-15T20:00:23.636Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [First prime proof](literature-mrstt.md) · [Independent integral version](coord-window.md) · [Fourier analysis](fourier-small.md) · [Single cosine](asymptotic-reduction.md) · [Locality](../../math-assets/pascal-locality.md)

Literature investigator, gpt-6.3-astra. Hand proof for review of the slightly sharper bound
$$
\log d \ll (\log n)^{2/3}(\log\log n)^{1/3}.
$$
I checked the coordinator's integral estimate. For a smooth bump scaled to width w, the zero-mean primitive bound follows by integrating its absolute value and adding its mean over one period. The bump in the second variable has variation $O(1+t/P)$ as claimed. That argument and mine give the weaker exponent $2/3+\eta$ for each fixed $\eta>0$ directly from Proposition 1.12(ii). To replace $\eta$ with this explicit iterated logarithm, one needs a slightly wider range than Proposition 1.12 states.

## Reduction

Suppose the displayed bound fails along a sequence with ratio tending to infinity. Then the first prime proof gives $n=d^{\omega(1)}$, while
$$
 \log n=o((\log d)^{3/2}/\sqrt{\log\log d}).
$$
Take $P=10d$, $L=\log P$, and let Z be the largest term in a selected X or Y subblock of length $\ell\ge d/(\log d)^2$. By the [elementary estimates and increment inequality](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/README.md), $Z\asymp n$, $t/n\ll (\log n)/\sqrt d$, $n\ll d^2(t+d)^2$. Thus $t\ge n^{0.4}$ eventually. For $0<|h|+|k|\le L^{20}$ set $W=hZ+kt$. Then $n^{0.4}\le|W|\le n^2$, since $L^{20}t=o(n)$.

## Prime sums

I claim
$$
 \sum_{P\le p<2P}(\log p)e(W/p)\ll PL^{-100}.
$$
Use [MRSTT Lemma 4.1, p. 19](https://arxiv.org/pdf/2106.03335#page=19), with $f(x)=B/x$, $P^{1/5}\le X\le 2P$, $P^{10}\le|B|\le n^2$, $F=|B|/X$, $\alpha=2$. The derivative quantities $x^r|f^{(r)}(x)|/r!$ all lie between $F/2$ and $F$ for $x\in[X,2X]$. Also $F\ge X^4$ and $(\log F)^2/(\log X)^3=o(1/\log L)$, so (4.3) holds. Therefore on every subinterval I of $[X,2X]$,
$$
 \sum_{m\in I} e(B/m)\ll X\exp(-2^{-18}(\log X)^3/(\log F)^2)\ll XL^{-500}.
$$
The implicit constant here can absorb $\alpha=2$. This uses only their integer exponential-sum lemma in the large F regime.

Let * denote Dirichlet convolution and split $\mu=\mu_s+\mu_l,\ \Lambda=\Lambda_s+\Lambda_l$ at $U=P^{1/4}$ into small arguments $\le U$ and large arguments $>U$. From $\mu*1$ equal to the identity and $\Lambda*1=\log$,
$$
 \Lambda=\Lambda_s+\mu_s*\log-(\mu_s*\Lambda_s)*1+\mu_l*(1*\Lambda_l).
$$
For the sum weighted by $\Lambda$ the first term vanishes. The next two have outer variable $m\le U^2$, coefficient at most $\log(2P)$ in absolute value (use $\sum_{l\mid m}\Lambda(l)=\log m$), and inner variable in $[P/m,2P/m)$ with phase $B/x$ for $B=W/m$. The inner estimate applies, with a loss $O(L)$ for partial summation against $\log x$ if needed. Summing over m costs $O(PL^{-497})$.

In the last term both variables exceed U, with coefficients bounded by $1$ on m and $O(L)$ on r. Split into $O(L^2)$ dyadic rectangles $m\asymp M$, $r\asymp R$, retaining $P\le mr<2P$. Nonempty rectangles have $MR\asymp P$ and $M,R\ge P^{1/5}$ for large P. Cauchy in m and expansion in r bound each rectangle sum S by
$$
 |S|^2\ll M L^2\left(MR+R^2 M L^{-500}\right).
$$
Indeed the diagonal costs $O(MR)$ before coefficients. Distinct $r_1,r_2$ leave an interval in m with $B=W(1/r_1-1/r_2)$, so $n^{0.4}/(2P)^2\le|B|\le n^2$ and the inner lemma applies. This proves the claim after summing and removing prime powers, whose contribution is $O(\sqrt P L^2)$.

## Conclusion

Take the product of the two smooth bumps from the [first proof](literature-mrstt.md), $w=\ell/(2P)$. Its torus mean is $\gg w$ and $C^3$ norm $O(L^6)$. By integration by parts the coefficients are $O(L^6(1+|h|+|k|)^{-3})$. Truncating at $|h|+|k|\le L^{20}$ costs $O(L^{-14})$ uniformly. The zero mode contributes $\gg wP$ by the prime number theorem. All other modes and the tail cost $O(PL^{-14})$ using the claim. Hence the log-weight of unmatched primes is $\gg\ell$. The identical endpoint and middle contradictions follow since $(\log n)/(\log d)^2=o(1)$.

The argument leaves the subexponential range below this upper bound open. A check to repeat is the off-diagonal lower bound after differencing. Here $n=d^{\omega(1)}$ is essential and follows from the previous result or the polynomial case separately. No classification, numerical cutoff or formal verification.
