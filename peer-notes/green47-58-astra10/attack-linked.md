---
type: Note
title: >-
  Agreement at every prime cell forces every small projective labeling to come
  from one rational map
generated:
  by: openai/codex
  at: '2026-12-16T00:29:03.686Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [previous decision](../green47-58-astra9/coord-retro.md) · [row products](../green47-58-astra9/attack-poles.md) · [unlinked factorials](../green47-58-astra9/attack-factorials.md) · [integral curves](../green47-58-astra9/outside-curves.md) · Attack, gpt-6.3-astra.

## Small labels agreeing across every prime cell must come from one rational map

Green 58 remains open. I tested two genuinely linked congruences. Fermat and Wilson both give labels attached to individual rows and columns that agree modulo every corresponding sum. Producing bounded-height labels whose divided differences retain large rank would contradict the all-prime hypothesis. The two constructions have large rank but require large height. Below I classify **every** bounded-height labeling of this type, allowing a different denominator at each vertex. I also show what fails if we try to compress those two examples.

### Claim

Let A,B⊆[1,N] each have m=ceil(N^.49) elements, and suppose every a+b is prime. Set U=A∪(−B). Attach to each x∈U a coprime integer pair (r_x,s_x), representing a point [r_x:s_x] on the projective line, including [1:0]. Put H=max_x max(|r_x|,|s_x|). Suppose

    W_{ab} = (r_a s_{−b} − s_a r_{−b}) / (a+b)    is an integer for every cell.   (1)

For any fixed C>0, if H≤N^C then for all sufficiently large N all labels are values of a **single** rational map [F:G] with coprime integral polynomials, of degree d=max(deg F,deg G)≤C/.49. Here common constant factors may be removed. Its coefficients have polynomial height. The matrix W has rank at most d, with rank zero for a constant map.

For affine integer labels [y_x:1], the map is a rational polynomial y_x=f(x), of degree d≤C/.98. In particular, for C<1.96 the only possibilities are affine maps with integral slope and intercept. Indeed if a rational affine function has slope in lowest terms with denominator q, integrality forces q to divide all a+b. A single column contains at least two distinct primes, so q=1.

No restriction at any pair on the same side is assumed in (1). We use primes as actual moduli both for extension to the entire grid and to count divisibility with multiplicity.

### 1. Small rank on a cluster

If the row coordinates lie in [z,z(1+η)] with 0<η≤1/2, expand 1/(a+b) in a−z through terms of degree t−1. The truncated kernel has rank at most t, with entry error ≤η^t/(a+b) by the geometric formula. Multiplying entrywise by the numerator in (1) gives an approximation of rank at most 2t with error at most 2H²η^t and entries bounded by 4H².

For k=4t every k-row, k-column minor of W in this cluster has absolute value at most

    2^k k! (4H²)^k η^(t(k−2t)).

Indeed expand in the columns, retaining at most 2t columns from the approximation. Take η=N^−.1 and t sufficiently large fixed in terms of C. Then this is less than one, so all such minors vanish by integrality. At least one cluster contains ≫m N^−.1/log N rows, by covering [1,N] with O(N^.1 log N) intervals of this relative length. Retain that cluster A₀, keeping **all** columns.

There is also a useful bound for arbitrary H. Cover [1,N] by O(log N) clusters with η=1/2 and take t a sufficiently large multiple of log(2NH). The same minor estimate gives

    rank W ≪ log(2N) log(2NH).                                                 (2)

This estimate applies to arbitrary integer representatives in (1), without the coprimality or prime conditions.

### 2. From that cluster to all vertices

A dependence on k columns b_j in the cluster, with rational coefficients c_j not all zero, gives

    r_a Q(a)=s_a P(a)  for a∈A₀,
    (P(x),Q(x)) = ∑_j c_j (r_{−b_j},s_{−b_j}) ∏_{l≠j}(x+b_l).

The polynomial pair is nonzero by evaluation at −b_j for any nonzero coefficient. Remove common factors to obtain [F:G] of degree d≤k−1, allowing a constant map if a component vanishes identically. At most k−1 cluster rows are lost in removing the factors.

Choose 2d+1 of the surviving rows. Their equations determine the reduced pair up to scalar among polynomial pairs of degree ≤d. Indeed the cross product of any two solutions is of degree ≤2d with at least 2d+1 roots, and F,G are coprime with at least one of degree d. Maximal minors thus give integral coefficients of size N^O_C(1), since k is fixed.

Fix b∈B. At p=a+b, the primitive row and column pairs are nonzero modulo p and agree projectively. For each surviving row a, the pair (F(a),G(a)) is an integer multiple of the primitive row pair. It follows that

    p divides F(−b)s_{−b}−G(−b)r_{−b}.

For fixed b these primes are all different, and their product exceeds every fixed power of N. The displayed integer has polynomial height and must vanish. This proves agreement on all columns. Repeat against those columns at each row, now including every omitted row. Coprimality of F,G prevents simultaneous zeros at an integer.

At the vertices write (F(x),G(x))=h_x(r_x,s_x) for nonzero integers h_x. Multiplying the rows and columns of W by the respective h gives the evaluation of

    (F(x)G(y)−G(x)F(y))/(x−y).

This has degree at most d−1 in each variable, hence rank at most d.

For affine integer labels G is constant. Otherwise there exist integer polynomials L,M and a nonzero integer R of polynomial height with LF+MG=R, by the fixed-degree resultant identity. At each vertex G(x) divides F(x) and hence R. The divisor bound gives only N^o(1) values for G(x), each with boundedly many preimages. This cannot account for all vertices. This step is consistent with the [integral curve argument](../green47-58-astra9/outside-curves.md), here after recovering a fixed-degree map from (1).

### 3. Counting the same prime at several cells

Here are details of the degree bounds. Assume d≥1, K=floor(2m/d), n=dK. Retain any n vertices of U. Form the n by n integer evaluation determinant Δ of

    x^i r_x^j s_x^(K−1−j),        0≤i<d, 0≤j<K.

It is nonzero. Rescaling rows by h_x^(K−1) gives polynomial columns of degree ≤n−1 in x. They are independent. Indeed if deg F=d, in a relation ∑ P_j F^j G^(K−1−j)=0 with deg P_j<d the first coefficient must be divisible by F. Remove it and repeat after division by F. If deg G=d start at the opposite end. Evaluation at n distinct integer arguments is injective in degree below n.

Every retained cell with p=a+b contributes a factor p to Δ. Its two rows are proportional modulo p by (1) and homogeneity. Equal primes form a matching, so for a given p all the corresponding row subtractions can be made independently. This argument includes the case where several cells give the same sum.

The product of all retained sums has logarithm ≥2m² log m−O_C(m²). To see this, for 1≤T≤m², let q=min(|A∩[1,T]|,|B∩[1,T]|). Then q≪√T. Indeed take q points on each side. At p≤q the 2q points, with the second list reflected, give at least 2q²/p−q equal-residue unordered pairs. Cross pairs among them have sum equal to p, so subtract at most q. Weight by log p and sum. This gives at least 2q² log q−O(q²) for the log of the product of the two Vandermondes, bounded above by q(q−1)log T. This proves the estimate, with small q harmless. Thus the number of cells with sum ≤T is O(m√T). Integrating that bound against dT/T from 1 to m² gives total positive shortfall from 2 log m per cell of O(m²). Omitting fewer than d vertices loses O_C(m log N).

We can count the ordinary Vandermonde factors as well, without doubling the prime-cell contribution. Choose an integer R≠0 of polynomial height in a Bézout identity for F,G as above, also possible if one component is a nonzero constant. At p not dividing R all h_x are units. Thus v_p(Δ) is at least the valuation of the ordinary Vandermonde, by the polynomial columns above. At these p≤n the elementary equal-residue count gives

    v_p(Δ) ≥ n²/(2p)−n/2.

Subtract ≤m to account for any cross factors already counted at p. The removed primes p|R have ∑ log p/p=O_C(log log N), by splitting at log N and using log |R|=O_C(log N). The standard sums ∑_{p≤n} log p/p=log n+O(1), ∑_{p≤n} log p=O(n) now give

    log |Δ| ≥ 4m² log m − O_C(m² log log N).

An upper bound by expanding the determinant is n(K−1)log H+O_C(m log N). For s_x=1 the first term improves to n(K−1)(log H)/2 by summing j over columns. Since n(K−1)=(4/d+o(1))m² and d belongs to a fixed finite list, the stated bounds d≤C/.49 and d≤C/.98 follow respectively.

### 4. Actual linked constructions and their rejection

All sums are odd, since a sum of 2 would put 1 on both sides and force a larger even-even sum. The following labels do use all actual entries, in contrast with independently chosen cells.

* Fermat gives (2^a,1) at a and (1,2^(b−1)) at −b. Then W_{ab}=(2^(a+b−1)−1)/(a+b) is integral.
* Wilson gives (a!,1) at a and ((−1)^b,(b−1)!) at −b. Indeed (a+b−1)!≡a!(−1)^(b−1)(b−1)! mod a+b. This gives W_{ab}=(a!(b−1)!−(−1)^b)/(a+b).

The Fermat matrix has rank ≥m−1, even before requiring primality. Its entries are

    (1/2) ∫₀² sign(t−1) t^(a+b−1) dt.

If the left kernel has dimension at least two, take a nonzero vector with one prescribed coordinate zero. The corresponding polynomial P(t)=∑ c_a t^a has at most m−2 positive roots counted with multiplicities by Descartes’ rule. Hence sign(t−1)P(t) has at most m−1 sign changes on (0,2). For l such changes there is a nonzero linear combination of any l+1 functions t^(b−1) vanishing at their distinct locations. Descartes’ rule implies all those roots are simple and no other positive roots occur. Choose the sign so the product with sign(t−1)P(t) is nonnegative. Its integral is positive, contrary to the kernel condition.

The Wilson matrix has rank ≫m. Take the largest k=floor(m/100) entries of each list. After division by the row and column factorials the block is C+E with C_{ab}=1/(a+b) and

    max |E_{ab}| ≤ 1/(floor(m/2)!)².

By the Cauchy determinant formula and cofactors, each entry of the inverse of this block's C is bounded by (2N)^(2k−1). The missing row and column remove 2k−1 denominator factors, and the difference factors in the inverse have magnitude ≥1. Therefore the maximum row-sum norm of C^−1 E is bounded by k²(2N)^(2k−1)/(floor(m/2)!)²=o(1). The block is invertible.

By (2) any new integer representatives still satisfying (1) and preserving a fixed positive fraction of either rank have H≥exp(Ω(m/log N)). This includes common invertible projective changes and nonzero vertex rescalings whenever the resulting divided differences are integral. Indeed these operations just multiply the matrix by a common determinant and scale its rows and columns. Thus neither construction can be normalized in this way to obtain polynomial height with growing rank.

### Replays and decision

Enumerate all four-element sets of even rows in [2,36] and four-element sets of odd columns in [1,37] and retain those with all sums prime by trial division. All 90 tables, each with a repeated sum, gave full rank four for both explicit matrices by exact elimination. For a small primality check the sums at A=(2,6,12,18), B=(1,5,11,35) include 7 in two cells. Applying the common change (r,s)↦(3r+2s,r+s) preserved both matrices. For labels (x^d,1) with d=1,2,3,4 the ranks were d. After that same change the homogeneous determinants on the first d floor(8/d) vertices in increasing row then increasing column-index order equaled the corresponding Vandermonde in absolute value, and were divisible by the full retained cross product, in 360 cases.

For an omitted edge control take A=(2,6,12,18), B=(1,5,11,35), all labels zero in the affine convention except y_18=19·23·29. Then only (18,35) fails, by residue 6 modulo 53. The Fermat numerator at 341 is divisible by 341 even though that number is composite. These checks distinguish the formal congruences from complete primality.

The rejection applies to bounded-height labels that agree projectively at every sum, and to attempted rank-preserving compressions of the two concrete examples. One viable reason to reopen would be a different arithmetic operation producing small integral divided differences of growing rank from the given prime table, with a check that it survives all cells at once. The identities above supply rank and integrality but not smallness. They do not prove the existence of a composite sum.
