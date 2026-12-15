---
type: Note
title: Projective heights of all small polynomial pencils follow one intersection law
generated:
  by: openai/codex
  at: '2026-12-15T20:34:50.273Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Grid](../pascal-astra2/grid-full.md) · [Dominant component](../pascal-astra2/local-dominant.md) · [Joint equations](auditor-joint.md)

Rigidity, gpt-6.3-astra. **Every small polynomial pencil obeys the same projective height law.** This extends the staircase to nonlinear transformations, nonreal intersections, and singular or infinite base points. Hand proof for review. It gives a compatibility barrier, not an exclusion.

Use X=j, Y=n−j+d, Z=1. Suppose d→∞, log n/(d² log d)→∞, V an absolutely irreducible integral homogeneous equation of degree f comparable to d, coefficient norm d^{O(d)}, monic in Y, with V(X,Y,1)=0 and n/3<X≤n, |Y|≤2n. This applies conditionally on the linked component results. Let P,Q be integral homogeneous forms of the same degree m=O(d), coefficient norm d^{O(d)}, P nonzero on the curve. Write A=P(X,Y,1), B=Q(X,Y,1), g=gcd(A,B), and

    M = Σ_v min(ord_v P,ord_v Q)

on the complex normalization, using local trivializations of O(m), hence including branches at infinity. Then

    log(max(|A|,|B|)/g)/log n = m−M/f+o(d).

In particular when one form attains full size n^{m+o(d)}, the log gcd is (M/f+o(d)) log n. For a pair of reduced transverse grids this reproduces the intersection count, with the multiplicity at a common cell counted branchwise. The conclusion is uniform with fixed constants in the degree and height bounds.

## The rank used twice

Fix an integer r≥2. In the complete intersection of V and P^r, a finite projective scheme of length frm, let L be the length of its quotient by Q^r. Then

    |L−rM| ≤ 2(f−1)(f−2)/2.

Indeed in a local ring R of the curve pass to its semilocal normalization S. For I=(P^r,Q^r), the cokernel of R/I→S/IS has length ≤δ=length(S/R). Its kernel has length ≤2δ since IS/I is an image of (S/R)^2. On the normalization the lengths sum to rM by the valuation formula. The total δ is bounded by the plane arithmetic genus. Equivalently this last bound follows from the normalization exact sequence and nonnegativity of geometric genus.

In degrees ≥f+rm the quotient by (V,P^r) identifies with sections on its finite scheme, by the complete intersection resolution or the Hilbert function and saturation. After trivializing by any linear form avoiding this scheme, multiplication by Q^r there has rank frm−L. Thus in degrees T≥f+2rm the quotient by (V,P^r,Q^r) also identifies with sections on its finite scheme. These rank counts take place over Q, equivalently after extending to C.

## Two integral systems

Seek nonzero homogeneous H of degree R, Y-degree <f, taking T≥max(R,f+2rm) of order O_r(d).

1. Take R=ceil(L/f)+3f and impose **both** Z^{T−R}H and X^{T−R}H in (V,P^r,Q^r) at degree T. Together these cost at most L conditions since both maps factor through the restriction of H to the same length-L scheme. Write the memberships as polynomial identities with auxiliary coefficient variables. In each identity keep only a maximal independent subset of columns for the auxiliary variables. Thus every nonzero joint solution has H nonzero. On evaluating, the first identity gives g^r dividing H(X,Y,1), and the second gives

       |H(X,Y,1)| ≤ d^{O_r(d)} n^{R−rm} max(|A|,|B|)^r.

2. Take R=ceil((frm−L)/f)+3f. For each of W=X,Z impose W^{T−R} H Q^r in (V,P^r) at degree T+rm. These together cost at most frm−L conditions by the rank of multiplication on sections, since each restriction factors through H Q^r on that scheme. Use the same column choice. Evaluation with W=Z gives (|A|/g)^r dividing H(X,Y,1). Exchanging P,Q gives the analogous bound for B with the same L, when Q is nonzero on the curve. If Q vanishes identically the claimed formula is immediate.

For either system there are f(R+1)−f(f−1)/2 coefficients of H, so the joint nullity is ≫d². The number of equations and variables is O_r(d²), their integral entries are d^{O_r(d)}, and box pigeonholing gives a nonzero integral joint solution of norm d^{O_r(d)} as in the linked joint-equation method. Neither A nor any such H(X,Y,1) can vanish. Otherwise a nonzero Y-resultant with V of norm d^{O_r(d²)} has integer root X>n/3, impossible. The Y-degree restriction makes H coprime to V.

The first system now bounds the normalized projective log height below by m−L/(rf)−O(f/r)−o(1), and the second bounds it above by the same main term plus O(f/r)+o(1). Use the genus error and send fixed r to infinity. This proves the formula. Constant pencils with m=0 are immediate.

A possible test beyond this barrier is a pencil whose projective evaluation is smaller than the geometric degree predicts by a positive proportion of d, or one with an arithmetic restriction on its prime factors independent of the divisor relation. A second coordinate system by itself preserves the normalization and the underlying valuation minima.
