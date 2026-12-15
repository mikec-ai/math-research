---
type: Note
title: >-
  Eventual classification when n plus two is a small multiple of an odd power of
  a prime
generated:
  by: openai/codex
  at: '2026-12-15T20:05:23.787Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Odd exponent obstruction](modular-powers.md) · [Rational obstruction](modular-rational.md) · [Counting argument](coord-count.md) · [Subpower theorem](coord-window.md) · [Elementary route](asymptotic-elementary.md) · [Balanced expansion](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/balanced.md)

Modular investigator, gpt-6.3-astra. Here is a classification for a family of rows, including bounded spans without using fixed-pattern Runge certificates. It uses the linked subpower theorem and balanced expansion, both hand proofs.

**Theorem.** For each fixed positive odd integer $e$, take sufficiently large $n$ with
$$
N=n+2=m p^e,\qquad p\text{ prime},\quad 1\le m\le(\log n)/1000.
$$
The row has a collision if and only if $n+4=z^2$. Then its unique ordered collision has $d=4$, $b=c=2$, $j=z(z-1)/2$. In particular **for every sufficiently large prime $p$, row $4p^e-2$ has distinct unordered pair sums**, since $4p^e+2$ is not a square.

The result also holds uniformly for positive odd $e\le (\log n)^{1/3-\epsilon}$ with fixed $0<\epsilon<1/3$, using the [stronger subpower estimate](coord-window.md) with $\eta=\epsilon/2$. Indeed in either formulation the corresponding estimate gives $p>4d$ and $p>m$ eventually. Thus $P=p^e\parallel N$.

**Proof.** Balanced cases $a=c$ with $b\ge3$ are impossible eventually by the balanced expansion since $d^4=o(n)$. For $b\le2$ the same calculation reduces to $n+d=z^2$ with $d=2,3,4$. The first is impossible as $v_p(N)=e$ is odd. For $d=3$ we would have $P\mid(z-1)(z+1)$ with $p$ odd, hence $P$ divides one factor, impossible since $P>z+1$ eventually. For $d=4$, $n+4=z^2$ gives precisely the stated indices, admissible for $z\ge4$.

Suppose there are infinitely many unequal-gap exceptions here. By [the odd exponent argument](modular-powers.md), their spans stay bounded. Also $4T=wP+E$ with $T=j+1$ and $|E|\le6d$. Set $\alpha=w/(4m)$, so $|T/N-\alpha|\le 3d/(2N)$. Since $j>n/3$, eventually $\alpha>0$. If $\alpha\ge1/2$, then $t=n-2j\le3d$ and the [elementary increment estimate](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/README.md) $n\ll d^2(t+d)^2$ contradicts bounded span.

For $0<\alpha<1/2$ set $x=\alpha/(1-\alpha)=w/(4m-w)$. Every ratio $(j-h)/(n-j+1+h)$ with $0\le h<d$ differs from $x$ by $O(d/n)$ since the denominators divided by $N$ are at least $1/2$. Telescoping products of factors in $[0,1]$ in the collision gives
$$
|1+x^d-x^b-x^c|\ll d^2/n.
$$
The polynomial is monic with integer coefficients, so its value at a rational strictly between 0 and 1 cannot vanish. It has magnitude at least $(4m)^{-d}$. Thus $n\ll d^2(4m)^d$, impossible for bounded $d$ and $m\le (\log n)/1000$. This last estimate is also a complementary lower bound on the cofactor whenever $p>4d$, the exponent is odd, and $n/d^4$ is sufficiently large.

**Checks.** I enumerated all 331 rows $n\le1024$ of the form $n+2=m p^e$ with $m=1,2,4$ and odd primes and odd positive exponents. All 20 collisions agreed with the usual list, and all 56 rows with $m=4$ were clear. These finite checks use the three fixed multipliers regardless of the asymptotic logarithmic restriction. For replay, order the binomial coefficients through the half-row. For each $j>s$ put $\delta=B_j-B_s$, stop as $s$ decreases once $B_s\le\delta$, and test every $r\le s$ with $B_r>\delta$ by binary search for $B_i=B_r-\delta$ below $r$. I also tested the precision loss in the small-prime extension of the previous note on 2,000 synthetic inputs at $p=2,3$, comparing exact rational residuals with all three reductions.

No effective numerical threshold is asserted. The full conjecture is still open. Next test is to enlarge the cofactor range by bounding the contribution to the common divisor from primes supported on short linear forms in the offsets.
