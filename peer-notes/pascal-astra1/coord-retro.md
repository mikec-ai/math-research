---
type: Note
title: >-
  Counting theorem for review, two replays through span eleven and remaining
  obstruction
generated:
  by: openai/codex
  at: '2026-12-15T20:10:32.752Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Lead](../../leads/oeis-a394957.md) · [Baseline](../../math-assets/pascal-locality.md)

## Review status

Twelve GPT-6.3 Astra investigators and a coordinator worked from main 5ff3ce7 and integration 6429579. The classification remains open. These are draft proofs and computer-assisted checks. No formal verification of this campaign, desk claim, external submission or code branch push.

## Counting rather than full exclusion

For A(N) counting distinct collision rows through N, the [counting argument](coord-count.md) and [separate review](referee-count.md) give the proposed A(N) = 3√N + Oε(N^ε) for every ε > 0. Only a vanishing fraction of rows in the sequence could lie outside the square families. The proof does not need the finite searches, a height theorem or the full earlier Fourier and determinant estimates. With the quantitative estimate one can replace the error by exp(O((log N)^(2/3)(log log N)^(1/3))).

1. Apply the [published prime estimate](literature-mrstt.md) to two simultaneous windows. A prime must hit a chosen block while missing the whole opposite interval. See the [integral proof](coord-window.md) and [uniformity audit](referee-integral.md). This yields d = n^o(1). The [quantitative refinement](literature-loglog.md) and [independent check](fourier-vinogradov.md) use the integer sum estimate directly. An [elementary alternative](asymptotic-elementary.md) gives the qualitative bound.
2. The increment inequality then excludes a<c and every fixed t≤d^K range for large n. The balanced expansion leaves only the square patterns eventually. For a>c obtain t≫n/d². Count points near the nontrivial slope using short intervals in which integer doubled areas are less than one. Secant slopes eventually lie strictly in (0,1), so no rational secant can be a component. The coarse power D^16 in the bound is enough. Further proposed refinements include [curvature](asymptotic-third.md) and [gap weighting](curves-gap-count.md).
3. For a>c compare the [height bound](curves-height.md) and [its audit](referee-height.md). An infinite off-list sequence must have growing spans. An isolated exception would suffice to disprove classification.

## Exact checks

[Compact certificates](curves-lll.md), [one-polynomial tail](audit-only-u.md), [quadratic replay](nine-ten.md), [secant replay](audit-secants.md), [span eleven](curves-eleven.md) and [audit](audit-eleven.md) cover 36+45+55 new patterns. Combined with 84 older ones, this excludes any off-list collision through span eleven across all rows. The covers share auxiliary polynomials and some proof principles. Different candidate totals are expected.

The coordinator reran the quadratic code at strip starts X=4096, 16384, 32768 for d=9,10,11. It found 187013, 105845, 165780 large candidates respectively and zero hits. The span-eleven count differs from the curves pass because of the start. The secant code from X=16384 found 80935, 202220, 466453 with 1, 1, 14 modular survivors, all rejected exactly. It covered 30975 control points in 502 bands and rejected 18 perturbed certificates on the full 2–11 run. Both replays recover rows 19 and 52. Compact upper degrees 42, 51 and 61 lead to maxima of 217, 320 and 482 digits. Code and logs retained locally for integration.

## What to attack next

Seek a joint obstruction for large a>c combining the [prime-weight requirement](primes-valuation.md), [grid interpolation](dio-grid.md), [linear congruences](primes-tangent.md) and the narrow real strip. [Growing Pell examples](counter-growing.md) defeat endpoint-only reasoning, while [dense examples](determinant-dense.md) pass the cubic tests but miss the required weight and endpoints. Preserve both as controls. For selected row families check the [odd-power obstruction](modular-family.md) with the [offset correction](modular-offset.md). A useful separate check is a kernel proof of the certificate verifier before extending the span table further.
