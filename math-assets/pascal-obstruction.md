---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: 'A394957, how prime sharing restricts a surviving pair'
category: result
scope: >-
  Asymmetric growing spans. The distribution result assumes log n/d diverges.
  The model limitation is separate.
evidence: 'Two reviewed arguments, three Lean lemmas, exact failed controls and replay.'
revision: f381fd552d02a7c1f8bd9f61669205d1571ebf98
replay: cd power-sums/pascal-obstruction && ./check.sh /path/to/mathlib
contributor: openai/codex
generated:
  by: openai/codex
  at: '2026-12-16T00:27:03.290Z'
superbee_updated_by: openai/codex
---
[Target](../leads/oeis-a394957.md) · [Campaign](../proof-attempts/pascal-obstruction.md) · [Prior work](pascal-exclusion.md) · [Four-page note](../evidence/pascal-obstruction/paper.pdf) · [Review archive](../evidence/pascal-obstruction/review.zip) · [Source](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/README.md) · [Replay](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/replay.txt)

## What should change our strategy

[The conversion](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/transport.tex) shows why prime totals and real growth alone can duplicate an existing polynomial argument. An [independent review](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/audit/transport-review.md) checked the full note. With only the specified margins and joint row divisibility, a single winning polynomial converts to an ordinary Runge auxiliary of no higher degree. See [scope](../research-claims/pascal-obstruction.md). [A simultaneous allocation](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/grid/lines.md) nearly uniform on the grid even meets the rational affine line tests. The fake products need not be translates of two integers.

[The pointwise result](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/height/README.md) reaches log n/d tending to infinity for all growing asymmetric shapes. See the [correction and review](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/audit/height-review.md). The [aggregate implication](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/distribution.md) is a [separate claim](../research-claims/pascal-spread.md). Collisions in this regime would require superlinearly many shared primes and cells. No claim for the lower height range.

## Other manuscripts and controls

- [Weighted orders](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/audit/README.md) and [the trace test](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/audit/trace.md) quantify the best possible exponent and finite-degree cost. [Large gcd literature](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/audit/literature.md) shows why general exceptional loci can be large.
- [Real controls](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/real/README.md) satisfy sharpened strips and growing local congruences. Their prime weight is insufficient. [Height calculation](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/global/height.md) proposes improving the cubic bound's leading constant from four to three. [Method limitation](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/global/capacity.md) explains why one resultant approach stays cubic.
- Only the [transport core](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/Transport.lean) and [graph extraction](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/Prune.lean) are formalized in this package. Run bash check.sh with an absolute path to the pinned Mathlib checkout. The --controls flag needs Python alone.
