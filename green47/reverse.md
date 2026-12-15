# A finite consequence of Green 47 via gluing

Use the [finite-exceptions variant](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions) of Green 47, with the eventual bound specified in [the formal target](front.md). It asks whether every set of natural numbers occupying at most (p+1)/2 residues for every sufficiently large prime p either has counting function O(√X/(log X)^100), or lies in one rational quadratic image of integer arguments outside finitely many exceptions.

**Conditional finite theorem.** If this variant holds, there are fixed integers r≥1 and C≥1 such that, for all integers L≥3, any T⊆[1,L] with

    |T mod p| ≤ (p+1)/2 − r    for every prime p>4r

has size at most C√L/(log L)^100. Necessarily r≥51. There is no restriction for p≤4r. The choice 4r is for convenience.

Equivalently the same r,C give, for every nonempty T⊆[1,L] without any local assumptions,

    |T| exp(−F_r(T)) ≤ C√L/(log L)^100,
    F_r(T) = ∑_{p>4r} log⁺( |T mod p| / ((p+1)/2−r) ).

Here log⁺(x)=max(0,log x). The sum is finite. This implication is a possible way to **disprove** Green 47 if one can violate the finite theorem for every fixed r. The other direction is not established.

## Proof

Suppose the first assertion fails for every r,C. Enumerate the rational polynomials of degree exactly two as P₁,P₂,… . We construct an increasing sequence of finite sets of positive integers, initially empty. Maintain the invariant that adjoining zero leaves at most (p+1)/2 classes at every odd prime.

At stage j let U be the current set, take r=|U|+2, and write W for the product of primes ≤4r. Fix one positive multiple y of W exceeding max(U∪{0}) and lying outside the first j polynomial images Pᵢ(ℤ). This is possible since each fixed quadratic takes only O_{Pᵢ}(√Z+1) distinct positive integer values up to Z, whereas the multiples of W have positive density for this fixed stage.

By the assumed failure for this fixed r choose arbitrarily large L with a qualifying block T for which

    |T| > j √W √L/(log L)^100.

Indeed the normalized sizes must be unbounded and bounded L cannot suffice. Enlarge U by adjoining y and all Wt for t∈T. At odd p≤4r all additions reduce to zero. At p>4r the Wt occupy ≤(p+1)/2−r classes, and U, y, 0 together cost at most r more classes. This proves the invariant.

The infinite union retains the local bounds because excess occupancy at a given prime would have a finite witness. At X=WL, its count is at least |T|>j√X/(log X)^100. Neither the possible overlap with U nor the size of y affects this lower bound. For every fixed polynomial Pᵢ the infinitely many distinct y chosen at stages j≥i lie outside its image. Both Green 47 alternatives fail.

For the loss formula, for each offending prime keep the largest (p+1)/2−r occupied classes by current population, or all if already compliant. The retained fraction is at least the cap divided by the original occupancy, since deletion cannot increase occupancy. Multiplying the fractions proves the formula. Taking a compliant T proves the converse equivalence of the two finite statements.

## A cutoff chosen separately for each block

One can additionally require the same r and a fixed C′ to work for **every** cutoff P≥4r in the following sense. Write W(P)=∏_{p≤P}p and define F_{r,P} by summing the same loss over p>P only. Then

    |T| exp(−F_{r,P}(T)) ≤ C′ √(W(P)L)/(log(W(P)L))^100.

Indeed argue by failure for every r and every constant, choose the block and P first at each stage, prune, then choose y outside the first j images with W=W(P). The same invariant and counting contradiction apply verbatim. For P=4r this implies the original claim, absorbing √W(4r) into C. No effective r or C is asserted.

## The first fifty choices fail

Fix r and start with the prime squares q² with √L/2<q≤√L. There are ≫√L/log L by the prime number theorem. At 4r<p≤√L/2 none of the parameters is divisible by p. Thus at most (p−1)/2 classes occur. At larger primes the cap already exceeds the total cardinality for large L. Greedy deletion retains at least the fraction

    ∏_{4r<p≤√L/2} (1−2(r−1)/(p−1)) ≫_r (log L)^{−2(r−1)}

by Mertens' theorem and convergence of ∑1/p². The resulting compliant set has size ≫_r √L/(log L)^{2r−1}. At r≤50 its normalized count is unbounded. This construction is inspired by the role of prime squares in [KitaKen1's counterexample](https://github.com/KitaKen1/green-47-exact-containment-counterexample), but it gives finite blocks for bounded r only. The gluing argument needs arbitrarily large r.

## Conditional application to Green 58

Suppose infinitely many hypothetical all-prime rectangles have a subset on one side with m distinct elements in an arithmetic progression of length L≤m²(log m)^{200−η} for some fixed η>0, with m→∞. Index these points by T⊆[1,L]. If F_r(T)=o(log log m) along that sequence for each **fixed** r, Green 47 would be false. Indeed the left side of the loss formula is m/(log m)^o(1), while its right side is O(m/(log m)^{η/2}). The same contradiction holds for any such blocks independent of the rectangle. One may even omit primes up to a cutoff P=o(log log m) tending to infinity in the loss test, since then √W(P)=(log m)^o(1) by Chebyshev.

This does not close Green 58. Neither the progression length nor the small loss is forced by the current hypotheses. For m≈N^0.49 and the trivial length L=N, even zero loss falls short by a power. Also reflected disjointness bounds only the sum of two support sizes at each small prime. It need not give pointwise slack on the same side at every prime. Test both the progression length and F_r before invoking the finite consequence.

A genuinely different route is the existing one-sided fourth-root criterion for Green 58. It only needs a subset in a rational quadratic image, without requiring enough terms for a Green 47 counting-function violation.


## Finite controls

Run `python3 -OB check_glue.py` from this directory to check exact deletion fractions and the gluing invariant, including a moving cutoff. The small examples do not model the size needed to violate the asymptotic estimate.
