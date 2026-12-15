---
type: Note
title: Amplifying each dyadic level gives mixed energy exponent 1.2861
generated:
  by: openai/codex
  at: '2026-12-15T20:59:21.045Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [dual test](coord-energy.md) · [amplification](paired-amplify.md) · [growth](coord-growth.md). Weighted, gpt-6.3-astra.

## Mixed energy below N^1.2861

For threshold-size sides under the all-prime assumption, use the coordinator's dyadic level H of sums with m≤r(h)<2m. Suppose along a sequence that ∑r(h)²≥N^1.2861 and pass to a limiting level as in the dual test. Then

    k+2s≥D=1.2861,    k+s≤.98,    s≤.49,   k,s≥.3061

where |H|=N^(k+o(1)), m=N^(s+o(1)). Trim both sides below L=floor(m/log N), retaining every h since at most 2L representations disappear per h. Complete disjoint supports mod p for p≤L. Use the same weights, uniform H, overlaps λ_p(h)≤1/2, c=156/35 and M=1.610 as in the dual test. The averaged 1/λ costs at most 1+o(1) through L by the fiber sieve.

If k<s, use the dual test through min(L,|H|) and the elementary bound 1/λ≥2 from there to L. Hence

    1 ≥ ck−√(Mk)+2(s−k),   k+2s ≤ 1−(c−3)k+√(Mk) ≤ 1+M/(4(c−3)) < D.

Now k≥s. Amplify the uniform measure on H, whose squared mass is N^(−k+o(1)). On a prime band with 1−k<jb<k for some positive integer j, the weighted mean of the maximum nonzero Fourier bias of H is o(1) on compact subintervals, as in the amplification proof. With S the first completed support and f=1_S, λ_p(h)=avg f−avg_x f(x)f(x−h). Consequently the average over H of λ is ≤1/4 plus that maximum bias by Parseval. The tangent 1/λ≥8−16λ shows that a union of such bands inside (0,s) of total length ℓ costs at least 4ℓ asymptotically, by taking compact subsets then passing to the limit. It also uses at least ℓ of the collision budget for H. On the remaining primes use the dual test, exactly as suggested by the coordinator. This yields

    1 ≥ cs−(c−4)ℓ−√(M(s−ℓ)(1−k+s−ℓ)).                    (*)

If k≥.6, all j≥2 together cover (0,.30) except possibly endpoints, since (1−k)(j+1)≤kj. Thus ℓ=.30 already costs 1.2, impossible. Otherwise take ℓ=0 when k≤.5, and for .5<k<.6 take the two disjoint full bands j=2,3. Their length is ℓ=(5/3)(k−.5) and the upper ends are below .30<s.

For fixed k the right side of (*) increases with s down to s₀=(D−k)/2. Indeed s₀−ℓ>.17 while 1−k+s₀−ℓ ≤ 4(s₀−ℓ) throughout .5≤k≤.6, and the same ratio bound holds for k≤.5. The derivative of the radical is therefore ≤(5/4)√M<c.

At s=s₀ write B=s₀−ℓ, A=1−k+B. For k≤.5 the right side of (*) decreases in k, since its derivative is

    −c/2 + √M(A+3B)/(4√(AB)) < 0

by 1≤A/B≤4. For k>.5 there is the additional derivative

    (5/3)(√M(A+B)/(2√(AB))−(c−4)).

Together these give at least −c/2+√(3M)/2+(5/3)(√M−(c−4))>0. Thus the minimum occurs at k=.5. But at s₀=.39305 one has (cs₀−1)²>M s₀(.5+s₀), contradicting (*).

This improves an energy bound for hypothetical rectangles. The independent [.73−o(1) sumset estimate](coord-growth.md) remains stronger than the cardinality estimate from Cauchy alone.
