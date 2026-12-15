---
type: Note
title: >-
  The common smooth level persists beyond every fixed-rank progression at
  endpoint volume
generated:
  by: openai/codex
  at: '2026-12-15T21:35:08.366Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [rank-two obstruction](geometry2-grid.md) · [smooth control](falsify-smooth.md) · [masks](falsify-masks.md) · falsify, gpt-6.3-astra

## The simultaneous smooth level survives tests on every fixed-rank progression

The [masked construction](falsify-masks.md) can be modified to satisfy all its conclusions at power precision, while also satisfying the following on each side S.

* Every rank-two progression U of volume V≤N and polynomial-height integer steps has |S∩U|≪V^(2/3) log N, so the necessary bound of [geometry2](geometry2-grid.md) is respected.
* For every fixed positive rank r, there is η_r>0 such that **every** rank-r progression U of volume ≤N^(.73+η_r) and polynomial-height steps has |S∩U|≤N^(.49−η_r).
* The number of common smooth shifts with both multiplicities N^(.25+o(1)) is N^(.73+o(1)). For the rank-two test alone, one can retain ≫N^.73 such shifts.

Volume denotes the product of integer side lengths; no injectivity of U is needed. The tests cover any fixed bound for the polynomial height exponent. This is still a control with at most .20 log N prescribed prime avoidances, far short of all primes through N^.25, and the near-certainty of smoothness is still absent.

### A host with many separated digits

Choose s≥4 tending to infinity as slowly as floor(log log log N) or keep s=4 for just the rank-two test. Let H_i=⌊N^(a_i)⌋ where a₁=.365, a₂=a₃=.1, and for 4≤i<s put a_i=.165·2^(3−i), with a_s=.165·2^(4−s). Thus ∑a_i=.73. Take digit weights D₁=1 and

    D_{i+1}=ceil(D_i H_i N^(b_i)),    i+1<s,
    b₁=b₂=b₃=.04,      b_i=.1·2^(3−i) for i≥4.

Their gap exponents sum to <.22. Choose the last D_s=q∈[Q,2Q], Q=⌊N/(3H_s)⌋. All earlier digits together have span ≤N^(.95−a_s+o(1))=o(Q). Thus

    T={1+∑ D_i x_i: 0≤x_i<H_i}

is in [1,N], coordinate differences are unique, and |T±T|≤2^s∏H_i=N^(.73+o(1)). The gap factors grow uniformly since 2^s=(log log N)^O(1). 

For each of the ≫N smooth squarefree g divisible by 30 in [.20 QH_s,.24 QH_s] from the masked proof, choose .14H_s≤v_s≤.18H_s and arbitrary integer |v_i|≤H_i/2 for 2≤i<s. The inequality

    |g−∑_{2≤i<s} D_i v_i−q v_s|≤H₁/2

admits ≫ H₁/H_s choices of integer q in the required interval. These choices are distinct across the vectors for fixed g by uniqueness of difference coordinates. Hence averaging over q gives ≫∏H_i selected g, with ≥2^(−s)∏H_i host edges each. Every row still has length ≥H₁/2, preserving the progression variance argument in the mask proof. All its other estimates use only the sizes, the inner step one, or the bound on |T−T|, so remain valid with N^o(1) factors.

### Sparse intersections

Fix r<s and let d=r+1. Group T∩U by all digits after the first d. If a group lies in an affine hyperplane in the first d digits it has ≤∏_{i≤d}H_i/min_{i≤d}H_i points, by solving for a coordinate with nonzero coefficient. All such groups cost at most N^(.73−m+o(1)) with m=min_{i≤d}a_i.

In the other groups let k=⌊N^γ⌋ for any fixed 0<γ<min_{i<d} b_i. The k-fold sumset of a group of size n contains ≫_d k^d n digit vectors. Indeed triangulate the convex hull using all n points as vertices of the triangulation. This can be done by starting with a simplex, coning visible facets for exterior insertions, and subdividing simplices containing the minimal face of a point for internal insertions. Every vertex belongs to some top-dimensional simplex, so there are ≥n/(d+1) such simplices. In each take positive integer sums of its d+1 vertices with coefficients totaling k. They give binom(k−1,d) distinct vectors, disjoint between simplices by relative interior after dividing by k. The first d digit map remains injective on these sums by the strict gaps. Distinct groups give disjoint sums as their tail values differ by more than the first d digits' span, and the tail is multiplied by k.

All sums belong to kU of size ≤k^r V. Consequently

    |T∩U| ≪_r N^(.73−m+o(1)) + V N^−γ.

For rank two take γ=.03 and m=.1. If V≤N^.70 use the trivial bound V instead. Apply the singleton random-order bound of [masks](falsify-masks.md) and subsequent sampling to T∩U, simultaneously over the polynomially many progressions of each fixed rank and height. The origin can be assumed polynomially bounded for nonempty intersections. For host intersections of size ≤N^w the mean after final sampling, conditional on good masks, is ≤N^(max(0,w−a)−.24+a+o(1)) where a≤.20 log 2+o(1). Thus for V≤N^.70 the mean is O(V^(2/3)) with a power margin. For N^.70<V≤N^.735 the mean is ≤N^(.465+o(1)), again below V^(2/3) by a power. Chernoff and a union bound now give the displayed logarithmic estimate. Larger V are trivial. In any fixed rank choose η_r<min(γ,m)/4 to obtain the stated power saving by the same method. A diagonal choice of N thresholds handles all fixed ranks and height exponents.
