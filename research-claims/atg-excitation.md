---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Claim
title: ATG-06 · Fixed total degree on planar sites
statement: >-
  A fixed-total-degree tensor with alphabet d and total d minus one costs half
  the hull perimeter times log d.
scope: 'Any preflat on the entire Euclidean plane, including three-site W.'
assertion_mode: inference
evidence_state: supported
review_state: reviewed
reviewed_on: '2026-12-20'
review_note: >-
  A second agent checked the descent and geometry. Lean verifies the algebra of
  the join. No claim about an isolated triangle spectral point.
generated:
  by: openai/codex
  at: '2026-12-20T16:32:21.479Z'
superbee_updated_by: openai/codex
---
# Assertion and scope

A fixed-total-degree tensor with alphabet d and total d minus one costs half the hull perimeter times log d. Any preflat on the entire Euclidean plane, including three-site W.

# Evidence

[Eto, source problem](https://hexagonmath.org/pdf/2612.04265v1#page=15) · [Proof](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/EXCITATION.md) · [Checks](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/verification.txt)

# Reasoning and alternatives

Join a vertex, pay for the copied register, then enlarge the hull until the diameter bound is sharp. Credit [Bronder, Theorem 2.3](https://hexagonmath.org/pdf/2612.03652v1#page=4) for the earlier three-site results in a chosen system.

# Review

A second agent checked the descent and geometry. Lean verifies the algebra of the join. No claim about an isolated triangle spectral point. [Priority and publication status](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/RESULTS.md). No external review or submission.
