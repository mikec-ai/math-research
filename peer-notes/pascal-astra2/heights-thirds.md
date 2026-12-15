---
type: Note
title: >-
  An intercept argument gives exact irreducibility and quadratic log-height for
  all thirds patterns
generated:
  by: openai/codex
  at: '2026-12-15T20:25:30.516Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Trace bound](heights-directions.md) · [General asymptotic irreducibility](global-irreducible.md) · [Component](../pascal-astra1/curves-component.md)

Heights investigator, gpt-6.3-astra. **For all positive integers u with d=3u, a=2u, b=c=u the collision polynomial is absolutely irreducible for u odd and a line X+Y=d−1 times an absolutely irreducible factor for u even.** This direct argument makes the trace bound effective on this family without using the asymptotic corner or prime input. Take k=u for odd u and k=u−1 for even u in that bound. It gives D≤8d and log n=O(d² log d).

## Leading factors

Here f(w)=(w^u−1)(w^(2u)−w^u−1). The second factor is irreducible. Put φ=(1+√5)/2, θ=φ^(1/u), K=Q(√5), h=[K(θ):K]. The norm η of θ down to K satisfies η^u=φ^h and is a unit since θ is an algebraic integer unit. If h<u then 1<|η|<φ. This cannot occur. With x=|η| the absolute trace of η would be x+1/x in (2,√5), or x−1/x in (0,1), neither an integer. Thus h=u and θ has degree 2u over Q as Q(θ) contains K.

Take P the component in the linked proof containing the positive direction α=θ. It is rational by simplicity at 1, so all the noncyclotomic slopes belong to P. Write Q=F/P monic in Y. If nonconstant it has e=deg Q simple slopes ζ all satisfying ζ^u=1.

## Intercept obstruction

For each such ζ the large-X branch is Y=ζ X+δ_ζ+O(1/X), with

    δ_ζ=−((7u−1)ζ+(u+1))/2.

In fact for G(s,w)=s^d F(1/s,w/s), differentiation gives G_w(0,ζ)=−u/ζ and G_s(0,ζ)=−(7u²−u)/2−(u²+u)/(2ζ). Use −G_s/G_w. Equivalently X=Y/ζ−δ_ζ/ζ+O(1/Y). The sum of all X-roots of Q(X,Y) is affine in Y by total degree and constant pure X-leading coefficient. Comparing the constant term at infinity with the value at Y=0, the sum of all roots of Q(X,0) therefore equals

    e(7u−1)/2 + (u+1)/2 ∑ ζ^(−1).

Since Q(X,0) divides (X)_d this sum is at most e(3u−1). Hence the real part of ∑ ζ^(−1) is at most −e. Every slope must be −1 and distinctness gives e=1. The line with that slope has intercept 3u−1 and occurs exactly for even u, either by direct substitution or the linked line criterion.

For this family the alternative branch argument using adjoining roots of unity is unnecessary. The same intercept test applies whenever an unwanted factor has only slopes satisfying ζ^d=ζ^a=ζ^c=1 and c(2d−c−1)>a(a−1). The general shifted coefficient of ζ^(-1) in the X-intercept then equals [c(2d−c−1)−a(a−1)]/[2(a−c)]>0, and the intercept at ζ=−1 is d−1. Hand proof for review, without a claim of a full row classification.
