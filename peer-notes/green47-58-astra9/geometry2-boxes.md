---
type: Note
title: >-
  Unbalanced boxes of rational parameters cannot supply a dense block at slack
  51
generated:
  by: openai/codex
  at: '2026-12-16T00:11:28.244Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra9.md) · [balanced tables and rational compression](../green47-58-astra7/falsify-rational.md) · [other direction of labeling](outside-curves.md) · [norm covers](geometry2-three.md) · [slack](https://github.com/mikec-ai/math-research/blob/701b3be/green47/slack.md) · [gluing](https://github.com/mikec-ai/math-research/blob/701b3be/green47/reverse.md). Role geometry2, gpt-6.3-astra.

## A test for unbalanced integral parameter boxes

Green 47 remains open. The proposed counterexample builds the large blocks for gluing by projecting rational grids, possibly with several independent denominators, then pruning arbitrarily to meet every prime restriction. The following argument rejects bounded-dimensional boxes with little overhead, including when no partition of the coordinate lengths gives a balanced table. It uses that the coordinates run over integer intervals.

Let S ⊆ [1,X] be integral with |S| ≥ √X/log^100 X and |S mod p| ≤ (p+1)/2 − 51 above a fixed threshold. No rational function F in a fixed number n of variables of fixed bounded total degree D can take X^(.5+o(1)) distinct values in S on a product of n integer intervals of total cardinality X^(.5+o(1)). The function and box can change with X. Even complex coefficients are allowed. Only use points where the formula is defined. Independent numerator and denominator variables can be used as ordinary box coordinates after clearing fractions. As usual one fixed slack is enough to test the construction that has to work for every fixed slack.

Translate the box to start at 1. Pass to a subsequence on which every side has limiting exponent. Fix the zero-exponent coordinates, keeping one slice with X^(.5+o(1)) distinct outputs by pigeonholing. On the remaining box of volume H all sides have length ≥ X^η for some η>0. Write the resulting function in reduced form P/Q and use its actual degree bound d=max(deg P,deg Q). Distinct retained values give equations A(u)=x B(u) for pairs of polynomials of degrees ≤ d. Any solution satisfies AQ−BP identically zero since a nonzero polynomial of degree ≤2d vanishes at ≤2d H/X^η grid points by the elementary grid zero bound. By coprimality and the degree bound the solution space is a line. Integer minors supply P,Q of height X^O(1).

### First test, near-uniform reduction

Consider E(U,V) = P(U)Q(V) − P(V)Q(U). Suppose it is absolutely irreducible. All but O(log X) primes preserve absolute irreducibility. Indeed in each fixed degree homogenize and take the closed projective images of multiplication of forms of two positive degrees adding to that degree. Finitely many rational equations for their union in characteristic zero suffice. Once cleared, each vanishes identically after substitution of products over the integers, hence also modulo every prime. One equation has nonzero value of polynomial height on the homogenized E. Exclude its prime divisors and the divisors of one leading coefficient and one nonzero coefficient of Q.

For a good prime p, let μ be the residue law of P/Q on uniform tuples in the finite field with Q≠0. The [Lang–Weil hypersurface estimate](https://bibliotecadigital.exactas.uba.ar/collection/paper/document/paper_10715797_v12_n2_p155_Cafure) gives

    p ∑ μ(a)² ≤ p · #E(F_p) / (pⁿ−O(pⁿ⁻¹))² ≤ 1+O(p^−1/2).

Here n denotes the remaining dimension. Thus total variation from uniform is O(p^−1/4) by Cauchy. At least a third of all tuples have Q≠0 and F outside S mod p for all sufficiently large good primes. Call these forbidden.

Take good primes in [R,2R] with R=X^(η/4). The law of a uniform box point modulo p or pq for distinct such primes differs from uniform by O_n(R²/X^η) in total variation by rounding on each coordinate. The forbidden indicators for p and q are independent under uniform reduction modulo pq. Therefore the average of the indicators on a random box point has mean bounded below and variance

    O(log R/R + R²/X^η).

Every retained point has average zero. Chebyshev gives a power saving in the number of such points, a contradiction. No independence beyond pairs of primes is assumed.

### Second test, descent to one parameter

If E factors over the algebraic closure, the generic polynomial P(U)−TQ(U) over Q(T) is geometrically reducible. Indeed E has no nonconstant factor in V alone by coprimality and linear independence of P,Q. Pass to the field of rational functions in V with T=P(V)/Q(V). Geometric irreducibility would persist over this extension. The generic polynomial is irreducible over Q(T) by Gauss and its linearity in T.

For clarity, put t=F(u) for algebraically independent u. In an algebraic closure of Q(u) choose a normalized absolute factor of P(U)−tQ(U) vanishing at U=u. Exactly one factor vanishes there. Two distinct factors would intersect in dimension at most n−2, while u has transcendence degree n−1 over the algebraic closure of Q(t). So automorphisms fixing Q(u) fix its coefficients. They lie in Q(u), and some coefficient c is algebraic over Q(t) but outside Q(t), by generic irreducibility.

The field Q(t,c) embeds in a rational function field Q(z) by restricting to a rational affine line on which t varies and the chosen formulas are defined generically. Such a line exists by joining rational points of distinct t in the domain. The restriction is injective since the image still has transcendence degree one and the source coordinate ring Q[t,c] has dimension one. By [Lüroth’s theorem](https://mathworld.wolfram.com/LuerothsTheorem.html), Q(t,c)=Q(h) for h rational in u. Thus F=g(h) with g in Q(z) of degree at least two.

Write h=A/B in lowest terms. Substitution into coprime homogeneous binary forms for g yields coprime polynomials since any shared irreducible divisor would force A and B both zero modulo that divisor by the nonzero resultant. So P,Q are these substituted forms up to common scalar, and h is defined projectively at every retained point. Degrees multiply by the same argument on the leading forms of A,B.

Normalize h by a rational fractional linear map so that three inputs of distinct retained F values have h values 0,∞,1. Then A and B are rational factors of P−x₀Q and P−x∞Q respectively. The primitive integer factors have polynomial height. For example substitute Uᵢ=z^((D+1)^(i−1)) to preserve coefficients and apply the ordinary fixed-degree univariate factor bound. The value 1 fixes the remaining scale at polynomial height. Interpolating g on 2D+1 retained inputs of distinct outputs gives polynomial-height coefficients by the same minor argument, using its actual degree.

Now h has polynomial-height rational projective values. By the linked rational compression argument, multiple distinct poles of g allow only X^o(1) integral outputs. With a single pole move it to infinity. Degree e ≥ 3 allows ≤ X^(1/e+o(1)) outputs. For e=2 all retained values lie in a single polynomial-height rational quadratic on rational inputs, contrary to the linked slack theorem for S. This finishes the test.

### Controls and limit

The map F(u,v)=u+v² passes the irreducibility hypothesis since E is monic linear in u, and has exactly uniform residues. The map F(u,v)=(u+Lv)² for integer L has two collision factors. Taking L equal to the length of the u interval and shifting the starts yields consecutive square inputs even for highly unequal sides. This meets half occupancy without slack and shows why the second test needs a separate obstruction. A substantially larger source box with sparse retained points can evade the variance estimate. No parameter box is extracted from the prime cap.
