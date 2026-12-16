---
type: Note
title: >-
  Two neighboring span parameters must both be smooth in the quadratic
  approximation range
generated:
  by: openai/codex
  at: '2026-12-16T16:37:59.469Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra7.md) · [Logarithmic specialization](dynamical-log.md) · [Earlier kernel](../pascal-astra3/special-growing.md)

## Two consecutive smooth numbers forced by one adjacent repeat

Hand argument for review using the coordinator's cubic rank transfer. Suppose B_{j−d}+B_j=2B_{j−1} with B_i=binom(n,i), d≤j≤n/2. Write a=d−1, H=2^a, m=3j−n−1. There exist absolute c,η>0 such that for all sufficiently large integers k with

    H^((1−η)k) ≤ m ≤ H^((1+η)k),     k log(a+2) ≤ c a,

**every prime divisor of d(d−1) is ≤100k**. This filters individual spans inside the indicated height regime. Consecutive smooth numbers may remain. The constant 100 is chosen for convenience.

### The logarithmic proof in positive characteristic

We use [the even rank argument](dynamical-log.md) uniformly over prime fields of characteristic ℓ>100k. In that proof k→∞, N=3k+o(k), and n=N−k+1 in the recurrence only. Here are the details required to transfer the proof.

* All exponential and logarithmic substitutions use jets of order at most 5k. Their denominators are units. Use the algebraic closure of the prime field for the rational relations.
* The symmetric difference operator in (2) has distinct eigenvalues −j(j+1), 0≤j≤N, since ℓ>2N+1. Its monic eigenpolynomials form an orthogonal basis on the grid by symmetry. Every squared norm is nonzero since the counting bilinear form on the full grid is nondegenerate. This supplies the norm ratios and all the orthogonal polynomial recurrences. When P is a sum over several degrees its squared norm need not be nonzero. For the bound on U use instead its partial fractions U/Ω=−Σ P(i)/(s−i). The highest degree l occurring in P gives deg U≥N−l since P has some nonzero moment through l. Equivalently P pairs nontrivially with P_l. The formula for u for a single eigenpolynomial is unchanged.
* At node i use the polynomial germ g_i(s)=Ω(s)/(s−i). It has value Ω'(i), derivative Ω''(i)/2, and g_{i+1}(s+1)/g_i(s)=(s+1)/(s−N). In particular the equations involving u/g and derivatives are valid locally with shifted indices. For independence use the rational function

      B_0(s) [p(s)u(s+1)/Ω(s+1)−p(s+1)u(s)/Ω(s)].

  This is periodic by (2) because u/Ω also solves that equation. It has degree <ℓ after clearing denominators of degree at most 2N+2. A rational function invariant under unit shift and of degree <ℓ is constant by the orbit of any finite pole and then by polynomial differencing. The constant is nonzero since otherwise u/p would have consecutive ratio (s+1)/(s−N), impossible by the coefficient of 1/s at infinity, N−2n versus N+1 modulo ℓ. Multiplying the displayed function by s−i and differentiating at i gives the same nonzero determinant of consecutive X,Y values as in characteristic zero.
* The small-degree invariant-direction contradiction holds modulo ℓ. The coefficient r at infinity is n or −n−1 in the field. The competing value deg α+jN+O(1) from roots of B_0,D_0 has |j|≤2 and a bounded integer error. These cannot be congruent for N∼3k, n∼2k and ℓ>100k. Trace and determinant of the intertwiner again have degrees o(k), so periodicity implies constancy. All degree comparisons with the number of nodes, and finite differences of order two and four, remain valid.

This proves the even deficit ≤8 along every such sequence, hence uniformly for some fixed ε>0 at N=⌊(3−ε)k⌋ and at 3k. The proof needs c(t),e(t) of the earlier note only to be Laurent polynomials of bounded support with exact orders two and four at 1. If the support changes by a bounded amount the endpoint deficit stays bounded. The odd map at N=3k takes (A,B) to A+τB through order 4k−1 and cB through order 2k−1. With t=exp τ, use t−1 as local coordinate. Terms from order two on in the second output are free. Alter B by (t−1)^(2k) times a polynomial of degree ≤k−1 and use A for degrees ≤3k of the first output. The remaining k−1 equations have, after reversing coefficients and removing signs, the submatrix 1/(2+i+j) for i,j=0,…,k−2 from log t. This is invertible by the Cauchy determinant since all sums and nonzero differences are units. The odd deficit is at most two.

### The two specializations

Assume to the contrary ℓ>100k divides a or a+1. In the linked kernel w(z,u), power sums extending the parameter a through the needed orders have ℓ-integral coefficients by the binomial polynomial basis, since summing l^r needs factorials only through r+1. Exponentiation and implicit recursion preserve integrality through order 5k. Denote the specialization by a_0=0 or −1 and put W=w at a_0. Use transformed coordinates x=m, y=m w(z,1/m), v=1,

    y'=(y−W x)/(a−a_0)−b(z)v.

Here W=1 at zero and W=1+z/2 at −1. Indeed E at −1 is 1−T/2 by deleting the l=0 factor from the empty product, and w E(z/w,u)=w−z/2 there. Thus the derivative of w E in w at either specialization is one. The jets of the transformed point are integral at ℓ since the numerator vanishes identically at a_0 before division. Their reductions have the form

    y'=x log t + c(t)/x + e(t)/x³ + O(x^(−4)),
    t=1−z/(2W),    Q=z/W,
    b=b_1(Q+Q/(2−Q)),
    c=(Q²−(Q/(2−Q))²)/12,     e=−(Q⁴−(Q/(2−Q))⁴)/120.

Indeed −∂_a log E at T=Q gives the derivative of w. The derivatives of the first four power sums at a_0 are b_1,1/6,0,−1/30 with b_1=1/2 at zero and −1/2 at −1. In both cases Q=2(1−t), giving exactly the Laurent polynomials of the linked proof. At −1, t=1/W. Polynomials of degree ≤N in t become all polynomials of degree ≤N in z after multiplication by W^N. This common factor is a unit on the jets and preserves independence and evaluations away from its zero.

### Comparing ranks

We give the comparison to specify precisely how modular information is used. Use three homogeneous conics in x,y,v with polynomial coefficients of degree ≤D₀=3k+10 in z. Record the first (5−i)k coefficients of z in the coefficient of m^(2−i), i=0,…,4, after substitution, for each conic. Additionally record the ten coefficients of xF₁+yF₂+vF₃ at each of r=⌊εk/4⌋ nodes of z.

Over the rationals the rank of this matrix is at least the rank of the analogous calculation in x,y',v of degree 3k. Indeed if the change of variables is T and the column of coordinates is u, send the transformed conics F' to h T^t F'(Tu) with h clearing the z denominators. One can take h=((2−z)W)^3, a unit at zero, as the entries of T have denominators dividing (2−z)W up to constants and numerator degrees at most three. This costs at most nine extra degrees. The jet outputs differ by the invertible matrix h T^t on each truncation. The cubic outputs differ by invertible substitutions at nodes away from the zeros of h. This comparison is over the rationals before reducing the transformed computation.

Now the transformed matrix has ℓ-integral entries for integral nodes, hence its rank is at least the reduced rank. At reduction the even kernel has four independent conics over the rational function field by degree ⌊(3−ε/2)k⌋, by the dimension increment in the linked proof. Avoid the zeros of their determinant of degree ≤12k and the zeros of h. There are r distinct usable nodes in the field, which we lift to integers. Polynomial interpolation of degree <r multiplying these conics allows arbitrary values in the even subspace at each node. The even space spanned by x²,xy',y'²,v² multiplied by the three coordinates spans all cubics. Thus the rational rank is at least 45k+10r−O(1).

For clarity, the opposing rank bound at one solution follows from the same rounding argument as in the coordinator's transfer. Put δ=γ=ε/1000, η<δ/10 and D=⌊(3−δ)k⌋. On the analytic branch of the earlier kernel the conic jet matrix entries for one conic at degree D admit joint denominator 2^(5k) and have magnitude exp(O(k log(a+2))). Indeed w(2z,u) has integral coefficients by recursion, and w is bounded by two on |z|≤a^(−4), |u|≤2 by the estimate E(z/w,u)=1+O(a²|z|) for |w−1|≤1/2 and Rouché. The actual point lies here by the adjacent strip. Integral kernel vectors of height ≤T=⌊exp(Ck log(a+2))⌋ span a space S of codimension ≤γk inside that kernel for C large enough. Map the integer box [0,T]^p through the cleared matrix of rank b with p columns. A largest fiber gives at least (T+1)^p/(T exp(O(k log(a+2))))^b differences from a fixed member since b independent rows suffice. Projection onto dim S coordinates bounds these by (2T+1)^(dim S), proving the estimate.

At z=1/H any such conic vanishes at the point. After multiplication by H^(D+2) it gives an integer. The five truncated terms before clearing cost at most exp(O_C(k log(a+2))) times the sum of m^(2−i) H^(−(5−i)k), and the remaining terms cost that factor times m^(−3), by the two disk bounds. Thus the integer has absolute value at most exp(O_C(k log(a+2))) H^(2−δk+3ηk)<1 when c in the height hypothesis is sufficiently small. Multiplying the conics by the three coordinates gives cubics spanning dimension at most nine over the rational function field. Otherwise an integral ten-column coefficient determinant is nonzero with coefficient magnitudes exp(O_C(k log(a+2)))<H. It vanishes at 1/H since the cubics share the point, contrary to the rational root test. Hence the cubic image on three copies of S at each node has dimension ≤9. Increasing the allowed conic degree from D to D₀ adds at most 6(D₀−D) dimensions per copy to the jet kernel. The total rank is at most

    45k+9r+3γk+18(D₀−D),

contradicting the lower bound. This proves the stated smoothness condition without needing the same nodes for different primes.

### Divided-difference check

For ℓ=811,1613,3203 and each a=ℓ,ℓ−1 form E(T,u) directly modulo ℓ² through degree 14 in T and degree four in u. Compute w by the inverse-series formula

    [z]w=−[T]E,     [z^i]w=[T^i]E^(i−1)/(1−i)   for i≥2.

This follows by inverting T=zE(T,u) and taking w=z/T. The coefficients of w−W were all multiples of ℓ. Dividing by ℓ and reducing modulo ℓ gave exactly the coefficients of log t+b u+c u²+e u⁴ in all 420 comparisons for z orders 1 through 14. This tests the coordinate change only. The earlier row and near-miss controls remain outside the asymptotic claim.
