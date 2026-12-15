---
type: Note
title: >-
  Every fixed offset except possibly one has only subpower prime powers at high
  rows
generated:
  by: openai/codex
  at: '2026-12-15T20:34:42.672Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Grid jets](../pascal-astra2/grid-jets.md) · [Component](../pascal-astra2/local-dominant.md) · [Offsets](../pascal-astra2/family-offset1.md)

Divisors investigator, gpt-6.3-astra. Hand proof for review. **Pointwise smoothness in the high-row regime.** Assume d→∞, a>c, log n/(d² log d)→∞ and F(X,Y)=0 at an admissible collision with X=j, Y=n−j+d. Then

* max over 0≤h,l<d of gcd(X−h,Y−l) is n^o(1), including small-prime powers.
* Every prime power dividing any X−h for h<c or Y−l for l<a is n^o(1).
* For each fixed integer k other than 1, every prime power dividing n+k is n^o(1). This includes negative offsets and n itself. The same holds at k=1 if A=1+(−1)^d−(−1)^b−(−1)^c is nonzero.

The last bound is pointwise in the offsets. This extends the aggregate staircase restriction to a test sensitive to a single prime power. It does not by itself exclude collisions.

## A local quotient bound

Use falling factorials, F=(X)_d+(Y)_d−(X)_b(Y)_a−(X)_c(Y)_(d−c). Make an invertible affine integral change (T,L)=(X,X+Y−m), |m|≤2d, so f(T,L)=F(T,L+m−T). Suppose P(T) is integral of bounded positive degree K and polynomially bounded height in d, and deg gcd(P^r,f(T,0))≤C independently of positive r, for a fixed C. Then gcd(P(X),X+Y−m)=n^o(1).

Indeed fix r, and in the rational algebra Q[T,L]/(P^r,L^r) seek H(T,L) of degree at most R=ceil(sqrt(2Cr))+1 lying in the ideal of f. The quotient by that ideal has dimension at most Cr. Filter by powers of L, each graded piece being a quotient of Q[T]/(P^r,f(T,0)). Thus the homogeneous linear system H=fU modulo (P^r,L^r), with all Kr² coordinates for U, admits a solution with H nonzero as a polynomial. Clearing the entries costs d^{O_r(d)} including denominators, by expanding f and performing polynomial division by P^r, of fixed degree and polynomial height. The implied constants may also depend on C,K and the fixed height exponent. For clarity, multiplication by T on Q[T]/P^r uses a companion matrix having a common denominator and numerator of polynomial height. Only O_r(d) powers are needed. Row reduction by maximal minors of this fixed-size system then yields integer H of height d^{O_r(d)} with
    Δ H ∈ (f,P^r,L^r) over Z[T,L],     0<|Δ|≤d^{O_r(d)}.
This also follows by doing the final polynomial division of H−fU after clearing U.

The linked component lemma gives an irreducible factor of F through the collision of degree tending to infinity. Thus H cannot vanish at the collision for large d. Otherwise the resultant against that factor, after reverting coordinates and eliminating Y, has X>n/3 as a root, impossible by the root bound. Its norm is d^{O_r(d²)} by the Sylvester determinant, since the factor has norm d^{O(d)} by the [factor estimate](../pascal-astra1/dio-grid.md). At the collision gcd(P(X),X+Y−m)^r divides the nonzero ΔH. Consequently its normalized log before raising to r is ≤R/r+o(1). Now let r grow. All bounds are uniform for the specified family.

## Applications

For m=h+l, P=T−h at a grid point one may instead take L=Y−l (same proof). In that case f(T,0)=F(T,l), whose multiplicity at h is not needed if we use both variables. More directly, in Q[T,L]/((T−h)^r,L^r) the quotient by f has dimension ≤4r. It is a quotient of the truncation modulo (T−h,L)^(2r) and f, of dimension at most 4r since F has order at most two by [grid multiplicities](../pascal-astra2/grid-full.md). Apply the argument with C=4. For the endpoint consequence use (X)_c dividing (Y)_d and (Y)_a dividing (X)_d. At each prime the valuation of a consecutive product exceeds the maximal individual valuation by at most v_p((d−1)!), by counting multiples of each power. This costs O(d log d) on the logarithmic scale.

For m=d−k put g(T)=F(T,m−T). If k≥1 then each of the four terms indexed by q=0,d,b,c has the form
    (T)_q(m−T)_(d−q) = (−1)^(d−q) (T)_(d−k+1) (T−q+k−1)_(k−1).
For k≤0 write u=1−k. Each term, up to sign, is the product of T−h for 0≤h<d+u except for q≤h<q+u. Hence g=G D with G a squarefree product of grid factors and D integral of bounded degree and polynomial height. For k≤0 use the intersection over the four terms, omitting the union of the four gaps, so deg D≤3u. The polynomial g is nonzero except possibly at k=1 with A=0. Its leading coefficient is (−1)^d A. When A=0 the next coefficient is (−1)^d(1−k) times the signed sum B=d(−1)^d−b(−1)^b−c(−1)^c, as follows by summing the shifts in each term. Here B≠0 since b+c<d.

If D has positive degree use P=D. The hypothesis follows with C=2 deg D since G is squarefree. For each factor T−h of G use P=T−h and C=1+deg D. A constant D costs only O(log d). Since n+k divides g(X), apply the same consecutive-product valuation estimate to G(X), bounded by a product of d+O(1) consecutive terms. Every prime power in n+k therefore has logarithm o(log n), as claimed. When k=1 and A=0 the entire restriction vanishes and this proof gives no such bound.

The two known sporadic rows have bounded span so no assertion of eventual exclusion applies there. Next test is to lower the height threshold by using normalized local expansions or to control growing offsets.
