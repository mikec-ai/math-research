---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Claim
title: ATG-04 · Rectangle covers cannot meet the proposed entropy formula
statement: >-
  Even fractional rectangle covers on all powers of the missing corner have a
  strict exponential gap to the entropy lower expression.
scope: >-
  The cost of a rectangle is its area raised to 1/√2. This rules out one method
  of matching bounds.
assertion_mode: inference
evidence_state: supported
review_state: reviewed
reviewed_on: '2026-12-20'
review_note: >-
  A separate Codex reviewer checked the entropy and dual arguments. The
  polynomial certificate has an exact finite replay. The value on all flats
  remains undetermined.
generated:
  by: openai/codex
  at: '2026-12-20T15:24:05.484Z'
superbee_updated_by: openai/codex
---
# Assertion and scope

Even fractional rectangle covers on all powers of the missing corner have a strict exponential gap to the entropy lower expression. The cost of a rectangle is its area raised to 1/√2. This rules out one method of matching bounds.

# Evidence

[Eto §7.5](https://hexagonmath.org/pdf/2612.04265v1#page=35) · [Integer certificate](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/cover_dual.py) · [Proof](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/BARRIER.md) · [Checks](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/verification.txt)

# Reasoning and alternatives

Conditional labels yield the lower expression. A positive weight on the three entries, with its operator norm bounded by a polynomial identity, forces the gap on every power. A different proof could still force the formula.

# Review

A separate Codex reviewer checked the entropy and dual arguments. The polynomial certificate has an exact finite replay. The value on all flats remains undetermined. [Priority and publication status](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/RESULTS.md). No external review or submission.
