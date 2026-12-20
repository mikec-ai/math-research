---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Claim
title: ATG-08 · Powers and arbitrary auxiliary factors
statement: >-
  An integral full-size lift of grouped powers of W exists exactly for binary
  letters modulo two. One W factor with at least three letters already excludes
  full-size identity lifts with any auxiliary tensor.
scope: >-
  Positive numbers of copies, four rational local maps, nontrivial integral
  moduli.
assertion_mode: inference
evidence_state: supported
review_state: reviewed
reviewed_on: '2026-12-20'
review_note: >-
  Lean verifies the powers including closure and the auxiliary obstruction and
  sharp threshold for actual maps. The closure argument with arbitrary auxiliary
  factors is written separately.
generated:
  by: openai/codex
  at: '2026-12-20T16:32:22.342Z'
superbee_updated_by: openai/codex
---
# Assertion and scope

An integral full-size lift of grouped powers of W exists exactly for binary letters modulo two. One W factor with at least three letters already excludes full-size identity lifts with any auxiliary tensor. Positive numbers of copies, four rational local maps, nontrivial integral moduli.

# Evidence

[Eto, source problem](https://hexagonmath.org/pdf/2612.04265v1#page=62) · [Proof](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/LIFTS.md) · [Checks](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/verification.txt)

# Reasoning and alternatives

Control only one pulled-back letter. For W3 with an arbitrary r-letter factor the largest square size over the choice of factor is 2r modulo two. Cyclic replicas also handle orbit closure.

# Review

Lean verifies the powers including closure and the auxiliary obstruction and sharp threshold for actual maps. The closure argument with arbitrary auxiliary factors is written separately. [Priority and publication status](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/RESULTS.md). No external review or submission.
