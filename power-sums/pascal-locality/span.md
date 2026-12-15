# A uniform span estimate

We use [the setup and estimates (1)–(4)](README.md). Suppose, for a contradiction, that along a sequence of collisions

$$
 d/(n^{1/3}(\log n)^{2/3})\longrightarrow\infty .
$$

In particular $n^{1/3}\le d\le n^{0.76}$ eventually, $t\le n\log n/\sqrt d$, $t+2d\le n^{0.84}$ eventually and $j>n/3$. We will show that the number of common primes $p>d$ is $o(d)$, contradicting (2). We use primality only at the small end. All constants in this proof are absolute.

## Low and high ranges

The primes up to $d\sqrt{\log n}$ contribute $o(d)$ by Chebyshev's bound. Above that split into dyadic blocks $P\le p<2P$, starting at $P=d\sqrt{\log n}$. Only $P\le t+2d$ matter. Thus $t\ge P/2$ on the remaining blocks for large $n$.

For $P\ge P_0=\sqrt{nd}/(\log n)^2$ count integers $m$ in the block dividing both an $X_h$ and a $Y_k$. Write $um=j-h$ and $vm=t+1+h+k$. Then $1\le v\ll t/P$, $u\asymp n/P$ and
$$
 |u-vj/t|\ll nd/(tP).
$$
For fixed $v$ this bounds the choices of $u$, and for fixed $u$ the condition $j-d<um\le j$ bounds the choices of $m$. The count is therefore
$$
 \ll \frac{t}{P}\left(1+\frac{nd}{tP}\right)
 \left(1+\frac{dP}{n}\right)
 =\frac{t}{P}+\frac{nd}{P^2}+\frac{td}{n}+\frac{d^2}{P}.
$$
Each term summed over these blocks is $o(d)$. Indeed $t/P_0\le \sqrt n(\log n)^3/d$, $nd/P_0^2=(\log n)^4$, $td/n\le\sqrt d\log n$ and $d/P_0\le n^{-0.12}(\log n)^2$. There are $O(\log n)$ blocks.

## A reciprocal sum estimate

Write $e(x)=\exp(2\pi i x)$. For $W\ne0$ use the elementary second derivative estimate
$$
 \left|\sum_{P\le m<2P} e(W/m)\right|
 \ll \sqrt{|W|/P}+P^{3/2}/\sqrt{|W|}. \tag{5}
$$
For completeness, put $\lambda=|W|/P^3$. The derivative of $W/x$ is monotone and the second derivative has absolute size between $\lambda/4$ and $2\lambda$. When $\lambda\ge1/16$ use the trivial estimate. Otherwise remove the intervals where the derivative is within $\sqrt\lambda$ of any integer. There are $O(1+P\lambda)$ such intervals of length $O(1/\sqrt\lambda)$. On each complementary interval the sum is $O(1/\sqrt\lambda)$: successive phase increments are monotone within one interval $[k+\sqrt\lambda,k+1-\sqrt\lambda]$ by the mean value theorem. Telescope successive exponentials with multiplier $1/(e(u)-1)$ evaluated at the increment $u$. Its maximum and total variation there are $O(1/\sqrt\lambda)$ by the cotangent formula. Summing the bounds gives (5).

## Intermediate blocks

Take $d\sqrt{\log n}\le P<P_0$ and $H=\lfloor P/(8d)\rfloor\asymp P/d$. The nonnegative function
$$
 K_H(x)=H^{-2}\left|\sum_{a=0}^{H-1}e(ax)\right|^2
$$
is bounded below by an absolute positive constant for $\|x\|\le2d/P$, since the phases fit in a quarter circle. Its Fourier coefficients are at most $1/H$ and supported on $|h|<H$. By (4) the count on the block is bounded by a constant times
$$
 \sum_{P\le m<2P} K_H(j/m)K_H(t/m)
 \le H^{-2}\sum_{|h|,|k|<H}\left|\sum_{P\le m<2P} e((hj+kt)/m)\right|.
$$

The zero frequency gives $O(d^2/P)$. For all nonzero phases to which (5) is applied, the first term of (5) costs $O(\sqrt{n/d})$ in total after averaging since $|hj+kt|\ll Hn$. We detail the other contributions to handle near cancellation.

* For $h=0$, $k\ne0$, the second term in (5), summed and normalized, is $\ll P^{3/2}H^{-3/2}/\sqrt t\ll d\sqrt{d/P}$ since $t\ge P/2$.
* For each $k$, set aside the nearest integer $h$ to $-kt/j$ (choose either at a tie). For all other $h\ne0$, $\sum |hj+kt|^{-1/2}\ll\sqrt{H/n}$ at fixed $k$ by spacing. The second term thus gives $\ll P^{3/2}/\sqrt{nH}\ll P\sqrt{d/n}$ after averaging.
* Among the set-aside frequencies with $h\ne0$, those with $|hj+kt|\ge n^{0.9}$ contribute through the second term at most $O(P^{3/2}/(Hn^{0.45}))=O(d n^{-0.03})$ by $P\le n^{0.84}$.
* For all $h\ne0$ with $|hj+kt|<n^{0.9}$, including exact zero, use the trivial bound $O(P)$. Such $h$ satisfy $1\le |h|\ll Ht/n$. For each there are $O(1+n^{0.9}/t)$ choices of $k$. After averaging this gives $O(d(t/n+n^{-0.1}))$.

The full block bound is consequently
$$
 \ll d^2/P+\sqrt{n/d}+d\sqrt{d/P}
      +P\sqrt{d/n}+dn^{-0.03}.
$$
The first and third terms sum geometrically to $o(d)$ from the lower cutoff. The fourth sums to $O(d/(\log n)^2)$ from the upper cutoff. The last gives $o(d)$, and the remaining $O(\sqrt{n/d}\log n)$ is $o(d)$ by our contradiction hypothesis. This proves $d=O(n^{1/3}(\log n)^{2/3})$.

No lower bound on the supply of large primes in a prescribed short interval is needed. The argument bounds overlaps from above, and the factorial identities force the lower bound (2).
