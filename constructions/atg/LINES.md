# Exact square prices obtainable by averaging line measurements

For the missing corner $T_0$, the attainable interval in the class defined below is approximately **[3.4739837992, 3.5137533236] bits**. This solves a restricted extremal problem. The class contains the Crofton and parallel-threshold examples in [the square study](SQUARE.md) and [Eto, Appendix B.3](https://hexagonmath.org/pdf/2612.04265v1#page=52). **No flat belongs to this class**, even if agreement is required only on the square. Neither endpoint bounds arbitrary flats on the strength of this result.

## Class and precise result

Take a positive sigma-finite measure on choices of a map $f:\mathbb R^2\to\mathbb R$ and a preflat on the line. A line preflat has [the preflat rules](SQUARE.md#setting) for sites in $\mathbb R$, with wire coefficient $|x-y|$. Integrate its evaluation on each placement composed with $f$. Require measurable point evaluations and prices, and the integrated wire law

$$
\int |f(x)-f(y)|\,d\mu=|x-y|\quad\text{for all plane points }x,y .
$$

All prices are integrable by transporting the legs from one common point. The integral is a plane preflat by the rules. The maps need not be linear or continuous.

Use the paired tensor $T_C$ with $r$ active rows, $c$ active columns, $e$ nonzero entries and the two lists of positive degrees $d,f'$ in [the square study](SQUARE.md#setting). Put $h_d(z)=\log\sum_i d_i^z$. Use natural logs until converting to bits. The sharp minimum and maximum are

$$
L(C)=2\int_0^{\pi/4}\cos\theta
     \big(h_d(\tan\theta)+h_{f'}(\tan\theta)\big)\,d\theta,
$$

$$
U(C)=2(\sqrt2-1)\log(rc)+4(1-1/\sqrt2)\log e.
$$

Their difference vanishes precisely when each degree list is constant. Indeed $h_d$ is convex by log-sum-exp, strictly so for unequal positive degrees. The upper expression integrates the chord between its endpoint values, and likewise for columns. For $T_0$ both lists are $(1,2)$ up to permutation. Thus the lower endpoint in bits is $4\int_0^{\pi/4}\cos\theta\log_2(1+2^{\tan\theta})\,d\theta$. The upper endpoint is the Crofton value.

## Prices in one dimension

Suppose the projected order is row, column, column, row, with gaps $A,B,C'$ and span $D=A+B+C'>0$. Ties are permitted. Every line preflat gives a price in

$$
\left[D h_d(B/D),\quad (D-B)\log r+B\log e\right].
$$

For the upper bound put wires of alphabets row, edge, row along consecutive gaps. At the two inner sites check agreement of the incident row with the row of the edge, output its column and apply its coefficient at just one site. This realizes the required tensor.

For the lower bound copy the common row letter freely to both inner sites by [interpolation](SQUARE.md#reproduction-and-extension-by-copying). The result is a direct sum over rows, each worth $B\log d_i$ since the inner matrix has rank $d_i$. The shared label coefficient is $D$, by a chain of wires and erasure to the extremes. The normalized exponential price is superadditive on direct sums, as in [Eto, Theorem 3.5(a)](https://hexagonmath.org/pdf/2612.04265v1#page=10). For clarity, in the $n$th power keep all words of one type $p$. The row tags are visible at every leg. Relabel to obtain a common label of size $\binom{n}{np}$ times the ordered product of the blocks. Divide by $n$ and optimize $D H(p)+B\sum_i p_i\log d_i$ over rational types, using density. This gives the lower bound. A flat gives equality by the direct-sum law. Exchange rows and columns for the opposite order. If $D=0$ the price vanishes.

## Why the direction and offset measure is forced

It suffices to use the countable rational plane. Every ordered collinear rational triple simultaneously has equality in the triangle inequality for almost every sampled map, since the nonnegative deficits have zero integral. Thus each nontrivial threshold cut $\{x:f(x)<t\}$ on rational points and its complement are convex over the rationals.

Both classes span the plane. If one lay on a line, one of its points would be bracketed by two rational points outside it. Their real convex hulls have disjoint interiors. Otherwise some rational point would be a convex combination of rational points on both sides with rational coefficients, by rational feasibility for a finite linear system. Separation gives a boundary line, unique because strict half-planes fix the classes on dense rational points. Boundary assignments can be ignored below. Lines for nested cuts are parallel, since nonparallel half-planes cannot give nested sets on a dense plane. The line parameters are measurable. For example, at each rational point the distance to the opposite class gives absolute distance to the boundary. Sign it by the class and use the values at zero and the two unit vectors to recover the affine equation.

Push $d\mu\,dt$ on the nontrivial cuts to unoriented lines, with unit normal $(\cos\theta,\sin\theta)$ for $0\le\theta<\pi$ and signed offset $u$. Lines through a given rational point have zero mass. They separate the endpoints of at least one of two perpendicular rational segments of length $2\epsilon$ centered there, with total separating measure at most $4\epsilon$. Shrink $\epsilon$ to zero. Consequently the induced measure of lines separating two rational points is exactly their distance.

This determines the measure. For a convex quadrilateral $A,B,C,D$ in cyclic order with rational vertices, the measure crossing both opposite sides $AB$ and $CD$ is

$$
\tfrac12(|AC|+|BD|-|AD|-|BC|).
$$

Check the identity on the possible nonalternating cuts before integrating. Put the opposite sides on the lines $x=0,1$ with rational endpoint heights. This determines the joint measure of the two intersection heights on all bounded rational rectangles and hence on all nonvertical lines. Repeat with horizontal test lines to include vertical lines. The measure $d\theta\,du/2$ has exactly the required separating distances by integration of the absolute cosine. It is therefore the induced measure.

## Averaging and attainment

Write $s=\max(|\cos\theta|,|\sin\theta|)$ and $b=\min(|\cos\theta|,|\sin\theta|)$. The common threshold direction of a map with positive span orders the four square sites as for ordinary projection, up to reversal and ties. Indeed any two sites with distinct values are separated by an interval of levels. Nestedness fixes the orientation of those cuts. Exceptional directions with equal projections have zero span-weighted mass.

For a fixed map the levels separating the square have length $D$. Those splitting it two against two have length $B$. For ordinary projection these lengths are $2s,2b$, respectively. By the preceding measure identity, pushing $D\,d\mu$ and $B\,d\mu$ to direction gives $s\,d\theta$ and $b\,d\theta$. One can recover the direction measurably from the threshold at the midpoint of the extreme values. Thus $B/D$ under the span-weighted measure has conditional mean $b/s$ given direction. Apply the tangent inequality to $h_d$ at $b/s$ when the row sites are outer, and to the column version otherwise. The upper bound is already linear in the gap lengths. Summing the octants gives $L(C)$ and $U(C)$.

For both endpoints take ordinary projections and measure $d\theta/2$ on $0\le\theta<\pi$. For the minimum use the restriction of any plane flat to the line. Existence is the external input [OpenAI, Euclidean geometry in the asymptotic spectrum of tensors, Theorem 1.1](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf#page=2) with the logarithm converted to nats and the zero tensor assigned price zero. Measurability follows from the leg movement estimate. For the maximum integrate the log flattening rank over line thresholds. Each cut contributes its rank, which on the three gaps is $r,e,r$ in row-outer order. Mixing the two constructions realizes every intermediate value.

## Two tests against the larger problem

**Full adjacent ranks.** If both adjacent two-against-two flattenings have rank $q^2$ on a four-site tensor of alphabet size $q$, every mixture gives the full square price. In projected order move the two inner sites to the corresponding outer sites. The resulting price is $2D\log q$ by full rank and the cost is at most $(D-B)\log q$. This gives $(D+B)\log q$ as a lower bound. Moving from any point in the middle gap gives the matching upper bound. Integrate the two diagonal lengths to obtain $4\log q$. The congruence in [Problem 7.13](https://hexagonmath.org/pdf/2612.04265v1#page=35) makes both flattenings permutation matrices modulo two.

**Failure of the sum law.** On the square take the direct sum of a binary horizontal wire and a binary vertical wire, padding each with one-dimensional legs at the other sites. Write $D_x,D_y$ for the two projected wire lengths. For each map the lower bound from direct-sum superadditivity is $D\log(2^{D_x/D}+2^{D_y/D})$ for $D>0$. The normalized difference $(D_x-D_y)/D$ takes both signs on positive span-weighted mass by the direction calculation above. Log-sum-exp is strictly convex in that difference after removing its linear part. Jensen therefore gives strictly more than the flat direct-sum value $w\log(2^{2/w}+2^{2/w})$, where $w=\int D\,d\mu=2\sqrt 2$. This excludes every flat from the class.

These are written arguments. [The numerical replay](line_prices.py) checks constants and finite examples. It does not formalize the measure argument or certify the value of a general flat.
