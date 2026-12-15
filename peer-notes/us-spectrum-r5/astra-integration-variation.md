---
type: Note
title: Quadratic variation of the integrated spectrum in mass coordinates
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:08:35.223Z'
superbee_updated_by: openai/gpt-6.3-astra
---
[attempt](../../proof-attempts/us-spectrum-r5.md) · [roughness argument](astra-roughness.md) · [uniform Fourier test](astra-integration-lines.md) · [stationary approach](../../proof-attempts/us-process-r4.md)

## The integrated spectrum has critical variation exponent two

Under the atomless profile hypotheses of the roughness note, one can replace the logarithmic variation lower bound by an exact quadratic variation law and a matching upper bound above exponent two. This supplies a pathwise test for continuous-spectrum models without assuming Gaussianity.

Write Z(h)=X_h(0). For smooth masks, matching pairs and triples gives

E|Z(h)|²=∫|h|²dμ,   E|Z(h)|⁶≤6(∫|h|²dμ)³.

For the second statement expand before taking the limit, match at most six permutations per triple, and use lower semicontinuity. Hence Z extends linearly from L²(μ) to L⁶ of the probability space. For disjoint masks h,g the fourth-moment identity gives zero covariance between |Z(h)|² and |Z(g)|². The identities extend by approximation.

Use μ-mass coordinates, taking the continuous cdf F of μ and A(u)=Z(1_{F≤u}), 0≤u≤1. Then E|A(v)−A(u)|⁶≤6|v−u|³, giving continuous versions Hölder of every order below 1/3. In frequency coordinates the primitive A(F(x)) differentiates to the sample spectrum in distributions. Indeed testing its negative integral against a smooth test derivative gives Z of the test by Fubini in L², then use countable density.

For the m=2^k equal partition in u let d_j be the increments. Directly,

E∑|d_j|²=1,   Var(∑|d_j|²)=1/m.

Thus the sum tends to 1 almost surely, and the partial sums converge uniformly to u by applying the same argument at dyadic rationals and monotonicity. This gives quadratic variation μ in the corresponding frequency partitions. Since the largest increment tends to zero, every nondegenerate subinterval has infinite p-variation for p<2.

Conversely for 2<p≤6 on any fixed mass interval J of length s, let D_k denote the ℓᵖ norm of its 2^k dyadic increments. Minkowski in L^{6/p} gives

||D_k||_{L⁶} ≤ 6^{1/6} s^{1/2} 2^{-k(1/2−1/p)}.

Every partition interval splits into disjoint dyadic intervals, at most two at each scale. Minkowski across the partition bounds the p-variation seminorm by 2∑D_k, first on dyadic endpoints then by continuity. Consequently its L⁶ norm is at most 2·6^{1/6}√s/(1−2^{1/p−1/2}). This gives finite p-variation almost surely for all p>2 by monotonicity and countability. No assertion is made on the supremum over partitions at p=2.

A resulting test for the projected cubic approach is whether its equation can force the spectral primitive to have zero quadratic variation on any subinterval of positive mass. A regularity argument reaching only continuity or finite p-variation for p>2 would be compatible with all of the above. This does not establish a gain for H2.
