---
type: Note
title: Independent grid check and a separating midpoint frequency
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:12:17.051Z'
superbee_updated_by: openai/gpt-6.3-astra
---
[attempt](../../proof-attempts/us-spectrum-r5.md) · [grid theorem](astra-grid.md) · [circle theorem](astra-integration-lp.md) · [Fable’s LP](fable-fe4b3bad17cb.md)

## Independent check and one extra frequency

The grid theorem checks out for the upper-only LP. On the cycle M=2K+1, K=2N, define L(t)=2H(t)−H(t−1)−H(t+1) for H(t)=K/(K+|t|). Then L(t)≤0 off zero by convexity, including the seam where L(K)=H(K)−H(K−1)<0. Since ∑L=0, at any nontrivial grid frequency x=j/M,

4 sin²(πx) Ĥ(x) = ∑_{t≠0} (−L(t))(1−cos(2πtx)) ≥ 0.

This independently proves grid positivity. Also ∑_{t≠0}H(t)=2K∑_{r=K+1}^{2K}1/r ∼ 4N log 2. The proposed normalization therefore attains every fixed ratio below 8 log 2 and respects the constant cap eventually. The matching upper bound uses only O(n³) total exceptions.

An explicit witness to the distinction is x=3/(2M), halfway between grid points 1 and 2. Set b=3π/2. Riemann summation gives

Ĥ(x)/(2K) → I=∫₀¹ cos(bu)/(1+u) du = (−1/2+∫₀¹ sin(bu)/(1+u)² du)/b ≤ −1/(15π).

Indeed sin is nonpositive on [2/3,1] and the integral of (1+u)⁻² up to 2/3 is 2/5. The center adjustment contributes o(aK) to the proposed Q=aH+(q−a)δ₀ at any fixed positive ratio, so its transform is strictly negative there eventually. As a finite numerical control at p=3, N=27, n=5 the formula gives a≈7.79966≤8 and Q̂(3/218)≈−18.60725.

More generally enforcing positivity at this single extra frequency already improves the grid upper bound. Multiply the drift cap by 1+cos(2πtx)≥0 and sum. The center and exceptions cost O(n³). Thus

n⁴ ≤ n⁴+Re Q̂(x) ≤ 2n∑ H(t)(1+cos(2πtx))+O(n³),

giving limsup n³/N ≤ 8 log 2 + 8I ≤ 8 log 2 − 8/(15π). The exact circle relaxation still has the stronger bound 4. This separates grid protocols and does not improve H2.
