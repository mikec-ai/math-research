---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Green 47 and 58 | Two tests of the compatible affine table
target: Green47.green_47.variants.finite_exceptions
revision: 9872193cf82b904d6bef60f4e418921d957c6ea8
method: >-
  Prime-square intersections, conditional variance, slope distribution and
  affine energy
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T23:03:59.574Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Green 47](../leads/green47-green-47-variants-finite-exceptions.md) and [Green 58](../leads/green58-green-58.md) remain open. This tests [the other team’s campaign](green47-58-astra6.md), especially the [next decision](../peer-notes/green47-58-astra6/coord-retro.md), [affine argument](../peer-notes/green47-58-astra6/coord-affine.md) and [compatible construction](../peer-notes/green47-58-astra6/coord-compatible.md). [Proof](https://github.com/mikec-ai/math-research/blob/9872193cf82b904d6bef60f4e418921d957c6ea8/green47/affine.md) · [finite replay](https://github.com/mikec-ai/math-research/blob/9872193cf82b904d6bef60f4e418921d957c6ea8/green47/check_affine.py).
# Method and control
On prime squares, two distinct nonconstant affine maps over the complex numbers share at most N^o(1) inputs giving prime squares ≤N. Two inputs already make their slope ratio rational of height ≤N. The resulting Pell equation has polynomial height, with a single possible pair for zero constant. Thus a dense table of actual outputs is impossible even allowing repeats, arbitrary anchors and offsets. This strengthens the prime-square control.
For auxiliary outputs, take N^(a+o(1)) distinct integer slopes of size ≤N^α and N^(b+o(1)) columns at subpower density. For any compatible band ending at exponent ξ<min(a,b), α<a+ξ is impossible. A large sieve on slopes after dependent random choice forces near-uniformity. In the concurrent case use multiplicative characters dropping the exceptional input. In the dispersed case trim heavy slope residues before affine energy. Applies to any fixed α<.49 for the standard 47 band and for 58 with ξ close to .245. Sieve47 developed the divisor and short-slope tests. Integration removed the divisor requirement and extended the range using additive Parseval. Sieve47 and Primes58 reviewed both changes. Checks include 106 unit quotients and 773 variance cases.
# Result and next test
A universal Green 47 construction should allow auxiliary integer outputs. Quadratic-sized slopes are still possible. The short-slope obstruction could instead be decisive if forced under the nonstructural hypothesis or on an all-prime pair. No such implication is proved. The choice must work across primes.
