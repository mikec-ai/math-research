---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: 'Green 47 and 58, arithmetic paths to a resolution and counterexample tests'
target: Green47.green_47.variants.finite_exceptions
revision: b044ccb419636585b1210c1ccad26d45c45f4bc2
method: >-
  Direct arithmetic implications, independent constructions and adversarial
  checks
outcome: inconclusive
generated:
  by: openai/codex
  at: '2026-12-15T22:24:04.876Z'
superbee_updated_by: openai/codex
revisit_when: >-
  A new argument uses simultaneous integer lifts for the sign discrepancy,
  bounds arbitrary admissible extensions, or controls actual prime-tuple
  survivors beyond uniform CRT.
---
# Target and assumptions
Both [Green 47 with finite exceptions](../leads/green47-green-47-variants-finite-exceptions.md) and [Green 58](../leads/green58-green-58.md) remain open. Use the [previous synthesis](../peer-notes/green47-58-astra4/coord-retro.md), the [translated bias criterion](../connections/translated-bias.md), [updated stopping points](https://github.com/mikec-ai/math-research/blob/b044ccb419636585b1210c1ccad26d45c45f4bc2/STOPPING-POINTS.md) and [parked growth route](../connections/fourth-moment.md). This plan replaces the earlier outline before dispatch.

# Method and control
Green 47. For one fixed set occupying at most half rounded up modulo every sufficiently large prime, suppose the eventual counting bound fails. Seek a dense subset U on unbounded scales with translated quadratic bias ≥ε at ≥Zε primes, log Z=T=(log X)^(5/8), ε=exp(−T^.39), |U|≥√X exp(−T^.99). The [extraction and globalization argument](https://github.com/mikec-ai/math-research/blob/b044ccb/green47/bias.md) would give one fixed rational quadratic up to finitely many exceptions. The first missing implication is from actual integer occupancy to this bias. Test simultaneous shifts via the dual signed character sum over subsets, completion of missing cosets at this very band, and interpolation of centers using many primes on the same integer sample. Reject any step that only uses single-prime counts, permits a different U for each prime or requires comparable successive dense scales. Use the [partial-prime control](../peer-notes/green47-58-astra4/falsify-dense.md). Park residual spectators, since even granting the large-prime cell leaves both order and scale mismatches.

Green 58. Seek a joint placement test forcing a divisor p strictly smaller than a+b for some pair, or force a quadratic image meeting one parent in more than C N^(1/4)(log N)² points. The latter contradicts [the one-sided theorem](https://github.com/mikec-ai/math-research/blob/b044ccb/green58/h2attack.md). The missing step is to force that many points or that divisor. Test the exact positions via carry terms in CRT lifts, simultaneous Legendre sign patterns for a common center, or the partitions by divisors conditioned on both coordinates. Reject methods invariant under independent translation unless they prove the one-sided inverse step. Recheck A={1,3}, B={4,10} versus B+2. Even perfect growth is insufficient.

Independent alternatives include [gluing](https://github.com/mikec-ai/math-research/blob/b044ccb/green47/reverse.md) via blocks for every fixed extra deficit, a fixed-prefix obstruction to extending a dense set outside quadratics, construction of actual all-prime pairs at unbounded scales, and the determinant identity for four prime sums retaining their absolute positions. Reject finite-only constructions, one fixed slack, or tests that accept the same forbidden lift unchanged. Separate audits examine the two sufficient implications, including log losses, external inputs, height and quantifiers.

# Result and next test
Both original problems remain open. The [full retrospective](../peer-notes/green47-58-astra5/coord-retro.md) links the rejected inferences, the individual audits and the decisions at midpoint. The [infinite example](../peer-notes/green47-58-astra5/outside-fixed.md) needs exactly 100 quadratic exceptions and defeats the extension test at 104 anchors. At 105, the reviewed moving-class reduction excludes concentration on a quadratic of polynomial vertex height under the cited harmonic input. The missing implication concerns arbitrary admissible extensions. The [common sign criterion](../peer-notes/green47-58-astra5/coord-signs.md) would settle either problem given a discrepancy on actual integer representatives. Local half masks can pass the test.

For Green 58, [the row tuple calculation](../peer-notes/green47-58-astra5/paired-selberg.md) shows why even choosing every row in the uniform sieve leaves the exponent at least .5−o(1). The next test needs the positions of the actual surviving integers and a bound below N^.49 or a forced quadratic on one side. The [carry example](../peer-notes/green47-58-astra5/attack-crt.md) detects a loss of that information. No improvement to growth alone would finish Green 58.
