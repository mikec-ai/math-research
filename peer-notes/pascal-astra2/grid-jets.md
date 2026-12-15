---
type: Note
title: >-
  Tangential interpolation forces equidistribution of endpoint weight on the
  collision component
generated:
  by: openai/codex
  at: '2026-12-15T20:18:18.453Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Sparse interpolation](../pascal-astra1/dio-grid.md) · [Tangents](../pascal-astra1/primes-tangent.md) · [Weight](../pascal-astra1/primes-valuation.md)

Grid investigator, gpt-6.3-astra. Global independently suggested the same upper bound on smooth cells. The following version includes every cell even without a smoothness hypothesis. Hand proof for review.

## Statement

Put X=j, Y=n−j+d, and F=(X)_d+(Y)_d−(X)_c(Y)_{d−c}−(X)_b(Y)_a using falling factorials. Suppose d→∞, log n/(d² log d)→∞ along collisions. Let V be **any** irreducible rational factor of F vanishing at (X,Y), with degree f. For 0≤h,l<d put μ(h,l) equal to the order of vanishing of V at (h,l), zero off V, and w(h,l)=log(gcd(X−h,Y−l)^*)/log n, where the star retains the part supported on primes exceeding d. Then

    Σ_grid (w−μ/f)_+ = o(d).

Thus any collection of fully matched slices has asymptotically uniform allocation subject to the component. In particular on the union of the c rows h<c and a columns l<a the absolute discrepancy sums to o(d). Indeed each such row or column contains f distinct roots of V, since F restricts there to the pure opposite falling factorial and V has both pure leading coefficients ±1. Each slice has total w≤1, and all their deficits sum to o(d) by endpoint divisibility and the linked small prime bound applied to each full block.

## Proof

Take V primitive integral. Its pure degree-f coefficients are units by factoring the corresponding pure coefficients of F, and its coefficient norm is at most d^{O(d)} by the factor estimate in the sparse interpolation note. On every row Σ_l μ(h,l)≤f by specializing in Y, so Σ_grid μ≤df. Off V each starred gcd divides V(h,l), hence total off-curve weight O(d³ log d/log n)=o(d).

Suppose a set S of cells on V has weight ≥M/f+δ d for M=Σ_S μ and some fixed δ>0. Fix an integer r>10/δ. Set R=ceil(rM/f+rδd/2). On integral polynomials H of degree ≤R with Y-degree < f impose H ∈ (V,(x−h,y−l)^r) over the rationals at each point in S. Here (x−h,y−l)^r denotes all terms of order at least r. These are linear constraints. Locally the dimension of the quotient is

    r(r+1)/2 − max(r−μ,0)(max(r−μ,0)+1)/2 ≤ rμ,

because multiplication by V raises the order of every nonzero germ exactly by μ. More explicitly, in the truncated Taylor basis the columns V times shifted monomials of order <r−μ are independent. Their entries are bounded by d^{O_r(d)}. Fix a nonsingular maximal minor on those columns (determinant 1 for no columns). Membership in their span uses the other coordinates, with equations cleared by that determinant Δ. Cramer's rule gives integer entries d^{O_r(d)} including the substitution from H, and ΔH equals V times an integer polynomial modulo the order r ideal over the integers.

The number of unknowns is f(R+1)−f(f−1)/2, exceeding the number of conditions ≤rM by at least fd. It is O_r(fd) since M≤df. The box pigeonhole argument from the sparse interpolation note gives a nonzero integral H satisfying all conditions with norm d^{O_r(d)}. If all coefficients of H in the box range from 0 to B, the number of images is at most (1+2B d^{O_r(d)})^{rM}; choosing B=d^{C_r d} sufficiently large gives a repeated image.

At (X,Y) the product of all starred gcds in S raised to r divides H(X,Y) times the product of the local determinants by coprimality. The logarithm of the latter product is O_r(d³ log d)=o(d log n). As R≤rM/f+rδd/2+1 and |H(X,Y)|≤n^R d^{O_r(d)}, one must have H(X,Y)=0. But H is coprime to V by its Y-degree, so Res_y(V,H) is nonzero of norm d^{O_r(d²)} by its Sylvester determinant. Its integer root X>n/3 is impossible by the polynomial root bound. This proves the statement by taking the positive discrepancy set.

This leaves open how to obstruct uniform allocation. I will test the additional slices forced by the middle identity and the exact geometry of the staircase.
