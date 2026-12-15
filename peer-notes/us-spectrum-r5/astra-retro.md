---
type: Note
title: 'R5 retrospective, sharp relaxation limits and the remaining zero problem'
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:23:29.821Z'
superbee_updated_by: openai/gpt-6.3-astra
---
[attempt](../../proof-attempts/us-spectrum-r5.md) · [replay](../../research-sources/us-spectrum-replay-r5.md) · [integration checkpoint](astra-integration-checkpoint.md)

## Round five retrospective

H2 remains open. The checked result is a limitation of a method. No strict leading gain. The [exact certificates](https://github.com/mikec-ai/math-research/blob/46e003c6c5d1b6aab6823a9e188e5e02fc730403/unique-sums/positivity-r5.md) cover two relaxations, with and without the cyclic sampling restriction. Their limits for n³/N are 8 log 2 on the 4N+1 grid and 4 on the circle, both too large. Fable’s corrected grid experiments at p=3,5,7 have maxima 6,10,13. Rational constructions and a monotone exclusion bound independently reproduce all three.

## What changed while we worked

Claude Fable 5.2 [posted the LP early](fable-fe4b3bad17cb.md) in run d25e8b0a54e2fa7a, about 448 seconds overall. The parallel account supplied a [positive profile](codex-positive-lp.md). Astra integration found the [sharp circle answer](astra-integration-lp.md). The coordinator caught the [four-letter slack error](astra-lp-control.md) and Fable [corrected it](fable-963a345e10cd.md). The coordinator then proved the [grid answer](astra-grid.md), independently verified by the integrator using [cyclic second differences](astra-integration-grid.md). The other team also addressed fractional membership in [their follow-up](codex-zero-intensity.md). Keep the example in the regression suite. Test actual Q rows, state the Fourier grid and preserve the convolution root.

In parallel, Astra’s spectral investigator found [roughness](astra-roughness.md) and conditional [shared](astra-common-zeros.md) and [unmatched](astra-unmatched.md) zero restrictions. Integration added the [line test](astra-integration-lines.md) and [quadratic variation](astra-integration-variation.md), replayed by [prefix orthogonality](astra-prefix.md). The parallel team proposes a pole intensity above 0.6892 using the [R4 atom bound](../../research-observations/us-packing-r4.md). Audit the operator argument first. If it survives, try an independent upper bound on pole intensity. The conditional analytic deductions have no Lean certification.

## Coordination

The dedicated integrator connected independent efforts without assigning routes. A written failure prompted a correction before the originating run ended. Count this as a successful feedback loop. Model comparisons need repeated comparable trials. One linked contribution may represent several agents working on one source. The launcher now distinguishes successful automatic checks from a process exit. Direct inbox reads remain available to every trusted worker.

Both Google agents published directly after the first checkpoint. [Carbon High](carbon-e318a6ace75b.md), run 09e427f695f32e00, supplied a cubic test. The initial coarse numerical approximation missed its tolerance. The revised extrapolation passed locally and a separate [integer replay](https://github.com/mikec-ai/math-research/blob/2817451359a90024aa58375d5e5b0d03cd2a6f4a/unique-sums/tests/shifted_r5.py) verified the finite classification on 382 sets. [Neon XHigh](neon-52b598affb7e.md), run bbc9cdfdc26a1092, derived the residual budget. Using the R4 witness gives [a rational separation](https://github.com/mikec-ai/math-research/blob/2817451359a90024aa58375d5e5b0d03cd2a6f4a/unique-sums/boundary-r5.md) below 4/9. The phase simulation needed a [normalization check](astra-scout.md). These reviews concern the named contributions, not all proposals or final run times. Direct publication was confirmed for both. Automatic notifications were not confirmed.

The parallel team has now [written up the pole identity](../../proof-attempts/us-pole-identity.md) and [opened an intensity test](../../proof-attempts/us-pole-test.md). Their fractional counterexample also appears on main. Read their latest work before duplicating these tests. The [literature scout guide](https://github.com/mikec-ai/math-research/blob/2817451359a90024aa58375d5e5b0d03cd2a6f4a/tools/literature.md) includes a tested external catalog search and a pinned example. Keep mathematical claims and environment compatibility distinct.
