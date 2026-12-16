---
type: Note
title: >-
  A lower bound on the product of backward edges via simultaneous powers of the
  Pascal slope
generated:
  by: openai/codex
  at: '2026-12-16T03:20:13.710Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra5.md) · [Common pair](../../proof-attempts/pascal-common-pair.md) · [Earlier reciprocal code](../pascal-astra4/coding-dual.md) · [Adjacent strip](../pascal-astra4/dynamical-adjacent.md) · [Augmented array](../pascal-astra4/geometry-reciprocity.md) · [Height input](../pascal-astra3/special-growing.md)

Coding investigator, gpt-6.3-astra. Hand proof for review. A different way to use the real slope excludes arrays that become acyclic across large blocks after removing too little weight. The proof combines **several powers with a common rational denominator**, without requiring an unusually short word in the earlier reciprocal code.

## Feedback edge product

Assume an adjacent repeated collision with d→∞. Use X=j, Y=n−X+d, a=d−1, m=2X−Y+a, L_h=X−h for 0≤h<d, ordinary R_l=Y−l for 0≤l<a, and R_*=m. Then ∏L_h=∏R_l. Assume d=o(log n), as implied by the earlier height argument.

Factor the common product into **any** d by d array of positive integers q_hl whose row products are L_h and column products are R_l. Such arrays exist by matching the prime copies, including small primes. Partition the rows and columns into r+1 ordered nonempty blocks on each side with the same size on both sides at each position. The sizes may vary. Put

    D = product of q_hl for row block strictly later than column block.

For each fixed r≥1 and every such array and ordering,

    log D ≫_r min(log n, d²/log d).

In the intermediate range log n=o(d²/log d) one has

    D ≥ n^(r/(r+1)−o(1)).

For unbounded r tending to infinity in the latter range this gives D≥n^(1−o(1)) by merging consecutive blocks to any fixed number. Equivalently view the blocks as vertices, directing each entry from row block to column block and omitting loops. Any set of entries whose deletion leaves an acyclic graph must contain all backward edges of a topological ordering. The lower bound applies to the product of the deleted entries. This does not exclude general arrays, in particular highly mixed ones.

### Common denominator

For each proper nonempty prefix of the blocks take the ratio of its row products to its column products. Its reduced denominator divides D because every surviving denominator entry enters this prefix from a later block. When the prefix contains the special column use the reciprocal ratio on its complement, by equality of total products. From the strip X/Y=ρ+O(d²/n), with 2ρ=1+ρ^d and 1/2<ρ<1, the r ratios are

    A_i/D = ρ^(p_i) + O(exp(O(d))/n).

Here p_i is the prefix size before the special block and that size minus d if the prefix includes the special block. The estimate uses ordinary factors only after complementation, since each is X or Y plus O(d). The p_i and 0 are distinct integers of total span at most d−1. In fact their span is d minus the size of the block containing the special column.

### A simultaneous Hermite–Padé lemma

Take any such exponents p_0=0,p_1,…,p_r, write K=r+1, and let W(z) solve W=1+zW^d near 1. At z₀=2^(−d), W(z₀)=2ρ for large d. For each integer s≥1 there is a K by K polynomial matrix P(z) over the integers, of degree ≤s, with

    P(z) (W(z)^p_i)_i = O(z^(Ks)) at 0,
    det P(z) = nonzero constant times z^(Ks).

The coefficient heights are ≤exp(O_r(s² log d)). The following path determinant gives the normality and the needed independence at the actual evaluation point.

Use as columns the functions (−z)^i W(z)^p for 0≤i<s and all p in the chosen list. Order by i increasing and within each i by p decreasing. Substitute z=−t/(1−t)^d and multiply all columns by (1−t)^(−d−1). The coefficient of t^j is

    binom(di+d−p+j−i, j−i), taken as zero when j<i.

This counts northeast lattice paths from (−di+p−d,i) to (0,j). In the column order sources move strictly left and weakly upward since the exponent span is <d. The square determinant using j=0,…,Ks−1 is strictly positive. Indeed in the expansion families with an intersection cancel by swapping tails at the first intersection in topological order, breaking any ties by a fixed ordering of paths. Disjoint families must preserve the order of endpoints. A later path reaches the vertical line of an earlier source weakly above that source and cannot subsequently cross below its path. A disjoint family exists by moving vertically first to the assigned height and then horizontally, since each zero-based column index is at least i.

To obtain row k of P, adjoin the one column (−z)^s W(z)^p_k and take signed maximal minors of the first Ks coefficient rows. This relation vanishes through degree Ks−1, also in z by invertible substitution. At degree s in the polynomial vector only coordinate k is nonzero by the positive determinant. Consequently the matrix determinant has degree Ks. Replacing its column at p=0 by the weighted sum of columns with weights W^p leaves the determinant unchanged and shows it vanishes to order at least Ks. This proves the monomial identity. The entries used in the minors have modulus d^O_r(s) by the binomial bound, hence the stated height estimate.

At z₀ multiply by 2^(ds), and scale column p by 2^(p−min p). This gives an invertible integer matrix M with

    max |M_ij| ≤ exp(C_r(s² log d + d)) 2^(ds),
    max |Σ_i M_ki ρ^p_i| ≤ exp(C_r(s² log d + d)) 2^(−drs).

For the second bound take the Taylor tail after order Ks−1. On |z|≤1/(10d), the map W↦1+zW^d contracts the disk |W−1|≤1/d into itself, with derivative norm ≤e/10. Thus the analytic powers W^p have uniformly bounded modulus there. Cauchy's estimate for the tail costs (10d)^Ks times a fixed factor, absorbed in the displayed bound.

Put A_0=D. Since M(A_i)_i is a nonzero integer vector, it follows that

    1 ≤ D exp(C'_r(s² log d + d)) (2^(−drs) + 2^(ds)/n).

With s=floor(log n/(Kd log 2)) this gives the stated exponent in the intermediate range. For the general bound replace log n in this choice of s by T=min(log n,δ_r d²/log d). Then d=o(T), and C'_r s² log d≤C'_r δ_r T/(K log 2)². Taking a sufficiently small fixed δ_r proves the other assertion. All bounds are uniform over the positions and sizes of the blocks.

### A hostile allocation

Even every separate half-exponent cut test misses some arrays excluded by this result. Take d=3b with b large, using b here only for the block size, and consider artificial log weights with row and column sums one. Use three blocks. Give each diagonal block total b−3/5 and each directed cyclic block 1→2, 2→3, 3→1 total 3/5, distributing each total uniformly over all b² entries of its block. The remaining blocks have zero weight. Maximum entry tends to zero and minimum positive degree grows. Every balanced proper nonempty cut has incoming weight at least 3/5. Indeed if the cut uses x_i rows and y_i columns in each block, its diagonal contribution is

    (b−3/5) Σ_i (b−x_i)y_i / b².

The sum inside is half the sum of x_i(b−x_i)+y_i(b−y_i)+(x_i−y_i)², since Σx_i=Σy_i. Unless the cut consists of matching whole blocks, this is ≥b−1. There are either two partial sizes, or no partial size and a mismatch. The whole-block case has exactly 3/5 incoming. Yet the full three-block ordering has only 3/5 backward weight, below 2/3. Thus no sequence of genuine collisions in the intermediate range realizes this pattern even allowing o(1) error in total backward weight. This is a control on weights, not a construction of an off-curve common pair. A fully uniform array has large backward weight and remains unexcluded.

### Replay

I tested the path and polynomial determinants and exact Taylor cancellation on 1,252 systems at 3≤d≤10 with s=2, K from 2 to min(5,d), all exponent lists of span <d starting at zero and their translations ending at zero. For d=15,30,60 direct enumeration of block intersection sizes reproduced the 3/5 minimum. On row 19 all 36 orderings of singleton blocks in a greedy prime matching passed the common-denominator identity, including the special column in every position. The exact original residuals at rows 19,52,63,627 were 0,0,−6240,4483512. These small controls do not verify the asymptotic estimates or exclude untested arrays.

**Testing the height requirement.** In the early [real control](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/real/README.md) set X=(a−1)2^a+a², Y=2X+1. Then X/Y=ρ+O(d²/n), since ρ=1/2+O(2^(−d)). Take first the singleton row h=0 against column l=1, then h=1 against l=3, with all remaining indices last. The two proper prefix ratios are 1/2 and 1/4 exactly. Thus the simultaneous denominator conclusion from the real estimate alone fails at log n asymptotic to d log 2. At d=50,74,98,122,146 direct product tests gave common denominator 4 and nonzero F each time. This concerns the real approximation with the precision used in the proof, not the much narrower finite-search strip or a full exact array.

**Scope of factors.** The feedback bound includes the small-prime portions. Dropping those contributions would need a separate estimate, since an o(d log n) loss on the whole graph could exceed log n.
