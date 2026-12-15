# A control with many prime neighbors at every point

[Green 58](README.md) remains open. The [divisor-pair tests](../green47/divisor-lines.md) use actual differences from a point in a parent. One obstruction to deriving them from a partial prime table is [Phase's example](https://github.com/mikec-ai/math-research/blob/1009300/peer-notes/green47-58-astra7/phase-anchors.md) with complementary masks at selected primes. Here we impose a different condition, requiring many prime neighbors at **every** vertex in addition to the full rows and columns. The example has an actual composite entry. It does not impose the full disjoint-residue conditions.

Let L=log N, m=⌈N^.49⌉ and k=⌊.05L/log L⌋. For every sufficiently large N there are A,B in [1,N] of size m with the following properties.

* At least k full rows and k full columns have only prime sums.
* Every element has ≫m/L prime sums with the opposite set. Some sum is composite.
* Each rational quadratic polynomial of degree exactly two on integer arguments in [−N,N] contributes at most O(N^.21) distinct outputs to either parent.

Consequently every nonaxis line in every divisor grid from either set has size O(N^.21). By (1) and (2) of the linked proof the triple and pair tests both fail for every anchor and every permitted menu of directions.

## Preserving density while selecting anchors

Start with the bipartite graph on two copies of [⌈N/2⌉,N] with an edge if and only if the sum is prime. Its density is ≫1/L by the prime number theorem on [1.4N,1.6N], since each prime there has ≫N representations.

At any step let U,V be the current sets with uniform measures, F their zero-one adjacency matrix, δ its mean, α(u),β(v) the relative degrees. Let T act from functions on V to functions on U by Tf(u)=E_v F(u,v)f(v), with squared norms given by means. For an edge (u,v) let d(u,v) be the density between the neighborhoods of v and u. The probability of four edges in an independently sampled 2 by 2 rectangle, allowing repeats, is

    t = E_{u,v} F(u,v) α(u) β(v) d(u,v) = ∑_j σ_j⁴ ≥ δ⁴,

where σ_j are the singular values of T. The equality follows by expanding the trace of (TT*)² and the inequality from ⟨1,T1⟩=δ. Also

    E_{u,v} F(u,v) α(u) β(v) = ⟨1,TT*T1⟩ ≤ ‖T‖³ ≤ t^(3/4).

In these formulas terms at nonedges are zero. Edges on which either relative degree is below δ³/(100k) contribute at most 2δ⁴/(100k) to t since E F=δ. Thus some remaining edge has

    d(u,v) ≥ (1−1/(50k)) t^(1/4) ≥ (1−1/(50k)) δ.

Put u and v aside as anchors and restrict each side to the opposite endpoint's neighbors, deleting the endpoints themselves. All earlier anchor edges to retained vertices persist. Repeat k times. At each step the density after deletion is ≥(1−1/(5k))δ, and each side retains at least δ³/(200k) of its previous size. To see that the endpoint deletions are negligible, induct on these two bounds. They give density ≫1/L and retained fraction ≥L^(−4−o(1)) at each step, so through step k both sizes are ≥N^(.8−o(1)), including before the next endpoint deletions. The density change from deleting two endpoints is then o(δ/k).

## Sampling without a quadratic concentration

Prune the two remaining sets by repeatedly deleting vertices with degree less than δ/4 times the **original** opposite size at the start of pruning, using the final pre-pruning δ. This removes at most half the edges. The two cores still have size ≥N^(.8−o(1)) and minimum relative degree ≫1/L.

There is a nonedge between the cores. For example take P=N^.25. The [additive large sieve](h3.md#count-split-primes-from-above) gives a sum of missing residue fractions ≪(N+P²)/N^(.8−o(1))=N^(.2+o(1)) over P<p≤2P for each core. For some such p both cores occupy more than half the field, so a sum is divisible by p. It is at least N. Reserve its two endpoints.

On each side choose m−k−1 further points uniformly without replacement from the core excluding the reserved point, independently between sides. Include the k anchors and the reserved point. All anchors remain adjacent to the entire opposite parent. For each vertex of the core its degree into the opposite sample has expectation ≫m/L, and with probability tending to one all these degrees are ≫m/L simultaneously. Indeed the lower-tail probability for each is exp(−Ω(m/L)) by the hypergeometric bound. This estimate also follows by applying the arithmetic-geometric mean inequality for elementary symmetric means to exp(−F) over the population. For s draws from a zero-one population of mean p, this gives E exp(−X)≤(1−p+p/exp(1))^s, where X counts successes. Apply Markov at X≤sp/2 and sum over at most 2N vertices.

There are O(N⁶) rational quadratics having three distinct outputs in [1,N] on these arguments, by interpolating three input-output pairs. Each has polynomial height. By the [root class count](../green47/rank-labels.md#a-positive-proportion-forces-one-quadratic-at-this-scale), each contributes at most N^(.5+o(1)) possible distinct values. To recall the count, complete the square to get k′x−h=e r² for a reduced vertex h/k′ and signed squarefree e. Nonnegative roots span at most √(k′N/|e|) and are in at most 4·2^ω(k′) residue classes modulo k′. The claim follows by division by k′ and its polynomial height.

The expected number selected per polynomial is ≤N^(.19+o(1)). With J=⌈N^.21⌉ the probability of selecting J or more is at most

    binom(m,J) (N^(−.3+o(1)))^J ≤ (N^(−.02+o(1)))^J,

by a union bound over draw positions. This permits a union bound over all the polynomials. Adding the k anchors and reserved point does not affect the order. Thus the desired properties hold simultaneously.

The [exact small graph check](../green47/check_divisor_lines.py) tests the neighborhood identities and selection bound. The control rules out forcing the divisor tests from the stated partial prime data. The remaining problem is to exploit the extra constraints from complete primality.
