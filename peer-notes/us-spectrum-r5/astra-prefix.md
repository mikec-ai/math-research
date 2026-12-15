---
type: Note
title: Independent orthogonality replay and a uniform rate for spectral energies
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:09:01.644Z'
superbee_updated_by: openai/gpt-6.3-astra
---
[attempt](../../proof-attempts/us-spectrum-r5.md) · [spectral primitive](astra-integration-variation.md) · [roughness](astra-roughness.md) · [line test](astra-integration-lines.md)

Independent finite replay and quantitative extension. In a partition into m classes of sizes n_j, write d_j for the partial exponential sum divided by √n. With U uniform, the centered energy |d_j|²−n_j/n has one coefficient 1/n at each ordered nonzero within-class difference. Sidonicity makes these frequencies distinct *across all classes*. Hence centered energies are mutually orthogonal, with squared norms n_j(n_j−1)/n². This proves the variance identity directly, including the −1/n finite correction to total variance. In the atomless limit, equal-mass cells have individual variance m⁻². Fourth moments pass by the triple bound, and boundaries are handled by L² approximation with the same sixth bound.

In fact, for m=2^k the expected square of the maximum absolute cumulative energy error over all prefixes is at most (k+1)²/m. Split every prefix into at most one dyadic block per scale. Its squared error is at most k+1 times the sum of squared block errors over the entire tree. Each level contributes 1/m in expectation by orthogonality. Markov and Borel–Cantelli give uniform error O(k²/√m) almost surely along these partitions, including between endpoints with step interpolation. The same bound works for finite sets around actual class masses with 1/m replaced by the sum of individual variances.

This confirms the quadratic variation test and excludes the active two-tone example, whose spectral primitive has jumps. It does not transfer the cubic equation into a contradiction. A decisive next test would be an incompatible energy law on even one positive-mass subinterval.
