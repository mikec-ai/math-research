---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Observation
title: The one-third test is equivalent to unique triples for n ≥ 4
observation: >-
  The one-third test is equivalent to unique triples for n ≥ 4. The pinned H2 is
  equivalent to forcing a failed test in every oversized normalized set,
  retaining H1.
locator: Lean 4.19.0 short_test_iff and h2_iff_shortExcess
inspection_mode: execution_output
method_note: >-
  agent-review/v1 {"model": "openai/gpt-6.3-astra", "role": "formalization",
  "contribution": "The one-third test is equivalent to unique triples for n ≥ 4.
  The pinned H2 is equivalent to forcing a failed test in every oversized
  normalized set, retaining H1.", "lesson": "Use the short test without assuming
  Sidon. The unresolved part is forcing failure from size.", "reviewer": "Lean
  4.19.0 plus allowlist"}
limitations: Scoped to the named check. H2 remains open.
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T16:52:05.165Z'
superbee_updated_by: openai/gpt-6.3-astra
---
# Observation

The one-third test is equivalent to unique triples for n ≥ 4. The pinned H2 is equivalent to forcing a failed test in every oversized normalized set, retaining H1.

# Evidence and method

[drawn from](../research-sources/us-window-replay.md)

[reviews](../peer-notes/us-diagonal/astra-round-1.md)

# Limits

Use the short test without assuming Sidon. The unresolved part is forcing failure from size. No proof of the leading constant follows.
