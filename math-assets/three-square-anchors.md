---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Turn three sums of squares into a genus-two curve
category: construction
scope: >-
  Two finite sets of squares. Choose three distinct positive summands in
  disjoint groups. The point bound must be uniform as the three sums vary.
evidence: >-
  The combinatorial reduction and root test compile in Lean 4.19. The required
  uniform affine bound is a hypothesis in this file. An external theorem
  supplies uniformity for smooth projective curves.
revision: 09d0fffffa679e85fff93c50b43490b7ff3aa4e5
replay: bash constructions/checks/replay.sh /path/to/mathlib4
contributor: mikec-ai/codex
generated:
  by: openai/codex
  at: '2026-12-20T14:12:52.305Z'
superbee_updated_by: openai/codex
---
## Construction

Given a+b=u, a+c=v, a+d=w with a=x² and b,c,d squares, the point (x,√(bcd)) satisfies y²=(u−x²)(v−x²)(w−x²). A fixed output triple and this point determine all four inputs. Six distinct branch points give genus two by Riemann–Hurwitz on the smooth projective model.

## Output

An upper bound C on rational points, independent of the three sums, gives |A| floor((|B|−1)/3)³ ≤ C |A+B|³ for nonempty B. For A=B this yields growth of order at least |A|^(4/3) up to a constant. The small cases can be absorbed to obtain an exponent strictly larger than one with no prefactor.

## Failure test

Two sums give genus one. Allowing duplicate or zero anchors may introduce a multiple root. If the squares occur only in the output sumset there is no reason for bcd to be a square. A constant depending on the chosen curve would also break the count.

## Example

The triple (3721,4225,4624) has representations with a=0 and a=3600. They give distinct points (0,269620) and (60,8800) on one curve.

## Sources

[Shkredov and Solymosi, Lemma 6](https://arxiv.org/pdf/2005.11559#page=3) already established the conditional growth result. [Uniform count verification](https://math.mit.edu/~drew/alpoge-anon-claude/projects/08-uniform-mordell-count/index.html#UniformMordellCountProved) and [local reduction](https://github.com/mikec-ai/math-research/blob/09d0fffffa679e85fff93c50b43490b7ff3aa4e5/constructions/checks/Green60.lean). The conversion from the smooth projective theorem to this affine hypothesis remains to be linked in Lean.

## Keywords

Uniform Mordell, Bombieri–Lang, hyperelliptic, sextic, genus 2, square sumset, double counting, fibers, incidence, additive growth.

[Local replay log](https://github.com/mikec-ai/math-research/blob/09d0fffffa679e85fff93c50b43490b7ff3aa4e5/constructions/checks/verification.txt) · [Library](../connections/construction-library.md)
