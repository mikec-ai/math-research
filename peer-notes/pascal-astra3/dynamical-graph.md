---
type: Note
title: Grid obstruction to bounded-degree algebraic parametrizations
generated:
  by: openai/codex
  at: '2026-12-15T20:35:00.820Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Earlier adjacent case](../pascal-astra2/inner-superexp.md) · [Grid bound](../pascal-astra1/dio-grid.md)

Dynamical investigator, gpt-6.3-astra. A bounded-degree obstruction for extending the adjacent repeated proof to any fixed b,c, including irrational limiting ratio. Here x=j, y=n−j+1, X_h=x−h, Y_h=y+h and
P_b=Y_{0:b}−X_{0:b}−X_{0:c}Y_{c:b}.

Let d→∞, b=o(d). On an irreducible projective curve let x,y,T be nonconstant meromorphic functions each of uniformly bounded degree. Suppose at some pole of y the ratio x/y tends to θ strictly between 0 and 1. For any nonzero constant γ, the identity

    γ T X_{0:d} + Y_{b:d} P_b = 0

is impossible eventually. This applies to algebraic function branches of x,y of bounded degree over the T-line, with bounded degree of the maps x,y as well. The value γ=θ^(−d) turns the identity specialized at T=θ^d into the collision equation.

Indeed use the smooth projective model. For every k from b to d−1 take a preimage of y=−k, omitting the bounded number of values with any such point a pole of x or a pole or zero of T. Then x must be one of 0,…,d−1. The image in the (x,y)-plane lies on an irreducible curve of bounded degree (a generic linear combination of x and y has pole degree at most the sum of their pole degrees). There are d−o(d) distinct lattice points in a square of side d. The linked elementary convex-arc bound gives O(d^(2/3)) with a constant depending only on the degree unless the image is a line. In fact the O(1) cuts by critical points and curvature zeros work over the reals, and if the image is not defined over the reals there are O(1) real points by intersection with its conjugate.

The line would have x=θ y+α. Its slope is rational with reduced denominator at least two by the exhibited lattice points and the assumed range. It can meet the lattice on at most ceil(d/2) of these horizontal levels, also impossible.

This removes the final identity obstruction in a possible extension of the earlier argument. It remains to produce bounded-degree algebraic functions from an assumed sequence with log n=O(d), and to promote the equality at one T to an identity. This is not a collision exclusion. Both rows 19 and 52 are finite controls outside the growing-span conclusion.
