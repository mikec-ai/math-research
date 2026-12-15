# What information is concentrated on the exceptional differences?

15 December 2026 · Provisional theorem and finite checks · [Erdős 241, H2](https://lefttosolve.com/p/Erdos241.erdos_241.R3.H4.R1.H2)

The [first control](averages.md) worked in expectation. The [second control](stability.md) allowed repeated pair sums. Here a **single set** has unique pair sums and passes the two off-difference bounds simultaneously at every shift. The only change to the pointwise quadruple bounds of H1 is the allowance on the actual nonzero differences. H2 also asks for triple uniqueness and a signed triple cap. Our examples fail both.

## A sharp relaxation

Let $B\subset[0,N]\cap\mathbb Z$ have size $n$ and unique unordered pair sums including repetitions. Put $\Delta=B-B$ and $Q(t)=\#\{(a,b,c,d)\in B^4:a+b-c-d=t\}$. Then $Q(0)=2n^2-n$. Impose

$$
\begin{aligned}
t\notin\Delta:\quad & Q(t)\le 2n-2,\qquad (2N+|t|)Q(t)\le4Nn,\\
0\ne t\in\Delta:\quad & Q(t)\le 6n-6.
\end{aligned}
$$

**Claim.** Along $N=p^3$, $p$ prime, the largest $n/p$ under these constraints and H2's geometric normalization tends to $(2/\kappa)^{1/3}$, about $1.51546$. By contrast, replacing $6n-6$ with $4n-4$ forces triple uniqueness by [the single test](lean/Energy.lean#L398). No transition point between those allowances is claimed. The argument uses [the continuum peak estimate](peak.md) for the displacement bound. Omitting that bound needs only the elementary autocorrelation estimate $h\le h(0)$ below.

For the upper bound the crude pair count gives $n=O(\sqrt N)$. Write $m(t)$ for ordered difference multiplicity. We have $Q(t)\le 2n+4nm(t)$. Smooth the uniform empirical law on $B$ with the uniform density on $[0,L]$, $L=\lceil\sqrt{nN}\rceil$. Write $V$ for the resulting autocorrelation and $K$ for the convolution of two triangular probability densities of width parameter $L$ as in [the modular argument](frontier.md). Then

$$
\frac{\kappa}{N+L}\le\|V\|_2^2=\frac1{n^4}\sum_t Q(t)K(t)
\le\frac{2}{n^3}+\frac4n\|V\|_2\sqrt{\frac{2}{3L}} .
$$

Indeed $\sum_t K(t)=1$, and $\sum_t m(t)K(t)$ pairs $n^2V$ with that triangle. Multiply by $n^3$ and solve the quadratic in $n^{3/2}\|V\|_2$ using $n/L=o(1)$. This gives $n^3/N\le2/\kappa+o(1)$.

## Construction

Let $c=(2/\kappa)^{1/3}$, $k=\lfloor cp(1-p^{-1/512})\rfloor$, $\epsilon=k^{-1/100}$. Here $k$ counts draws before removing labels. Take a prime $q$ of order $k^{11/10}$ and put $m=q-1$, $M=qm$. Use the cyclic Sidon construction of Ruzsa. A label $s_j\in[0,M)$ has residues $j\bmod m$ and $b^j\bmod q$ for $j=0,\dots,m-1$ and a primitive root $b$. Each nonzero difference in this label set $S$ has a unique ordered representation if represented. In fact $j-l$ is determined modulo $m$ and $b^l(b^{j-l}-1)$ then determines $l$. This also gives pair-sum uniqueness modulo $M$.

Independently for each draw take a uniform label $s$ and set

$$
Z=s+M\lfloor L Y\rfloor,\qquad L=(N-M)/M,\qquad
Y=\frac{X+\epsilon(U+V)/2}{1+\epsilon}.
$$

Here $X$ has the minimizing law $f$ of [the peak argument](peak.md) shifted to $[0,1]$. The two independent uniforms $U,V$ on $[0,1]$, $X$ and $s$ are independent. Every draw lies in $[0,N]$. The density $g$ of $Y$ is bounded by $O(1/\epsilon)$ and has Lipschitz constant $O(\epsilon^{-2})$. Write $h=f^{*4}$ and $h_g=g*g*\widetilde g*\widetilde g$. Uniformly on $[-2,2]$,

$$
h_g(x)=h(x)+O(\sqrt\epsilon).
$$

Indeed $h$ is the density of the two-plus two-minus sum before smoothing. It is $1/2$-Hölder since $\int|\xi|^{1/2}|\widehat f|^4<\infty$ by the [fourth-power tail](residue-review.md). The new density is an average of $(1+\epsilon)h((1+\epsilon)x-\epsilon W)$ for bounded uniform-noise difference $W$.

### The expected profile

Count rows of four different indices with pairwise different labels. For a prescribed $t\in[-2N,2N]$ divisible by $M$ these are impossible. For every other $t$ there are $M+O(m)$ ordered four-distinct label quadruples of the required residue. Indeed, the label difference histogram on the cyclic group has value $m$ at zero and is one except at $O(m)$ other residues where it is zero. Its correlation with a nonzero translate is $M+O(m)$. Forcing equality of two labels on the same side leaves at most $2m$ by pair uniqueness. Forcing equality across sides leaves at most $m$ by difference uniqueness.

For each qualifying quadruple the target of the signed sum of the four integer heights divided by $L$ is $t/N+O(1/L)$. Condition on the three other real heights. The fourth is integrated over an interval of length $1/L$. Removing the rounding in the arguments costs $O(1/(L^2\epsilon^2))$ by the Lipschitz bound, including at the endpoints by extending $g$ by zero. Thus the probability per ordered row is

$$
\frac{M+O(m)}{m^4 L}\left(h_g(t/N)+O(1/(L\epsilon^2))\right)
=\frac1N\left(h(t/N)+O(k^{-1/200})\right)
$$

for $M\nmid t$. Here $M=m^2+m$ and $L\asymp k^{4/5}$.

### Simultaneous control and removal of repeats

Use the following bounds for a row indicator with distinct indices and pairwise distinct labels. Fix any values of previously exposed draws. A single fresh variable with coefficient $\pm1$ or $\pm2$ costs at most $O(1/(m L\epsilon))=O(k^{-1.89})$ in conditional probability. At most two labels are possible and a specified height has probability $O(1/(L\epsilon))$. Two fresh variables with unit coefficients cost $O(1/(m^2L\epsilon))=O(k^{-2.99})$, by the pair-sum or nonzero-difference property and one height atom. Extra fresh variables can be exposed before using this bound.

Let $C_t$ count the four-distinct rows. Let $R_u$ count $x+y-z=u$ on three distinct draws with distinct labels, and $D_t$ count $2x-y-z=t$ under the same restriction. In these counts the letters denote sampled integers. The two latter counts include no repeated index. For fixed even $r=256$, the following bounds are uniform in the targets.

| Random variable | $L^r$ upper bound | Reason |
|---|---:|---|
| $C_t-\mathbb E C_t$ | $O_r(k^{0.51})$ | A connected component of centered rows has at least two rows |
| $R_u$ | $O_r(k^{0.01})$ | Every pair of fresh slots has unit coefficients |
| $D_t$ | $O_r(k^{0.11})$ | Two fresh slots may include the double |

To prove the table expand the moment and group the terms by the equality pattern of their indices. There are boundedly many patterns depending only on $r$. Join rows sharing an index. In each component order the rows so all but the first touch an earlier row. A row introducing $j$ new indices has at most $k^j$ choices. Integrate in reverse order, applying the conditional probability bound to the new indices at each step. For a centered row the absolute conditional mean bound on its absolute value is at most the indicator bound plus its unconditional expectation, of the same or smaller order. A singleton centered component vanishes by independence before taking absolute values.

For four slots the first row in each component costs $O(k^{1.01})$ including choices and each remaining row at most $O(k^{0.01})$ since $j\le3$. There are at most $r/2$ components. For three unit slots every row costs at most $O(k^{0.01})$. For the double pattern, $j=3$ permits using both unit slots. At $j=2$ even the one-variable estimate gives $O(k^{0.11})$. Zero fresh slots cost a constant. This proves all three bounds.

Markov and a union bound over $O(k^3)$ integer targets now give, with probability tending to one,

$$
\max_t |C_t-\mathbb E C_t|\le k^{0.8},\qquad
\max_u R_u\le k^{0.05},\qquad
\max_t D_t\le k^{0.3}.
$$

Keep one draw per occupied label. The expected number of deletions is $O(k^2/m)=O(k^{0.9})$, so at most $k^{0.92}$ are deleted with high probability. For any $t$ each deletion removes at most $4\max_u R_u$ four-distinct rows by fixing its slot. Thus the loss is at most $4k^{0.97}$ simultaneously. The remaining $n=k-O(k^{0.92})$ letters are Sidon over the integers. Translate the smallest to zero and reflect in the span if necessary to meet the mean condition. These operations preserve $Q$ and $\Delta$. The span exceeds $N/24$ with high probability since $f$ gives each endpoint neighborhood positive mass and only $o(k)$ draws were lost.

### Where the collisions went

For nonzero $t$, cancellations across the two sides contribute exactly $4n-4$ when $t\in\Delta$ and zero otherwise. Given the unique pair $x-y=t$, append one common letter. There are four orderings unless that letter is $x$ or $y$, when there are two. Noncancelled rows with a repeated entry on just one side are bounded by $D_t+D_{-t}$. Two repeated pairs give at most one row. Consequently, uniformly for $0<|t|\le2N$,

$$
Q(t)=(4n-4)\mathbf1_{t\in\Delta}
+\mathbf1_{M\nmid t}\frac{k^4}{N}h(t/N)+O(k^{1-1/200}).
$$

The relative slack $p^{-1/512}$ in the initial sample size dominates every error, including the fraction deleted. Since $h\le\kappa$, the noncancelled term is at most $2n-\Omega(k^{1-1/512})$. The [displacement inequality for the profile](peak.md) gives the corresponding bound after multiplication by $1+|t|/(2N)$. This proves the relaxed bounds. It also leaves the top two off-difference counts unattained for large $p$.

For a closest pair the nonzero difference $t$ has $|t|\le N/(n-1)$ and $M\nmid t$ by distinct labels. Continuity and $h(0)=\kappa$ give $Q(t)=(6-o(1))n$, violating the genuine test by $(2-o(1))n$. In fact the total excess has order $n^3$. Choose fixed $\delta>0$ so that $h\ge\kappa/2$ on $[-\delta,\delta]$. A partition into boundedly many intervals of length at most $\delta N$ puts $\Omega(n^2)$ pairs within such an interval. Their nonzero differences are distinct and each has excess $\Omega(n)$.

## Finite controls and what to try next

Run `python3 -B unique-sums/tests/sidon_control.py` from the repository root. These are selected small examples using uniform integer heights. They test the mechanism, without sampling $f$ or establishing the asymptotics. Seven normalized sets over five primes pass the two off-difference bounds and fail triple uniqueness. At $p=7$ one example is $0,7,8,37,62,142,249,251,292$. It has $7+7+251=8+8+249$ and $Q(80)=42>32$. Two negative controls separately test the off-difference bounds. Additional restrictions such as the [multiple test](joint.md) need their own check at these small sizes.

The remaining question is to force **some** positive excess for every oversized set. The construction shows that the zero shift and even uniform bounds for every shift outside the differences are compatible with the current leading constant. The closest-pair calculation exploits the random construction. A general proof would have to explain why a true extremal set cannot suppress all those rows precisely at its own differences.
