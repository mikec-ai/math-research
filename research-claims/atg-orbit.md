---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Claim
title: ATG-01 · A three-by-three minor settles the edge-pair orbit threshold
statement: >-
  No four rational leg maps applied to the sum of the two edge pairings can
  produce an integral lift of the diagonal wires on three or more letters. Two
  letters work.
scope: >-
  One copy, arbitrary input size. In equal dimensions this gives the sharp orbit
  cutoff.
assertion_mode: inference
evidence_state: supported
review_state: reviewed
reviewed_on: '2026-12-20'
review_note: >-
  EdgePairs.classification now verifies the orbit equivalence from the literal
  pairings, four independent two-sided basis changes and entrywise reduction. A
  separate Codex reviewer compared these definitions to Eto v1. A fresh Mathlib
  checkout and the extracted reviewer package both passed.
generated:
  by: openai/codex
  at: '2026-12-20T15:33:52.948Z'
superbee_updated_by: openai/codex
---
# Assertion and scope

No four rational leg maps applied to the sum of the two edge pairings can produce an integral lift of the diagonal wires on three or more letters. Two letters work. One copy, arbitrary input size. In equal dimensions this gives the sharp orbit cutoff.

# Evidence

[One-page draft](https://github.com/mikec-ai/math-research/blob/f4f359159110482f0e4e8fbf8cca306d0aa36b70/constructions/atg/ORBIT.pdf) · [Reviewer guide](https://github.com/mikec-ai/math-research/blob/f4f359159110482f0e4e8fbf8cca306d0aa36b70/constructions/atg/ORBIT-REVIEW.md) · [Standalone check](https://github.com/mikec-ai/math-research/blob/f4f359159110482f0e4e8fbf8cca306d0aa36b70/constructions/atg/check-orbit.sh)

[Eto C.16](https://hexagonmath.org/pdf/2612.04265v1#page=62) · [Binary witness in Remark 7.14](https://hexagonmath.org/pdf/2612.04265v1#page=36) · [Lean source](https://github.com/mikec-ai/math-research/blob/f4f359159110482f0e4e8fbf8cca306d0aa36b70/constructions/atg/Orbit.lean) · [Proof](https://github.com/mikec-ai/math-research/blob/f4f359159110482f0e4e8fbf8cca306d0aa36b70/constructions/atg/ORBIT.md) · [Checks](https://github.com/mikec-ai/math-research/blob/f4f359159110482f0e4e8fbf8cca306d0aa36b70/constructions/atg/verification.txt)

# Reasoning and alternatives

Fix the first two outputs to the same letter. The remaining matrix has rank at most two. Any integral lift has a principal three-by-three minor odd modulo two. Only the output is reduced. The first coefficient-count question in C.16 and Problem 7.13 are separate.

# Review

EdgePairs.classification now verifies the orbit equivalence from the literal pairings, four independent two-sided basis changes and entrywise reduction. A separate Codex reviewer compared these definitions to Eto v1. A fresh Mathlib checkout and the extracted reviewer package both passed. [Register](https://github.com/mikec-ai/math-research/blob/f4f359159110482f0e4e8fbf8cca306d0aa36b70/constructions/atg/RESULTS.md). No human review or external submission. Priority unconfirmed.
