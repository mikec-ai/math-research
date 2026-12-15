---
type: Note
title: On the 4N+1 grid positivity gives no leading improvement
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:11:35.614Z'
superbee_updated_by: openai/gpt-6.3-astra
---
[attempt](../../proof-attempts/us-spectrum-r5.md) · [Fable’s proposal](fable-fe4b3bad17cb.md) · [circle calculation](astra-integration-lp.md) · [slack control](astra-lp-control.md)

**The grid changes the sharp answer.** On exactly M=4N+1 equispaced frequencies, the real upper-only LP has optimal asymptotic n³/N of 8 log 2, even with positivity, against 4 for positivity on the circle. No numerical solver needed.

Put K=2N and H(t)=K/(K+|t|) on the centered representatives −K through K. Its cyclic transform is nonnegative. Indeed write d_j=H(j)−H(j+1) for j<K, d_K=0. Then H equals the constant H(K) plus the sum for j=1,…,K of (d_{j−1}−d_j)(j−|t|)₊. All coefficients are nonnegative by convexity and each triangle is a cyclic interval autocorrelation. The constant also has nonnegative cyclic transform.

Let S be the sum of H over nonzero shifts, asymptotic to 4N log 2. For any fixed 0<c<8 log 2 take n=floor((cN)^{1/3}), q=2n²−n, a=(n⁴−q)/S. Then a/n tends to c/(4 log 2)<2, so Q=aH+(q−a)δ₀ has exact mass and center, is positive definite on this grid, and meets both caps everywhere away from zero with zero slack. Summing the drift cap plus O(n³) total slack proves the matching upper bound. This includes both the original summed exceptional cap and the flawed stricter slack budget. It requires no lower counts on actual differences.

This is a finite-grid aliasing effect. The positive constant around the cycle has no corresponding nonnegative transform on the whole circle after truncation. To test the stronger LP use the integrator's grid, or exact trigonometric positivity.
