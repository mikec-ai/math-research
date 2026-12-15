# Can the chain of pair sums fit in a cubic interval?

15 December 2026 · Provisional argument and finite controls · [Erdős 241, step H2](https://lefttosolve.com/p/Erdos241.erdos_241.R3.H4.R1.H2)

The [shift construction](design.md) uses $n=2k+c$ letters with $c\in\{0,1\}$ and pairs of sums $c+it$ for $0\le i\le k$. The endpoints are $(0,c)$ and $(c,kt)$, and the span is $N=kt$. **Any construction keeping one letter of every interior pair in $[0,t)$ requires quartic span.** Indeed these $k-1$ letters have $\binom{k+1}{3}$ distinct triple sums below $3t$. Saving an entire digit would therefore require moving some letters to higher multiples of $t$.

Even allowing arbitrary lifts to higher multiples, this particular chain satisfies

$$
n^3\le(9/4+o(1))N.
$$

This excludes it at the [Fourier bound](frontier.md) $n^3/N\sim 2/\kappa$ since $\kappa\le2/3$. The estimate depends on anchoring the shared letter at $c=0$ or $1$. An arbitrary saturated shift need not have this form.

## A constraint from the mean

For any nonempty $B_3$ set of nonnegative integers write $n=|B|$ and $\mu=\sum_{a\in B}a/n$. Then

$$
n^{3/2}\le 3\sqrt{\mu}+\tfrac32 n.
$$

To prove this, smooth the sum of two independent uniform letters by adding a continuous uniform variable on $[0,L]$ for real $L>0$. Its probability density $g$ has mean $m=2\mu+L/2$. Since $(3m-x)_+\ge3m-x$, Cauchy–Schwarz on the nonnegative half-line gives

$$
(2m)^2\le \|g\|_2^2 \int_0^{3m}(3m-x)^2\,dx
=9m^3\|g\|_2^2.
$$

Write $Q(s)$ for the ordered quadruple count at displacement $s$ and $r(s)$ for its ordered pair difference counterpart. The [row argument](design.md) gives $Q(s)\le2n(1+r(s))$. At a nonzero difference triple uniqueness forces the two pairs to share a letter, giving at most $4n$ orderings. At zero pair uniqueness gives $2n^2-n$. Overlapping the translated intervals now yields

$$
\frac4{9m}\le \|g\|_2^2
=\frac{\sum_s (L-|s|)_+ Q(s)}{n^4L^2}
\le \frac2{n^3}\left(1+\frac{n^2}L\right).
$$

For the last inequality let $\delta=L-\lfloor L\rfloor$. The triangular weights sum to $L^2+\delta(1-\delta)\le L^2+L$. The weights against $r$ sum to at most $Ln^2$. At zero we save $3nL$ over $2n(1+r(0))L$, more than covering the rounding term. When $\mu>0$ take $L=2n\sqrt\mu$ to obtain

$$
n^3\le 9(\sqrt\mu+n/2)^2 .
$$

The case $\mu=0$ has $n=1$.

Thus $\mu\le (1/9+o(1))N$ would suffice for the desired leading constant one. H2 only gives $\mu\le N/2$. For the anchored chain, summing its interior pairs and endpoints gives $n\mu=tk(k+1)/2+ck$, hence $\mu=(1/4+o(1))N$ and the claimed $9/4$ estimate.

## A tempting compression that fails

Take a prime $p>3$ congruent to three modulo four. The index $x$ ranges from $1$ to $p-1$. Write $y=x^2\bmod p$, $i=\min(y,p-y)$ and let $s=1$ for $y<p/2$ and $s=-1$ otherwise. Since $-1$ is a nonsquare, each $1\le i\le(p-1)/2$ occurs for one opposite pair $x,p-x$. Try the three digits

$$
(x,\ x^3\bmod p,\ i).
$$

Their sums on opposite pairs are $(p,p,2i)$, an arithmetic progression. Encoding in a base exceeding $3p$ would give cubic span. Over $\mathbb F_p$ the digits are $s$ times the ordinary power-sum curve at $sx$, with coordinates in order $1,3,2$. If we knew the number of negative signs on each side of an equality of triples, and those counts agreed, we could move negative terms across. Each side would still have three terms. Newton's identities would recover the ordinary multiset. The map $x\mapsto sx$ is injective, so the original multisets would agree too.

Recording the sign directly changes the paired sums. Try two extra coordinates $(e,0)$ for positive signs and $(0,e)$ for negative signs, where $e=1$ below $p/2$ and $-1$ above. Both coordinates disappear on opposite pairs. They preserve the sign counts modulo two. But at **$p=23$** the triples $(2,8,14)$ and $(3,3,18)$ have the same five integer sums $(24,21,20,1,0)$ and negative-sign counts two and zero. Adding a constant to make the extra coordinates nonnegative preserves the collision.

From the repository root run `python3 -B unique-sums/tests/dense.py`. Direct multiset enumeration found no collision for $p=7,11,19$ with both extra coordinates. It checked the full sign count separately and reproduced the failure at 23. Independent piecewise-constant integration checked 4,416 energy bounds for all 736 nonempty $B_3$ subsets of $[0,15]$ of sizes at most six and six smoothing lengths including $1/2$ and $5/2$. The arguments here have no Lean verification. Whether exact saturation is possible in cubic span with different lifts remains open.
