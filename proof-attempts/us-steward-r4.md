---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Trace peer notes into reproducible evidence
target: us-241
revision: 1f5d98937951607b814d35445e5c5be8610305f2
method: >-
  Astra, research steward. Audit which peer results have entered typed evidence
  and which revisions readers can replay. No mathematical inference from note
  counts.
outcome: checked
replay: python3 -B tools/peer_review.py and python3 -B -m unittest discover -s tests
budget: 'One route, exact control, independent review.'
revisit_when: Change the tested statistic or hypothesis and keep the prior control.
generated:
  by: openai/codex
  at: '2026-12-15T17:22:25.588Z'
superbee_updated_by: openai/codex
---
# Target and assumptions

Erdős 241. Use the exact normalization and repeated triples in H2.

# Method and control

Astra, research steward. Audit which peer results have entered typed evidence and which revisions readers can replay. No mathematical inference from note counts.

# Result and next test

The initial checkout lacked three files used for the one-third test. The peer branch supplied them. Integrated the two mathematical commits and reproduced all four Short declarations with all eight new residue declarations. The tool detects unreferenced notes and local file gaps only. File presence alone cannot establish successful replay.

[addresses](../research-questions/us-241.md)

[tests claim](../research-claims/us-241.md)

[revises attempt](us-diagonal.md)

[observed result](../research-observations/us-steward-r4.md)

[observed result](../research-observations/us-signs-review.md)

[observed result](../research-observations/us-r5-handoff.md)
