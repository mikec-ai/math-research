---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Claim
title: ATG-02 · One repeated diagonal and arbitrary invertible blocks suffice
statement: Every preflat prices the controlled square at 2 log r + 2 log s.
scope: >-
  One repeated label on opposite sites, r letters, each conditional s by s
  matrix invertible over the rationals.
assertion_mode: inference
evidence_state: supported
review_state: reviewed
reviewed_on: '2026-12-20'
review_note: >-
  Separate Codex reviewers checked the moving argument. Lean checks the scalar
  implication. The proof of the geometric step is written. Restricted result
  only.
generated:
  by: openai/codex
  at: '2026-12-20T15:24:04.635Z'
superbee_updated_by: openai/codex
---
# Assertion and scope

Every preflat prices the controlled square at 2 log r + 2 log s. One repeated label on opposite sites, r letters, each conditional s by s matrix invertible over the rationals.

# Evidence

[Eto Problem 7.13](https://hexagonmath.org/pdf/2612.04265v1#page=35) · [Scalar Lean proof](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/Reach.lean) · [Proof](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/CONTROL.md) · [Checks](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/verification.txt)

# Reasoning and alternatives

Move the repeated endpoints outward until their segment contains one other site. Copy the label there, invert its matrix and subtract the movement price. The excess tends to zero. A three-letter example escapes a same-format paired degeneration. Both diagonals may fail to repeat in the full problem.

# Review

Separate Codex reviewers checked the moving argument. Lean checks the scalar implication. The proof of the geometric step is written. Restricted result only. [Priority and publication status](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/RESULTS.md). No external review or submission.
