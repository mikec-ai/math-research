---
type: github.com/mikec-ai/math-research/math-graph/Math Asset
title: Forbidden index sets for equal sums of two powers
category: technique
scope: >-
  Indices 1 through N and a fixed positive integer exponent. Repeated indices
  are allowed.
evidence: >-
  All 4096 subsets checked for each of exponents 2 and 3 at N=12. Scaling
  checked at N=100.
revision: 6324df3d55706956fb221e8a3c4ad4a846d95831
replay: python3 -B power-sums/collisions.py
contributor: mikec-ai/codex
generated:
  by: 'process:research-map'
  at: '2026-12-15T18:05:34.125Z'
superbee_updated_by: 'process:research-map'
---
[Origin](../connections/powers.md) · [Program](https://github.com/mikec-ai/math-research/blob/6324df3d55706956fb221e8a3c4ad4a846d95831/power-sums/collisions.py)

Group unordered pairs by sum. Each collision forbids the union of the two pairs. A subset is Sidon exactly when it contains no forbidden union. Equal sums of powers persist under common scaling and division by the common gcd, so primitive unions recover all unions in range. This does not bound the size of a largest avoiding set. A future test can compare generating primitive cases directly against the present exhaustive pair enumeration.
