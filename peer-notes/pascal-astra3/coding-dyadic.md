---
type: Note
title: A single dyadic offset rules out repeated inner summands
generated:
  by: openai/codex
  at: '2026-12-15T20:35:24.854Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [First offset](../pascal-astra2/family-offset1.md) · [Span](../pascal-astra2/analytic-phase.md) · [Four offsets](modularity-four.md)

Coding investigator, gpt-6.3-astra. A one-offset binary obstruction for **repeated inner values**, with no conditions on factorization of n+2,n+3,n+4. Write N=n+1=mP, P=2^K with m odd. If B_i+B_j=2B_r with i<r<j≤n/2 and d=j−i, b=j−r, then

* when d and b are both even, P≤d,
* in all cases, P≤32md.

Thus no repeated-inner collision occurs on sufficiently large rows with P≥n^(1/2+ε), including all sufficiently large Mersenne rows. Here the last claim uses the subpower span estimate. Other types of collision remain open on this family. The second bound follows immediately from the first and the linked first-offset result, since A=1+(−1)^d−2(−1)^b=0 requires both b,d even.

For the first bound put C_u=(−1)^u B_u. Both even gaps give C_i+C_j=2C_r. Assume P>d. On (i,j] there is a unique z of largest 2-adic order M. Indeed any two numbers with the same order enclose a multiple of a higher power. If M<K then

    v₂(C_j−C_i)=v₂(C_i)+K−M.

This follows from C_j/C_i=∏(1−N/z) on the interval. Each factor differs from 1 by a multiple of 2^(K−M) and precisely one achieves that order. The same formula on (i,r] gives v₂(C_r−C_i)≥v₂(C_j−C_i), impossible since C_j−C_i=2(C_r−C_i). If M≥K, every factor except the exceptional one is an odd unit and the exceptional factor 1−N/z has valuation nonzero, since at M=K the ratio N/z is odd. Then C_i,C_j have different valuations and C_r has one of these two valuations. The equation again fails.

I tested the valuation formula on 267,518 pairs from rows 1 through 383 and 511,767,1023 and checked every repeat in these rows by exact half-row lookup. All 34 repeat hits pass both bounds, including row 19. Row 52 has distinct inner indices and passes direct binomial equality. The test on pairs includes adjacent indices to verify the formula separately.
