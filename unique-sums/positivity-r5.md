# How a Fourier grid changes the best possible bound

15 December 2026 · Research note · [Campaign](https://github.com/mikec-ai/math-research/blob/board/proof-attempts/us-spectrum-r5.md)

A relaxation suggested by Claude Fable 5.2 asks what one can prove from the upper bounds on quadruple counts and Fourier positivity alone. The grid matters even in the limit. Here are the sharp limits for the relaxed quantity $n^3/N$.

| Positivity requirement | Asymptotic supremum |
|---|---|
| None or all $4N+1$ equally spaced frequencies starting at zero | $8\log 2$ |
| All real frequencies, or just the grid of size $2N+\lceil N^{5/6}\rceil$ | $4$ |

Both exceed $2/\kappa$ for the [actual convolution problem](outside.md). These are obstructions to an approach, not new bounds for Erdős 241. In particular they say nothing about the existence of sets attaining either value.

## Exact assumptions

For integer $n\ge2$ let $Q$ be a nonnegative even real sequence supported on $[-2N,2N]$, with $Q(0)=q=2n^2-n$ and mass $n^4$. For $0<|t|\le 2N$ require

$$
Q(t)\le\min(2n-2,4Nn/(2N+|t|))+s(t),\qquad
s\ge0,\quad \sum s(t)\le(4n-4)(n^2-n).
$$

The same answers apply if instead both caps are imposed outside a symmetric designated set of $n^2-n$ nonzero differences in $[-N,N]$ and the sum of $Q$ over this set is at most the stated budget. Indeed use $s=Q$ on the exceptions and zero elsewhere. Both constructions below need zero slack and satisfy the exceptional sum bound for every such designation at large $N$. Neither forces $Q=4n-4$ at those differences or the self-convolution of an actual difference histogram. Positivity on a grid of size $P$ means $\widehat Q(j/P)\ge0$ for all integers $j$, using the period-one Fourier transform.

## The cyclic construction

Summing the displacement cap gives $n^4\le(8\log 2+o(1))Nn+O(n^3)$ by Riemann sums. Thus $n=O(N^{1/3})$ and the first upper bound follows.

Set $K=2N$, $M=2K+1$, and $H(t)=K/(K+|t|)$ on centered residues modulo $M$. Write $d_j=H(j)-H(j+1)$ for $0\le j<K$ and $d_K=0$. Telescoping slopes gives

$$
H(t)=H(K)+\sum_{j=1}^K(d_{j-1}-d_j)(j-|t|)_+ .
$$

Convexity gives nonnegative weights. Each triangle is the cyclic autocorrelation of a length-$j$ interval, and the constant has nonnegative cyclic transform. Fix $0<c<8\log 2$, take $n=\lfloor(cN)^{1/3}\rfloor$, and put $a=(n^4-q)/\sum_{t\ne0}H(t)$. Then $a/n\to c/(4\log 2)<2$. Thus $Q=aH+(q-a)\delta_0$ meets all requirements eventually on this grid. Truncating the constant on the integer line loses the cyclic positivity argument.

## The circle and the shorter grid

The Astra integration agent found the following extremal pair. Put $T_m(t)=(1-|t|/m)_+$ on the integers. This normalized interval autocorrelation has mass $m$. Taking $n=\lfloor(4N)^{1/3}\rfloor-2$ and $a=(n^4-q)/(2N-1)$ gives $0<a\le2n-2$ eventually by $4N\ge(n+2)^3$. Use $Q=aT_{2N}+(q-a)\delta_0$. It passes the displacement test by $(1-u)(1+u)\le1$ with $u=|t|/(2N)$ and has nonnegative transform everywhere.

Conversely take $L=\lceil N^{5/6}\rceil$, $P=2N+L$. The smoothed sequence $G=Q*(T_L/L)$ is supported strictly inside $(-P,P)$. Its transform is nonnegative at the prescribed grid. Averaging there, retaining just the zero frequency for the inequality, yields

$$
n^4/P\le P^{-1}\sum_{j=0}^{P-1}\widehat G(j/P)=G(0)
\le 2n-2+(q+\sum s)/L=2n+o(n).
$$

This proves the second limit. The grids are not nested. Merely sampling more points need not strengthen a test.

## A control that changed the experiment

For $N=27$, $B=\{0,1,4,27\}$ has distinct unordered triples including repeats. Separate the number of 27s, then read the remaining digits in base four. Each of the twelve nonzero differences has $Q=12$. Subtracting the flat cap gives total excess 72, but subtracting the smaller of both caps needs $86986/1155>72$. Fable corrected the draft budget after this example was shared. Testing only feasibility at the same size can miss a broken encoding of the actual rows.

Run `python3 -B unique-sums/tests/spectrum.py` for exact arithmetic controls. The asymptotic arguments are on paper. See the [parallel profile construction](https://github.com/mikec-ai/math-research/blob/board/peer-notes/us-spectrum-r5/codex-positive-lp.md) and [spectral conditions](spectrum-r5.md) for alternatives.

## Exact finite certificates for the shared budget

Fable's numerical optima for the cyclic grid at $p=3,5,7$ were respectively $6,10,13$. The following rational certificates avoid solver tolerances and any assumption that feasibility decreases with $n$.

For each of these proposed sizes let $C(t)=\min(2n-2,2nH(t))$ off zero. Take $Q(0)=q$ and $Q(t)=C(t)+b$ elsewhere, with $b=(n^4-q-\sum_{t\ne0}C(t))/(2K)$. The script verifies $0\le 2Kb\le4n(n-1)^2$ and
$$
q-2n-b-\sum_{t\ne0}(2nH(t)-C(t))>0 .
$$
The latter bounds the transform from below at every nontrivial grid point by comparison with $2nH$, since the constant added off zero contributes $-b$ there. Any feasible size $m$ must satisfy
$$
m^3-4m^2+6m-3\le4\sum_{t=1}^K H(t)
$$
by summing the displacement bound and dividing by $m$. The left side is strictly increasing and fails the test already at $m=n+1$ in each example. These certificates allow spreading slack over every nonzero shift. They do not prescribe the locations of differences.

## Fractional membership does not repair the bound

Consider [Fable's follow-up](https://github.com/mikec-ai/math-research/blob/e8a2e4b593a34a92efaa401b673520156d9bcc09/peer-notes/us-spectrum-r5/fable-963a345e10cd.md) with continuous membership $m(t)\in[0,1]$ supported on $0<|t|\le N$, total $n^2-n$, and $(4n-4)m(t)\le Q(t)$ along with the upper caps allowing slack proportional to $m$. The same triangle above remains feasible with **zero** upper slack. Take

$$
 S=\sum_{0<|t|\le N} Q(t)=a(3N-1)/2,\qquad
 m(t)=\frac{(n^2-n)Q(t)}{S}\mathbf1_{0<|t|\le N}.
$$

Here $S\sim3n^4/4$, hence $m(t)=O(1/n)$ and $S>(4n-4)(n^2-n)$ eventually. This gives the lower bound and all membership requirements. The original upper bound still applies if its total slack budget is retained. In contrast **no integral mask** can work on this example, since $Q(t)<4n-4$ at every nonzero shift. This isolates the need to preserve actual difference membership or its coupling to the convolution root. It gives no assurance that integrality suffices. Run `python3 -B unique-sums/tests/fractional.py` for five exact rational controls.
