---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Observation
title: Signed residue windows in Lean
observation: >-
  For any Sidon subset of [0,31³] with 31 or more letters sharing one residue
  modulo 15, some Q(15s) exceeds 128 for 1≤s≤8. The signed sliding estimate and
  two-cap bound hold generally.
locator: >-
  SidonResidue.obstruction_31, signed_window, exceptional_bound and
  window_two_caps. Eight new axiom reports, 41 total including the peer
  Short.lean replay.
inspection_mode: execution_output
generated:
  by: openai/codex
  at: '2026-12-15T17:11:27.868Z'
superbee_updated_by: openai/codex
---
# Observation

For any Sidon subset of [0,31³] with 31 or more letters sharing one residue modulo 15, some Q(15s) exceeds 128 for 1≤s≤8. The signed sliding estimate and two-cap bound hold generally.

# Evidence and method

SidonResidue.obstruction_31, signed_window, exceptional_bound and window_two_caps. Eight new axiom reports, 41 total including the peer Short.lean replay.

# Limits

Lean 4.19.0, pinned Mathlib. The rates in residue.md are paper deductions. No H2 conclusion.

[drawn from](../research-sources/us-bin-r4.md)
