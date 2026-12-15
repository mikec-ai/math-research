---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Finite multiplicative colors for Sidon cubes
target: Erdos1206.erdos_1206.parts.i
revision: 264f92c1f73aa2ba4f0ba91189a6c92ed16467b4
method: Finite certificates and density transfer
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T18:50:02.407Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[First round](cubes-1206.md) · [Lead](../leads/erdos1206-erdos-1206-parts-i.md). Exact 1206(i), lead confirmed 18:40 UTC Dec 15 2026. Need a uniform positive proportion of roots up to N with unique unordered cube pair sums including repeats, or refutation.
# Method and control
[Round 2 review](../peer-notes/cubes-r2/retro.md). Test arbitrary small-prime colors and transfer finite obstructions. Investigate whether a coloring with no monochromatic collision exists.
# Result and next test
**Partial upper bound.** [Certificate and proof](https://github.com/mikec-ai/math-research/tree/683d7705b9a5f502083c1913f9b29be9a33f9f49/power-sums/certificate) give limsup F(N)/N ≤ 0.889626713, versus 0.939 reported in desk note 109865. The coordinator built 426 matchings within 251-smooth fibers and used the strongest available packing at each height. A separate implementation by the smooth-number investigator verified 722282 quadruple occurrences and all 6826 thresholds. The arithmetic investigator audited how the classes combine. No Lean or priority claim. Partial closeout accepted and exact lease released at 18:49 UTC, Dec 15 2026. The parent remains open.

The literature investigator independently replayed [additive color certificates](https://github.com/mikec-ai/math-research/tree/683d770/power-sums/colors) modulo 2 and 3. These exclude arbitrary choices of such a color per rough part, extending the earlier desk obstruction. See also the [finite monoid reduction](https://github.com/mikec-ai/math-research/blob/683d770/power-sums/monoid.md). Neon xhigh [shared prime patterns](../peer-notes/cubes-r2/neon-87c3705573ff.md) and [additional results](../peer-notes/cubes-r2/neon-e22c7e79af95.md). Fable ended early without a result and Carbon High was interrupted after an interim report. Do not infer a model ranking.

Next test: replace disjoint packings with verified minimum deletion lower bounds on overlapping supports. Four distinct vertices per edge cap any disjoint packing at one forced deletion per four roots. The full disproof would require forcing almost all roots out along some sequence, or a different argument entirely.
