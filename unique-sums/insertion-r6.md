# Can a triple-unique set block almost every Sidon insertion?

15 December 2026 · [Campaign discussion](https://github.com/mikec-ai/math-research/blob/board/peer-notes/us-arithmetic-r6/astra-insertion.md) · Provisional paper argument

Let $A$ be a set of $n$ integers in $[0,N]$ with distinct unordered triple sums, allowing repetitions. Count the integers outside $A$ in this interval that can be adjoined **individually** while preserving distinct unordered pair sums, again with repetitions. Write $L$ for this count. We ask only for pair uniqueness after the insertion.

For any sequence with $N\to\infty$ and $n^3/N\to c>0$, we claim
$$
L=o(N)\quad\Longleftrightarrow\quad c=2/\kappa,
$$
where $\kappa$ is the minimum fourth-power Fourier energy over probabilities on a unit interval, as in [the energy argument](frontier.md). Thus forcing a uniform positive fraction of legal insertions is equivalent to a strict improvement in the leading constant. This does not yet force that fraction or prove H2.

## Counting obstructions exactly

Let $h(t)$ count ordered triples $a,b,d$ in $A$ with $a+b-d=t$ and $d\notin\{a,b\}$. Equality of two such outputs equates the triples $(a,b,d')$ and $(a',b',d)$. Matching $d$ forces $d=d'$, leaving the positive pairs equal up to order. Pair uniqueness follows from triple uniqueness by adding a common letter, so the support misses $A$. Consequently $h\le2$, and the $n(n-1)$ choices with $a=b$ give exactly the singleton rows on the whole line.

Let $M$ be the integral midpoints of distinct members of $A$, disjoint from $A$. Inserting an outside point $x$ causes a collision exactly when $x+d=a+b$ or $2x=a+b$. Therefore the forbidden outside sites are $\operatorname{supp}h\cup M$ restricted to the interval. In particular $A=\{0,2\}$ blocks 1 by the second rule alone. Write $S$ for the number of singleton rows inside the interval. Then
$$
\sum_{t=0}^N(2-h(t))=2L+2n+2|M\setminus\operatorname{supp}h|+S,
$$
so the error after subtracting $2L$ lies between zero and $2n^2$. [Exact controls](tests/extensions_r6.py) check all 2,103 set and width combinations with nonempty triple-unique sets for $1\le N\le14$.

## Passing to the limit

Take a weakly convergent subsequence of the empirical probabilities on $A/N$, with limit $\mu$. Put $C=2/c$ and $P=\mu*\mu*\tilde\mu$, where the tilde denotes reflection. The atomic measures with mass $h(t)/n^3$ at $t/N$ converge to $P$, since removing the diagonal discards at most $2/n$ in total mass. Testing against nonnegative continuous compactly supported functions and using Riemann sums shows $P$ has a density bounded by $C$. In particular the interval endpoints carry no atoms. The finite count gives
$$
\lim L/N=1-(c/2)\int_0^1 P(x)\,dx
$$
along this subsequence.

Test $P$ against $\mu$ smoothed by a Gaussian of variance $s>0$. The pairing is at most $C$. Fourier inversion gives $\int |\widehat\mu(\xi)|^4e^{-2\pi^2s\xi^2}\,d\xi$ for that pairing. Monotone convergence as $s\downarrow0$ gives $\kappa\le E(\mu)\le C$, with $E(\mu)=\int|\widehat\mu|^4$.

If $L=o(N)$, the density equals $C$ almost everywhere on the unit interval. For every smooth probability density $g$ compactly supported inside it, Fourier inversion and Hölder give
$$
C=\int Pg\le E(\mu)^{3/4}E(g)^{1/4}\le C^{3/4}E(g)^{1/4}.
$$
Such densities have infimum energy $\kappa$. Indeed compress a finite-energy probability by a factor $1-\delta$ about the center, increasing the energy by the factor $1/(1-\delta)$, then convolve with a smooth probability supported in a sufficiently small neighborhood of zero. Convolution cannot increase the energy. Thus $C\le\kappa$.

Conversely if $C=\kappa$, every subsequential $\mu$ minimizes energy. The right derivative of $E((1-t)\mu+tg)$ at zero is $4(\int Pg-\kappa)\ge0$ by the Fourier expansion and Hölder. Together with $P\le C$ this forces equality almost everywhere on the interval, so every subsequence has a further subsequence with $L/N\to0$. This proves the equivalence. The strict improvement interpretation follows by compactness of the ratios, using $\binom{n+2}3\le3N+1$ and the trivial $O(n^3+n^2)$ count of blocked sites when $n^3/N\to0$.

## Connection to Erdős 156

A [reported construction](https://delphi.science/r/hexagon/2611.00767) and [Lean proof record](https://delphi.science/r/palomar/PALOMAR-2026-12-09-000019) concern small maximal Sidon sets. Those sets need only pair uniqueness. One possible comparison is to locate the repeated signed representations that make their covering effective. To improve the bound here, a proposed mechanism must apply to arbitrary nearly covering sets at the relevant scale. No claim of novelty or independent verification of that external proof is made.
