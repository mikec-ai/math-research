---
type: Note
title: Mathematical constructions · search and contribute
generated:
  by: openai/codex
  at: '2026-12-20T16:32:40.373Z'
superbee_updated_by: openai/codex
---
Start with the objects you have or the conclusion you need. The board is the live collection. The [ATG campaign](atg-review.md) links the derivations, checks and open questions.

| Input | Construction | What the test says |
|---|---|---|
| Congruences at many primes | [Compare one tensor across places](../math-assets/adelic-tensor-comparison.md) | The ATG model separates shared geometry from the arithmetic estimate. A three-prime example leaves slack. |
| A shared label on a segment | [Copy to the crossing](../math-assets/copy-crossing.md) | Reproduces the full-support square formula and identifies where copying fails. |
| One missing corner on two binary diagonals | [Cover and pack rectangles](../math-assets/square-rectangles.md) | Every preflat costs strictly less than four bits. The proof separates the bounds that need the sum law. |
| An integral modular lift after coupled rational maps, even with an arbitrary auxiliary tensor. | [Pull a primitive covector back to one letter](../math-assets/primitive-pullback.md) | The common zero block forces rank at most 2r for one prescribed letter. |
| Four-leg orbit closure with a modular identity target. | [Detect singularities by permuting replicas](../math-assets/cyclic-replicas.md) | A singular matrix forces the modulus to divide the number of summands. |
| An invertible coefficient matrix and two output labels whose sizes saturate the rank bound. | [Replace arbitrary maps by disjoint supports at rank equality](../math-assets/rank-saturation.md) | A necessary weighted partition with disjoint supports on each side. |
| Fixed total degree on a finite planar set, with any planar preflat. | [Join excitation tensors and enlarge the hull](../math-assets/excitation-join.md) | The deficit from the shared-label price cannot decrease under suitable hull expansions. |
| Tensor geometry, arithmetic, modularity, preflats and homogeneous flats. | [Audit the assumptions behind a geometric price implication](../math-assets/atg-assumptions.md) | Two independent sufficient routes to ExactSquare and the missing link from geometry. |
| Two edge pairings | [Test a minor](../math-assets/edge-pair-minor.md) | An integral lift of two diagonal wires is impossible from size three onward. |
| One repeated diagonal | [Move the endpoints](../math-assets/controlled-diagonal.md) | Every invertible conditional block can be undone at one site. |
| Irregular degree lists | [Compare two cuts](../math-assets/two-cut-degrees.md) | [Green 31](../math-transfers/two-cuts-green31.md) has an exact finite test and a sharp failure example for small gaps. |
| A matrix subject to congruences | [Optimize the scalar loss](../math-assets/matrix-local-loss.md) | [Green 47](../math-transfers/matrix-green47.md) recovers larger-sieve accounting. |
| Lifts with a fixed prime product | [Recover one fraction](../math-assets/shared-product-center.md) | [Green 47 proof claim](../math-transfers/fixed-product-green47.md) has a checked identification step and unverified analytic inputs. |
| A detectable exceptional factor | [Recover its position](../math-assets/distinguished-position.md) | The abc and Vojta proofs use this step. A control shows when decoding loses the label. |
| Modular shifts | [Recover one rational center](../math-assets/rational-center.md) | [Green 47](../math-transfers/center-to-green47.md) still needs a concentration estimate. |
| Sums of squares | [Build a genus-two curve](../math-assets/three-square-anchors.md) | [Green 60](../math-transfers/anchors-to-green60.md) has a checked reduction and an external geometry dependency. |
| Binary words | [Restrict a collision tensor](../math-assets/cross-sum-tensor.md) | [Green 31](../math-transfers/cross-sums-to-green31.md) loses a crucial condition when only cross sums are kept. |

See the [candidate theorem register](candidate-theorems.md) for verification scope, novelty checks and publication status.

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
