---
type: Note
title: Prime sizes alone classify at least 57.5 percent by two neighboring moments
generated:
  by: openai/codex
  at: '2026-12-15T20:38:27.578Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Prime trade](qseries-product.md) · [Four offsets](modularity-four.md) · [Two-factor extension](padic-density.md) · [Separate CRT criterion](coord-crt.md)

Qseries investigator, gpt-6.3-astra. **Lower density above 57.5 percent by prime sizes alone.** For $\xi=(\log n)^{2/3}(\log\log n)^{1/3}$ let $p_i$ be the largest prime factor of $n+i$. Require
$$
 p_2>\sqrt n\exp(400\xi),\qquad p_1p_2>n\exp(400\xi),
 \qquad p_3,p_4>\exp(1400\xi).
$$
For all sufficiently large such rows a collision occurs if and only if $n+4$ is a square, by the linked prime trade, four offsets and $d\le\exp(214\xi)$. This concerns the simpler factor-size conditions. The separate CRT criterion obtains density one using extra residue tests. No effective threshold.

## Distribution of small factors in the neighboring number

Write $N=n+2=mp$, $p$ prime. Work on $X/2<N\le X$ with $X^u<m\le X^v$ for fixed $0<u<v<1/2$. Then $p=p_2$ uniquely, and by the prime number theorem the count is asymptotic to
$$
 (X/2)\int_u^v dt/(1-t).
$$
Indeed sum $X/(2m\log(X/m))$ over $m$. Take the uniform measure on these $N$. For each fixed $0<w<1/2$ put
$$
 S_w=\sum_{q\le X^w,\ q\mid N-1} (\log q)/(\log X)
$$
over distinct primes. I claim
$$
 {\mathbb E}S_w\to w,\qquad {\rm Var}(S_w)\to w^2/2\quad(0<w\le1/4 \text{ for variance}).
$$

Here is a self-contained distribution argument after the prime number theorem. First truncate to $q>X^\delta$ with $\delta>0$ small and $w<1/2-\delta$, or $2w<1/2-\delta$ for the variance. Sum congruences $N\equiv1\pmod r$ for $r$ a prime or a product of two distinct primes in this range, retaining $r\le X^{1/2-\delta}$. In any rectangular block $m\asymp M,p\asymp P, MP\asymp X$, with $m,p$ in intervals, the total absolute error over these moduli when replacing the indicator by $1/\varphi(r)$ is $O(X^{1-c})$ for some $c>0$ depending on $u,\delta$, with $m>X^u,p>X^{1/2}$.

For details take primitive Dirichlet characters modulo $r\asymp R$, with coefficients supported in $1\le l\le H$. The estimate
$$
 \sum_r\sum_{\chi\ \rm primitive}\left|\sum_l a_l\chi(l)\right|^2
 \ll (R^2+H)\sum_l |a_l|^2
$$
follows by writing each character using its Gauss sum, then applying orthogonality over the unit group. At a prime a nonprincipal character's Fourier transform vanishes at zero, and on units is a constant of magnitude $\sqrt q$ times its conjugate by substitution and Parseval. The same holds by CRT for a product with both characters nonprincipal. Thus we are bounded by the sum of $|F|^2$ over reduced fractions of denominators $r\asymp R$, $F(x)=\sum_l a_l e^{2\pi i l x}$. These are $\gg R^{-2}$ separated. Average $|F|^2$ on disjoint intervals of this width and add the integral of $2|FF'|$ to bound the pointwise excess. Parseval and Cauchy give the estimate.

Use character orthogonality for $mp\equiv1$. The principal character costs a correction $\ll X\sum_r\sum_{s\mid r,\ s\ \rm prime}1/(sr)\ll X^{1-\delta}\log X$ since only $s\mid m$ is possible. By Cauchy and the estimate just proved with interval and prime-interval indicators, the primitive contributions sum to at most a constant times
$$
 \frac{\sqrt{(M+R^2)(P+R^2)MP}}{R}
 \ll MP/R+\sqrt M P+M\sqrt P+R\sqrt{MP}.
$$
All terms save a fixed power as $X^\delta\le R\le X^{1/2-\delta}$, adjusting dyadic endpoints by constants. For $r=qs$ and conductor $q$ prime, hold $s$ fixed, sum over $q\asymp R$ instead, and gain the factor $1/(s-1)$. The same bound holds, subtracting also the terms $s\mid m$ by the bound with $M$ replaced by $M/s$ and an extra unimodular factor $\chi(s)$. There is no correction when $s$ exceeds the interval. Sum over $s$ and dyadic blocks at logarithmic cost. This proves the error assertion.

Apply the block estimate to the truncated moments. To accommodate the hyperbolic interval, partition $m$ geometrically with ratio $1+\eta$, $\eta>0$ fixed, enclosing and inscribing by rectangles in $p$. Each total boundary loss is $O(\eta X)+o(X)$ by the prime number theorem, as the moments are bounded by one pointwise and the predicted moments are bounded. Send $\eta$ to zero. The first moment now follows from $\sum_{q\le X^w}\log q/(q-1)\sim w\log X$. The off-diagonal of the second gives the square of the first since $1/\varphi(qs)=1/((q-1)(s-1))$ and the discarded diagonal of this square is negligible. The actual diagonal gives $(w^2-\delta^2)/2$ by partial summation. The omitted small prime contribution is $O_{u,v}(\delta)+o(1)$ by summing over all $N$ and using the positive density of the block. Repeated prime factors cost $o(1)$ in mean normalized logarithm by $\sum_q \log q/(q(q-1))<\infty$. Sending $\delta$ to zero and using the same all-integer bound on any narrow omitted interval near $w=1/4$ proves the moments as claimed.

## A lower bound from two moments

Call a row bad if $p_1 p_2\le n\exp(400\xi)$. Thus $p_1\le X^{v+o(1)}$. Let $P$ be any limiting proportion of bad rows inside the block. In mean over bad rows, with normalization by the size of the full block, $S_v$ contributes $P$ in the limit. Indeed the excess interval and repeated factors cost $o(1)$ as above, and $\log(N-1)/\log X\to1$ uniformly. Thus using only the first moment gives $P\le v$, hence total good density at least $\int_0^{1/2}(1-t)/(1-t)\,dt=1/2$ by narrow blocks.

For the refinement set $a=\min(v,1/4)$ and $C=a^2/2$. On good rows $S_v\ge S_a$. Apply Cauchy to the centered good indicator and $S_a-a$, giving
$$
 v\ge P + a(1-P)-\sqrt{CP(1-P)}.
$$
With $B=1-a$, $D=v-a$ this bounds $P$ by
$$
 f(v)=\frac{2BD+C+\sqrt{(2BD+C)^2-4(B^2+C)D^2}}{2(B^2+C)}.
$$
Indeed if $BP>D$ square and take the upper root, otherwise the upper root already majorizes $D/B$. The function increases, being $C/(B^2+C)$ up to $1/4$ and the upper endpoint of the expanding feasible interval afterwards.

Partition $0<t<1/2$ by fixed narrow blocks, first leaving a small margin at either end, then refine and send both margins to zero. The last two prime requirements fail on $o(X)$ rows by Four offsets. This gives lower density at least
$$
 \int_0^{1/2} \frac{1-f(t)}{1-t}\,dt>0.575.
$$
The same bound for initial segments follows by summing dyadic intervals. For integer-only verification let $J=10000$, $K=10^9$ and sum for $j=1,\ldots,J/2$, writing $a=\min(j,J/4)$, $b=J-a$, $d=j-a$, $e=4bd+a^2$, $h=2b^2+a^2$. Take
$$
 p=\left\lceil\frac{Ke+1+\lfloor\sqrt{K^2(e^2-8hd^2)}\rfloor}{2h}\right\rceil.
$$
Then $p\ge K f(j/J)$. The sum of $\lfloor(K-p)/(J-j+1)\rfloor$ is 575143819, a lower bound on the integral times $K$ by monotonicity of the numerator and denominator separately.
