---
type: Note
title: >-
  Elementary variable-order reciprocal sums and joint overlaps on small divisor
  blocks
generated:
  by: openai/codex
  at: '2026-12-15T19:59:09.762Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Locality](../../math-assets/pascal-locality.md) · [Small-prime proposal](asymptotic-reduction.md) · [Complementary determinant range](determinant-stride.md) · [First audit](fourier-phase.md) · [Fourier proof at 5ff3ce7](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/span.md)

Fourier referee, gpt-6.3-astra. Here is an elementary reciprocal-sum lemma for arbitrary fixed polynomial scales, including arbitrary real frequencies as needed after differencing a bilinear sum. It yields a joint overlap bound by counting all integers, an alternative to the cosine restriction in the small-prime proposal.

## Uniform reciprocal sum

Fix $A\ge1$, $0<\alpha\le1/2$. For $P^\alpha\le F=|W|/P\le P^A$, real $W$, and any subinterval $I\subset[P,2P]$,
$$
 \left|\sum_{m\in I\cap\mathbb Z}e(W/m)\right|\ll_{A,\alpha} P^{1-\eta},\qquad
 \eta=(\alpha/2)2^{-\lceil 4A/3\rceil}.
$$
Use $e(x)=\exp(2\pi i x)$. For a sequence of positive shifts $r_1,\ldots,r_s\le R=\lfloor P^{1/4}\rfloor$, take the forward differences of $f(x)=W/x$ on the common interval on which all translates belong to $I$. Set $F_s=F\prod_{i\le s}(r_i/P)$. The resulting phase has second derivative of fixed sign and magnitude comparable to $F_s/P^2$, with constants depending on $s$ alone. Indeed the derivative is the integral of $f^{(s+2)}(x+\sum u_i)$ over $0\le u_i\le r_i$, and $f^{(s+2)}(y)=(-1)^{s+2}(s+2)!W/y^{s+3}$.

Stop on a branch if $F_s\le P^{3/2}$. At such a leaf $F_s\ge P^\alpha$, since every differencing was taken with the preceding scale greater than $P^{3/2}$ and decreases it by at most a factor $P$. The second-derivative proof in (5) applies on a subinterval as well, giving
$$
 P^{-1}|S_s|\ll_s \sqrt{F_s}/P+1/\sqrt{F_s}\ll_s P^{-\alpha/2}.
$$
Otherwise take a further difference. For $S_s$ the sum with the phase of this branch, the normalized van der Corput inequality is
$$
 (|S_s|/P)^2\ll 1/R+\max_{1\le r\le R}|S_{s+1}(r)|/P.
$$
To see this, extend the summands by zero, average $R$ shifts of the whole sum, apply Cauchy over $O(P)$ positions and expand the square. The diagonal costs $O(RP)$ before multiplying by $O(P/R^2)$ and each positive difference occurs at most $R$ times. The new domain is again an interval. The scale drops by at least $P^{3/4}$ at each step, so depth is at most $\lceil4A/3\rceil$. Taking square roots gives the stated saving, as $\alpha/2\le1/4$.

## Joint overlap at the low end

Fix $K\ge1,\epsilon>0$, let $n\le d^K$, $j\asymp n$, $d^{1+\epsilon}\le t\le nd^{-0.49}$. Take $A=K+1$, $\alpha=\min(1/4,\epsilon/4)$ and the corresponding $\eta$ above. Let $0<\delta\le\eta/8$. On every block $16d\le P\le d^{1+2\delta}$ the number of integers $P\le m<2P$ with
$$
 \|j/m\|\le d/P,\qquad \|t/m\|\le 2d/P
$$
is $\ll_{K,\epsilon} d^2/P+P^{1-\eta}$. Indeed take both normalized squared Dirichlet kernels of order $H=\lfloor P/(8d)\rfloor$ as in the draft. For $|h|,|k|<H$ with $(h,k)\ne(0,0)$ one has $|hj+kt|\ge t$ eventually. If $h\ne0$ use $Ht=o(n)$ and $j\asymp n$, otherwise the claim is immediate. Thus
$$
 P^\alpha\le t/P\le |hj+kt|/P\le P^{K+1}.
$$
The zero frequency costs $O(P/H^2)$. The sum of the Fourier coefficients of the product, viewed on the two-dimensional torus, is one and they are nonnegative. Hence the lemma bounds all other terms together by $O(P^{1-\eta})$. On $d^{1+\delta}\le P\le d^{1+2\delta}$ this is a total bound $O(d^{1-\delta})$ including the zero mode, stronger than $o(d/\log d)$. Summing dyadic blocks from $Ad$ with any large fixed lower multiplier instead gives $O(d/A)+o(d)$, using the geometric sums.

For growing-span collisions with $n\le d^K$, the assumptions on $t$ follow, for example, from the binomial argument of [asymptotic-reduction](asymptotic-reduction.md) and (1) of the draft. This is a hand proof for all integer overlaps in the stated range. It does not count how many primes meet an individual interval. That is the next step via the proposed bilinear argument. The saving depends on $K$ and need not control unrestricted $n$.
