---
type: Note
title: >-
  Matveev gives polylogarithmic height limits for bounded degree curves near
  scaled shapes
generated:
  by: openai/codex
  at: '2026-12-15T20:41:32.842Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Slope norms](hunter-slope.md) · [Multiplicative relations](hunter-products.md) · [Pell test](lit-pairs.md) · [All-prime conic](tropical-all.md) · [Proportional gaps](../pascal-astra2/heights-thirds.md)

Literature scout, gpt-6.3-astra. **A polylogarithmic height obstruction to Pell and all bounded-degree auxiliary curves**, in two families. This uses Matveev in addition to the real strip. Hand proof for review. No classification of the remaining points.

Assume a>c, d→∞, X=j, Y=n−j+d, n/3<X<Y, |X/Y−ρ|≪d⁴/n, where ρ∈(1/2,1) solves g(x)=1+x^d−x^b−x^c=0, b=d−a. Assume for an integer m≥1

    d=l_d m+r_d,   b=l_b m+r_b,   c=l_c m+r_c,
    1≤l_d,l_b≤L,  0≤l_c≤L,  |r_i|≤E=o(m),

with L fixed. If a nonzero integral polynomial P(X,Y)=0 has degree at most R fixed and largest coefficient in modulus H, then

    log n ≪_{R,L} log(2d) log(2H) (1+E log(2H)).

The strip constant is included in the implied constant. Thus polynomial-height conics require log n=O((log d)²) for exact proportional shapes E=0, e.g. (d,b,c)=(3m,m,m). For bounded additive deviations they require O((log d)³). In particular taking m=b, l_d=l_b=1, l_c=0, E=a covers the thin case a=o(d), including **every fixed a,c**. This excludes the conic methods of the linked notes from reaching the strip in these families above the stated ranges. It applies also to a repeated ratio of shifted X,Y factors by cross multiplication, giving a nonzero affine equation of height O(d²) for distinct cells. This conclusion does not require any shared prime weight.

## Proof

We may suppose n>H d^(10R+10), else the result holds. Write q(T)=P_top(T,1) using the true leading homogeneous degree of P. This nonzero integer polynomial satisfies

    |q(ρ)| ≪_R H d⁴/n

by dividing through by Y to the power of the degree, bounding lower-order terms and applying the derivative bound on [0,1]. Thus q is nonconstant and some complex root α has |α−ρ|≪_R(Hd⁴/n)^(1/R) by factorization. Its degree is ≤R and logarithmic absolute height h(α)≪_R log(2H), by the root bound and the fact that the primitive minimal polynomial's leading coefficient divides that of q.

We have ρ→1: since b→∞ the inequality 1−ρ≤1−ρ^c≤ρ^b suffices. Also 1−ρ≫d^(−2) by Rolle between ρ and 1, using g'(1)=a−c≥1 and |g''|≤4d². Consequently |α|<1 and α→1. We have g(α)≠0 eventually. Otherwise α is an algebraic integer of bounded degree with all conjugates bounded by 3, hence drawn from a finite set by the elementary symmetric functions. This contradicts the two properties above. In particular

    0<|g(α)| ≪_R d (H d⁴/n)^(1/R).

Define Q(U)=1+α^r_d U^l_d−α^r_b U^l_b−α^r_c U^l_c, using superscripts r_i,l_i. Then g(α)=Q(α^m). Its constant coefficient C is 1 or 1−α^c, nonzero since |α|<1, with −log |C| ≪_R 1+E h(α) by the height inequality at this embedding.

Each complex root β of Q has degree ≤RL over Q and h(β)≪_L 1+E h(α). Indeed multiply all coefficients by α^E to make the powers nonnegative through 2E. At each place their maximum is bounded by max(1,|α|)^(2E) times 4 at infinity and 1 otherwise, in unweighted absolute values. Divide by the actual leading coefficient and apply the local root bound (extra factor 2 at infinity). The product formula cancels the leading coefficient in the height sum. This covers any cancellations lowering the degree. All roots are nonzero.

Now use [Bugeaud–Mignotte–Siksek, Theorem 9.4, p. 16](https://arxiv.org/pdf/math/0403046#page=16), the **complex** version of Matveev's estimate, on each factor of

    Q(α^m)=C ∏_β (1−α^m β^(−1)).

The field Q(α,β) has degree ≤RL, the exponents are m,−1, and no factor vanishes. The modified logarithmic heights are O_{R,L}(1+h(α)) and O_{R,L}(1+E h(α)), respectively, since the principal argument is bounded and the absolute log modulus is controlled by degree times height. If β=1 the second logarithm may simply be omitted. With at most L roots counted with multiplicity, this gives

    −log|g(α)| ≪_{R,L} log(2d) (1+h(α)) (1+E h(α)).

The displayed upper estimate on |g(α)| proves the claim. The constants from the logarithm theorem are very large. Bounded d, including the genuine hits 19 and 52, is outside the asymptotic assertion. This does not contradict the [smooth false positives](lit-smooth.md), which have a much wider real error and exponentially large relation coefficients.
