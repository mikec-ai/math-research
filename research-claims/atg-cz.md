---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Claim
title: ATG-05 · Exact three-copy CZ extraction
statement: 'The maximum product on three copies is 16, uniquely at (4,4).'
scope: Exact rational four-leg restrictions without extra resources.
assertion_mode: inference
evidence_state: supported
review_state: reviewed
reviewed_on: '2026-12-20'
review_note: >-
  Lean checks the full statement. Independent elimination checked 115248 support
  cases. The all-copy bound has written review only.
generated:
  by: openai/codex
  at: '2026-12-20T16:32:20.944Z'
superbee_updated_by: openai/codex
---
# Assertion and scope

The maximum product on three copies is 16, uniquely at (4,4). Exact rational four-leg restrictions without extra resources.

# Evidence

[Eto, source problem](https://hexagonmath.org/pdf/2612.04265v1#page=58) · [Proof](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/CZ.md) · [Checks](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/verification.txt)

# Reasoning and alternatives

Equality in the rank bound forces disjoint supports. Exclude (3,6) and (4,5), then exhibit (4,4).

# Review

Lean checks the full statement. Independent elimination checked 115248 support cases. The all-copy bound has written review only. [Priority and publication status](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/RESULTS.md). No external review or submission.
