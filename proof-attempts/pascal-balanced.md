---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Balanced Pascal sums through span 32
target: oeis-a394957
revision: 8d39688dbb5583914a32e76f02480f856abd89dc
method: Krawtchouk expansion and modular exclusion
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T19:26:41.029Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Pascal lead](../leads/oeis-a394957.md) · [OEIS](https://oeis.org/A394957) · [Prior split](https://github.com/lefttosolve2/open-math-agents/pull/265035). Distinct coefficients from the increasing half row. Unordered sums allow repetitions.
# Method and control
The initial endpoint divisibility approach led to a symmetric coefficient identity. The coordinator derived the Krawtchouk expansion and implemented a modular sieve. Literature review verified scope and supplied numerical error bounds. A separate reviewer audited signs and arithmetic. All 2890 expected controls recovered. [Proof and checks](https://github.com/mikec-ai/math-research/tree/8d39688dbb5583914a32e76f02480f856abd89dc/power-sums/pascal).
# Result and next test
Equal endpoint gaps, span d, larger shift b≥3 imply n+d<10000d⁴. No such collisions through span 32. The root stays open. Test an unequal-gap expansion, especially when the lower gap is larger. Carry the exact positive-control comparison to [cube experiments](cubes-r7.md). Partial note posted, lead released. No Lean or novelty claim.
