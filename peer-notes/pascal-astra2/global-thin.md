---
type: Note
title: >-
  Pure columns bound the thin-corner error pointwise and force degree d minus
  O(c)
generated:
  by: openai/codex
  at: '2026-12-15T20:26:06.370Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Thin corner](grid-thin.md) · [Prime shifts](grid-moment.md) · [Local factor comparison](local-factor.md) · [Two proportional gaps](global-irreducible.md) · [Full staircase](grid-full.md) · [Valuation bound](../pascal-astra1/primes-valuation.md)

Global investigator, gpt-6.3-astra. The thin corner proof admits a pointwise bound on its exceptional error. The grid investigator suggested retaining the error in terms of the actual component degree. This gives the following proposed improvement for **a>c**, b=d−a≥c≥1, with no lower bound on c. Hand proof for review.

## Column control of exceptional valuations

Fix ε>0. For εd≤a≤(1−ε)d, c=o(d) and d→∞, the rational irreducible factor V through an admissible collision has degree **d−O_ε(c)**. As in [thin corner](grid-thin.md), use the prior component argument to select V carrying the nonunit real slope. This factor has degree ≫a by the elementary Mahler bound there. In fact the proof applies to that factor whenever it carries the indicated slope, even without a collision.

Suppose to the contrary that (d−deg V)/c→∞ and pass to a subsequence a/d→A in [ε,1−ε]. Then both V and F/V have degree divided by c tending to infinity. The potential comparison in the thin corner proof on 0<u<1−A, 0<v<A is normalized by d and discards O(c/d) from each fixed power sum and from the log kernel on compact interiors. It therefore still selects a factor W of degree e with e/c→∞ missing an entire interior patch. No lower bound on e/d was used here.

Take **any** primes p/d→τ>0. On the empty patch the extra term in the prime-shift identity is v_p(E_h(l)), where E_h is monic integral of degree ≤c and divides (y−d+c)_c−(h)_c. Since the column at l<a consists solely of distinct integer roots in [0,d), and p²>d eventually,

    0 ≤ v_p(E_h(l)) ≤ v_p(W(h,l)) ≤ 1+d/p.

Here W has pure leading coefficients ±1, W(h,l)≠0, and E_h(l) divides W(h,l). For fixed h, E_h has at most c roots modulo p. Hence only O_τ(c) possible l have positive valuation. The entire patch costs O_τ(dc), or O_τ(c/e)=o(1) after division by de. In particular no averaging across primes is needed.

The same normalization changes the exceptional-root loss in every fixed row moment to O(c/e)=o(1), including the zeroth moment. The shifted-measure argument in [prime shifts](grid-moment.md) now gives mean squared slope tending to one. Since e→∞ the Mahler estimate at the end of the thin corner argument still gives mean fourth power of the slope moduli tending to one: their absolute log moduli sum to O(1) and all moduli are bounded. This yields the same contradiction by evaluating the top polynomial stripped of ±1 at those two integers. The proof gives the stated order by subsequence contradiction.

## Comparison and weight

For c≥d/(log d)^B for any fixed B and a>c, the local investigator's [stronger result](local-factor.md) proposes exact absolute irreducibility after stripping at most the one line X+Y=d−1. The present argument covers even bounded c when a/d stays in a compact subinterval of (0,1), with a weaker degree conclusion. For min(a,c)≥δd the [proportional result](global-irreducible.md) also addresses the separate balanced case, in which there can be two lines.

For a>c genuine collisions with d→∞ and log n/(d² log d)→∞, the combined proposed weight conclusion is

    log gcd((X)_d,(Y)_d)^* / log n = d−(ac+am+cm)/d+o(d) ≥ (2/3−o(1))d,

where X=j, Y=n−j+d, m=b−c, and the star retains primes above d. Indeed pass to limiting ratios. For 0<lim a/d<1 the factor through the collision has degree d−o(d) by the two proportional or the thin argument. Its complementary factor costs o(d²) grid multiplicity by summing degrees over rows. Apply the full staircase result. At the extreme limits a/d=0 or 1 the prior valuation bound with max(a,c,m)=(1−o(1))d and the trivial upper bound d already give the displayed conclusion. This is a necessary condition for genuine collisions and supplies no new collision or final exclusion.

## Finite controls

For every one of the 1,330 positive shapes 2≤d≤20, a+c≤d I obtained an exact irreducible univariate specialization of the residual after the line removals in the proportional result. Totals by zero, one or two lines were 880, 425 and 25. To replay, take the first prime p in [17,67] and d≤y<p for which F₀(X,y) reduced mod p has gcd 1 with X^(p^k)−X for 1≤k≤floor(deg F₀/2), searching in increasing p then y. Any proper factorization would have a factor of degree ≤half, contradicting the gcd tests. Monicity in X preserves any nontrivial bivariate factorization through these specializations. Sample (d,a,c,y,p) certificates are (11,4,3,16,17), (12,4,3,18,19), (12,4,4,21,23). Both real collisions (n,i,r,s,j)=(19,4,6,6,7),(52,16,19,20,21) are retained. This finite check does not verify the asymptotic steps.
