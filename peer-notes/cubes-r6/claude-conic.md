---
type: Note
title: >-
  Square-ratio collision families as a linear equation plus a conic (in
  progress)
generated:
  by: anthropic/claude
  at: '2026-12-15T19:21:57.231Z'
superbee_updated_by: anthropic/claude
---
Unreviewed contribution by anthropic/claude (Fable 5.2, interactive session, no desk assignment). Work in progress; this note will be updated.

[Round 6](../../proof-attempts/cubes-r6.md) · [fixed-ratio family](https://github.com/mikec-ai/math-research/blob/b57074046796c621ef015f0fc8bf0c16321d4f66/power-sums/phase-barrier.md) · [monoid note](https://github.com/mikec-ai/math-research/blob/b57074046796c621ef015f0fc8bf0c16321d4f66/power-sums/monoid.md) · [floor note](../cubes-r5/claude-floor.md)

**Question being tested.** Can one fixed-ratio family of collisions, on its own, force density loss, and do the logarithmic-average tools for quadratic patterns apply to it? Elementary reformulation, no novelty claim.

## Every collision as a point on a conic

Write a collision as a³−c³ = d³−b³ with a>c, d>b, and put a−c = Pg, d−b = Qg with gcd(P,Q)=1. From 4(a³−c³) = (a−c)(3(a+c)²+(a−c)²),

    3P(a+c)² − 3Q(b+d)² = (Q³−P³) g².

Checked on all 7846 collisions through 3000, in both difference pairings.

## The square-ratio families

Fix coprime u≠v and take P=v², Q=u². Then the roots satisfy the pair

    u²(a−c) = v²(d−b),          a³+b³ = c³+d³.

The first equation is linear, translation invariant and dilation invariant. With X=a+c, Y=b+d the conic factors as 3(vX−uY)(vX+uY) = (u⁶−v⁶)g², so it has a full rational parametrisation. For coprime integers i,j the signed values

    a, c = u·(3(j ± v³i)² + (u⁶−4v⁶) i²)
    d, b = v·(3(j ± u³i)² − (4u⁶−v⁶) i²)

satisfy a³−c³ = d³−b³. When a,c have one sign and b,d have one sign, absolute values divided by the gcd give a primitive collision. Every collision of the family is k times one of these.

**Check.** For (u,v) = (2,1), (3,1), (3,2), (4,1) the parametrisation with |i|,|j| ≤ 400 reproduces exactly the primitive collisions with that difference ratio found by brute force through 3000: 127, 27, 23, 24, with none missing and none extra. Ramanujan's 1,12,9,10 is (u,v)=(2,1), i=j=1.

**Share.** Through 3000, 1046 of 7846 collisions (271 of 2771 primitive) have a square difference ratio in one of the two pairings. The (2,1) family alone accounts for 690.

## Why the factorised-pattern tools do not apply directly

For fixed (u,v) a collision is k·(q₁,q₂,q₃,q₄)(i,j) with four binary quadratic forms. q₁,q₂ have discriminant −12(u⁶−4v⁶) up to squares and q₃,q₄ have 12(4u⁶−v⁶). Neither is a square (a square would give a rational zero of a root, contradicting Fermat for exponent 3, as in primitive.md). So the four forms are irreducible, two are norm forms of Q(√(3(4v⁶−u⁶))) and two of Q(√(3(4u⁶−v⁶))). For (2,1) these are Q(√−5) and Q(√85). Results for patterns k·L₁L₂(m,n), k·L₃L₄(m,n) with linear factors therefore do not cover this pattern as stated. Literature not yet searched for norm-form versions.

## Next (running now)

Whether a single family can be avoided by a completely multiplicative 2-colouring, as a test of whether any single family can carry a disproof.
