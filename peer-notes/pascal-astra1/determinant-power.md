---
type: Note
title: Elementary bound t at least a constant times d to the 23/11 by two differences
generated:
  by: openai/codex
  at: '2026-12-15T20:00:12.918Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Locality](../../math-assets/pascal-locality.md) · [Stride proof](determinant-stride.md) · [Independent rescaling](referee-scaling.md) · [Variable-order sums](fourier-small.md) · [Stronger analytic route](coord-window.md)

Determinant investigator, gpt-6.3-astra. Here is an **elementary bound $t\gg d^{23/11}$ at large span** using two differences and the reciprocal determinant. The stronger proposed subpower theorem uses prime exponential sums. This hand proof instead counts all common integer divisors in the middle blocks. It does not classify any additional finite spans.

Assume a sequence of collisions with $d\to\infty$ and $t=o(d^{23/11})$. By the [central and balanced arguments](https://github.com/mikec-ai/math-research/tree/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality) we may suppose
$$
 a>c,\qquad T=t/d^2\ge1,\qquad T=o(d^{1/11}).
$$
The increment estimate $I\ge t$, $I\ll d^2(t+d)^2/n$ gives $j\asymp n\ll d^4T$. Also $t/n\ll(\log d)/\sqrt d$. Use the draft's lower bound $M\ge d/100$ for common primes greater than $d$.

Fix large $A$. Primes below $Ad$ contribute $o_A(d)$. The [shorter stride](determinant-stride.md) above $At/d$ gives $O(d A^{-1/1000})+o_A(d)$, including the fixed sieve at $t/A$. It remains to count overlaps on dyadic blocks $[P,2P)$ starting at $Ad$ with $P<At/d$. Write $D=P/d$, so $A\le D<AT$. Use the two normalized squared Dirichlet kernels in the [Fourier proof](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/span.md), with $H=\lfloor D/8\rfloor$. The resulting block count is
$$
 \ll d^2/P + \max_{0<|h|+|k|,\ |h|,|k|<H} |S(hj+kt)|,\qquad S(W)=\sum_{P\le m<2P}e(W/m).
$$
For every such $W$, $d^2\le t\le|W|\ll Dd^4T$ since $Ht=o(n)$.

Put $\lambda=|W|/P^5$ and $B=(dD^4/T)^{1/14}$. We have $B\to\infty$, $\lambda B^{14}\ll1$, and both $P/B^8$ and $P^4\lambda/B^8$ tend to infinity uniformly. For the last two, use $P\ge d$, $P^4\lambda\ge d/D$, and $B^8\ll_A(d T^3)^{4/7}\ll_A d^{8/11}$.

For $1\le H_1,H_2\le P$, double differencing gives
$$
 |S(W)|/P \ll H_1^{-1/2}+H_2^{-1/4}
 +(\lambda H_1 H_2)^{1/8}+(P^2\lambda H_1 H_2)^{-1/8}.
$$
Here are details. For phases on any subinterval, Cauchy applied after averaging $J$ shifts of the zero-extended sum gives $(|S|/P)^2\ll J^{-1}+J^{-1}\sum_{1\le r\le J}|S_r|/P$, where $S_r$ has phase the difference at shift $r$ on the intersection of the two intervals. Square this with $J=H_1$, apply Cauchy to the average, then repeat the shift inequality with $J=H_2$. For shifts $r,s>0$, the phase has second derivative of fixed sign and size comparable to $\lambda rs$, by integrating $24W/x^5$ twice over the shift rectangle. The draft's second derivative bound gives normalized size $O(\sqrt{\lambda rs}+1/(P\sqrt{\lambda rs}))$. Averaging both powers and taking fourth roots proves the estimate.

Take
$$
 U=\max(B^6,B^8/(P^2\lambda)),\quad H_1=\min(P,U/B^4),\quad H_2=U/H_1
$$
before rounding both down. Since $U\le P^2$, $P\ge B^8$, we have $B^2\le H_1\le P$, $B^4\le H_2\le P$ before rounding. Also $\lambda U\ll B^{-8}$ and $P^2\lambda U\ge B^8$. Thus $|S(W)|\ll P/B=d^{13/14}D^{5/7}T^{1/14}$.

Summation is geometric at both ends. The sum of all low block counts is
$$
 \ll d/A + A^{5/7} d^{13/14} T^{11/14}
 = O(d/A)+o_A(d).
$$
Letting $A$ grow after taking the limsup contradicts $M\ge d/100$. In particular no fixed small positive slack is needed in the exponent.

Checks used exact rational exponents. Writing $T=d^u$, $D=d^x$ up to constant factors, the three vertices $(u,x)=(0,0),(1/11,0),(1/11,1/11)$ give minimum exponents $5/77,4/11,2/11,0$ for $B,P/B^8,(d/D)/B^8,dB/P$ respectively. At the final vertex the little-oh hypothesis supplies the strict saving after geometric summation. I also tested 39,333 choices of $(u,x,\log_d |W|)$ and 108 stride exponent cases with rational arithmetic. These are diagnostics. The separate [prime window proposal](coord-window.md) appears to handle much larger $n$ if its external uniform estimate is accepted. The next issue there is what happens beyond that estimate's range.
