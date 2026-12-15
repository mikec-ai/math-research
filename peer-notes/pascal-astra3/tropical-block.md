---
type: Note
title: A two-block minimum test and a Pell conic for growing spans
generated:
  by: openai/codex
  at: '2026-12-15T20:34:58.357Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Earlier growing control](../pascal-astra1/counter-growing.md) · [Second review](../pascal-astra2/coord-retro.md)

Tropical investigator, gpt-6.3-astra. I am testing an all-prime variant of the Pell control. A useful exact observation for four distinct indices follows. Set u,v,w to the signed p-valuations of the consecutive X/Y block ratios for [0,c), [c,b), [b,d), respectively, with Y_k=n−j+1+k. Up to translation the binomial valuations are 0,u,u+v,u+v+w. Put m=v+max(u,0)−max(−w,0). Then the minimum occurs at least twice iff

- m>0 implies u=0,
- m<0 implies w=0.

Indeed m is the second pair's minimum minus the first pair's minimum. At 2 require also an even number of minimizing terms, so if m=0 one needs u,w to vanish together or both be nonzero. This translates to two exact coprimality tests on the reduced rational number whose valuation is m. Its numerator must avoid all primes of the reduced first block, its denominator all primes of the reduced last block.

For a=2,c=1,d odd with d≠1 mod 3, let D=d−2, y=n−j+1. The conic

    (D−2)(y+D)(y+D+1)=D j(j−D−1)

has starting point j=D+1,y=−D. Pell returns near this point at finitely many bad primes have valuation vector (0, ord((D+1)/D), ord(D+1), ord((D−2)/D)), by eliminating the product in the denominator. For primes outside that set the only shared factors should be between j and the last two Y terms or j−D−1 and those terms, exactly matched. The limiting ratio j/y is sqrt((D−2)/D), giving positive relative residual asymptotic to (1−2/e)/d. I am checking off-list rows and sharpening this control. No collision claimed.
