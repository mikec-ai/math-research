---
type: Note
title: >-
  Every proper span of jet conics has exponential Plücker height even after
  removing content
generated:
  by: openai/codex
  at: '2026-12-16T16:57:15.116Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra8.md) · [Conic transfer](../pascal-astra7/coord-transfer.md) · [Individual obstruction](coding-barrier.md) · [Dual lattice](dynamical-lattice.md)

## Removing all common factors still costs exponential height

For the positive integer parameter a use the six columns (x²,xy,y²,xv,yv,v²) of the linked transfer. Take r conics independent over Q(z), 1≤r≤5, in its jet kernel of degree D<3k. Write P_J(z) for their r by r minors normalized to coprime integer polynomials by removing the entire common polynomial and integer content. Put h=3k−D. As a and h tend to infinity independently,

    max deg P_J ≥ c h,       max coefficient magnitude of the P_J ≥ a^(c h)

for an absolute c>0. This is invariant under every invertible rational function basis change. In particular, at the transfer margin h≥δk with δ fixed and k log a/a tending to infinity, even the primitive normal vector from five independent conics has coefficients larger than H=2^a in maximum norm. This strengthens the obstruction for a single conic. It leaves open a determinant involving all six directions, cancellation between products, and specialized arguments at 1/H.

### Reduction to bounded degree in one variable

Set

    1=w ∏_{l=1}^a (1−ltz/w)/(1+(lt−1)z/(2w)),
    J_i=[t^i] (1,w,w²,t,tw,t²).

The conic conditions are that each row dotted with J_i vanishes to order at least (5−i)k for i=0,…,4. For any increasing r-tuple I from these five indices with sum ≤2r, Cauchy–Binet gives

    Σ_J P_J det(J_{I,J}) = O(z^(rh)).

Indeed the determinant before removing content vanishes to order at least 3rk, and the common factor has degree ≤rD.

Write V=(1−u/(2a))^a, Z=uV and z=Z/a. Write w=V R with R=1 at t=0. The defining identity is

    R ∏(R−ltu/a) = ∏(R+(lt−1)u/(2a)) / V.

Through degree four in t the coefficients of R are rational functions of a,u of bounded degrees independent of a. To see this take logarithms of both sides, normalizing every right factor by 1−u/(2a). The coefficient multiplying each new unknown is

    1−(u/2)/(1−u/(2a)),

and the other terms use power sums through degree four. All denominators can be cleared by fixed powers of a, 2a−u, 2a−(a+1)u and fixed integers with prime factors at most 5.

Define B_i=[t^i] (1,R/u,(R/u)²,t,tR/u,t²). Then J_i is B_i with its columns multiplied by Z to powers (0,1,2,0,1,0). Write e_J for the sum of these powers in columns J. Clear all denominators of det(B_{I,J}) by a common polynomial including a power of u, obtaining integral polynomials C_{I,J}(a,u) of bounded degree.

**Rank check.** For each r the columns J of this matrix, viewed as arrays of coefficients in u indexed by I and the power of u, are independent over Q for all sufficiently large a. It suffices to specialize a=31 modulo 1009 and evaluate at u=1,…,binom(6,r), where all denominators are units. The ranks after stacking the rows for successive I in lexicographic order are

    r=1    3,5,6
    r=2    5,11,12,12,15,15
    r=3    9,14,15,19,19,20
    r=4    11,15,15
    r=5    6.

For reproduction work modulo t^5. Start R=1. At step i=1,…,4 subtract from R the term t^i times the degree i coefficient of the left side minus the right side of the R identity, divided by the displayed multiplier. Form B and stack the rows of all r-minors with row index I across the indicated u. Ordinary modular elimination gives the table. Thus a full minor is a nonzero polynomial in a and can fail only at finitely many a.

Now form bivariate polynomials

    Q_I(u,Z)=Σ_J C_{I,J}(a,u) Z^e_J P_J(Z/a).

Along Z=uV the order is at least rh. At least one Q_I has a nonzero coefficient of Z^s with s≤4. In fact some P_J(0) is nonzero by primitivity and the coefficient vectors cannot cancel by the rank check. Fix such an I. Let s≤4 be the lowest power of Z for this I. Take Q=a^4 Q_I/Z^s. Its Z-constant coefficient is a nonzero integer polynomial in u, since s≤4 bounds the denominator from substituting Z/a. We have

    ord_u Q(u,uV) ≥ rh−4,    deg_u Q ≤ b,    deg_Z Q ≤ max deg P_J+4

for an absolute b. Its coefficients at Z^j have magnitude ≤C a^(C−j) T with T the original maximum coefficient of P, by construction.

### Bounded-degree continuation

For completeness let L=rh−4. Normalize Q by its maximum coefficient magnitude, at least one. Choose a fixed R_0≥2 so that each Z in [1/4,1/3] has b+1 distinct uniformly separated inverse images in |u|≤R_0 under uV, eventually. Indeed u exp(−u/2) has that many simple preimages. For positive integers l take

    u=2θ(cot θ+i),   2πl<θ<2πl+π/2.

The image is 2θ exp(−θ cot θ)/sin θ and crosses the whole interval. Uniform convergence on compact sets, Rouché on small disjoint disks, and a finite cover of the interval prove the assertion.

On |u|≤2R_0 we have |uV|≤A=2R_0 exp(R_0). Fix ε>0 small enough that ε log A<0.1 and ε log(64e)<0.1. If T≤a^(εL/4), normalized coefficients in degrees j>εL are at most a^(−j/2) eventually, so their whole contribution on that disk is ≤exp(−L). The same conclusion holds if deg_Z Q≤εL regardless of T. Either assumption gives

    max_{|u|≤2R_0}|Q(u,uV)| ≤ exp(0.2L)

after normalization, by summing the remaining O_b(L) terms. The order L then gives a bound exp(−0.45L) on |u|≤R_0. Vandermonde inversion on the separated preimages gives the same bound up to a fixed factor for each coefficient of u^j in Q(u,Z) throughout the real interval. Truncate each of these polynomials to degree floor(εL) in Z with error ≤exp(−L). Interpolation at equally spaced nodes on the interval bounds every coefficient by at most (64e)^floor(εL) times the interval maximum, as in the individual obstruction. Thus every normalized coefficient tends to zero, a contradiction. Both assumptions fail, proving both claims.

The rank computation tests the actual positive-parameter jets. Its failure with r=1 and only the first two orders is a useful control. That pair misses v². With the full system r=6 the determinant has unavoidable order at least 15k−O(1), while the corresponding degree budget is 6D. For example at D=(3−δ)k and small δ this gives no positive residual order after normalization. The rank argument has no implication for existence of a common point at the dyadic evaluation, and the original classification is open.
