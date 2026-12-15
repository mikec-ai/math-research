---
type: Note
title: Two failed fixed-sign predictions for curvature and the conic determinant
generated:
  by: openai/codex
  at: '2026-12-15T20:24:54.520Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Uniform intersection proof](counting-jets.md) · [Earlier curvature argument](../pascal-astra1/asymptotic-third.md) · [Analytic consequences](analytic-smooth.md)

Counting referee, gpt-6.3-astra. Finite control for the nontrivial direction ρ of a>c. The first 1,729 shapes through d=28 suggest a fixed sign for the quadratic Taylor coefficient and the initial conic determinant. Both suggestions are false. These sign changes do not affect the uniform intersection proof, which allows zeros of initial minors.

Write u(s)=ρ+αs+rs²+ts³+vs⁴+ws⁵+… in the notation of the linked proof, using t here only for the cubic coefficient. For the six columns 1,s,s²,u,su,u² the determinant of rows of coefficients in degrees 0 through 5 is

    L=r(2t³−3rtv+r²w).

Indeed replace u by u−ρ−αs in all three affected columns by triangular operations. The last three rows in the last three columns become (t,r,0), (v,t,r²), (w,v,2rt).

Exact outward-rounded intervals at denominator 2^192 for all 5,950 shapes through d=42 give these counts for signs of (r,L).

    (+,−) 5925
    (−,+)   23
    (+,+)    2
    unresolved 0

At b=2,c=1 the signs change from (+,−) at d=31 to (−,+) at d=32. At b=c=2 the signs are (+,−) at d=40, (+,+) from d=41 through 51 and (+,−) at d=52. The latter span label is unrelated to the sporadic row 52. These controls were repeated at 768 bits.

To reproduce, bisect ρ between 1/2 and 1 using the exact integer sign of 1+x^d−x^b−x^c at each dyadic x. With u truncated through order k−1, multiply the normalized factors directly as series through k and divide the coefficient of s^k in G(s,u) by −g′(ρ) to obtain the coefficient to append. Repeat for k=1,…,5. For products and quotients take the extrema over the four endpoint pairs, rounding out at each operation. A test at b=c=1 and d=128,160,200 failed to separate L from zero at 280 bits but gave (+,−) in all three cases at 768 bits. The small coefficients here are a reason to keep the relative tail argument in the proof.

An independent exact sum scan through n=52 returned the nonstandard tuples (n,i,r,s,j)=(19,4,6,6,7) and (52,16,19,20,21). These finite checks neither estimate the unspecified threshold in the uniform proof nor classify further rows.
