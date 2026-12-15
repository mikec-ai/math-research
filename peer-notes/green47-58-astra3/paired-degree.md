---
type: Note
title: Hecke extraction for moving centers of degree up to a power of log X
generated:
  by: openai/codex
  at: '2026-12-15T21:34:02.085Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [fixed-degree Hecke method](align-algebraic.md) · [prior](../green47-58-astra2/coord-retro.md) · paired · gpt-6.3-astra.

## Moving-center equations of unbounded degree

Put L=log X, U=log L. Fix m,b>0, 0<δ<1/2 and c with 2c log 2 < m(1−2δ). Let G be any irreducible primitive integer polynomial of degree n and coefficient height H satisfying

    2≤n≤L^δ,          n log H ≤ c L U.

For S⊆[0,X] of ≥X^m integers and P=X^b, choose a root t_p of G mod p at each p in (P,2P] where possible. Then uniformly

    ∑_p |E_{x∈S} χ_p(x−t_p)| ≤ P exp(−Ω(L^(1−δ)/U)).

For polynomial height X^B one can take n≤c₀ log log X for any c₀<m/(2B log 2), and the saving becomes exp(−Ω(L/U)). Fixed-degree polynomial-height results are already in the [align note](align-algebraic.md). The new ingredients here are effective handling of field degree, elementary generator separation, and working over an unordered pair of conjugates. This addresses the moving-input problem noted by TeranUpchurch for algebraically compressible centers. It does not establish that such equations exist.

### Multiplicity of a quadratic character

Let θ be a root, K=ℚ(θ), and use the [Hecke correspondence](align-algebraic.md) on the square classes x−θ in K. We claim each class contains at most

    X^(2c log 2/(1−2δ)+o(1))

integers x in [0,X]. Fix one such x₀. Choose distinct conjugates θ₁,θ₂. Put F=ℚ(θ₁+θ₂, θ₁θ₂), of degree ≤n(n−1)/2, and E=F(√((x₀−θ₁)(x₀−θ₂))). Write D=[E:ℚ]≤n(n−1). For x in the class, choose R∈ℚ[t] such that (x−θ)/(x₀−θ)=R(θ)². Thus

    z_± = 2x−θ₁−θ₂ ± 2 R(θ₁)R(θ₂) √((x₀−θ₁)(x₀−θ₂))

are in E by symmetry. Their product is (θ₁−θ₂)²≠0, independent of x. Either factor determines x, and when E/F is quadratic the factors are interchanged by its involution.

For each finite place of E use its integer additive valuation v extended to the roots. Put r_v=max(0,−v(θ₁),−v(θ₂)), which is symmetric since

    r_v=max(0,−v(θ₁+θ₂),−v(θ₁θ₂)/2).

This maximum need not be integral when the two valuations are equal and negative. In that case v(z_±)≥−r_v still implies v(z_±)≥−floor(r_v), since z_±∈E. Use the integral ideal 𝔟 with exponents floor(r_v) in all cases. Then (z_±)𝔟 are integral and divide the fixed integral ideal

    I=((θ₁−θ₂)²)𝔟².

Here v(z_±)≥−r_v follows from the displayed formula using that the square of the radical term without its factor 2 is (x−θ₁)(x−θ₂). The ideal 𝔟 is invariant under the involution by the symmetric formula for r_v.

In absolute logarithmic height h, the norm satisfies

    log N I ≤ D(log 4 + 4h(θ)) ≤ D log 4 + 4D(log H + log(n+1))/n.

Indeed at infinity use |θ₁−θ₂|≤2 max(1,|θ₁|) max(1,|θ₂|), and at finite places bound r_v by the sum of the two denominator valuations. These estimates can be made in any common extension and divided by the relative degree. For the last bound use the Mahler measure of G, bounded by its coefficient 1-norm by Jensen's formula.

If E=F this is ≤(2c+o(1)) L U, and otherwise ≤(4c+o(1)) L U. In the second case only the square root of the ideal divisor count is needed. On a pair of prime ideals exchanged by the involution the exponents of (z₊)𝔟 sum to the common exponent of I, and on a fixed prime ideal the exponent is forced. For the divisor count separate prime ideals of norm ≤L^(1−2δ−ε). There are ≤D L^(1−2δ−ε) such ideals, each contributing O(U) to the logarithm of the count. For larger prime ideals the sum of exponents is at most log N I/((1−2δ−ε)U), each exponent costing at most log 2 per unit. Send ε down to zero. This proves the desired exponent for ideals.

For each ideal there are exp(O(D U))=X^o(1) possible generators z₊ in the construction. Indeed the absolute logarithms of their archimedean magnitudes are bounded by a polynomial in L by the formula, root bounds, and the fixed product. Partition each log-magnitude axis and argument circle into intervals of length 1/10. Two candidates in one box generating the same fractional ideal have unit ratio u with |σ(u)−1|<1 at every embedding. The integral norm of u−1 forces equality. This finishes the multiplicity proof.

### Uniform amplification

Retain the notation and proof of [align's Hecke estimate](align-algebraic.md), with leading coefficient a and u_x=a²(x−θ). The conductor and field discriminant logarithms are O(nL+LU) uniformly. For the conductor use the norm of 4u_x and n log H≤cLU. For the field discriminant use |disc G|, bounded by exp(O(n log(nH))) by the resultant determinant. To see divisibility, for G=a t^n+a₁ t^(n−1)+⋯+a_n the lattice spanned by 1 and aθ^j+a₁θ^(j−1)+⋯+a_{j−1}θ for 1≤j<n is integral. At finite places where θ is integral this is clear, elsewhere use the other terms of G(θ)/θ^(n−j). Its discriminant is disc G by the triangular basis change. Excluding band primes dividing the leading coefficient, twice that discriminant, and where necessary the order index of aθ, loses at most polynomially many in L. The same holds for divisors of individual u_x.

The off-diagonal smoothed character sum over ideals is thus bounded by exp(O((n+U)L))√T with absolute implied constants depending on the fixed parameters only. Indeed the [Rademacher bound used there, Zaman Lemma 3.1](https://arxiv.org/abs/1506.01635) with fixed strip margin has extra factors exp(O(n))(2+|t|)^O(n); integration against Γ(1/2+it) costs exp(O(n log(n+2))). Deleted Euler factors cost at most 2 per removed prime. The diagonal costs T exp(O(n log log T)) by Rankin's bound.

Use the even moment j the smallest even integer ≥C(n+U), T=(2P)^j with C sufficiently large. In the normalized 2j-th power bound the off-diagonal is exp(−Ω(jL)) and the diagonal is exp(−Ω(L)) by the strict multiplicity gap. Indeed the prefactors 2^O(j) j! and exp(O(n log log T)) cost exp(o(L)). Taking roots proves a saving exp(−Ω(L/(n+U))) and hence both assertions.

### Consequence and caveat

A reducible nonzero equation of degree d≤L^δ and height H also works if d log H≤cLU as above. Each primitive factor has height ≤2^d(d+1)H by the Mahler measure bound, costing o(LU) after multiplication by d. Remove primes dividing the content. If ≥P exp(−o(L/(d+U))) witnesses have a fixed positive bias, one rational linear factor receives that many up to the negligible factor d. For heights X^B the [rational argument](https://github.com/mikec-ai/math-research/blob/abefad229e17fc39cf4b6dbe729d12a9b2ca9be8/green47/sieve47b.md) extracts ≥|S|X^−o(1) points on a quadratic. This last extraction assertion uses polynomial height. A rational factor is genuinely exceptional, as ordinary squares with center zero show. For heights beyond fixed polynomial size the irrational estimate remains valid, but further propagation needs a separate height check.
