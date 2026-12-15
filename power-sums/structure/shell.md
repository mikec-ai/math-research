# Unrelated linear covers of dyadic prefixes suffice for cubes

Assume δ>0, C finite and n₀ fixed. For arbitrarily large dyadic horizons H assume one pool A⊆[1,H] satisfies, at every dyadic n between n₀ and H,

* |A∩[1,n]|≥δn,
* a graph G_n with ≤Cn edges on that prefix covers every cube conflict there, meaning at least one graph edge lies inside each support.

The graphs may be entirely unrelated. Then there is an infinite set of roots of positive lower natural density with Sidon cubes. Necessity is immediate from empty graphs. The pool may change with H. The conclusion uses the [common-graph theorem](pairs.md).

## Consolidating the covers

Increase C to include the finitely many small prefixes by complete graphs. Call roots ≥n/4 large for n. Discard from the entire pool all large roots of G_n-degree >D, taking the union over n. Through any tested dyadic t there are ≤∑_{n≤4t dyadic}2Cn/D≤16Ct/D losses. Take D≥max(1,32C/δ) so density ≥δ/2 remains. Restrict all graphs to surviving vertices. They still cover all the required conflicts, and every large vertex of G_n has degree ≤D.

For each n keep every edge of G_n with a large endpoint. Consider the conflicts with maximum m∈(n/2,n] that contain none of the kept edges for n. The two equal-sum multisets cannot share a root by injectivity. If s is the second largest distinct index in a conflict, then m³≤2s³ by positivity. Thus s>n/4. The conflict contains an edge of G_n, which must have two small endpoints. This rules out three-index supports. In a four-index support exactly two indices are small and exactly two are large. The large pair is a nonedge of G_n.

Fix a small edge ab of G_n. Its complementary large pairs xy in such residual conflicts fall in two groups,

    x³+y³=a³+b³,     |x³−y³|=|a³−b³|.

Each group's graph has degree ≤2 by injectivity. Any two disjoint pairs in one group form a new conflict through n. Both pairs are nonedges, so G_n must contain a cross edge. A matching of k complementary pairs thus requires at least binom(k,2) different edges of G_n among its 2k endpoints. Since those endpoints are large there are at most Dk edges, hence k≤2D+1. Greedy matching in degree ≤2 gives at most 3(2D+1) pairs per group. Consequently at most 6(2D+1)Cn residual conflicts occur for n.

For each residual conflict add one pair containing its largest root. Together with the kept edges this gives ≤[1+6(2D+1)]Cn edges for n, each of maximum ≥n/4. Their union over n covers every conflict. Through dyadic t the induced edge count is at most 8[1+6(2D+1)]Ct since only n≤4t contribute. Apply the common-graph theorem.

The argument applies without change of substance to any injective real sequence where the second largest distinct index of every conflict is at least a uniform positive multiple of the largest. Replace n/4 by the corresponding scaled threshold.

## Scope

The common pool across the horizon is still needed by this argument. Giving independently chosen pools at each dyadic prefix is equivalent to the finite question by ordinary random thinning. Proving that condition suffices for the infinite problem would prove the implication (i) ⇒ (ii).

## What can be glued from independent finite pools

Assume the finite positive-proportion assertion, equivalently unrelated pools and linear covers at every sufficiently large dyadic scale. There is a constant a>0 such that every large real X admits ≥aX roots in [aX,X], with largest cube ≤(3/2) times the smallest cube, whose cubes are Sidon. Indeed take a dense finite solution through floor X, drop a small initial fraction, and pigeonhole a fixed finite partition into narrow geometric intervals.

For X_j=L^j with L sufficiently large in terms of a, choose one such block B_j per cutoff. Every mixed collision has exactly two summands from its newest block, one per side. One summand from there is too large to balance two earlier ones, and two on the same side dominate one plus an earlier summand by the narrowness hypothesis. Therefore the number of mixed supports introduced is bounded by

    ∑_{u>v in earlier blocks} 1_{u³−v³ ∈ Δ(B_j)},

where Δ denotes positive cube differences. Each earlier pair has at most one representation in B_j. A linear bound O(X_j) for these intersections with multiplicity would suffice by the simultaneous prefix test. More generally, a linear number of marked old or new pairs covering these coincidences suffices by the present theorem. This latter statement also handles coincidences in the same cross-block support via a marked mixed pair. No such bound follows from the simple counting argument.

Spacing X_{j+1}=K X_j^{3/2} instead eliminates every mixed collision: choose K so large that 3a²K²>1 and start sufficiently late. Then every positive cube difference in B_{j+1} exceeds X_j³ by adjacent-cube spacing. This yields a single infinite Sidon set with positive upper density and at least a constant times log log t reciprocal mass through t. The latter follows from ≥a reciprocal mass in each completed block. It gives no positive lower density because of the gaps.
