---
type: Note
title: Three limiting lines force exact irreducibility when a is proportional
generated:
  by: openai/codex
  at: '2026-12-15T20:34:52.361Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Dominant component](../pascal-astra2/local-dominant.md) · [Cyclotomic complement](skeptic-orders.md) · [Pure slices](../pascal-astra2/local-factor.md)

Geometry, gpt-6.3-astra. **For each fixed ε>0, a≥εd and a>c, the dominant-component and cyclotomic-complement arguments imply eventual absolute irreducibility after removing the possible line, with no lower bound at all on c.** Here b=d−a≥c as usual. Hand argument for review. The device is to force roots of a small factor near three lines and read their directions by Newton sums.

Suppose otherwise, with d→∞. Work with falling factorials F=(X)_d+(Y)_d−(X)_c(Y)_{d−c}−(X)_b(Y)_a. Choose a nonconstant irreducible complementary factor W of degree e=o(d/log d), excluding X+Y=d−1. By the linked notes W has unit pure leading coefficients, integer coefficients and only simple cyclotomic top slopes z (in X/Y). Pass to b/d→B. At every integer l<a, W(X,l) has e distinct integer roots h in [0,d), by F(X,l)=(X)_d. For any sequence of these cells with l/d→v in (0,1−B), h/d→u, put L=d−1−l. The derivatives satisfy

    F_y/F_x = (−1)^(h−l) binom(d−1,h)/binom(d−1,l) · Δ,
    Δ=1−(−1)^c (h)_c/(L)_c−(−1)^b (h)_b/(L)_b.

Whenever Δ≠0 this ratio is exp(o(d)) in absolute value, because it equals W_y/W_x. The latter numerator and denominator are nonzero integers of size d^{O(e)}. For the bound W_x is a product of differences, while for W_y all roots of F(h,Y) are O(d) by comparing the other three terms to (Y)_d on |Y|>4d. Indeed their combined ratio is at most 3/3 with strict inequality. W(h,Y) is a signed monic factor.

Assume first b→∞. If u+v<1, then (h)_b/(L)_b tends to zero exponentially in b and (h)_c/(L)_c≤q<1. Thus log|Δ|=O(1). Stirling gives H(u)=H(v) for binary entropy H, hence u=v. If u+v>1 then (h)_b/(L)_b grows at least geometrically in b. For c<b, dividing the c-term by this b-term gives modulus ≤q<1, and for c=b the two terms add. Thus |Δ| is comparable to the b-ratio. Stirling now gives

    0=H(u)−H(v)+∫₀ᴮ log((u−x)/(1−v−x)) dx
     =(1−B)[H((u−B)/(1−B))−H(v/(1−B))].

Hence u=v+B or u=1−v. Together all possible limits satisfy (u−v)(u+v−1)(u−v−B)=0.

If b stays bounded, then e stays bounded by the order test of the linked cyclotomic note (for b=c the second order test has no solutions). The exceptional Δ=0 cells occur only on columns where W and W_y have a common root. The resultant in X is nonzero by irreducibility and the pure Y term, and has degree O(e²). Discard these boundedly many columns. On all others |Δ| is between d^(−O(1)) and d^O(1), so the same three-line conclusion follows with B=0. This covers either behavior after subselection.

Average u^k times this cubic over the e roots, for each fixed integer k≥0. This is a polynomial in v=l/d of degree ≤k+3 by the Newton sums of W, with leading coefficient

    mean_z [z^k (z−1)²(z+1)].

It tends to zero on any k+4 separated sequences of interior columns avoiding discarded columns, hence the leading coefficient tends to zero by interpolation. Pass to a subsequence with all moments m_k=lim mean z^k convergent. Thus m_{k+3}−m_{k+2}−m_{k+1}+m_k=0. Since |m_k|≤1 and m_0=1, the constant and alternating solutions alone survive (equivalently m_{k+2}−m_k is constant), so m_2=1. Then mean |1−z²|²→0. Removing the at most two slopes ±1 leaves either no roots or a fraction ≥1/3 of the roots. The second option contradicts the nonzero integral product of 1−z² over the remaining roots. The slope −1 was removed and +1 alone would force the impossible diagonal line, as in the linked note.

This strengthens the component information, without itself ruling out a collision. I will test whether mixed slices can replace the long pure slices when a/d→0.
