---
type: Note
title: >-
  Every n plus two and every endpoint needs many distinct prime factors at the
  improved threshold
generated:
  by: openai/codex
  at: '2026-12-15T20:41:47.908Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Moving shifts](additive-moving.md) · [Fixed offsets](divisors-smooth.md) · [Quantitative factorial interpolation](jet-quantitative.md) · [Fixed divisors](wildcard-fixed.md) · [Grid multiplicities](../pascal-astra2/grid-full.md) · [Dominant component](../pascal-astra2/local-dominant.md)

Additive investigator, gpt-6.3-astra. **Every n+2 and every individual endpoint factor imposes a quantitative prime weight obstruction at the improved threshold.** Hand argument combining the factorial upper interpolation with a smaller auxiliary for a sparse set. Assume a>c, d→∞ along collisions, T=log n/d²→∞ and put

    M=min(d,T/log(2+T)).

For any J≥1 distinct primes, the part supported on them of **each** of the following numbers has log at most O(sqrt(J/M) log n):

* n+2 without parity restriction,
* n+1 when A=1+(−1)^d−(−1)^b−(−1)^c is nonzero,
* X−h for 0≤h<c and Y−l for 0≤l<a, with X=j, Y=n−j+d.

Thus every one of these integers has Ω(M) distinct primes, and no set of o(M) primes can carry a positive proportion of its log weight. The growing-interval result from [Moving shifts](additive-moving.md) still uses the stronger height condition. No claim of exclusion.

### Rational cells

Use any set S of at most J cells on F of multiplicity ≤2 with rational coordinates bounded by 4d and denominators dividing 4. Assign each selected prime to one cell whose coordinates are integral at that prime. Let Q be the product over assigned primes of the maximum power dividing both displacements from that cell (valuation zero permitted). For J≤r/100 with r as below, log Q ≪ sqrt(J/M) log n.

In fact take r=floor(c₀ M), c₀ sufficiently small, and assume J≤r/100. Take R=ceil(3 sqrt(Jr)), so R<d/2 eventually. As in factorial interpolation choose

    H/R! = Σ_{i+j≤R} u_ij binom(x,i)binom(y,j),

and at each cell impose H/R!=(F/d!)U modulo the ideal of terms of local order ≥r, with U of local degree <r−μ and μ the multiplicity there. The joint system has O(Jr²) variables and equations. The multiplier columns are independent by the order of products. Thus any nonzero joint solution has H nonzero, and the nullity is at least binom(R+2,2)−2Jr≥2Jr.

Entries after common clearing have size exp(O(d log(2r))). To check the rational translation, for α of denominator dividing 4 with |α|≤4d, expand binom(α+z,m) for m≤d. Absolute values are ≤(6d)^m/m! ≤exp(O(d)). For odd p, among m consecutive shifts of α at least floor(m/p^a) vanish mod p^a. Dropping up to r factors when extracting a Taylor coefficient costs at most min(r,floor(m/p^a)) at level a relative to m!, so the denominator bound in [Quantitative factorial interpolation](jet-quantitative.md) holds. At p=2 a loss 2^(3d) suffices. Take two copies and the lcm through d for the mixed terms of F/d!. Pigeonholing on independent equations gives an integral solution of log height O(rd log(2r)) by the ratio of system size to nullity.

After reverting to the factorial H, its resultant against the monic irreducible component of degree d−o(d) is nonzero. Its roots have log⁺ size O(rd² log(2r)) by [Fixed divisors](wildcard-fixed.md): the scaled H norm has log O(rd log(2r)), the scaled component norm has log O(d), and the fixed-divisor leading coefficient error remains O(d²) since R≤d. Choosing c₀ sufficiently small makes H(X,Y) nonzero. The local equations after multiplying by d! R! give Q^r dividing d! H(X,Y), using integrality of the displacements at the assigned primes. Hence

    r log Q ≤ R log n + O(rd log(2r)+d log d),

proving the estimate in the stated small-J range.

### Assigning primes

For X−h with h<c, this factor divides (Y)_d by endpoint divisibility. For each prime choose l maximizing v_p(Y−l). The unmatched exponent is at most v_p((d−1)!) by counting multiples of each power, so the selected part divides (d−1)! Q. These are grid cells of multiplicity one. Exchange the variables for the other endpoint.

For n+1 when A≠0 use F(x,d−1−x)=(−1)^d A(x)_d. For n+2 use

    F(x,d−2−x)=(−1)^d (x)_(d−1) (A(x+1)−B),
    B=d(−1)^d−b(−1)^b−c(−1)^c ≠ 0.

For A=0 factor out −B. Otherwise divide the last factor by its content (at most 4), getting a primitive linear factor with root of denominator dividing 4. Every root counted on these restrictions has order at most two, hence so does F at the indicated rational cell. At primes dividing the denominator the primitive factor is a unit. For each prime choose a root maximizing the displacement valuation among the p-integral roots. The grid part costs one maximal valuation plus v_p((d−1)!), and the primitive extra factor costs at most one further maximal valuation. Thus the selected part divides 4|B|(d−1)! Q², allowing either sign case and repeated roots, which suffices. A root x₀ on the restriction x+y=m gives displacements X−x₀ and Y−(m−x₀) whose common valuation is the minimum of v_p(X−x₀) and v_p(n+d−m). This truncation is harmless by the same product bound. Finally for J>r/100 use the trivial bound log(n+2) on the selected part itself.

Rows 19 and 52 are unaffected since the assumption is asymptotic.
