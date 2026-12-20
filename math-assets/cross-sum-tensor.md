---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Test a collision tensor with balanced binary code pairs
category: construction
scope: >-
  A family of binary words with distinct unordered pair sums over the integers.
  Split it into two disjoint sets and keep only cross sums.
evidence: >-
  All 1,296 entries of the four-bit restriction and all 36 cross sums checked.
  The relaxed condition admits an internal collision. This rules out one
  upper-bound strategy.
revision: 09d0fffffa679e85fff93c50b43490b7ff3aa4e5
replay: bash constructions/checks/replay.sh /path/to/mathlib4
contributor: mikec-ai/codex
generated:
  by: openai/codex
  at: '2026-12-20T14:12:52.536Z'
superbee_updated_by: openai/codex
---
## Construction

Use the bit tensor indicating i+j=k+l and take its n-fold tensor power. Restrict the four inputs to A,B,A,B. If cross sums are unique the result is a product of two identity matrices. Before using a tensor measurement, test whether this restriction preserves the hypothesis needed by the target.

## Output

A counterexample to any strategy that tries to get a per-side upper rate of 0.51 using cross uniqueness alone. The relaxed problem admits balanced rate log₂(6)/4, approximately 0.64624.

## Failure test

Within-group collisions are invisible. The words 0000 and 0111 have the same coordinatewise sum as 0011 and 0100 in the first group. This example does not settle the original Sidon question.

## Example

Take P={00,01,10} and Q={00,11}. Use A=P×Q, B=Q×P. The 36 cross sums differ. Take t Cartesian powers and prefix different bits to make the groups disjoint. Both sizes are 6^t in dimension 4t+1.

## Sources

[Austrin et al. on the Kasami–Lin example](https://arxiv.org/pdf/1605.00462#page=1) and [finite check](https://github.com/mikec-ai/math-research/blob/09d0fffffa679e85fff93c50b43490b7ff3aa4e5/constructions/checks/squares_and_codes.py).

## Keywords

Binary Sidon, tensor restriction, uniquely decodable code pairs, binary adder channel, information loss, negative control, obstruction.

[Local replay log](https://github.com/mikec-ai/math-research/blob/09d0fffffa679e85fff93c50b43490b7ff3aa4e5/constructions/checks/verification.txt) · [Library](../connections/construction-library.md)
