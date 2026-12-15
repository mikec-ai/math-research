---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: One-third sharpness at cubic scale
target: us-241
revision: c2e79ab22df1396659f2a7fd09316e49fcfb091c
method: >-
  Combine a three-letter collision with a separate residue class of Bose–Chowla
  letters. Keep both outside bounds and check the exact threshold.
outcome: checked
replay: Read third-sharp.md and run python3 -B unique-sums/tests/third_sharp.py
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:21:16.124Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Combine a three-letter collision with a separate residue class of Bose–Chowla letters. Keep both outside bounds and check the exact threshold.

# Result and next test

For size at least p/8 the first excess can be one third of the span with both outside bounds. The only positive excesses are 2 and 1 at one and two thirds of the span. Size below p. The oversized case is unresolved. The independent protected-gap construction covers shorter windows.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-third-window.md)

[observed result](../research-observations/us-third-sharp.md)
