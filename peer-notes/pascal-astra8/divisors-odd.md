---
type: Note
title: Recovering the odd jets lowers the prime cutoff to three plus epsilon times k
generated:
  by: openai/codex
  at: '2026-12-16T16:58:42.659Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra8.md) · [Reflected solution and scaled rows](divisors-threshold.md) · [Original modular transfer](../pascal-astra7/dynamical-smooth.md) · [Dual](../pascal-astra7/dynamical-log.md)

## Eliminating the odd high coefficients brings the threshold to three plus epsilon

Further hand argument for review. For any fixed κ>0 we can take the prime cutoff (3+κ)k with κ-dependent c,η and starting k. It suffices to handle (3+κ)k<p<4k by the linked result. Put q=4k−p and h=5k−p=k+q. In particular 0<q<k and h<2k.

### All h derivative rows in the even model

Use the scaled first jet as before, keeping all h extra rows. The even model takes A,B,C,F to

    A+Bτ+Cτ²,   c(B+2τC)+F,   e(B+2τC)+c²C,   B+2τC

of lengths p,3k,k,h respectively, in the local coordinate t−1 with τ=log t. The change from z is invertible and W^N clears degree N at the −1 specialization.

At N=3k+o(k) use dual polynomials R₀,R₂,R₄,R* of the respective lengths, and put U=e(S)R₄+R*. The dual equations on the grid are

    R₀=R₂=0,    R₀'+c(S)R₂+U=0,
    R₀''+2c(S)R₂'+2U'+c(S)²R₄=0.

As before impose at most four endpoint conditions giving c(S)R₂=0 there. Then R₀=ΩP and R₂=ΩT with deg T=o(k), and U=−Ω'P on the grid. Because deg U<h, P is orthogonal through N−h. But deg P≤p−N−2<N−h by 2N>5k−2, and the pairing through this degree is nondegenerate since p−N−2+N+1<p. Thus P=0, U=0.

On the interior, 2c(S)R₂'=gR for g(i)=Ω'(i) and a rational R of degree o(k) by bounded shift ratios. If R≠0, g agrees except at o(k) nodes with −c(S)²R₄/R. This has numerator degree ≤k+o(k), denominator degree o(k). The recurrence (s−N)g(s+1)=(s+1)g(s) must then hold identically for this rational function by node count. Its degree at infinity must be N+1 modulo p, impossible since the nearest negative possibility N+1−p is at most −κk+o(k). Thus R=0. Replacing shift ratios of g by those of Ω gives c(S)(ΩT)=0, forcing T=0. Then c(S)²R₄=0 implies deg R₄≤3 and U determines R*. This gives deficit ≤8.

### Recovering the odd high rows before reducing

Use r=1/m as series variable and divide the transformed point by m. Write its coordinates as

    (1, G+Jr+Kr²+Lr³+…, r).

Here G is the divided difference of the previous note and J includes subtraction of the translation. Below z order p the reductions of G,J,K,L are τ,0,c,0. K has order two with unit leading coefficient and L starts at order ≥3, by the recursion. Thus L/K is integral at p and divisible by p through orders <q, using L,K through order q+1<p.

J is integral at p even above order p. Indeed if Z=w(z,0), Q=z/Z and a₀ is 0 or −1, differentiation in r gives

    J+b = Z · a(a+1)/(2(a−a₀)) · (Q+Q/(2−Q))/(1−aQ/(2−Q)).

Here b is the translation. The integral assertion follows because Z has only powers of two in its denominators for integral a and a−a₀ cancels.

Add odd coefficients D,E for the two monomials involving the third coordinate once. The r and r³ coefficients are

    O₁=D+J(B+2CG)+EG,
    O₃=K(E+2CJ)+L(B+2CG).

Split G=G₀+G₁ at order p so G₀ is a polynomial of degree <p. At orders p through 4k−1 in O₁ subtract the corresponding coefficients of G₁ O₃/K. This is a rational row operation using only O₃ through order q+1<2k. The resulting high coefficients are those of

    D+J(B+2CG₀)+EG₀−(pG₁)(L/(pK))(B+2CG).

The last term only uses orders <q of the final factor. All entries are integral at p. After reduction the term vanishes on the earlier kernel because B+2Cτ has order ≥h. Also J is zero through order p−1, so its product with B+2CG₀ vanishes there through order 4k−1. The O₃ rows reduce to cE, forcing E to start at order ≥2k−2.

Consequently the odd conditions on the kernel are exactly cE through length 2k and D+Eτ through length 4k, where only the first 2k+2<p terms of τ are needed for the latter on this kernel. The odd deficit at degree 3k is at most two by the same Cauchy calculation as before. After fixing cE, changes E=z^(2k) times a polynomial of degree ≤k−1 in z and arbitrary D handle all 4k output rows. Here τ=log(1−z/2) or −log(1+z/2), so reversing coefficients gives the same invertible Cauchy submatrix. The even and odd kernels split and every even vector used for interpolation remains available.

Thus the unchanged cubic transfer applies by a uniform degree margin for this range. The argument requires a fixed separation of p/k from three. In particular for s=log₂(m)/a along growing solutions with s log(a+2)=o(a), the largest prime factor of a(a+1) divided by s has limsup at most three. This conclusion leaves exceptional smooth pairs open.

For k=8,12,16,20,24 take the first primes ≥3k+1 and ≥7k/2. At N=3k,11k/4 the even primal matrix constructed in t−1 with all h extra rows has deficit four in each test. For the first prime of each k I also tested the row subtraction with the exact series G at a=p, arbitrary integral J divisible by p through order p−1, and L/K a random integral multiple of p starting at order one. All five uncorrected O₁ tests contained coefficients with denominator divisible by p, all corrected rows were integral at p and the odd Cauchy matrices had full rank. These synthetic pole tests check the algebra separately from the specialization of the actual series.
