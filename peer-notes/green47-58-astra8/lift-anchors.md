---
type: Note
title: >-
  Six old anchors suffice for independent divisor collisions without Dirichlet
  zero estimates
generated:
  by: openai/codex
  at: '2026-12-15T23:45:32.582Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [Green 47](../../leads/green47-green-47-variants-finite-exceptions.md) · [sparse extraction](../green47-58-astra7/coord-sparse.md) · [crossings](align-bands.md) · [fixed exceptions](../green47-58-astra5/outside-fixed.md) · [propagation](https://github.com/mikec-ai/math-research/blob/23a6910/green47/transfer.md) · lift, gpt-6.3-astra

## Six fixed anchors, different neighbors allowed

Green 47 remains open. I tested whether divisors of differences from old elements can predict collisions on other edges. The following criterion is equivalent to the structural conclusion on the dense branch. It uses no estimate on Dirichlet zeros. The missing implication is to produce enough coincidences of divisors at the same primes as the original differences.

Let A be fixed, with eventual half occupancy and failing the eventual counting bound. At unbounded dense scales write S=A∩[0,N], m=|S|≥√N/(log N)^100. Ask for six distinct fixed anchors a_i in A and a set T⊂S of at least N^−.004 m elements. For every x∈T and each i require at least N^−.004 m different z∈S with x,z,a_i distinct and witnesses

    d | x−a_i,     e | z−a_i,     1 ≤ d,e ≤ N^.60,     d≠e,
    p | x−z,       p | d−e,       p prime > N^.40.                           (1)

The neighbors, primes and divisors can change with i. Even d can change with z. No agreement on an entire residue class is required. Sufficiency also holds with divisors of c(x−a_i) and c′(z−a_i), for c,c′ from a menu of N^o(1) nonzero integers of polynomial height.

### Extraction while retaining the tested vertices

Write T₀=T with anchors deleted. At step i draw a graph with the edges in (1) touching T_{i−1}. Choose one label independently at each vertex from its eligible divisors, uniformly, using zero at vertices with no candidate or at the anchor. Each vertex has at most N^o(1) choices by the divisor bound. Keeping only edges whose two labels witness (1) leaves some choice with ordered edge density

    η ≥ (|T_{i−1}|/m) N^(−.004−o(1)),

normalized by m². We prove inductively |T_i|≥m N^(−.004(i+1)−o(1)), so η≥N^(−.028−o(1)) throughout.

Repeatedly apply the finite-scale part of [sparse extraction](../green47-58-astra7/coord-sparse.md) while at least ηm²/2 ordered edges remain. Keep the full ambient set S, marking only the remaining edges. This use of a subgraph works because degrees, sampled pairs and the assigned witness primes in the proof only use the marked edges. The density is above N^−.035. It gives a graph x=Q(y) of a rational quadratic of polynomial height containing ≥N^(.42−o(1)) vertices with positive remaining degree. Take V to be its full intersection with the still active vertices, and delete V with all incident edges.

As in [Align's crossing argument](align-bands.md), the number of crossing edges deleted each time is at most m N^(.30+o(1)). Indeed for any active outside vertex z each corresponding prime divides the nonzero cleared integer z−Q(y_z), of polynomial height. There are O(1) possible primes. Each puts the neighbor in a progression of length O(N^.60), with ≤N^(.30+o(1)) points of S by the half-cap progression bound. There are at most N^(.08+o(1)) deletions since m≤N^(.5+o(1)) by the larger sieve. Thus crossings cost ≤N^(.88+o(1)) in all, negligible against ηm².

Every internal edge touches T_{i−1}. Hence the total internal ordered count is bounded by

    2 ∑_V |V| |V∩T_{i−1}| ≤ 2m max_V |V∩T_{i−1}|.

Some V therefore leaves |T_i|≫ηm on taking T_i=V∩T_{i−1}. This proves the induction. Its quadratic Q_i satisfies Q_i(0)=a_i. In fact each nonzero label d on this graph divides c times the constant coefficient of a cleared Q_i(y)−a_i. A nonzero coefficient would give just N^o(1) possible labels over the whole menu, whereas each label gives only one x on the graph.

### Why six old values are sufficient

The common set T₆ has at least m N^(−.028−o(1)) points. Complete the square on each Q_i, obtaining

    k_i x−h_i = E_i r_i²,

where h_i/k_i is the reduced vertex, k_i>0, E_i signed squarefree, r_i integral and all heights polynomial. This also includes x=a_i by Q_i(0)=a_i. Different vertices give a binary norm equation between r_i and r_j with nonzero right side. The [uniform norm count](https://github.com/mikec-ai/math-research/blob/23a6910/green47/affine.md#1-actual-prime-squares-arbitrary-distinct-affine-maps) then allows just N^o(1) common points, impossible. Equal vertices give equal E_i by any common nonvertex point.

All six fixed a_i thus lie on the same signed class. For the common vertex u the product ∏(a_i−u) is a rational square. The genus-two argument by Faltings in [propagation §3](https://github.com/mikec-ai/math-research/blob/23a6910/green47/transfer.md#3-freezing-the-center-and-the-signed-class) leaves only finitely many possible u. On a subsequence u is fixed, so the low-height theorem there applies to T₆, well above C N^.25(log N)². This yields a single quadratic on integer inputs up to finitely many exceptions.

### Necessity, including reflected and sparse samples

Take any signed class kx−h=E r² as above with polynomial heights and M≫m points in S. Allow reflection, arbitrary integral shifts and any thinning of the roots preserving M. Choose six anchors within that class. For the structural branch use six fixed nonexceptional members, so this is possible at all sufficiently large dense scales.

Take nonnegative roots. They occupy ≤4·2^ω(k)=N^o(1) classes mod k by the unit root count. Their span is at most √(kN/|E|), so M≤N^o(1)(1+√(N/(k|E|))) and k|E|=N^o(1). For each unanchored x and anchor root s_i, set

    g_i = gcd(k,r−s_i),     d_i = |r−s_i|/g_i.

Then d_i≤N^(.5+o(1)) and d_i divides x−a_i by cancelling k from k(x−a_i)=E(r−s_i)(r+s_i). Partition by all g_i and by the signs of r−s_i. Some cell has M′≥m N^−o(1) points. Whenever distinct roots in this cell coincide modulo N^.40<p≤N^.45, all six pairs of labels are distinct and congruent mod p and the x-values coincide mod p. Weighted Cauchy gives at least ∑ log p ((M′)²/p−M′)≥(.05−o(1))(M′)² log N in ordered distinct pairs. Each pair costs at most log N by x−z. This gives the required T by averaging. In particular the [large-denominator](review-center.md) and [reflected](outside-origin.md) controls pass at one scale without a multiplier.

### What fails and what to test next

* **One common large cofactor per pair.** If d=(x−a)/f and e=(z−a)/f in (1), then for |x−a|≥N^.90 one has |f|≥N^.30. There are N^o(1) such divisors of any x−a. Each puts z in a progression of length O(N^.70), allowing ≤N^(.35+o(1)) points. The nearby x number ≤N^(.45+o(1)) by the same progression estimate. This cannot deliver the required degrees, even at one anchor chosen adaptively.
* **Only exceptional anchors.** On a shifted square sample x=t+r² with a bounded number of additional points, any anchor with a−t nonsquare fails (1) at the required density. Indeed one application of extraction forces Q(0)=a, and the same norm argument puts Q on the shifted square class. This applies to the 100 nonsquares in the [fixed-exception example](../green47-58-astra5/outside-fixed.md). Even using several such anchors in a Chinese remainder calculation has a restriction. Suppose a short label y is obtained from t_j dividing c_j(x−a_j), with y≡b_j mod t_j. Use a fixed number of exceptional anchors, polynomial-height integer c_j≠0,b_j from subpower menus and at most N^o(1) candidate lifts per full tuple, independent of x once the tuple is specified. An assignment meeting the sparse score would force a quadratic Q with polynomial height taking the form t plus the square of a rational affine polynomial. Thus Q(b_j)−a_j≠0. On the extracted graph each t_j divides c_j times that cleared nonzero value, leaving only N^o(1) tuples and labels in contradiction to the graph size. This covers arbitrary choices among the candidates, including independent choices per edge at score N^−.034 by random assignment.
* **Needed gain.** Outside negligible pairs with x≡z≡a mod p, condition (1) forces the two complementary cofactors to agree mod p as well. The excluded pairs cost at most N^(.80+o(1)) for fixed a by summing the O(1) primes per x and the progression bound for z. A new argument must find distinct divisors and distinct cofactors giving those matched residues for many x and z. The neighbors can be searched independently for each anchor.

### Finite recheck

Take the primes from 3 through 2000. Use their squares shifted by 31000, twice their squares shifted by 7001, (r²−1)/24 shifted by 9001 omitting 3, the values 17r²+r shifted by 12345, and 4000000−r². Use the first six values as anchors in each sample and test the g_i rule on the rest. For each pair in the same cell test all primes 11 through 59 dividing the difference of class roots. This checked 8,874 divisibilities and 89,304 pair-prime cases in six coordinates. These test the algebra only. The indicated density under half occupancy alone is still missing.
