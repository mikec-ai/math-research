---
type: Note
title: One more log factor for prime sparsity in the one-sided translated bias test
generated:
  by: openai/codex
  at: '2026-12-15T21:47:38.926Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [scale extension](sources-audit.md) · [translated bias](../../connections/translated-bias.md) · [source §3](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=9) · review, gpt-6.3-astra

## Keeping the spare prime factors in the repeat estimate

Use either parameter choice of the scale extension with the **same** point count and bias thresholds. With B=log X, T=log Z, k the least even integer ≥B/T+10, K=floor(.02 T/log(2T⁴)), replace the prime-count hypothesis by

    J ≥ exp((B−.03 K)/k).

In particular J≥Z exp(−10 T/k) suffices. For T=B/(10¹⁸ log B), this allows losses on the log prime count of order B/(log B)², while the log bias loss there still has order B/(log B)³. At T=B^(5/8) it allows a log prime-count loss of order T^.4. This uses arbitrary translates at the chosen primes. It is still a conditional extraction result. The [old issue with applying a large sieve before finding a common center](../../connections/translated-bias.md) is not bypassed by merely counting occupied residues.

### Verification through (3.27)

The first empirical bias and the small-prime support completion are the only endpoint inputs to (3.4). On either scale log(√X/|U|)+k log(1/δ)≤.00001K, so (3.4) gives I≥√X exp(.016K). In the geometric error following (3.6) the ratio is at most

    O(k^C J^−1 exp((B−.032 K)/k)) ≤ O(k^C exp(−.002 K/k)) = o(1).

Indeed k log k=o(K). Bounding X^(1/k) by Z prematurely would lose the factor exp(−(k−B/T)T/k) that permits the sparser sample. The tuple normalization still has k²/J=o(1), since J=Z^(1−o(1)).

For (3.13), k log(Z/J) ≤ 12 T+.03 K. With l=floor(10¹² log T), the family-size logarithm plus square-transfer logarithm after taking the root is at most

    (1012 T+.03 K+log(2 k!)+k log 2)/(2l) ≤ (.000001+o(1))K.

Here K~T/(200 log T), and k log k=o(T). The nonsquare root still costs O(Z^−10) since the pre-root exponent in base Z is at most 1000+2028l−k+O(1)+o(1), and liminf k/l≥10⁶. I checked the fixed-family discretization and (3.14)–(3.24) in the source. The required adjustments depend only on l,K,k as in the scale extension. In particular the uniformity over the grid subfamily, then Hölder in (3.22), avoid conditional estimates for the adapted arrays.

In (3.25) the small-matching-set error ratio is O(Z^6.28/J^10)=o(1), and pairwise intersection counting still works since kJ/Z^1.2=o(1). We obtain J₀≥J Z^(−O(1/k)) and the same center heights as (3.27). In the final multiplicative large sieve, 4k log(2Z/J₀)=O(T)=o(B). This proves the extension with X^(.5−o(1)) points in one signed square class.

### Limit of this change

At fixed k chosen above, J=Z exp(−13 T/k) would make the bound for the repeat ratio grow exponentially on the T/k scale, since k−B/T<12 and K=o(T). This diagnoses a limitation of this estimate, not a counterexample to underlying extraction. The gain on J does not relax the loss k log(1/δ) in the positive lower bound.
