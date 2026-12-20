---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Claim
title: ATG-10 · Weighted pairing classification
statement: >-
  In alphabet size at least three, both off-target coefficients of a primitive
  integer triple of pairings must vanish modulo the prescribed modulus, and this
  suffices.
scope: >-
  Every positive power with full-size grouped output. The general binary
  even-modulus case remains separate.
assertion_mode: inference
evidence_state: supported
review_state: reviewed
reviewed_on: '2026-12-20'
review_note: >-
  Independent internal mathematical review. Lean checks the block arithmetic and
  divisibility, without formalizing the full sector embedding.
generated:
  by: openai/codex
  at: '2026-12-20T16:32:23.199Z'
superbee_updated_by: openai/codex
---
# Assertion and scope

In alphabet size at least three, both off-target coefficients of a primitive integer triple of pairings must vanish modulo the prescribed modulus, and this suffices. Every positive power with full-size grouped output. The general binary even-modulus case remains separate.

# Evidence

[Eto, source problem](https://hexagonmath.org/pdf/2612.04265v1#page=62) · [Proof](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/WEIGHTED.md) · [Checks](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/verification.txt)

# Reasoning and alternatives

Use a mixed two-dimensional sector and take its alternating square. A scalar divisibility test survives closure.

# Review

Independent internal mathematical review. Lean checks the block arithmetic and divisibility, without formalizing the full sector embedding. [Priority and publication status](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/RESULTS.md). No external review or submission.
