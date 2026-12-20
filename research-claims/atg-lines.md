---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Claim
title: ATG-03 · Exact range over averages of preflats on lines
statement: >-
  The attainable interval on the missing corner is approximately 3.4739837992 to
  3.5137533236 bits.
scope: >-
  Positive measurable mixtures of line preflats pulled back from the plane with
  integrated Euclidean wire law.
assertion_mode: inference
evidence_state: supported
review_state: reviewed
reviewed_on: '2026-12-20'
review_note: >-
  Two Codex reviewers checked the projection approach. Endpoint formulas are
  written proofs. Numerical agreement is partial evidence. The exact question on
  all flats remains open.
generated:
  by: openai/codex
  at: '2026-12-20T15:24:05.059Z'
superbee_updated_by: openai/codex
---
# Assertion and scope

The attainable interval on the missing corner is approximately 3.4739837992 to 3.5137533236 bits. Positive measurable mixtures of line preflats pulled back from the plane with integrated Euclidean wire law.

# Evidence

[Eto B.3](https://hexagonmath.org/pdf/2612.04265v1#page=52) · [Numerical replay](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/line_prices.py) · [Proof](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/LINES.md) · [Checks](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/verification.txt)

# Reasoning and alternatives

Integrate the sharp ordered-line bounds against the forced distribution of directions. A direct sum of two wires rules out every flat in this class. This gives a finite Green 31 test via equality of degree lists.

# Review

Two Codex reviewers checked the projection approach. Endpoint formulas are written proofs. Numerical agreement is partial evidence. The exact question on all flats remains open. [Priority and publication status](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/RESULTS.md). No external review or submission.
