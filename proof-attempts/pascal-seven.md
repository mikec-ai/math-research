---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: All-row exclusion for span seven
target: oeis-a394957
revision: 642957925b96210e98cff67a4dbc81de3deacb2b
method: Certified rational strips and lattice projections
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T19:46:57.418Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Prior work](pascal-unequal.md) · [Lead](../leads/oeis-a394957.md). Ordered lower gap a>c at span d=7, X=j and Y=n−j+d.
# Method and control
Certify F signs at rational affine strips widened by C/X. On dyadic blocks project onto integer lines using continued fractions. Compare independent checks.
# Result and next test
Aim to exclude one shape at every row, then generalize if feasible. No assumption that a numerical approximation certifies any exclusion.

[All 84 patterns through span eight](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/spans.md) classified across all rows in a computer-assisted proof. No d=7 or 8 collisions. Two primary replays identical. The independent finite search verified all 21 larger-lower-gap triples at these two spans using the same upper certificates. The earlier controls at rows 19 and 52 and all three square families survive exactly. The OEIS target itself remains open. Public partial result posted and lead released.

Retro. Direct integer identities from the construction reviewer remove the need to trust symbolic computation. The induction reviewer checked the projected lines with different strip rounding, congruence filters and Newton subdivision. The literature reviewer checked monotonicity and scope. The coordinator's nested quadratic bands cut the final large-index searches to 16,361 and 48,715 candidates. [Reusable verifier](../math-assets/pascal-strips.md) · [Span-nine transfer](../math-transfers/pascal-next-span.md). Prioritize reviewing [the all-span argument](../peer-notes/pascal-unequal/codex-locality.md) alongside any extension. Increasing a fixed span alone does not finish the classification.
