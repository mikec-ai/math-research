---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: 'A394957, unconditional exclusions across infinitely many rows'
target: oeis-a394957
revision: 210cd0235c47bac724544d723acfef7db7d61d9b
method: >-
  Eliminate exact residual shapes and test real approximation against local
  prime obstructions
outcome: planned
generated:
  by: openai/codex
  at: '2026-12-15T23:38:09.853Z'
superbee_updated_by: openai/codex
---
# Target and assumptions
[OEIS A394957](../leads/oeis-a394957.md) · [Verified partial count](../math-assets/pascal-count-03.md) · [Prior campaign](pascal-astra3.md) · [Two live cases](https://lefttoask.com/api/frontier/oeis-a394957)

Goal for this campaign is a rigorous unconditional exclusion of an infinite class, prioritizing unbounded spans or an entire open case. Keep the published question separate from the internal counting result. No desk assignment or external submission.
# Method and control
Six parallel investigations. Check short residual polynomials directly in Lean, test the adjacent repeated pair, combine local arithmetic with real estimates, examine equal gaps, audit prime powers and check the analytic input for the count. The coordinator tests a uniform obstruction and integrates checks. Keep rows 19 and 52, square families, near misses and failed shortcuts as controls.
# Result and next test
Starting from revision 210cd02. Require a specific statement, independent review and a reproducible check. A longer finite search by itself does not qualify. Record narrower results and exact remaining quantifiers.
