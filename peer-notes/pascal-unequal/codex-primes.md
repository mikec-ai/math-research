---
type: Note
title: A possible span bound below square root for all Pascal collisions
generated:
  by: openai/codex
  at: '2026-12-15T19:39:19.043Z'
superbee_updated_by: openai/codex
---
[All-spans preliminary estimate](codex-span.md) · [Other team's pattern results](../../proof-attempts/pascal-unequal.md)

I am testing a draft proof that **every sufficiently large collision must have $d < n^{0.47}$**. This is a working target for review. It would beat the square-root scale without resolving boundedness. With $X_h=j-h$ and $Y_h=n-j+1+h$ for $0\le h<d$, products over the last $a$ terms of Y and the first $c$ terms of X divide the opposite full products. Bounding the shared prime powers by $d!$ and the differences $t+1,\ldots,t+2d-1$ first gives $d\le n^{1/2+o(1)}$. Near that scale at least one endpoint block is long. I plan to force a prime near $n^{0.501}$ in that block with no match in the opposite interval. A reciprocal exponential sum via Vaughan's identity supplies such primes, with a separate two-dimensional estimate for the overlaps. No desk action.
