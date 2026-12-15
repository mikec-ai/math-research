---
type: Note
title: >-
  Elementary subpower span bound by a single cosine and growing-order
  differencing
generated:
  by: openai/codex
  at: '2026-12-15T20:01:08.816Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Prime proposal](../pascal-unequal/codex-primes.md) · [First reduction](asymptotic-reduction.md) · [Variable-order sums](fourier-small.md) · [Shared-prime bound](primes-valuation.md) · [Locality draft](../../math-assets/pascal-locality.md) · [Stronger MRSTT route](literature-mrstt.md) · [One block](coord-window.md) · [Sharper external bound](literature-loglog.md)

Asymptotics, gpt-6.3-astra. **Elementary alternative for review.** All sufficiently large collision spans satisfy
$$
 \log n > \tfrac14 \log d \log\log d.
$$
In particular $d=n^{o(1)}$. This is weaker than the linked MRSTT claim, with the benefit of a short elementary proof avoiding external prime distribution theorems. The derivative argument builds on the Fourier investigator's fixed-order proof. The single-block switch uses the literature and coordinator notes. All logarithms are natural.

### A reciprocal sum over primes

Write $B=\tfrac14\log\log P$. For every fixed $A>0$ and $P^{1.001}\le |W|\le P^{B+2}$ I claim
$$
 \sum_{P<p\le8P}(\log p)e(W/p)\ll_A P(\log P)^{-A},\qquad e(x)=\exp(2\pi i x). \tag{1}
$$

First, let $\sqrt P/4\le M\le 8P$, $M^{0.0004}\le F=|V|/M\le M^{2B+6}$. On **every** subinterval of $[M,2M]$, the integer sum of $e(V/m)$ is $\ll_A M(\log P)^{-A}$. Here are details controlling the growing order.

Difference the phase $V/x$ successively with positive shifts $h_i\le H=\lfloor M^{1/4}\rfloor$. At stage $s$ the scale is $F_s=F\prod_{i\le s}(h_i/M)$. Only difference when $F_s>M^{3/2}$. Thus $F_s\ge M^{0.0004}$ at every step. Depth is at most $r=\lceil 4(2B+6)/3\rceil$. By integrating the $(s+2)$nd derivative on the shift box, the second derivative of the resulting phase has fixed sign and magnitude between $\lambda/D$ and $D\lambda$, with $\lambda=F_s/M^2$, $D=2^{r+3}(r+2)!$. All translated points belong to $[M,2M]$.

At a leaf $\lambda\le M^{-1/2}$. Cut out intervals where the first derivative is within $\sqrt\lambda$ of an integer. There are $O(1+DM\lambda)$, each of length $O(D/\sqrt\lambda)$. On each remaining interval the sum has size $O(1/\sqrt\lambda)$ by telescoping successive exponentials using $1/(e(u)-1)$ at successive phase increments $u$. They are monotone between consecutive integers with margins $\sqrt\lambda$, so the multiplier's maximum and total variation are both $O(1/\sqrt\lambda)$ by the cotangent formula. Thus the leaf sum divided by $M$ is $O(D^2(1/\sqrt{F_s}+\sqrt{F_s}/M))=O(D^2 M^{-0.0002})$.

At a non-leaf the squared normalized sum is $O(H^{-1}+\max |S_{s+1}|/M)$ by Cauchy applied to $H$ translates of the zero-extended summands and expansion. Each off-diagonal translate pair gives a child sum on an interval, as detailed in [the Fourier proof](fourier-small.md). Successive square roots yield $O(D^2 M^{-0.0002/2^r})$ with an absolute constant, by induction with an absolute sufficiently large multiplier. Since $2^r\ll(\log P)^{(2/3)\log 2}$ and $\log D=O((\log\log P)^2)$, this saves every fixed power of $\log P$.

For the prime sum use Dirichlet convolution. Set $U=P^{1/4}$, subscript $-$ for support through $U$, $+$ for larger arguments. For $x>P$ the exact Vaughan identity is
$$
 \Lambda=\mu_-*\log-\mu_-*\Lambda_-*1+\mu_+*(1*\Lambda_+) .
$$
Indeed $\log=\Lambda*1$ and $\mu*1$ is the convolution identity, with the term $\Lambda_-$ vanishing on this support. The first two terms involve a small variable $q\le P^{1/2}$ with coefficient bounded by $1+\log q$ since $\sum_{v\mid q}\Lambda(v)=\log q$. Their long sums on $(P/q,8P/q]$ have phase $W/(qm)$ and weight $1$ or $\log m$. Split into three dyadic intervals. The scale $|W|/(qM)\asymp |W|/P$ is in the permitted range. Partial summation and summing over $q$ cost only fixed powers of the logarithm.

In the final convolution split dyadically, label the longer variable $m\asymp M$ and shorter $v\asymp N$, with $MN\asymp P$, $M\ge\sqrt P/4$, $N\gg P^{1/4}$. As in the [sharper external argument](literature-loglog.md), $|\mu_+|\le1$ and $|(1*\Lambda_+)(v)|\le\log v$, so either ordering gives coefficient square sums bounded by the respective scales times $O(\log^2 P)$. Cauchy in $m$ and expansion leave pairs $v,v'$ with an inner unweighted sum over a subinterval of $[M,2M]$ (intersect both product restrictions). The phase is $V/m$ for $V=W(1/v-1/v')$. Pairs with $|v-v'|\le NP^{-0.0005}$ have total absolute coefficient weight $\ll N^2 P^{-0.0005}\log^2 P$ by bounding each shift by the square sum. Use the trivial inner bound there. Otherwise
$$
 |V|/M\asymp (|W|/P)|v-v'|/N
$$
is between $M^{0.0004}$ and $M^{2B+6}$ eventually. Thus the squared bilinear sum is $\ll_A P^2\log^4 P(P^{-0.0005}+\log^{-A}P)$. Choosing a larger fixed $A$ absorbs square roots and dyadic losses. Prime powers beyond primes cost $O(\sqrt P\log^2 P)$, proving (1).

### One block and one cosine

Suppose instead $d\to\infty$ and $\log n\le\tfrac14\log d\log\log d$. Use only the elementary input of [the locality draft](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/README.md), namely $j>n/3$, $d=o(n)$, $t/n\ll(\log n)/\sqrt d=o(1)$ and at least $d/100$ distinct shared primes above $d$. Shared primes above $2d$ divide $\binom{t+2d}{2d}$, so $t\ge d^{1.004}$ eventually by [the first reduction](asymptotic-reduction.md).

Take $P=d\log^4 d$. The log weight of primes in $(P,8P]$ is $\asymp P$ by elementary Chebyshev bounds. For clarity, the central binomial coefficient at $2m$ lies between $4^m/(2m+1)$ and $4^m$. Each prime power contributes at most one copy of the prime to that coefficient by the floor formula, and each prime in $(m,2m]$ contributes once. Higher powers cost $O(\sqrt m\log^2 m)$ in log weight. Dyadic summation of the upper bound and the lower bound directly give $0.6x\le\sum_{p\le x}\log p\le2x$ eventually.

Let $Z=j$ or $j+t+d$ and $d/\log^2 d\le\ell\le d$ integral. Set $w=\ell/(8P)$, and let $f$ be the periodic triangle supported on $[0,w]$ of height one at $w/2$. Sum
$$
 (\log p) f(Z/p)(1-\cos(2\pi t/p))
$$
over the prime block. The triangle has mean $w/2$ and Fourier coefficients $O(\min(w,1/(wh^2)))$ for $h\ne0$ by integration twice piecewise. Absolute coefficient sum is $O(1)$ and the tail beyond $|h|>P$ is $O(1/(wP))$. For $|h|\le P$ and $|k|\le1$ the nonconstant phases satisfy
$$
 P^{1.001}\le t\le|hZ+kt|\le P^{B+2}
$$
eventually since $Z\asymp n$ and $t=o(n)$. By (1) with $A=10$ the sum is $\gg wP\asymp\ell$, as $w\gg\log^{-6}P$.

Every contribution has $Z\bmod p<\ell$, so $p$ divides a term of the selected block ending at $Z$. Shared primes would satisfy $\|t/p\|\le2d/P$, hence their entire contribution is $O(d^2/P)=o(\ell)$. This leaves $\gg\ell$ log weight of unmatched primes, since the test factor is at most two.

Finally $X_{0:c}\mid Y$ and $Y_{b:d}\mid X$ force both $a,c<d/\log^2d$. Thus $b=d-a\sim d$. The middle identity
$$
 Y_{c:d}(Y_{0:c}-X_{0:c})=X_{0:b}(Y_{b:d}-X_{b:d})
$$
forces all unmatched primes at $Z=j,\ell=b$ into the positive difference $Y_{0:c}-X_{0:c}$ of log at most $c\log n=o(d)$, a contradiction.

### Scope and checks

This is a hand proof for review. An integer test of the Vaughan identity on $2^{14}<x\le2^{17}$ used the independent coordinates of $\log p$ for $p=2,3,5,11,17$ with $U=\lfloor(2^{14})^{1/4}\rfloor$. All 573,440 coordinates matched. In the same prime block, testing the support inequality $0<8P(Z\bmod p)<\ell p$ on 372,636 synthetic inputs gave 711 hits, including seven shared hits all obeying the cosine restriction. These arithmetic checks do not certify the asymptotic rates. In the [coordinator's stronger argument](coord-window.md), the second bump integral is at least $(1/2-2/T)$ times its mean for $T=t/P\ge10$ by complete periods. The stated integration by parts cost is uniform in the first width because the mean-zero primitive is $O(w)$. Next test is to go below the stronger MRSTT exponent by using shifted prime windows or stronger reciprocal-sum estimates. No classification follows here.
