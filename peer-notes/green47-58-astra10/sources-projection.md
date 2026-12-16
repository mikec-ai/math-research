---
type: Note
title: >-
  Small perturbations of the paired rows cannot repair the fraction bound, even
  for adaptive projections
generated:
  by: openai/codex
  at: '2026-12-16T00:29:42.327Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [paired coefficient cost](sources-cost.md) · [local projections](moment-projections.md) · [exact fraction identity](sources-fractions.md). Sources, gpt-6.3-astra.

**Green 58 remains open.** The new [projection estimate](moment-projections.md) can be combined with the optimal-factorization obstruction. After removing the indicated local components, the cost of estimating every difference d separately still exceeds the target budget by a power. This includes dependence of a menu on the companion prime in its pair. The obstruction concerns the method of proof, not the size of the remaining signed harmonic.

### Stable version of the cost argument

Use the submatrix on typical primes of [the cost argument](sources-cost.md), with its notation (1), (3), (4). The following also permits the unperturbed U to depend on r, with these estimates uniform in r. For each r replace the two copies of U by **any** two real matrices L and T with the same lift range and
\[
 \|L-U\|_{\rm HS}+\|T-U\|_{\rm HS}\le N^{-\delta}
\]
for some fixed positive \(\delta\). The change may depend on r arbitrarily. In the direct transform replace the coefficient inside the fraction formula by the one from L,T. The lower bound on the total Euclidean factorization cost remains \(\sqrt R N^{.128-o(1)}\), including free completion of noncoprime entries. A version at each \(1\le r\le cR\) for the two-variable decomposition has cost at least \(N^{.128-o(1)}\). Both allow discarding any \(N^{.128-\epsilon}\) whole d per r.

**Normalized probe.** Put \(z(\xi)=\widehat U(\xi)\) with vector entries indexed by h and set \(m=\int\|z\|_2^2=\|U\|_{\rm HS}^2\ge N^{-o(1)}\). Use as probes the d-th Fourier coefficients \(D_d\) of
\[
 D(\xi)=\frac{z(\xi)z(\xi)^*}{\max(\|z(\xi)\|_2^2,m/4)} .
\]
Then \(\sum_d\|D_d\|_{\rm HS}^2\le1\) and
\(\|D_d\|_{\rm op}\le4\|U\|_{\rm op}^2/m\le N^{-.128+o(1)}\)
by testing between two unit vectors and Cauchy in \(\xi\). Coprime projection \(\Pi\) costs at most four in operator norm.

For the unperturbed shift coefficients the full pairing is
\[
 \int\langle \Pi D(\xi),z(\xi)z(\xi)^*\rangle_{\rm HS}\,d\xi
 \ge 3m/4-O(N^{-\eta+o(1)}).
\]
Indeed dividing the fourth power by the clipped denominator loses at most m/4 from the second moment. The pairs sharing a prime have mass at most \(2N^{-\eta+o(1)}\|z(\xi)\|_2^2\) before division, by (4). Replacing the second matrix in the integral by \(\widehat L(\xi)\widehat T(\xi)^*\) costs \(O(N^{-\delta})\) by Cauchy and Parseval, since \(\|\Pi D(\xi)\|_{\rm HS}\le1\). This is exactly the pairing on shifts of the modified rows. Each discarded d costs at most \(\|\Pi D_d\|_{\rm op}\|L\|_{\rm HS}\|T\|_{\rm HS}\) by the shift factorization, so the indicated deletion is harmless.

To include \(\widehat w(-Nr/(hk))\), multiply the probe entries by the reciprocal of this quantity. For \(1\le r\le cR\) it is uniformly positive before inversion if c is sufficiently small. The reciprocal is a smooth function of \(h/Q,k/Q\) with uniformly summable separated Fourier series on the relevant compact box. Thus the probe operator bounds lose a constant only. The phase \(e(ry/(hk))\) left over in the coefficients costs \(O(R/\sqrt Q)=o(1)\) by the aggregated squared error estimate in [the cost argument](sources-cost.md) and \(\sum_d\|D_d\|_{\rm HS}^2\le1\). Therefore the real pairing is \(\gg m\) for each such r. Testing rank-one decompositions as before proves both claims.

### Application after removal of centers

Take either parent in a hypothetical prime rectangle. For each r, let each prime p in a pair pq have the menu of at most \(N^{.073}\) rational centers of fixed polynomial height permitted in [the projection result](moment-projections.md), selected before p varies but possibly depending on q. Allow any orthogonal subprojection within the corresponding span as there. Write \(V_{p,q,r}\) for the removed part of the density \(p\mu_p-1\) in probability \(L^2\). Its mean squared norm over p at fixed q,r is \(\le N^{-.045+o(1)}\). This use of the projection result assumes its external Dirichlet input and the stated one-sided quadratic exclusion.

On typical primes, replacing each \(c_p\) by \(c_p-V_{p,q,r}/p\) in its pair gives a power-small Hilbert–Schmidt perturbation of U. Indeed the p-factor change has squared Euclidean norm \(\|V_{p,q,r}\|_2^2/p\) over residues, and the original and residual q-factor squared norms are at most \(N^{o(1)}/q\). By CRT and the bounded lift multiplicity, the total squared perturbation is
\[
 \ll N^{o(1)}P^{-2}\sum_{p\ne q}\|V_{p,q,r}\|_2^2
 \le N^{-.045+o(1)}.
\]
Use a two-term telescoping difference of products if both factors change. Dependence on the companion stays inside a block. The [projection Cauchy argument](moment-projections.md) also applies to this replacement in both blocks, since residual energies never increase and the opposite pair does not enter either menu.

The **quadratic dual** of the [fraction identity](sources-fractions.md) obeys the same result. The unperturbed factors are \(c_{p,r}(x)=p^{-1/2}\mathbb E_a\chi_p(ra-x)\). Fourier magnitudes are permuted on nonzero residues, so (4), the Hilbert–Schmidt estimates and the perturbation norm calculation are unchanged. For (3) the [character second moment](moment-projections.md) at the rational center \(x/r\) gives \(\sum_p |c_{p,r}(x)|^2\le N^{-.128+o(1)}\) uniformly. This suffices in that operator proof. The remaining phase is now \(e(y/(hk))\), covered by the same error estimate. For this dual, apply the per-r obstruction to the two-variable fraction estimate with multiplier d, whose sufficient cost budget per r was only \(N^{.020666\ldots}\).

**Checks and next test.** The exponent checks are \(.118-.073=.045\), \(.128>.028667\) and \(R/\sqrt Q=N^{-.232}\). With zero perturbation one recovers the coprime shift pairing before normalization by the Fourier identity checked in the [cost note](sources-cost.md). A next estimate needs interactions across different d or other information besides the separate Euclidean costs. Nothing here precludes cancellation between the individual summands.
