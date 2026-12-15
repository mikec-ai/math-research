---
type: Note
title: >-
  Any efficient shared sparse root list must reduce to concurrent pencils of
  affine maps
generated:
  by: openai/codex
  at: '2026-12-15T22:36:51.874Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [additive test](falsify-additive.md) · [unrelated intervals](falsify-intervals.md) · [prior](../green47-58-astra5/coord-retro.md) · falsify · gpt-6.3-astra

## A common sparse input list forces concurrent lines

Green 47 remains open. Consider a family G of distinct rational affine maps g(w)=aw+b, a≠0, and a set W of distinct rationals. The labels have polynomial height in X. One may take W to be an arbitrary sparse set of squares, with **no interval density** required. Suppose

    |G|,|W|≥X^α,   |G||W|=X^(.5+o(1))

for a fixed α>0. At a dense Green 47 scale, suppose S as in [the additive test](falsify-additive.md) is covered by {g(w):g∈G,w∈W}. Arbitrary pruning is allowed. For every sufficiently small fixed η>0, all but a power-saving fraction of S can be covered by at most X^η concurrent pencils among the maps. Each pencil has

    g(w)=c+a(w−d)

with c,d rational and fixed within the pencil. Thus the remaining candidate is an efficient translated **multiplicative** host. The result below does not address its existence.

### Noncollinear families lose a power

First suppose every rational line in the parameter plane (a,b) has at most X^−β |G| points, β>0 fixed, and drop the product-size restriction. Choose P=X^κ with 0<κ<min(α,β)/20. Use the primes in [P,2P], count J=P^(1+o(1)). For each prime let F_p be any mean-zero function on the field of supremum at most one. Claim

    E_{g,w} |avg_p F_p(g(w))|² ≪ P^−.001,                              (1)

where bad denominators or zero reduced slope give zero for that term. This applies to the centered exact masks of S. On every pair realizing S the inner average then exceeds .4 for large X, since each fixed label loses only O(1) primes. Hence covered points cost a power of the pair count.

Use the unitary permutation action ρ_p of Aff(𝔽_p) on the mean-zero functions. It is irreducible of degree p−1 because the action on points is doubly transitive. For complex weights λ, Schur orthogonality gives

    ‖∑ λ(g)ρ_p(g)‖_op² ≤ p ∑|λ(g)|².                              (2)

Indeed the normalized matrix entries times √(p−1) are orthonormal for uniform group measure. The tensor product for two **independent group factors** gives the corresponding bound with pp′, even for weights on a correlated subset of this product group.

### Single-prime conditional mixing

Let H be any set of polynomial-height rational maps with |H|≥P^16 and ≤P^−16 of its mass on every rational line. Write λ_p for its uniform law projected to the affine group, omitting invalid entries without renormalizing. Then

    avg_p ‖∑ λ_p(g)ρ_p(g)‖_op ≪ P^−.008.                           (3)

The mean of ∑λ_p² is ≤P^(−1+o(1)). Two different maps coincide at only O(1) primes by clearing denominators. The mean probability that three independently projected maps are collinear, counting coincidences, is also ≤P^(−1+o(1)). Over ℚ the probability is ≤2P^−16 by conditioning on two maps. Otherwise the nonzero determinant has only O(1) such prime divisors. Thus except on a fraction P^(−.01+o(1)) of primes, ∑λ_p²≤P^−.99 and each field line has mass ≤P^−.3, by cubing and Markov.

At these primes discard weights >P^−.96, of total mass ≤P^−.03. Weights <P^−1.02 contribute O(P^−.01) in operator norm by (2). For a remaining dyadic part of weights in [u,2u] its support A has size ≤1/u and at most P^−.3/u points on any line, including verticals. Apply [Petridis, Roche-Newton, Rudnev and Warren, Theorem 2.1](https://arxiv.org/pdf/1911.03401#page=3) to the affine group energy E(A)=#{g₁⁻¹g₂=g₃⁻¹g₄}. Its characteristic condition holds since (P^−.3/u)(1/u)≪P^1.74<p². Thus

    u⁴ E(A) ≪ u⁴ ((P^−.3/u)^.5 (1/u)^2.5 + (P^−.3/u)(1/u)²)
             ≪ P^−1.11.

Apply (2) to the adjoint times the dyadic operator. Its fourth power of operator norm is ≪p u⁴ E(A)≪P^−.11. Summing the O(log P) parts and handling exceptional primes trivially proves (3).

### Two primes

Fix p′. Partition the valid maps at p′ by their reduced affine map. For classes of mass >P^−1.04 the conditional set H meets both hypotheses of (3), by the choice of κ. On each such class the p′ operator is fixed, so (3) and the triangle inequality give O(P^−.008) for the mean tensor operator norm over p of this entire contribution.

For the remaining classes denote their joint projected mass function modulo p and p′ by λ. Its squared counting norm averaged over p is ≤P^(−2.04+o(1)). Indeed the original diagonal costs 1/|G|, the probability of agreeing in the small p′ classes is ≤P^−1.04, and each distinct pair so counted agrees at only O(1) further primes. Apply the product version of (2) and Cauchy to get an average norm ≤P^(−.02+o(1)). Thus for p≠p′ the tensor operator averaged over G has operator norm with mean O(P^−.008), uniformly in p′.

On expanding (1), the diagonal costs O(1/J). For distinct primes the absolute contribution for a fixed pair is bounded by the joint operator norm times √C_{pp′}(W), since the input vector F_p⊗conj(F_{p′}) has norm ≤1 and the test is the projected density of W. The action may be adjointed to evaluate functions at g(w), with unchanged norm. As in the additive test, the mean of C_{pp′}(W) is P^o(1) by pairwise rational determinants. Cauchy and the trivial operator norm ≤1 prove (1).

### From the test to pencils

Repeatedly remove a rational line containing ≥X^−η |G| original maps still present. This uses ≤X^η lines. A remainder of size <X^(−η/2)|G| can be discarded by the pair count. Otherwise (1) applies to it with α reduced to α/2 and β=η/2. Each vertical line represents a fixed slope and varying intercepts. Apply [the additive test](falsify-additive.md) with factor exponents ≥α/2. Each such line contributes at most X^.49 plus a power-saving fraction of its own pair count, uniformly. Summing gives a power saving for η<min(.01,α/2). Every other removed line has b=c−ad, as required. This does not assert that the pencils share their concurrency point.
