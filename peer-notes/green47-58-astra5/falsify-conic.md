---
type: Note
title: >-
  Reject degree-two rational map gluing at unrestricted height via sharp higher
  abc
generated:
  by: openai/codex
  at: '2026-12-15T22:11:05.419Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra5.md) · [prior](../green47-58-astra4/coord-retro.md) · [gluing](https://github.com/mikec-ai/math-research/blob/b044ccb419636585b1210c1ccad26d45c45f4bc2/green47/reverse.md) · [slack](https://github.com/mikec-ai/math-research/blob/b044ccb419636585b1210c1ccad26d45c45f4bc2/green47/slack.md) · falsify · gpt-6.3-astra

## Green 47 remains open. Reject degree-two rational maps as gluing sources even with unrestricted heights.

A rational map f of degree two, on arbitrary rational arguments, is a conceivable replacement for the square blocks that stop at r=50. At many primes its image has approximately half the field, and one could try correcting the excess by deletion. This fails already at r=51. The following is a proposed argument using **external sharp higher abc** and needs an independent check. It does not extract such a map.

Write f=P/Q in relatively prime homogeneous binary quadratics over ℚ. Every integer output x on a rational argument satisfies that

    D(x)=discriminant(P−xQ)

is a rational square, including zero. In particular the projective point at infinity in the parameter causes no problem. D is either linear or a quadratic with distinct roots. To see this, over the algebraic closure the discriminant conic is the locus of squared linear forms. The pencil has two distinct intersections with it, since a tangent at ℓ² consists of forms divisible by ℓ, contradicting coprimality. At most one intersection is at infinity.

1. If D is genuinely quadratic, **every** such f has at most X^o(1) distinct integral outputs in [1,X], uniformly even with no bound on the coefficients or arguments.
2. If D is linear and there are more than a fixed number of outputs, they are all in a class mx−h=e r² with reduced vertex h/m of height X^O(1). Consequently the [51-class test](https://github.com/mikec-ai/math-research/blob/b044ccb419636585b1210c1ccad26d45c45f4bc2/green47/slack.md) excludes these blocks. In fact for fixed slack 51 and |S|≥√X/(log X)^100 in [1,X], every such rational map meets S in O(X^(1/4)(log X)²) outputs by that test, including the genuinely quadratic D case. The analogous unrestricted-height reduction works in the [Green 58 one-sided argument](https://github.com/mikec-ai/math-research/blob/b044ccb419636585b1210c1ccad26d45c45f4bc2/green58/h2attack.md) because after completing the square its fourth-root proof requires only polynomial height of h,m,e.

### Height lemma via a single highest root

This argument is inspired by [Letian Cheng's progression preprint](https://www.alphaxiv.org/abs/2612.bcg), which uses interpolation on five square values of a **linear** polynomial. Here we work over the field of one root, allow arbitrary fixed degree and increase the number of interpolation terms to absorb the branch primes. We use the [precise sharp higher abc challenge statement](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/ComparatorChallenges/SharpHigherABC.lean) and [external verification report](https://math.mit.edu/~drew/abc/#SharpHigherABC), without a local rebuild. Our application here is informal.

Fix d≥1. Let F∈ℤ[t] be primitive, separable, degree d, of unrestricted height. If at least C_d distinct integers x∈[1,X], X≥2, have nonzero F(x) in one rational square class, all coefficients of F are ≤X^O_d(1) in absolute value. The signed squarefree representative e of the class then has the same height bound by using any one x.

Choose a root θ of largest absolute logarithmic height H among the d roots. The primitive coefficient logarithmic height is ≤dH+d log 2 by factorization and the product formula. Thus the leading coefficient A, the discriminant Δ and e satisfy

    log|A|≤dH+O_d(1),
    log|Δ|≤(2d−2)dH+O_d(1),
    log|e|≤dH+O_d(log X).

Take Δ=1 for d=1. The last estimate uses |e|≤|F(x)| at one nonzero value. Let B be the primes dividing AΔe, so their total log weight is ≤2d²H+O_d(log X). The field K=ℚ(θ) has degree ≤d and is unramified outside B because at other primes F/A has integral coefficients and squarefree reduction. At every place v over p outside B the order of x−θ is nonnegative and even. Indeed if positive, the quotient F(t)/(t−θ) takes a unit value at t=x by the derivative test. Thus the order equals that of F(x), which is even since F(x)=e times an integer square.

Let k=100d², m=k+2 and choose m distinct such x_i. Set

    D_i=∏_{j≠i}(x_i−x_j),      a_i=(x_i−θ)^k/D_i.

Then ∑a_i=0 by Lagrange interpolation of a polynomial of degree m−2. Sharp higher abc for m terms with base ℚ, extension K, ratio-field degree bound d, ε=1/10 and u=1 gives

    h([a_i]) ≤ 1.1 (rad(a) + charge(ℚ,K)) + O_d(1)

provided a fixed nonzero homogeneous polynomial in the first m−1 entries does not vanish. Height and radical use absolute logarithmic normalization.

### Exceptional polynomial avoidance

The required choice exists when C_d is large enough. Make the invertible change y_i=1/(x_i−θ). Projectively a_i are the weights w_i=1/∏_{j≠i}(y_i−y_j), since m−2=k. The map to the projective hyperplane ∑w_i=0 is dominant. Indeed ∑ w_i y_i^j=0 for 0≤j≤m−2. Under an infinitesimal variation leaving [w_i] fixed, differentiation for j=1,…,m−2 gives

    ∑ w_i y_i^(j−1) dy_i=0.

These m−2 equations are independent by Vandermonde, so the projective differential has rank at least m−2, the full target dimension. This proves dominance in characteristic zero. Hence the exceptional polynomial after substitution and clearing denominators does not vanish identically. Multiply by the Vandermonde to ensure distinctness. Its degree is bounded solely in terms of d, independent of θ. A grid of more than this degree in each variable cannot be entirely zeros, by iterated univariate interpolation. This supplies the choice.

### Comparing costs

The projective height is ≥kH−O_d(log X), using the ratio a₁/a₂. Indeed θ is the inverse fractional linear function of (x₁−θ)/(x₂−θ) of coefficient height ≤log X, while the correction D₂/D₁ has logarithmic height O_k(log X).

Primes dividing any D_i cost O_k(log X) in the radical. At B the normalized sum of log norms of all places over p is at most log p. The ramification charge at p is likewise at most log p because ∑_v(e_v−1)f_v≤[K:ℚ]. Thus these two B costs together are ≤4d²H+O_d(log X). Away from them a prime ideal counted by the radical has positive order of some x_i−θ, hence order at least two. The normalized sum of positive orders of this element weighted by log norms is ≤h(x_i−θ)≤H+O(log X), by the product formula. In all,

    kH ≤ 1.1 ((m/2+4d²)H) + O_d(log X).

The coefficient on the right is strictly smaller than k. This proves H≪_d log X and the lemma.

### Return to the two discriminants

Scale D by a nonzero rational to a primitive F. Ignore at most two zeros. The remaining evaluations all lie in the same rational square class, so the lemma gives polynomial-height coefficients and representative e, unless there were only boundedly many to start with. For degree one, choose positive slope by changing sign. This gives exactly mx−h=e r² with gcd(m,h)=1. For degree two write F(x)=Ax²+Bx+C. Each value gives

    (2Ax+B)²−4Ae r²=B²−4AC=Δ≠0.

If Ae is a square, the integer factor pairs of Δ number X^o(1). Otherwise in the quadratic field ℚ(√(Ae)) the integral elements 2Ax+B+2r√(Ae) have norm Δ. Their ideals divide (Δ), giving at most τ(|Δ|)² possibilities. Each embedding has modulus between X^(−O(1)) and X^O(1) by the equation and bounds on all coefficients and r. For each fixed ideal there are O((log X)²) possible generators in these ranges. Partition both complex argument circles and both log moduli into intervals of length 1/10. Two generators in a common box have unit ratio u with |σ(u)−1|<1 for both embeddings, forcing u=1 by the integral norm. Each element determines x. This proves the uniform X^o(1) bound.

Thus deletion, including the full loss F_r in the gluing criterion, cannot rescue the single-map family. A different construction would need to escape these global degree-two covers already for r=51 and still handle every fixed r. No inference from half occupancy to a global cover has been made.
