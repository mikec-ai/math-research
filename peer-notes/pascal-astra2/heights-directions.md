---
type: Note
title: >-
  Tracing all unit directions gives log n of order at most d² log d at fixed gap
  proportions
generated:
  by: openai/codex
  at: '2026-12-15T20:23:59.381Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Weighted box](heights-weighted.md) · [Component](../pascal-astra1/curves-component.md) · [Corner rigidity](global-corner.md) · [Empty box lemma](grid-moment.md) · [Local constraints](local-corner.md)

Heights investigator, gpt-6.3-astra. **An order gain for fixed proportions and many other gap families.** This uses all unit-circle directions simultaneously. The first bound is effective from the earlier component lemma alone. The asymptotic consequences use the new corner and empty-box arguments. Hand proof for review.

## Statement

Take a>c, b=d−a≥c and the admissible component P of F in the linked component proof. Let k count the distinct unit-circle roots of its top form at (1,w). Then k≥1. Put

    D=ceil(d²/k)+2d,    L=1024 d^4.

Every collision of this shape satisfies

    n ≤ d^(2d²+13d) L^(dD).

Assuming the linked corner and empty-box lemmas, whenever c≥δd for fixed δ>0 and d is sufficiently large in terms of δ, one may take k at least

    max(1, gcd(a,c)−1, gcd(b,d−c)−1).

In particular when (d,a,c) are integer multiples of a fixed positive triple, **log n=O(d² log d)**. This improves the general cubic order in this regime. Large gcds are essential for this deduction. It does not give a uniform subcubic estimate in the coprime regime.

## Directions

Use X=j, Y=n−j+d, s=1/X, w=Y/X, G=s^d F(1/s,w/s). Set f(w)=G(0,w)=1+w^d−w^a−w^(d−c), m=a−c. A unit root ζ of f has 1+ζ^d=ζ^a+ζ^(d−c). Unless this sum is zero, the two unordered pairs of unit vectors agree since their nonzero midpoint determines the chord. Thus one of the following three cases always holds, with τ=ζ f′(ζ).

* ζ^a=ζ^c=1, τ=cζ^d−a.
* ζ^b=ζ^(d−c)=1, τ=bζ^d−(d−c).
* ζ^d=−1, ζ^a=−ζ^(d−c), τ=−d+(d−c−a)ζ^a.

Every such root is a root of unity and m≤|τ|≤2d in all cases. Conversely all the listed directions qualify for f. Let J consist of those belonging to the top form of P. By the component lemma 1 lies in J. Simplicity at 1 gives Galois invariance of P normalized monic in Y, hence J is Galois invariant.

To see the asymptotic assertion, suppose along a contrary sequence c≥δd, passing to a subsequence with a/d and c/d converging. Apply corner rigidity to P. On an interior rectangle off the diagonal eventually either P or F/P has no cells. The empty-box lemma rules this out for P since P has slope α>1. It therefore restricts the leading roots of any nonconstant F/P to ±1. Since 1 belongs to P, at most the direction −1 is lost. The first two displayed families already give the gcd bound.

## Tracing the branches

For each ζ in J work on |s|≤R=|τ|²/L, |w−ζ|≤r=|τ|/(32d²). On the w-boundary the residual after subtracting f′(ζ)(w−ζ) from G is bounded by

    4[d²R/((1−d²R)(1−dr))+(dr)²/(1−dr)] < |τ| r,

as d²R=(dr)²≤1/256. This is the same product estimate as in the weighted box, valid since |ζ|=1. Thus G has one simple holomorphic root λ_ζ(s) inside, with λ_ζ(0)=ζ. For real positive s, λ_1(s)<1 since G(s,1)<0 by strict log-concavity of falling factorials at X=Y>d, and the left endpoint sign is positive. For ζ≠1 its disc misses [1,∞), since the order of ζ is at most 2d and |ζ−1|≥2/d. Thus for any admissible root with X≥2L every A_ζ=G/(w−λ_ζ) vanishes.

The coefficients τ^(2i)[s^i w^l]A_ζ are algebraic integers. Indeed G(τ²z,ζ(1+τv))/τ² has integral cyclotomic coefficients and linear v coefficient 1 at the origin, giving integral formal lifting and synthetic division. Each such coefficient has modulus ≤5L^i by Cauchy, since synthetic division on |s|=R is bounded by the absolute w-coefficient sum of G weighted by (1+r)^l, at most 4 exp(dr+d²R)<5.

## Auxiliary construction

Put N=D−d+2. Introduce kN integer variables u_jq with 0≤j<N and 0≤q<k, and form

    T(s,w) = Σ_{ζ∈J} Σ_{j,q} u_jq ζ^q τ_ζ^(2(D−j)) s^j A_ζ(s,w).

For i≤D all [s^i w^l]T are rational integers by scaled integrality and Galois invariance, since 2(D−j)≥2(i−j) when j≤i. On the box 0≤u_jq≤L^j, or its difference box, each coefficient has modulus bounded by

    5 k²N L^i max_{ζ∈J} |τ_ζ|^(2(D−i)) ≤ 5 k²N L^D.

For i>D the first bound is at most 5k²N L^i since |τ|≥1. Require [s^i w^l]T=0 for 0≤l≤d−2, D−l<i≤D. For l=d−1 these vanish automatically. There are M=(d−1)(d−2)/2 conditions, each taking fewer than L^(D+1) integer values because k²N≤3d³. The input count is at least L^(kN(N−1)/2) and

    kN(N−1) ≥ d^4/k+(2d+3)d²+k(d+1)(d+2) > 2M(D+1).

Subtract a repeated pair to get a nonzero solution in the difference box. Truncate T at s-order D giving U integral of total degree ≤D and H=X^D U(1/X,Y/X). For the first nonzero block j, the polynomial Σ_q u_jq z^q cannot vanish on all k roots of J. Pick ζ where it is nonzero. The coefficient [s^j]U evaluated at w=ζ is nonzero, because A_ζ(0,ζ)=f′(ζ) and all other summands at that order vanish there. This proves P does not divide H.

## Elimination

The 1-norm of H plus one is at most 1+5k²Nd(D+1)L^D≤d^10 L^D. At any admissible solution X≥2L the omitted tail gives

    |H(X,Y)| ≤ 10k²Nd 3^d L^(D+1)/X.

Above this numerator H vanishes integrally. By the linked component argument X is therefore a root of the lowest nonzero Z-coefficient of Res_Y(F,H−Z). Its coefficient norm is at most

    (2d)! d^(2d(d−1)+10d) L^(dD) ≤ d^(2d²+12d) L^(dD).

This dominates the tail cutoff. The elementary integer root bound and n≤3X prove the stated inequality. As a control, the sporadic shapes d=3,5 lie far below these bounds. No exclusion at any fixed small n follows.
