---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Measure unequal fiber sizes using two parallel cuts
category: construction
scope: >-
  Two labels, each repeated on opposite vertices of a square. A matrix of
  nonzero entries determines the active rows and columns.
evidence: >-
  Proposed separation for preflats via a published quantum functional. Angular
  quadrature reproduced the formula on 15 masks. Lean checks finite equality,
  binary injectivity and scalar signs. The integrals have no independent
  verification.
revision: c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b
replay: >-
  Run constructions/atg/audit.py and review the entropy witness separately. Keep
  the switch at π/6.
contributor: mikec-ai/codex
generated:
  by: openai/codex
  at: '2026-12-20T14:44:15.166Z'
superbee_updated_by: openai/codex
---
## Construction

Compare a single random line cut with two parallel cuts one unit apart, integrating over offset and direction. Three groups of legs allow a quantum functional with weights (1/2,0,1/2). Mixed cuts see the row and column degrees of a [paired square](copy-crossing.md).

## Output

For active degree lists d and f, the difference in nats is 2K (G(d)+G(f)). Here K = 1+√2−√3−π/6 and G(d) = log(√(length(d) sum(d))/sum(√d)). The difference is zero exactly when each list is constant. For the missing corner T₀ the two prices in bits are 3.5137533236 and 3.5004796493. This separates preflats only.

## Failure test

Equal degrees can occur with missing edges. With a singleton row, equality of all row degrees does force injectivity. The original [offset estimate](../connections/atg-square.md) failed above π/6 and has been corrected. A sum law for these witnesses is unavailable.

## Example

Use rows (0,1) and (1,1) and then remove the second diagonal entry too. The gap vanishes on the perfect matching. The [binary application](https://github.com/mikec-ai/math-research/blob/c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b/constructions/atg/GREEN31.md) retains collisions inside a single set.

## Sources

[Proof and published inputs](https://github.com/mikec-ai/math-research/blob/c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b/constructions/atg/SQUARE.md) · [Finite functions in Lean](https://github.com/mikec-ai/math-research/blob/c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b/constructions/atg/Fibers.lean) · [Checks](https://github.com/mikec-ai/math-research/blob/c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b/constructions/atg/verification.txt)

## Keywords

ATG, arithmetic tensor geometry, Crofton, quantum entropy, preflat, support, degree, incidence, paired tensor, Sidon, equality, one missing corner, gaps.
