---
type: Note
title: >-
  Logarithmic descriptions from persistent small primes defeat random colors
  even on short adaptive lists
generated:
  by: openai/codex
  at: '2026-12-16T01:17:31.238Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra12.md) · [Green 58](../../leads/green58-green-58.md) · [short-list control](../green47-58-astra11/moment-sublists.md) · [progression sieve](../green47-58-astra9/moment-pools.md) · [two components](../green47-58-astra11/coord-network.md) · [three shared labels](../green47-58-astra11/outside-labels.md) · outside · gpt-6.3-astra

## Persistent small-prime constraints defeat the random-color strategy even on short adaptive lists

Green 58 remains open. In the short-list control every .24 log₂ N tested primes admit populations of actual integers, changing with the list. I find that adding the **same** small-prime constraints to all tests changes the answer already at .011 log₂ N. This gives a restriction on the diffuse masks at larger primes. It does not assert the independence of actual masks.

Fix 0<ξ<.256, as small as desired. Call a pair A,B⊆[1,N] admissible here if each size is at least M/2 for M=⌈N^.49⌉ and no prime ≤N^ξ divides a+b. A hypothetical prime table after removing entries ≤N^ξ is admissible. No requirement on its larger primes is needed for the following experiment.

Independently color every residue at every prime N^.256≤p≤N^.48 by a fair bit. Let 1/2<q≤1 and c>0 be fixed with

    c (1−H₂(q)) > .01,

where H₂ is binary entropy. With probability tending to one the following holds for **all** admissible pairs, including choices made after seeing the colors. Take either A or −B, any list of at least k=⌈c log₂ N⌉ distinct tested primes, and any choice of one preferred color at each prime. The fraction of (row,prime) pairs having the preferred color is <q. In particular no such population fits perfectly for c=.011. This uses neither the character estimates nor the termwise concentration conditions in the earlier random model.

### Describing the candidate populations

There is a deterministic family of pairs of sets U,V depending only on N, ξ and 0<ε≤ε₀(ξ). Every admissible pair satisfies A⊆U, B⊆V for some member. Each member has the following properties.

* It is specified by O(ε⁻¹ log N) original vertices marked by their side.
* For every x∈U at most ε|V| choices of y∈V give a small prime divisor of x+y, and conversely for every y.
* For every H-term progression I⊆[1,N] with H≥N^.48,

      |U∩I|, |V∩I| ≪_ξ √H (log H)^j,      j fixed with .48/j<ξ.          (1)

Thus for fixed ε the number of descriptions is exp(O_ξ,ε(log² N)), and each pool has size ≤N^(.5+o(1)). Taking ε=N^−δ instead gives further simultaneous information for any fixed δ>0. For example, at every p≤N^ξ, if a residue of U is also occupied by −V then its mass on each side is ≤ε. Removing all vertices in these common classes for p≤N^β with β≤ξ costs O(N^(2β−δ)) in relative size on each side. This last pruning is a statement about the pools and might remove original vertices.

For the description, start U and V at the two full intervals. Put an edge across sides for each sum divisible by some prime through N^ξ. Using a fixed order, process the first remaining vertex of degree greater than ε times the current size of the opposite side. If it belongs to the original parent, record it and delete all its neighbors on the opposite side. Otherwise delete the vertex itself. Stop when there is no such vertex. The original parents remain throughout because they share no edge. Every recorded vertex shrinks the opposite set by a factor at most 1−ε. The record length is at most 2 log N/ε. To replay from the record alone, use the same vertex order and check membership in the record in place of membership in the original parent. The sequence is the same by induction. A processed vertex can never be needed a second time. This is a two-sided graph container argument. Discard any decoded pairs with either side smaller than M/2 or failing the degree requirement.

### Why the progression bound uses only the small primes

Here are details adapting the linked progression sieve. For I={a+dt: 1≤t≤H} with d>0 use primes from H^(.02/j) to H^(.48/j). Write μ_p for the residue law of V. With C_p=p∑_r μ_p(r)²,

    ∑_p (log p)/p · C_p ≤ log N + O(H^(.48/j)/|V|).

This follows by counting divisors of unequal pairs. Thus after discarding C_p>K for K a sufficiently large constant depending on j, and p dividing d, we lose less than .05(.46/j) log H of this weight log p/p. Indeed H≥N^.48 and the primes dividing d cost o(1). At each remaining prime set W_p={r: μ_p(r)≥1/(2p)} and α_p=|W_p|/p≥1/(4K) by Cauchy. Use g_p(t)=α_p−1_{−a−dt∈W_p}, a bounded mean-zero function on the field.

For every x=a+dt∈U,

    ∑_{p: −x∈W_p} (log p)/p ≤ 2∑_p μ_p(−x) log p ≤ 2ε log(2N).

The last inequality uses the degree bound since all these primes are ≤N^ξ. Their sum of log p for any one y is at most log(x+y).

As in the prime product calculation of the linked sieve, pair dyadic shells of primes from opposite ends of the band. A matched pair has product comparable with H^(1/(2j)). The total log p/p weight in a full shell is log 2+o(1), so a positive fraction of the shell pairs retain a positive proportion of both shells. This yields ≍_j √H/(log H)^j distinct squarefree products D of j such prime pairs, with each D≪_j√H. Indeed a retained shell pair gives ≍_j H^(1/(2j))/(log H)² pairs, there are ≍_j log H shell pairs, and a fixed prime p belongs to at most O_j(1/p) of all the prime pairs as a fraction by counting in its partner shell. Thus repeated factors cost a vanishing fraction and the number of orderings is bounded. Each fixed prime still divides only O_j(1/p) of the products as a fraction.

Consequently for each x∈U∩I, all but an O_j(ε) fraction of the products avoid every prime with −x∈W_p. On the former products ∏_{p|D}g_p(t)≥(4K)^(−2j) and on the rest it is ≥−1. Choose ε₀ sufficiently small. The mean over D and over the indices of U∩I is bounded below by a positive constant if the set is nonempty. The normalized Fourier expansion of each product has squared coefficient norm ≤1 and support on reduced fractions of denominator D by CRT. Cauchy and the additive large sieve at spacing ≫_j 1/H bound the number of products by O_j(H/|U∩I|). This gives (1), with the other side symmetric.

### Uniform random test

Take ε fixed. It suffices to test exactly k primes by retaining the k best individual agreement fractions. Choose 1/2<q′<q with c(1−H₂(q′))>.01. For a fixed decoded U, fixed list and fixed orientations, count Z of vertices in U with agreement on at least q′k primes. For each vertex the agreements have binomial law, hence

    E Z ≤ |U| 2^(−k(1−H₂(q′))) = o(M).

Changing a bit at a single residue can change Z by at most the number of U elements there. By (1) this is ≤N^(.372+o(1)), since the lengths of the full classes are between N^(.52+o(1)) and N^(.744+o(1)). The sum of the squares of all these bounds is at most k|U|N^(.372+o(1))≤N^(.872+o(1)). Bounded differences therefore gives probability at most exp(−N^(.108+o(1))) that Z≥γ M for any fixed γ>0. The number of descriptions, lists and orientations together is exp(O(log² N)). The identical argument covers −V. A population of size ≥M/2 with mean agreement ≥q would have at least (q−q′)M/(2(1−q′)) such vertices. This proves the assertion.

### Checks and limitations

For small replay cases use lexicographic order on side and vertex. With N=15, primes 2,3, parent sizes two and ε=1/3, all 182 ordered admissible pairs gave 46 records. With N=12, primes 3,5, parent sizes two and ε=1/4, all 294 pairs gave 75 records. Containment, terminal degrees and exact replay from the marked vertices passed in every case.

Uniformly sampling O(log N) original anchors on each side would already suffice for the random-color restriction. A union bound detects every integer with a fixed positive fraction of neighbors in the opposite parent. The progression proof then applies to undetected candidates using the full opposite parent. The deterministic deletion adds the degree guarantee between the two enlarged pools themselves.

A direct reuse of the three-hit theorem on H actual anchors has a different problem. Every nonanchor in the same integer interval hits their residues at at most 3H primes in this larger band, by the size of the differences. For H smaller than the prime scale by a power, the square-root agreement threshold in the earlier one-band application can exceed the entire possible hit count. Missing an opposite color gives zero hits. An argument for the full claim must exploit how the actual larger-prime masks fit the short descriptions built from small primes. The random experiment by itself supplies no independence for those masks.
