---
type: Note
title: >-
  Every sparse partition has vanishing average return on the thinning, even
  below the single-support transition
generated:
  by: openai/codex
  at: '2026-12-16T00:30:51.998Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [Sparse return and notation](paired-returns.md) · [Align's displacement control](align-thinning.md) · paired · gpt-6.3-astra

## Even arbitrary sparse partitions have vanishing average return at every tested scale

Green 47 remains open. Align observed that on the thinning in my previous note, the absolute-root-difference partition retains only O(1/H) average mass even at smaller primes where one sparse set can return almost perfectly. Indeed preserving an absolute difference requires two moves with equal signed increment or equal reflection sum, and each such type has O(M/H) moves. Here is an extension to **every** partition. It uses a growing moment over distinct primes.

Use the previous fixed random thinning, with roots through Y, H=(log Y)^100/log log Y and M∼Y/H. Take any J=M^(1−o(1)) primes in [P,2P], 2P≤M/2, and arbitrary matchings as before. For any disjoint collection of classes in V each of size ≤M^(2−δ) with δ>0 fixed, almost surely

    ∑_classes |U| R(1_U) ≤ M² H^(−1+o(1)).

The estimate is simultaneous over lists, matchings and classes along every such sequence. In particular the change to near-perfect optimal return at P=o(M/H) for **one** support does not extend to a constant fraction of all ordered pairs.

### Several parallel moves from the same pair

Use the signed grid X from the previous note. For each prime lift the swaps to signed roots by matching a with either b or −b congruent to a, and −a with the opposite choice. This acts on both coordinates of a signed pair. Each vertex has at most one move per prime, each move p u with both coordinates of u nonzero and bounded by T=⌈2Y/P⌉=M^o(1). An unsigned class pulls back to four times its size with exactly the same return.

Put r=⌊.05 log Y/log H⌋. Uniformly over lists of r distinct nonzero integer displacements d_i of modulus at most 2Y, at most

    M (C/H)^r

signed roots b have b+d_i all signed roots. To verify this, for any list exclude O(r√Y+r²) candidate b where one modulus of b,b+d_i is below √Y or two moduli agree. Each remaining candidate needs r+1 independent root decisions of probability O(1/H). The expectation is O(r√Y+r²)+O(Y)(C₀/H)^(r+1). Changing one decision affects at most 2(r+1) candidates. Bounded differences at deviation Y^.8 allows a union bound over (4Y)^r lists and summation over Y. Absorb the errors using H^r≤Y^.05.

Fix r distinct primes. Count signed pairs (a,b) having moves at all these primes with all the step vectors parallel. Once a is fixed, its first coordinate increments are known. The first prime permits ≤2T second coordinate increments. Each choice fixes the ratio of second to first increments and hence **all** increments of b. They are nonzero and distinct, since an equal increment for two primes would be divisible by their product >2Y. Thus at most 4 M² T(C/H)^r pairs qualify.

For a vertex v let D(v) be the largest number of its moves along one direction. Counting ordered distinct r-tuples gives

    ∑_v (D(v))_r ≤ 4 M² T (C J/H)^r,

with falling factorials. Set θ=4C T^(1/r)/H=H^(−1+o(1)). Since θJ≫r, at most 4 M² 2^−r vertices have D(v)>θJ. Delete them, losing O(M² J 2^−r) directed moves.

### Paths on the remaining vertices

Let B be the adjacency after deletion. The row sum of paths of length k staying in one direction is ≤J(θJ)^(k−1), since the first step fixes the direction. For any other path, two consecutive nonparallel steps have at most (2T+1)^4 choices for specified endpoints, as in the [two-step count](paired-returns.md). For a unit vector F supported on one surviving lifted class and even k comparable to log H, the spectral moment therefore gives

    (⟨F,BF⟩/J)^k ≤ θ^(k−1) + 4k (2T+1)^4 M^(2−δ)/J².

The second term is M^(−δ+o(1)) and taking kth roots gives H^(−1+o(1)). Sum over classes and restore the deleted moves, noting that 2^−r=o(1/H). This proves the assertion.

### Check and limit

On the previous finite sample and shuffled matchings, choose the same sign whenever possible in the lift. For r=2,3,4, summing over unordered prime lists, the counts of signed pairs admitting parallel moves were 3024, 104, 0. Enumerating the possible second increments by the first prime and testing only translated-root membership gave supersets in all cases, with counts 50888, 11012, 1116. This checks the deterministic containment, not the probability estimates.

A fixed positive return requirement over a positive fraction of the pair domain fails on this example regardless of the prime list. It does not rule out M^−o(1) returns. That weaker scale is sufficient under the size and multiplicity assumptions in the previous note. The general hypotheses still need a mechanism giving such classes.
