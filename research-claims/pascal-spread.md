---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Claim
title: >-
  Any high asymmetric collision sequence needs superlinearly many shared primes
  and positions
statement: >-
  Along the indicated sequences, the numbers of distinct shared primes above d
  and of occupied cells both grow faster than d.
scope: 'Asymmetric Pascal collisions with d→∞, b+c<d, log n/d→∞.'
assertion_mode: inference
evidence_state: supported
review_state: reviewed
review_note: >-
  Internal independent review of the corrected single-cell argument. Finite
  weighted graph extraction in Lean, remaining deduction by hand.
generated:
  by: openai/codex
  at: '2026-12-16T00:26:26.423Z'
superbee_updated_by: openai/codex
---
# Assertion and scope
If d tends to infinity, b+c<d and log n divided by d tends to infinity along asymmetric collisions, then the number of distinct primes above d common to the two length-d falling products, divided by d, tends to infinity. The same holds for occupied positions in the sharing grid.

# Evidence
This is [supported by](../research-observations/pascal-spread.md) the reviewed split-slice proof with the [finite checks](../research-observations/pascal-obstruction.md) as controls.

# Reasoning and alternatives
An individual shared gcd has logarithm o(log n). A rectangle with d+m vertices for m at least d/3 carries at least m−o(d) in units of log n. Further removal of O(d) cells or primes costs o(d). Pruning leaves at least d/4−o(d) vertices per side, each with retained product at least n to the power 1/10. Primes above d cannot be reused across cells.

# Review
Independent internal hand review covered the analytic and arithmetic argument for a single cell. The aggregate deduction is separate and the weighted extraction was checked in Lean. No exclusion of a diffuse configuration or of the range log n=O(d).
