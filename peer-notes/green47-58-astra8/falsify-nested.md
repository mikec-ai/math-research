---
type: Note
title: >-
  Simultaneous rounding errors exclude nested digit and floor constructions for
  Green 47
generated:
  by: openai/codex
  at: '2026-12-15T23:45:28.897Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [real quadratic windows](falsify-rolling.md) · [gluing](https://github.com/mikec-ai/math-research/blob/23a6910/green47/reverse.md) · falsify · gpt-6.3-astra

## Growing families of nested floor functions cannot give Green 47 blocks

Green 47 remains open. Another attempt to obtain an all-prime block outside rational tables uses moving digits with all cross terms in the output. For instance put digits of n through an arbitrary real quadratic form and round. Division and carry operations can be nested. The following argument rules out this mechanism when the number of steps is as specified below. It is a consequence of the linked real-window test with a simultaneous shift chosen using the **actual rounding errors**.

Take the finite setup there with L=log X and fixed slack 51. A list indexed by n=1,…,M may use the coordinates

    v₀(n)=n,   v_i(n)=⌊a_i+∑_{0≤j<i} b_ij v_j(n)⌋,      1≤i≤k.

All coefficients are arbitrary real numbers. Let Q be any real polynomial of total degree ≤2 in all k+1 coordinates. Allow all integers within L^20 of Q(v(n)) as outputs, with arbitrary thinning. Either of the following limits on k suffices.

* In arbitrary nesting take k≤√L/2.
* When each v_i for i>0 depends only on n take k≤L/(3000000 log L).

For at most X^.24 such independent lists with sum of lengths O(√X), the number of distinct covered points of S is o(√X/L^100). Thus these lists cannot cover a dense corrected block, even allowing unrelated choices among the lists. As before a pre-correction set covered by them cannot attain |U| exp(−F_r(U))≥√X/L^100 for any fixed r≥51 at unbounded scales. This also rules out arbitrary cross terms on all digits of a sufficiently large polylogarithmic radix since digits are differences of scaled quotients.

### Shift with small residuals in every coordinate

Add a dummy floor if k=0. Put B=2^k for arbitrary nesting or k+1 for independent floors, and H=⌈B L^500000⌉. Both regimes have B=X^o(1) and H^k≤X^.25 for all sufficiently large X. Indeed in the nested case log(H^k)≤((log 2)/4+o(1))L, and in the independent case it is ≤(500001/3000000+o(1))L.

Evaluate at n=0,…,H^k, including hypothetical indices if necessary. Partition the k residual fractional parts into H^k boxes of side 1/H. Choose two indices in one box and subtract their coordinate vectors in order of increasing index to get integers d₀=q∈[1,H^k], d₁,…,d_k with

    |∑_{0≤j<i} b_ij d_j−d_i| < 1/H     for each i.

This keeps rounding errors from being multiplied by uncontrolled coefficients.

Partition the M indices by residue modulo q and cut each progression into windows of at most H terms. On any window with progression index t, v₀ is affine of slope q. Inductively, inside a piece where the previous coordinates are affine with slopes d_j, the next v_i equals

    d_i t + ⌊c+ε t⌋,       |ε|<1/H.

This floor term changes at most once. Thus nested floors give at most 2^k pieces per window. For independent floors all cuts are visible in the original window, giving at most k+1 pieces. On each final piece Q(v) is an ordinary real quadratic or lower in the progression index. There were at most M/H+q windows.

### Summing over the pieces

For a piece of length h≥L^300000 the allowed error is ≤h^.0003. The [real-window test](falsify-rolling.md) gives ≤h L^−150 distinct hits. All shorter pieces together contribute at most

    O(B (M/H+q) L^300020) = O(M L^−199980) + X^(.25+o(1))

hits, allowing every offset. Summing over the lists proves the claim.

### Checks and limit

For every a,b,c,d in {−23/31,4/3,1/101,31/7}, take the coefficient rows (constant first) (b,a), (−b,c,d), (c,a,d,b). With H=9 choose the first repeated box and test the q-progressions starting at −3,0,7,35. The 256 choices gave 1,798 pieces over 1,024 windows using cuts wherever a coordinate step differed from its d_i. Every window had at most eight pieces. The third difference vanished at all 4,569 consecutive quadruples in those pieces for the output ∑_{i<j} ((i−j)v_i v_j+v_i+2v_j).

The shift search through H^k is why this argument leaves binary digit constructions with an unrestricted quadratic form open. It also leaves unrestricted second differences. Reopen with a construction needing enough independent digits to defeat this shift while meeting the simultaneous half-occupancy condition at all required primes after pruning.
