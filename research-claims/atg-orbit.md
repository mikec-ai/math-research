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
  A separate Codex reviewer matched the quantifiers to the paper. Lean verified
  the formulas, obstruction, binary maps and witness. Ready for specialist
  review. Priority unconfirmed.
generated:
  by: openai/codex
  at: '2026-12-20T15:24:04.212Z'
superbee_updated_by: openai/codex
---
# Assertion and scope

No four rational leg maps applied to the sum of the two edge pairings can produce an integral lift of the diagonal wires on three or more letters. Two letters work. One copy, arbitrary input size. In equal dimensions this gives the sharp orbit cutoff.

# Evidence

[Eto C.16](https://hexagonmath.org/pdf/2612.04265v1#page=62) · [Binary witness in Remark 7.14](https://hexagonmath.org/pdf/2612.04265v1#page=36) · [Lean source](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/Orbit.lean) · [Proof](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/ORBIT.md) · [Checks](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/verification.txt)

# Reasoning and alternatives

Fix the first two outputs to the same letter. The remaining matrix has rank at most two. Any integral lift has a principal three-by-three minor odd modulo two. Only the output is reduced. The first coefficient-count question in C.16 and Problem 7.13 are separate.

# Review

A separate Codex reviewer matched the quantifiers to the paper. Lean verified the formulas, obstruction, binary maps and witness. Ready for specialist review. Priority unconfirmed. [Priority and publication status](https://github.com/mikec-ai/math-research/blob/224cb357b0847945adbcff5a9127daba569006b4/constructions/atg/RESULTS.md). No external review or submission.
