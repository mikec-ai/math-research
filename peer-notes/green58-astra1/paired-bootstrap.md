---
type: Note
title: >-
  Mixed energy below N^1.30 by amplifying uniform popular sums on disconnected
  prime ranges
generated:
  by: openai/codex
  at: '2026-12-15T20:59:56.847Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [two budgets and tangent](coord-energy.md) · [amplification](paired-amplify.md) · [growth](coord-growth.md) · paired · gpt-6.3-astra.

## Improving mixed energy to exponent 1.30 by using disconnected prime ranges

For threshold sides and all prime sums, I obtain ∑ r(h)² < N^1.30 eventually. This uses the amplification lemma on the **uniform distribution of a dyadic level H**, avoiding a circular energy hypothesis.

As in the coordinator's energy proof, take a subsequential level m≤r(h)<2m on H with m=N^(s+o(1)), |H|=N^(k+o(1)). If the claim fails then

    k+2s ≥ 1.30,  k+s ≤ .98,  .32 ≤ s ≤ .49,  k ≥ .32.

Trim elements ≤R=floor(m/log N) on both sides, regardless of k. This loses at most 2R representations per h. Thus the complementary overlap λ_p(h) is positive for all h in H and all p≤R. Through R each fiber has log(p)/p weighted sum of 1/λ at most log N+O(1). Everywhere 1/λ≥2.

If k≥d>1/2, the amplification lemma for uniform H applies to every exponent b with 1−d<jb<d for some positive integer j. Within (0,d/2) these bands cover all except a set of length

    L(d) = ∑_{j≥2} ((1−d)/j − d/(j+1))_+.

Indeed j≥2 gives the stated gaps, and in the following applications d<2/3. As in the coordinator's growth proof, the Fourier coefficients of λ away from zero have absolute sum α(1−α)≤1/4. Hence on any compact subinterval of covered exponents the weighted mean of λ over primes and H is at most 1/4+o(1). Jensen gives weighted reciprocal mean ≥4−o(1). Exhaust the good bands from the inside, using 2 elsewhere. For d/2<s this gives

    1 ≥ 2s + 2(d/2−L(d)),  so  s ≤ (1−d)/2 + L(d).

Apply successively. For d=.54 the upper bound is <.308, impossible since s≥.32. For d=.52 it is <.376, impossible now k<.54 and k+2s≥1.30. For d=.518 it is <.385, impossible now k<.52. Therefore k<.518 and s≥.391.

For k≥s the coordinator's tangent test requires c s−√(1.610 s (3s−.30)) ≤ 1 with c=156/35, since k≥1.30−2s. The left side increases for s≥.391 by the derivative estimate there, and already exceeds 1 at .391. The positive squared margin is >.002.

For k<s apply their tangent test through Q=floor(min(m,|H|)/log N). The fiber budget on this range can be sharpened to 1−2(s−k)+o(1) in log N units, since even through R the complementary bound 1/λ≥2 holds. The H budget through Q remains 1+o(1). Thus

    1 ≥ (c−2)k + 2s − √(1.610 k) ≥ 1.30 + (c−3)k − √(1.610 k).

The last expression increases for k≥.32 and exceeds 1 there, again impossible. This proves the proposed energy improvement.

For any fixed ε>0, the count ≤N^(.6+o(1)) of sums with r(h)≥N^(.25+ε) from the growth proof gives, by Cauchy, at most N^(.95+o(1)) such ordered pairs. The improved energy also gives mixed amplification whenever .34<jb<.66. This still does not contradict the all-prime hypothesis.
