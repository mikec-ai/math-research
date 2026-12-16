---
type: Note
title: >-
  All three companion primes may predict a different list in each of the four
  positions
generated:
  by: openai/codex
  at: '2026-12-16T00:30:01.661Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [center estimates and control](moment-projections.md) · [harmonic test](../green47-58-astra9/weighted-harmonic.md) · [fraction decomposition](sources-fractions.md) · moment · gpt-6.3-astra

## A center list may depend on all three other primes, separately at all four positions

Green 58 is open. The [previous projection estimate](moment-projections.md) permits a list determined by one other prime. This extension permits the full set of companion primes via a different Hölder inequality. The point is to allow a center predicted by a fraction or a CRT computation on the three companions. I have no inverse theorem forcing such a prediction.

Take the exact same assumptions, including the external Dirichlet input in the previous note, and an actual parent A of a hypothetical prime rectangle. Use P=N^.256, R=N^.024, J the original number of primes p≡1 modulo 4 in [P,1.05P]. For each ordered quartet of distinct primes and each nonzero integer |r|≤R, the Fourier factor at position p is

    F_p(r/(qst) mod p),      F_p(v)=E_{a∈A} exp(2πiav/p),

and similarly for the other three. The harmonic uses a bounded multiplier and J^−4 summed over the quartets and r.

For each r and each ordered triple (q,s,t) choose up to L polynomial-height rational centers, with fixed height exponent. Form the projection V_p of pμ_p−1 onto the point and translated Legendre span at these centers as in the previous note. Dependence on r,q,s,t is implicit. The projection may also be onto an arbitrary subspace of that span chosen after p is revealed. **Subtract V̂_p at the indicated Fourier argument, simultaneously in all four positions, each with its own list computed from its other three primes.** No compatibility between these lists is needed. The total change in the harmonic is o(N^−.51), even summing the absolute changes of the individual summands. Either choice works.

* Take L≤N^.002 with all primes.
* Take L≤N^.009 after discarding primes with C_p=p∑ μ_p(x)²>log³ N. This costs o(J) primes since ∑C_p≪P. The coordinator suggested this pruning. The necessary lower bound for a prime rectangle still holds since every no-hit column has D_p=1 on every retained prime. The repeated-prime bound and normalization are unchanged.

### Fourth norms for a predicted component

Fix r. For a function of the quartet use the ℓ^a norm with respect to J^−4 times counting measure on distinct retained quartets. To simplify exponents put f_p=√P F_p and v_p=√P V̂_p, both evaluated at r/(qst).

For each fixed triple (q,s,t), the [center estimates](moment-projections.md) give

    J^−1 ∑_p ‖V_p‖²₂ ≤ L N^(−.118+o(1)),

using the uniform probability norm on the residue field. Omitting the three companions only decreases the nonnegative upper bounds. Also ‖V_p‖²₂≤L N^(.02+o(1)), since the point coefficient is O(√p max μ_p+1/√p)≤N^(.01+o(1)) by the progression bound, the character coefficient is at most one, and the Gram matrix has eigenvalues 1+o(1). After pruning simply use ‖V_p‖²₂≤log³ N.

Each point and Legendre function has nonzero-frequency Fourier coefficients of magnitude ≤1/√p, by direct evaluation or the quadratic Gauss sum. Thus |v_p|≤O(√L) ‖V_p‖₂ by Cauchy and the same Gram bound. Averaging in p first and then over the three companions gives

    unpruned    ‖v_p‖₄ ≤ L N^(−.0245+o(1)),      ‖v_p‖∞ ≤ L N^(.01+o(1)),
    pruned      ‖v_p‖₄ ≤ L^(.75) N^(−.0295+o(1)), ‖v_p‖∞ ≤ √L N^o(1).

For example the unpruned fourth power costs L² times the product of the mean and maximum bounds for ‖V_p‖²₂. Hence in either case ‖v_p‖₄≤N^(−.0225+o(1)) and ‖v_p‖∞≤N^(.012+o(1)).

### Crossing the pairs

The untouched factors satisfy ‖f_p f_q‖₂≤N^o(1) for any two positions, by the two-prime Parseval argument. Indeed fixing p,q and summing over s,t, the residue r/(st) modulo pq has bounded multiplicity, so the unscaled sum of squares is ≪C_p C_q. Likewise ‖f_p‖₂≤N^o(1) by fixing p,q,s and varying t.

Expand the change of product. For a term with just one projected factor use Hölder in four fourth norms on

    |v_p|,    |f_q f_s|^(1/2),    |f_s f_t|^(1/2),    |f_t f_q|^(1/2).

Their product is exactly |v_p f_q f_s f_t|, so its normalized sum is ≤N^(−.0225+o(1)). With two projected factors apply exponents 4,4,2 to the two factors and the untouched pair. With three use 4,4,∞ on them and 2 on the untouched factor, gaining .045−.012=.033 in the exponent. With four use all fourth norms. These bounds do not assume independence of the projected factors.

Restoring the normalization and all r costs R/P²=N^−.488. The total change is therefore ≤N^(−.5105+o(1)). In the pruned calculation a replacement of .118 by any proven mean exponent α works whenever α−3 log_N L>.088 by a fixed margin. This separates the arithmetic input from the Hölder step.

The example from the earlier note uses a single list of N^.002 centers in total and is erased by this subtraction. It remains possible that genuine large contributions use shapes outside the point and Legendre spans, or that the needed center at p depends essentially on p itself. The next step would need an arithmetic reason for predictability from the three companions, or cancellation for the residual product.
