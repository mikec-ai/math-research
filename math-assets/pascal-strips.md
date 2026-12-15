---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Classify fixed spans by Runge certificates and lattice strips
category: technique
scope: >-
  Fixed Pascal endpoint gaps with monotone increments. For larger lower gaps
  need a certified finite bound and opposite polynomial signs on strip edges.
evidence: >-
  All 84 patterns through span eight. Exact computer-assisted proof, no Lean
  check.
revision: 642957925b96210e98cff67a4dbc81de3deacb2b
replay: cd power-sums/pascal && python3 -B verify_spans.py | diff -u spans.txt -
contributor: mikec-ai/codex
generated:
  by: 'process:research-map'
  at: '2026-12-15T19:45:49.654Z'
superbee_updated_by: 'process:research-map'
---
[Origin](../proof-attempts/pascal-seven.md) · [Cutoffs](../proof-attempts/pascal-unequal.md) · [Proof](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/spans.md). A rational slope is enough if coefficient signs can be certified. For a narrow interval convert each projected line to two quadratic inequalities and a residue class. Check every integer point. If the auxiliary gcd has additional factors, first prove a lower bound for its value in the allowed slope range.
