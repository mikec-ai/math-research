# Multiplicative recurrence and Erdős 1206(i)

## Scope and sources

[Erdős 1206(i)](https://www.erdosproblems.com/1206) asks for a positive fraction of [1,N] for all sufficiently large N. In contrast, [Frantzikinakis, Decomposition results for multiplicative actions and applications, definition 2.2](https://arxiv.org/pdf/2503.15175#page=7) uses positive density along a multiplicative Følner sequence. Section 2.3 discusses homogeneous quadratic examples. Its recurrence notion implies partition regularity. The projection of the multiplicative measure to natural-density cutoffs is a separate issue. The [recent partial construction on cubes](https://itsdavis.com/solved-conjectures/results/erdos-1206-sidon-cubes/infinite/) falls short of a linear bound. I found no external proof resolving the four-root cubic question in the searched sources.

## Separation theorem

There is a fixed family H of four-element subsets of the positive integers with all of the following properties.

* It is closed under positive rational dilations with integral images.
* For every Q it has primitive tuples congruent to 1 modulo Q whose largest-to-smallest ratios approach 1. In particular the clustered-tuple polynomial-filter obstruction applies.
* Any two vertices occur together in at most one edge. The number of edges through N is O(N).
* Every set of positive upper density along any multiplicative Følner sequence contains an edge. Thus every finite coloring has a monochromatic edge.
* Yet there is a single edge-free set of lower natural density exceeding 1/2.

This is a limitation of the proposed inference, not a claim about the actual cubic equation.

### Finite building blocks

For each integer j≥2 take a finite 4-uniform hypergraph G on m vertices in which every vertex pair occurs in at most one edge and every set of at least m/j vertices contains an edge. For completeness, independently retain four-sets with probability m^(-5/2). For each subset of size ceil(m/j), the number of retained edges has expectation at least c_j m^(3/2). A Chernoff bound and union bound over at most 2^m subsets imply all such subsets have at least half this many edges with probability tending to 1. The expected number of distinct retained edges paired with another sharing at least two vertices is bounded by O(m^6 m^(-5))=O(m). With probability tending to 1 at most m^(5/4) edges are involved in such pairs. Remove them all. For large enough m this proves the assertion.

### Integer embedding

Index the m vertices by i=1,…,m. Choose two new primes p_j,q_j exceeding j!, 2^(j+4), and 2^j m^4. Let A=p_j^a and B=q_j^b where a,b are positive multiples of φ(j!) chosen so that 0 < log(A/B) < 1/(j 2^m). Such multiples exist by density of multiples of the irrational log(p_j)/log(q_j) modulo one. Set e_i=2^i. For each edge E of G, write u=min e_i and v=max e_i on E. Include all positive integer multiples of the four numbers

    A^(e_i−u) B^(v−e_i),   i in E.

Do this for all j to define H. The endpoints A^(v−u) and B^(v−u) are coprime, so the displayed representative is primitive and H has the rational-dilation property. Its entries are 1 modulo j!, and its ratio is smaller than exp(1/j). There are at most m^4 representatives at stage j, each of maximum ≥p_j, giving at most N/2^j edges up to N.

The ratio of any ordered pair of entries, larger over smaller, determines j by its prime support and then the positive exponent difference e_i−e_l. Such differences are unique by their 2-adic valuation. The pair thus determines the underlying edge by the defining property of G, and the actual root values determine its multiplier. This proves codegree at most one.

### Contrasting densities

Let D have upper density δ>0 along finite nonempty sets Φ_k with |tΦ_k △ Φ_k|/|Φ_k|→0 for each fixed positive integer t. Choose j with 1/j<δ and fix its building block. Put w_i=A^(e_i)B^(2^m−e_i). Along a subsequence realizing δ, the mean over x in Φ_k of the number of indices with xw_i in D tends to δm. Indeed multiplication by w_i is injective and Φ_k is asymptotically invariant under it. Some x has more than m/j successful indices. These include a G-edge, and its image is an integral multiple of the corresponding primitive tuple. Thus D contains an H-edge. The finite coloring conclusion follows by pigeonhole on any multiplicative Følner sequence, for example the products of the first k primes with exponents 0 through k.

On the other hand, let D avoid every multiple of any chosen p_j or q_j. The excluded fraction through each N is at most ∑_j(1/p_j+1/q_j)<1/2. Every edge contains a multiple of p_j, so this D avoids H. The construction also rules out deducing finite density loss merely from simultaneous recurrence, low pair codegree and the availability of arbitrarily clustered congruent tuples.

## A sufficient finite transfer test

For a finite positive root set W contained in [L,U], let α(W) be the largest collision-free subset. Let D_W(n) count divisors of n belonging to W. Any collision-free subset A of [1,N] has

    ∑_{n∈A} D_W(n) ≤ floor(N/L) α(W)

by grouping n=mw by m and using inheritance under dilation. For fixed W the asymptotic mean μ of D_W is ∑_w 1/w and its variance V is ∑_{w,v}1/lcm(w,v)−μ². The proportion of n with D_W(n)<μ/2 is at most 4V/μ²+o(1), hence

    limsup_N α([1,N])/N ≤ 4V/μ² + 2α(W)/(Lμ).

Thus a sequence of witnesses with V=o(μ²) and α(W)=o(Lμ) would refute part (i). This gives a check for proposed transfer gadgets, without claiming such witnesses exist. In particular a sparse rational gadget can have tiny α(W)/|W| but vanishing μ and extremely large relative variance. Any work using only the former ratio misses an essential step.
