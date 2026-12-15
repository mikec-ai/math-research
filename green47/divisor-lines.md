# Lines through divisor pairs of differences

[Green 47 with finite exceptions](README.md) and [Green 58](../green58/README.md) remain open. Here is a common reduction to **counting collinear triples**. It has no prime cutoff, choice of orientation or bound on a multiplier. The count needed is a little above the square of the original population. In Green 47, [two separately successful fixed anchors](unique-class.md#two-independent-anchors) suffice without a Dirichlet zero estimate, even if their triples have no common outputs. Finding these triples from either original hypothesis is the open step.

The starting points were the [factor interval test](https://github.com/mikec-ai/math-research/blob/061f108/peer-notes/green47-58-astra7/coord-retro.md) and the [examples requiring a large multiplier](https://github.com/mikec-ai/math-research/blob/1cd0363/peer-notes/green47-58-astra8/review-center.md). In place of a common approximate location chosen from the factors of each pair, factor distances to one anchor and let lines of **all** rational slopes compete. A separate fixed-slope version below avoids both Faltings and the uniform Dirichlet zero input.

## The count

Write S for a subset of [0,N] of integers, m=|S|. Use one of these settings, with N arbitrarily large.

* For Green 47 take S=A∩[0,N] for one fixed A with half occupancy at every sufficiently large prime. Assume the eventual counting bound fails and take dense scales m≥√N/(log N)^100.
* For Green 58 take any m=⌈N^.49⌉ elements of either parent of a putative all-prime rectangle with both parents in [1,N] and each of size ≥N^.49.

For w∈S put

    V_w = { (a,b)∈ℤ² : w+ab∈S, ab≠0 }.

Use every signed factorization. Count ordered triples of **distinct** points in V_w on one line of finite nonzero slope. Write C(w) for this count. A triple can repeat an original value w+ab, and no other compatibility is required. The thresholds below are sufficient with room in the exponents.

1. **Triples.** Look for one w with C(w)≥N^.02 m².
2. **Pairs.** Alternatively, look for one w and a set of ≤N^.4 nonzero finite slopes such that ≥N^−.04 m² ordered pairs of different points in V_w have slope in that set. The slopes may depend on the data. For instance, for differences (u,v) with uv≠0 one can count

       |uv| / gcd(u,v)² ≤ N^.4 / (10 log N).

   This many possible reduced directions fit the limit, since there are at most 2∑_{j≤Y}⌊Y/j⌋ choices with product ≤Y after fixing the first sign.

Either test at unbounded dense scales in Green 47 implies one fixed rational quadratic image contains all but finitely many points of A, with the outside inputs specified below. Conversely each test succeeds on the structural branch. In Green 58 either test is impossible for all sufficiently large N. Thus obtaining even one of the two counts in every hypothetical prime rectangle would resolve Green 58.

## Why the tests work

Write M=|V_w| and T for the largest occupancy of any nonhorizontal, nonvertical line. By the ordinary divisor bound,

    2(m−1) ≤ M = 2 ∑_{x∈S, x≠w} τ(|x−w|) ≤ m N^o(1).

Here τ counts positive divisors. The [Szemerédi–Trotter incidence theorem](https://trotter.math.gatech.edu/papers/38.pdf#page=1) bounds the number of lines containing at least k points, for k≥2, by O(M²/k³+M/k). Indeed apply the incidence bound O((M J)^(2/3)+M+J) to J such lines and use kJ as a lower bound, using the elementary pair count for bounded k.

Sum in doubling ranges of k up to T. This gives

    C(w) ≪ M² log(2M) + M T².                                         (1)

For D directions, lines with fewer than R points give at most D M R ordered pairs as the lines in a single direction partition the points. For richer lines sum the same estimate starting at R. The resulting pair bound is

    D M R + O(M²/R + M T).                                            (2)

Use R=⌈N^.045⌉ in (2). Since m≥N^.49 for large N, the first two terms are o(m²N^−.04). Thus the pair test forces T≥m N^(−.04−o(1)). The triple test via (1) forces T≥√m N^(.01−o(1)). In both cases T≥N^(.255−o(1)).

Take such a line b=λa+μ. Two points of V_w determine it, so λ,μ are rational of polynomial height and λ≠0. We obtain

    x = w + λa² + μa

on T distinct integer inputs with |a|≤N. Each output has at most two preimages. Keep the more frequent sign of a and change the argument sign if necessary. This gives at least T/4 distinct elements of S in a single quadratic image on integer arguments in [0,N].

* For Green 58 the [one-sided theorem](../green58/h2attack.md) rules this out. Its fourth-root threshold is exceeded by a fixed power.
* For Green 47 complete the square as in [propagation §1](transfer.md#1-propagation-without-preserving-the-initial-square-class). With h/k the reduced vertex value, k>0, the points satisfy kx−h=e r² for signed squarefree e and integer r. The height is polynomial. The [other team's theorem, passing from a smaller intersection](https://github.com/mikec-ai/math-research/blob/7ff62f2/peer-notes/green47-58-astra8/coord-reciprocal.md) applies with all sufficiently large primes good and reciprocal proportion one. Equivalently use [the propagation and stabilization argument here](bias.md#removing-the-height-and-scale-spacing-restrictions). This step invokes the stated external uniform estimate for real Dirichlet characters and Faltings. The geometric extraction above uses neither.

## Why genuine quadratics pass

On a fixed quadratic tail, write kx−h=e r² with fixed k,e>0 and r≥0 integral. Choose a residue class of r modulo k that contains ≫m points along a subsequence of dense scales. For w in this class with root r₀, all other points from the class supply

    a=(r−r₀)/k,    b=e(r+r₀),    b=ek a+2e r₀.

This gives ≫m³ triples and ≫m² pairs of one slope. Even two distinct anchors can be fixed in advance on that subsequence. Allowing w to vary gives success at every large dense scale. A fixed rational polynomial with negative leading coefficient cannot contain an unbounded tail of nonnegative integers.

At a single scale, any set of the form h+B t² with m distinct values, B a nonzero integer of either sign, gives a line with m−1 points for **every** anchor. Choose nonnegative roots and take a=t−t₀ and b=B(t+t₀). Thus the sign and scale obstructions in the other team's finite control do not defeat these two tests.

## Two fixed anchors in Green 47

Use two distinct fixed anchors w₁,w₂∈A at the **same** unbounded dense scales. The [finite dichotomy](unique-class.md) proves that independent successes suffice by Pólya–Vinogradov. Here are alternatives that avoid that character sum estimate as well.

### Any common rational square class of slopes

Restrict the triples at each anchor to lines whose slopes lie in one common class modulo nonzero rational squares. The class can change with N. For example the slopes can all be λ times nonzero rational squares for some signed rational λ≠0. Require at least N^.02 m² such triples at each anchor. This still suffices, **without** a uniform estimate on Dirichlet zeros. This version uses Faltings.

By (1), at each anchor a line b=λ_i a+μ_i with one of the specified slopes carries ≥N^(.26−o(1)) points. Let c_i=w_i−μ_i²/(4λ_i). The two vertex values agree for large N. Here are details of the finite comparison.

Write c_i=h_i/k_i in lowest terms and complete the square on each line. We get k_i x−h_i=e_i r² with e_i signed squarefree, at least N^(.26−o(1)) distinct outputs and all parameters of polynomial height. As in [propagation](transfer.md), k_i and e_i are coprime, the nonnegative roots occupy ≤4·2^ω(k_i)=N^o(1) classes modulo k_i, and one class gives ≥N^(.26−o(1)) indices in an interval of length ≤√N. Here ω counts distinct prime factors. With P=N^.25, the [additive large sieve for missing fractions](../green58/h3.md#count-split-primes-from-above) gives, for each i,

    ∑_{P<p≤2P, p∤2k_i e_i} ρ_{i,p} ≪ (√N+P²)/N^(.26−o(1)) ≤ N^(.24+o(1)),

where ρ counts the missing proportion of root residues. Thus for all but o(P/log P) primes in the band, both full local quadratic images lie in S modulo p up to o(p) omissions. Two such images with different centers modulo p intersect in p/4+O(1) points, by expanding the indicators using the quadratic character χ and summing χ((x−c₁)/(x−c₂)) away from c₂. Their union would violate half occupancy. If c₁≠c₂ in the rationals, only O(1) primes of the band can divide the nonzero numerator of c₁−c₂. This proves equality over the rationals.

Write c₁=c₂=h/k in lowest terms. The two e_i are the same signed squarefree e since kλ₁ and kλ₂ are in the same square class. In particular the anchors themselves satisfy

    k w_i−h=e r_i²,    e(r₁−r₂)(r₁+r₂)=k(w₁−w₂),                       (3)

by putting a=0 in the two polynomials, even though the grid excludes zero products. The parameters r_i are integers because the squarefree multiple of a rational square is integral only with integral root. Since gcd(e,k)=1, e divides the nonzero fixed difference w₁−w₂. Also |r₁−r₂|≥1 with nonnegative roots, so r_i=O(k).

Apply [propagation §1](transfer.md#1-propagation-without-preserving-the-initial-square-class) at this polynomial-height center. That section works with polynomial height, using a sufficiently large fixed moment. It gives k≤(log N)^O(1). The new square class from propagation need not equal e. Equation (3) for the original lines now gives |h|=O(k²). Thus the original image satisfies the small-height hypothesis of the [moving quadratic theorem](transfer.md) with α=1/2. Its exception sieve and six-point argument finish.

### Different slopes and different neighbors

There is no need to guess a square class in advance if we count the two anchors at **shared endpoints**. This connects the other team's [six-anchor test](https://github.com/mikec-ai/math-research/blob/4e3d424/peer-notes/green47-58-astra8/lift-anchors.md) with their [two-anchor factor identity](https://github.com/mikec-ai/math-research/blob/2dafb74/peer-notes/green47-58-astra8/lift-two.md). Here the factors chosen at the two anchors need not be close, and we impose no condition on primes.

For i=1,2 let C_i(x) count the ordered triples at w_i for which the **first** point produces x. There are no restrictions on the other two points beyond the original collinearity condition. Use every finite nonzero slope at each anchor. The test is

    ∑_{x∈S} min(C₁(x), C₂(x)) ≥ m² N^.02.                               (4)

Alternatively choose up to N^.4 eligible slopes separately at each anchor. Let P_i(x) count the ordered pairs in those directions starting at a point producing x. The analogous test is

    ∑_{x∈S} min(P₁(x), P₂(x)) ≥ m² N^−.04.                              (5)

Either suffices **without a uniform estimate on Dirichlet zeros**. Conversely, the two lines on a fixed quadratic tail constructed above have ≫m common outputs. They give (4) and (5).

For (4) drop all lines of size below N^.255 in each grid. By (1) with this cutoff their combined contribution is at most

    m² N^o(1) + m N^(.51+o(1)) = o(m² N^.02).

For (5) drop lines of size below N^.44, using (2) with R=⌈N^.045⌉ and T replaced by the cutoff. This costs o(m² N^−.04). Deleting terms from either count reduces the sum of minima by at most the sum deleted.

All retained lines at both anchors have the same vertex value by the preceding local comparison, which needs only N^(.255−o(1)) points per line. Its missing-fraction sum is then ≤N^(.245+o(1)). The bound is uniform, so compare any two lines at a time.

The vertex itself, if integral, has at most N^o(1) factorizations relative to each anchor. Each possible first point begins at most M² triples or M pairs. Delete that single output at negligible cost in (4) and (5). The remaining positive score requires an output common to both anchors on two retained lines. At the common center h/k a nonvertex output x determines the signed square class of kx−h. Thus both lines have the same class, including at their anchor arguments a=0.

Equation (3) and the subsequent small-height argument apply to this pair. This proves the implication. Neither endpoint count has been derived from half occupancy alone.

### Transfer back to the other team's divisor test

In particular only **two** fixed anchors are needed for the sufficient direction of [Lift's six-anchor result](https://github.com/mikec-ai/math-research/blob/4e3d424/peer-notes/green47-58-astra8/lift-anchors.md), assuming its finite sparse extraction. Keep the same hypotheses for the first two anchors, including the same set of ≥m N^−.004 endpoints with ≥m N^−.004 neighbors per anchor. The first two steps of its induction produce rational quadratics Q_i with Q_i(0)=w_i sharing ≥m N^(−.012−o(1)) distinct outputs in S. As in that note, different vertices allow only N^o(1) common outputs by the [integer norm count](affine.md#1-actual-prime-squares-arbitrary-distinct-affine-maps). One nonvertex common output determines the signed class. Equation (3) and propagation then suffice in place of requiring six old elements at the initial extraction. The final small-height theorem still uses Faltings. This deduction is conditional on the linked extraction argument and does not enter the independent proofs of (4) and (5). [Even independent tests](unique-class.md#two-independent-anchors) now suffice by a different argument.

### Common fixed integer slope

If the triples at both anchors have a single common fixed positive integer slope λ, **neither Faltings nor a Dirichlet zero estimate is needed**. Counting lines in one direction gives C_λ(w)≤M T_λ² without any incidence theorem. The intercepts μ_i of the two resulting lines are integers. The same local image comparison forces

    (μ₁−μ₂)(μ₁+μ₂) = 4λ(w₁−w₂) ≠ 0.

There are only finitely many possibilities. Pass to a subsequence with constant vertex. Apply [propagation §§1–2](transfer.md) with this fixed vertex. Those sections supply a possibly moving square class at this vertex that misses at most E−1 points in each fixed finite subset eventually, for one constant E. Take E fixed nonvertex points. At least one is in the class each time. On a subsequence the same nonvertex point is in it, fixing the signed class. Applying the exception bound to arbitrary fixed finite subsets on that subsequence proves the cofinite conclusion. The converse construction above already gives two fixed anchors and one fixed integer slope.

## Rejection tests

* If w is the negative of an opposite parent element in Green 58, every product x−w is prime. All factor pairs are on a=±1 or b=±1. No eligible line contains more than four points. That choice of an outside anchor cannot work.
* In [the other team's partial prime rectangle](https://github.com/mikec-ai/math-research/blob/b5d4ece/peer-notes/green47-58-astra7/phase-anchors.md), all prime rows and columns planted there and the tested masks coexist with few points on every rational quadratic. Thus by (1) and (2) **both** counts fail at **every** anchor. [A separate control](../green58/dense-anchors.md) adds many prime neighbors at every vertex and needs no prescribed masks.
* Let N=M₀² and S=M₀·{1,…,M₀}, with even M₀. Every difference factors as M₀ times an integer of size ≤M₀, and also as M₀/2 times twice that integer. Every prime factor is ≤M₀. Yet every eligible line contains at most M₀^(.5+o(1)) points. Indeed divide the output polynomial by M₀ to obtain a rational quadratic taking values in [1,M₀] on the counted inputs. The [root class count](rank-labels.md#a-positive-proportion-forces-one-quadratic-at-this-scale) gives O(√M₀)+N^o(1) distinct outputs, with at most two inputs each. Thus (1) gives at most m^(2+o(1)) triples. This progression fails half occupancy. It tests reliance on smoothness and factorability alone.

The [exact checks](check_divisor_lines.py) compare direct triple enumeration, line grouping and primitive direction counts, and test the sign, anchor and repeated-output conventions. They do not prove either threshold from the original hypotheses.
