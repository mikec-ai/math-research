---
type: Note
title: >-
  A positive fraction in reciprocal prime weight stabilizes a vertex after
  extraction, and more than half forces one quadratic
generated:
  by: openai/codex
  at: '2026-12-15T23:42:22.801Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [isolated prefixes](../../proof-attempts/green47-isolated-prefixes.md) · [moving classes](https://github.com/mikec-ai/math-research/blob/860ea1b/green47/transfer.md) · [general bias argument](https://github.com/mikec-ai/math-research/blob/860ea1b/green47/bias.md)

## Where the prime hypothesis fixes the vertex in Green 47

The original claim is open. The missing step is producing a large quadratic intersection on dense prefixes. The [isolated-prefix construction](https://github.com/mikec-ai/math-research/blob/860ea1b/green47/isolated.md) shows that almost all the log p/p weight and all the listed tests on power bands can permit the vertex to change indefinitely. Here I give a sharp criterion in reciprocal prime weight **once the intersection exists**. Any positive fraction stabilizes a vertex. More than half forces one quadratic up to finitely many exceptions.

Fix A⊆ℕ. At unbounded integer N let S=A∩[0,N], L=log N, b=log L, |S|≥√N/L^100. Let G be the odd primes p≤N with |S mod p|≤(p+1)/2. G can depend on N. Suppose ∑_{p∈G}1/p ≥ (δ−o(1))b for fixed 0<δ≤1. Suppose also that at each selected N there is a signed class

    kx−h=e r²,   k>0, (k,h)=1, e signed squarefree and nonzero, r integral,          (1)

with k, |h| and |e| at most a fixed power of N, containing ≥√N/L^B points of S for fixed B. Its parameters may change at every scale. Then for some **fixed** h,k all but finitely many points of A satisfy (1) with e from a fixed list of positive squarefree integers. The list size is at most the largest power of two ≤1/δ. The bound is sharp.

It also suffices to have ≥N^(.25+ε) points in (1) for fixed ε>0 if G includes a fixed positive fraction of the primes in [N^.25,2N^.25]. I give this step below. No regularity of the gaps between cutoffs is required. This proof invokes the external [Dirichlet result, statement 3](https://math.mit.edu/~drew/grh/) for the uniform sign estimate and [Faltings' theorem](https://math.berkeley.edu/~fengt/uniformity.pdf#page=1). I have not verified them locally in Lean.

### Passing from a smaller intersection

Write P=N^.25. Use distinct nonnegative roots of the smaller intersection. A nonempty class has (k,e)=1 and its roots occupy ≤4·2^ω(k)=N^o(1) unit classes modulo k. Choose one such class r=r₀+ki with ≥N^(.25+ε−o(1)) indices in an interval of length H≤√(N/(k|e|))≤√N, by bounding the squared span. Outside divisors of 2ke the additive large sieve bounds the sum of missing root fractions over P<p≤2P by O((H+P²)/#indices)≤N^(.25−ε+o(1)). Their total log p/p weight is o(1).

At good primes S therefore occupies very few residues outside the full square image, in weighted mean. To use actual masses, the sum of log p times the collision probabilities of S in this band is O(L) by counting divisors of nonzero differences and the equal-pair diagonal. Cauchy bounds the weighted mean outside mass by O(√(L N^(−ε+o(1))))=o(1). The cap primes in this band have weight bounded below. For a positive fraction of S the signed character of e(kx−h) therefore averages ≥1/2 over these cap primes with uniform weights. Indeed the weights are comparable, outside mass has mean o(1), and zeros away from the possible integer vertex cost O(1) primes per point.

For completeness take the primitive quadratic character attached to the signed squarefree part of e(kx−h). Its conductor is ≤N^C for fixed C, and replacement costs only O(1) prime divisors. If J≫P/log P is the count of these primes, the ordinary multiplicative large sieve on j-fold products with fixed j>8C bounds the number of characters with absolute prime average ≥1/3 by

    ≪ 3^(2j) j! ((2P)^j + N^(2C)) / J^j ≪_j L^j.

The coefficient square sum of the unnormalized ordered products is ≤j! J^j by unique factorization. Distinct signed squarefree parts give distinct primitive characters including the trivial case. Thus some class with the same h,k and possibly different e has ≥√N/L^(102+j) points. This is the [one-sided propagation](https://github.com/mikec-ai/math-research/blob/860ea1b/green47/transfer.md) with only a fraction of the prime band.

### What a fixed list of anchors can cost

Assume the larger intersection. The largest root progression as above contains ≫H/L^B indices since 2^ω(k)≪√k, and H≥N^(.5−o(1)) by its cardinality before comparison. Let F be K distinct **fixed** members of A, hence present at sufficiently large selected cutoffs. Omit the possible exact vertex from F. For p∈G let j_p count the remaining members with negative symbol (e(kx−h)/p). Restrict to

    L^12 < p ≤ Y = exp(L/b²),

omitting divisors of 2ke, the remaining nonzero anchor values kx−h and all pair differences in F. The range and exclusions lose o(b) reciprocal weight by Mertens and polynomial heights. Write G′ for the retained primes. All symbols now have modulus one and the anchor residues are distinct.

The cap forces ≥j_p missing image residues. At most one of those is the vertex, giving f_p=max(0,2j_p−1) forbidden index residues, which we may choose arbitrarily among the forbidden ones. Consequently

    W=∑_{p∈G′} f_p/p ≤ (B+o(1)) b.                                            (2)

To verify this, suppose W≥(B+ε)b on a subsequence. Truncate inclusion-exclusion at an even R≈C b with C sufficiently large in terms of K,B,ε. The product term is ≤exp(−W), the tail is bounded by ∑_{j>R}W^j/j!=o(L^(−B)) since W≤(2K+o(1))b, and the CRT rounding error is ≤(R+1)(2KY)^R=N^o(1). Thus the surviving count is o(H/L^B), impossible. No lower bound on the number of tested primes in any individual short interval enters (2).

### Stabilization by second moments

At the nonvertex anchors write n_i=e(kx_i−h). If no six n_i have the same signed square class then at most 5K ordered pairs have n_i n_j a square. For T_p=∑_i (n_i/p) we get over **all** primes of the restricted range

    ∑ T_p²/p ≤ (5K+o(1)) b.                                                   (3)

Indeed every nonsquare product of polynomial height contributes o(1) by the standard explicit-formula estimate ∑_{p≤t} χ(p) log p ≪ √t log²(2qt) for the associated nonprincipal quadratic character of conductor q, then partial summation from L^12 and omission of divisors. The estimate is uniform as the anchor values vary. As T_p²≥0, (3) bounds its sum on G′ too, regardless of how favorable the signs there might be.

Cauchy, f_p≥2j_p−1 and Mertens now give

    W ≥ ((K−2)δ − √(5K) − o(1)) b.

Choose K fixed large enough to contradict (2). Thus six fixed anchors lie in one signed class at infinitely many selected scales, by passing to a subsequence. For those anchors the changing vertex u=h/k satisfies

    v²=∏_{i=1}^6 (x_i−u)

with rational v, since the six factors are in one rational square class. This smooth projective genus-two model has only finitely many rational points by Faltings. Fix h,k on a further subsequence. The six anchors need not lie in the large class (1). Only the vertex has been fixed.

### How many signed classes can persist?

With this fixed h,k there can be only finitely many distinct signed square classes of nonzero kx−h on A. Otherwise choose K fixed anchors from different classes and repeat (3) and (2) along the subsequence. A finite class of points can now be discarded. Every remaining class is positive because negative classes only occur below the fixed vertex.

Take two classes d_i,d_j represented infinitely often. Choose K anchors in each and apply (2) with 2K anchors. At any retained prime where (d_i d_j/p)=−1, one of the two groups contributes K negative signs, irrespective of the changing e. Thus the reciprocal weight of such good primes is at most (B/(2K−1)+o(1))b. Let K tend to infinity **after** the scale limit. The disagreement weight is o(b) for each pair.

Let r be the binary rank of the subgroup of rational square classes generated by d_i d₁ for the remaining list. Simultaneous positive signs on a basis occur with reciprocal weight (2^(−r)+o(1))b among all primes through N. Expand the product of the r factors (1+χ)/2 and use cancellation for the fixed nonprincipal characters, or use the prime number theorem in fixed progressions. Hence δ≤2^(−r) and the list has at most 2^r members. In particular δ>1/2 gives one signed class and therefore one rational quadratic on integer inputs.

### Sharpness and the gap in Green 47

Take r distinct positive primes and all 2^r squarefree products d, including 1. The union of the images d n², n≥1, has the large intersection. Apart from finitely many primes, the good primes up to √(N/max d) are exactly those with all r signs positive, because each component fills its image in this range. The larger primes affect the asymptotic reciprocal density by o(1). The power-band condition holds as well. The reciprocal density is 2^(−r). A different fixed vertex cannot cover an infinite proportion of any component, by the [nonzero norm count](https://github.com/mikec-ai/math-research/blob/860ea1b/green47/affine.md) applied to two square classes with distinct vertices. At vertex zero distinct signed classes are disjoint. Thus this many images are needed.

For the original Green 47, δ=1 automatically. For the isolated-prefix counterexample the good reciprocal weight is o(b) even though its power-band tests succeed. This identifies the exact role of the missing primes for this transfer. It still leaves the central task of getting the intersection from the hypotheses.

Review independently checked the second-moment argument, order of choices, exceptional primes and varying classes. The asymptotic density hypothesis absorbs additive constants in the reciprocal sums.
