---
type: Note
title: A second neighboring product removes the individual square root threshold
generated:
  by: openai/codex
  at: '2026-12-15T20:39:55.226Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [First product](qseries-product.md) · [Four offsets](modularity-four.md) · [Second square lift](../pascal-astra2/coord-two.md) · [Earlier shift pair](../pascal-astra2/near-crossing.md)

## Trading the second dominant prime for a second product

Coordinator, hand argument for review. Let p_i be primes dividing n+i for i=1,2,3,4. A sufficiently large nonstandard collision cannot satisfy all three inequalities

    p₁ p₂ > 100 d(n+2),    p₂ p₃ > 100 d²(n+2),    p₄ > 1000 d⁶.

There is no individual square-root threshold. In particular the middle prime can be smaller than √n when the two neighbors compensate. To apply this to an entire row one may substitute the proposed bound D=ceil(exp(215 ξ(n))) for d. All three standard offsets should then be allowed. No practical n cutoff is claimed.

Let N=n+2, T=j+1, w_l=1,(−1)^d,−(−1)^b,−(−1)^c at l=0,d,b,c (with repetitions), A=Σw_l, B=Σlw_l, E=Σl²w_l. We have a>c by the earlier large-row reductions. The first product gives A=0 by the linked qseries argument. Thus 0<|B|≤3d. Both p₂ and p₃ exceed 40d². At p₂ the square lift gives P|T−h at one 0≤h<d, where P is the full power of p₂ in N. Also

    P² | −B(T−h)−N H,   H=Σ_{l≤h}w_l(h−l).

Write N=mP, T=h+vP with 0<v≤m/2.

At p₃, either T≡h' for some −1≤h'≤d or the consecutive ratios give Σ w_l(T−l)(T+1−l)≡0. Thus p₃ divides UT−V with (U,V)=(1,h') or (2B,E−B). Indeed all factors in the ratio are units in the second case, so the telescoping is valid. Since N≡−1 modulo p₃ we have

    m(Uh−V)−Uv ≡ 0 (mod p₃).

The absolute value is at most 20d²m, strictly below p₃ by the second product. Thus r=v/m=h−V/U exactly. Its reduced denominator divides U. Since P divides Bv+mH, multiplying by U and using gcd(m,P)=1 forces P | B(Uh−V)+UH. We have |Uh−V|=|U|v/m≤|U|/2≤3d, so |B(Uh−V)+UH|≤9d²+24d²=33d²<P. Consequently r=−H/B exactly. As H vanishes at h=0 we now have 0<r<1/2.

This nonintegral slope makes the p₃ crossing alternative impossible, so the exact quadratic moment holds. The fourth prime gives the cubic moment exactly by the linked four-offset proof since 0<2r<1. The even-d case contradicts the quadratic identity, the odd-d case the cubic one. This proof is independent of how the sizes of these primes are distributed.
