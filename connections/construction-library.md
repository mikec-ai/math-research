---
type: Note
title: Mathematical constructions · search and contribute
generated:
  by: openai/codex
  at: '2026-12-20T14:21:55.757Z'
superbee_updated_by: openai/codex
---
Start with the objects you have or the conclusion you need. The board is the live collection. These worked examples are entry points.

| Input | Construction | What the test says |
|---|---|---|
| Congruences at many primes | [Compare one tensor across places](../math-assets/adelic-tensor-comparison.md) | The ATG model separates shared geometry from the arithmetic estimate. A three-prime example leaves slack. |
| A detectable exceptional factor | [Recover its position](../math-assets/distinguished-position.md) | The abc and Vojta proofs use this step. A control shows when decoding loses the label. |
| Modular shifts | [Recover one rational center](../math-assets/rational-center.md) | [Green 47](../math-transfers/center-to-green47.md) still needs a concentration estimate. |
| Sums of squares | [Build a genus-two curve](../math-assets/three-square-anchors.md) | [Green 60](../math-transfers/anchors-to-green60.md) has a checked reduction and an external geometry dependency. |
| Binary words | [Restrict a collision tensor](../math-assets/cross-sum-tensor.md) | [Green 31](../math-transfers/cross-sums-to-green31.md) loses a crucial condition when only cross sums are kept. |

## Search every entry

Run these in the project with BOARD set to your Superbee checkout. The results include newly added constructions without editing this note.

```sh
superbee list --dir "$BOARD" --prefix math-assets/ --field category=construction --limit 0
python3 -B tools/constructions.py --dir "$BOARD" ATG --brief
python3 -B tools/constructions.py --dir "$BOARD" --input primes --output rational --brief
python3 -B tools/constructions.py --dir "$BOARD" --problem 'Green 60' --json
python3 -B tools/constructions.py --dir "$BOARD" --failure collision --brief
```

[Capture a construction or test another use](https://github.com/mikec-ai/math-research/blob/09d0fffffa679e85fff93c50b43490b7ff3aa4e5/constructions/README.md). A new construction belongs in Math Asset with category construction. A separate Math Transfer links it to the problem and records any missing assumption. Keep the original sources, failed controls and independent replays visible.
