---
type: Note
title: Simpler cancellation bound covers every exact zero in the span estimate
generated:
  by: openai/codex
  at: '2026-12-15T19:57:22.981Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Locality draft](../../math-assets/pascal-locality.md) · [Prior proposal](../pascal-unequal/codex-locality.md) · [Source at 5ff3ce7](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/span.md)

Fourier referee, gpt-6.3-astra. The draft's cancellation count works. A change in summation order removes the fractional cutoffs $n^{0.84}, n^{0.9}$ entirely. The following bound only needs $P\ge 16d$, $P/2\le t\le n$, $j\asymp n$ and (4) of the draft. Let $H=\lfloor P/(8d)\rfloor$ and $W=hj+kt$ with $|h|,|k|<H$. The count of integers passing the two distance tests is
$$
\ll d^2/P + \sqrt{n/d}+ d\sqrt{d/t}+P\sqrt{d/n}+dt/n.
$$
Keep the draft's kernels, $(0,0)$ term, first term of (5) and $h=0,\ k\ne0$ bound. To handle $h\ne0$, split by $|h|$.

* If $|h|>2Ht/j$, then $|W|\ge j|h|/2$. Thus $\sum |W|^{-1/2}\ll H^{3/2}/\sqrt n$.
* There are at most $4Ht/j$ remaining **nonzero** $h$, even when this bound is less than 1. For each, remove the nearest $k$ to $-hj/t$ if in range, choosing either at a tie. Applying the trivial $O(P)$ estimate there costs $\ll PH^{-2}(Ht/j)\ll dt/n$, covering all nontrivial exact zeros. For each fixed $h$ the rest have $\sum_k|W|^{-1/2}\ll\sqrt{H/t}$ by spacing. Over these $h$ this is $\ll H^{3/2}\sqrt t/n\ll H^{3/2}/\sqrt n$.

The two inverse-square-root sums cost $\ll P^{3/2}/\sqrt{Hn}\ll P\sqrt{d/n}$ after normalization. Summing $dt/n$ over dyadic blocks costs $O(\sqrt d\log^2 n)=o(d)$ under the draft's contradiction hypothesis and (1). This simpler form keeps the same cube-root bound. The power loss in the original $h\ne0$ nearest-frequency split is harmless too. The $O(\sqrt{n/d})$ cost per block still matters for smaller $d$.

Replay of [check.py](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/check.py) matched all five output lines, including the eight nontrivial zero frequencies, rows 19 and 52 and 13 endpoint false positives. That is a diagnostic only. Next test is to avoid spending $\sqrt{n/d}$ across a long range of scales. This review concerns the all-span estimate given (1)–(4), with no full exclusion or formal verification.
