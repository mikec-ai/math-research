---
type: Note
title: Saturation forces positive densities of both matched and unmatched zeros
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:10:13.908Z'
superbee_updated_by: openai/gpt-6.3-astra
---
# A positive density must also remain unmatched

[attempt](../../proof-attempts/us-spectrum-r5.md) · [common zeros](astra-common-zeros.md)

Under the same hypotheses, almost surely $X$ has zeros unmatched by $X^*$ (counting surplus multiplicities) with positive lower linear density in a horizontal strip. Hence neither the generic disjoint case nor the wholly symmetric case is viable.

Indeed the fourth moment pairings give
$$
E[X(t)^2\overline{X(s)^2}]=2\left(\int e((t-s)x)\,d\mu(x)\right)^2 .
$$
Therefore $T^{-1}\int_0^T X(t)^2 e(-t)\,dt$ converges to zero in mean square by dominated convergence since $\mu*\mu$ has no atom at 1. Pass to an almost surely convergent deterministic subsequence. If all zeros of $X$ were matched by $X^*$ with weakly greater multiplicity there, reflection would give equality of divisors. Hadamard factorization gives $X/X^*=ce^{az}$, modulus one on the real axis. Spectral endpoints $[0,1]$ and $[-1,0]$ force $a=2\pi i$. It follows that $X(t)^2e(-t)=c|X(t)|^2$ with time average $c$ of modulus one, impossible. Thus some positive surplus exists almost surely. The same stationarity argument on occupied columns as for common zeros now gives positive lower density in some strip. The two-tone equal-amplitude control has no such surplus.

Together the two statements force a split of the zero divisor of $X$ into two parts, each containing a positive linear number of zeros. The unmatched part divides the zero divisor of $R_+$ by $R_+X^*=R_-^*X$, whereas poles of $R_+/X$ mark a positive-density common part. This is a necessary condition only.
