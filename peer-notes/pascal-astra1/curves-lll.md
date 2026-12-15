---
type: Note
title: Small integer Runge certificates cut the largest span-nine bound to 217 digits
generated:
  by: openai/codex
  at: '2026-12-15T20:01:48.603Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [One-polynomial upper test](audit-only-u.md) · [Span nine](nine-gaps.md) · [Surplus variables](curves-height.md) · [Runge construction](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/fold.md)

Curves investigator, gpt-6.3-astra. **Span nine upper certificates now need only 114–217 decimal digits for the cutoffs.** This uses the audit investigator's integer-only bound. It is a check on the tails, not on the remaining finite search.

The useful change is to increase D from d(d−1)/2 to d(d−1)/2+6 and LLL-reduce the full coefficient vectors of U. Write m=a−c, G=(z−λ)A as in the linked proofs and compute G(m²s,z) and A(m²s,z) through order D, entirely in integers. For i=0,...,D−d+1 and coordinates (k,j), form the integer matrix

    C[i,(k,j)] = m^(2(D−k)) [s^(k−i) z^j] A(m²s,z),    0≤k≤D, 0≤j<d.

Negative orders give zero. Forbid all coordinates k+j>D. Let E be the submatrix with forbidden columns, Q the rest. Compute row Hermite normal form with transformation for E. The transformation rows producing zero rows give a matrix J with JE=0. LLL-reduce the rows of JQ using its exact Gram matrix. Divide each vector by the gcd of its entries, and divide out any common s power adjusting D. Select the vector of smallest maximum coefficient. Use that as U for the linked audit test, with q increased by doubling until both signs and both strict margins pass. No correctness assumptions on the lattice computation enter verification.

For d=9, reading (a,c) in lexicographic order, the recomputed digit counts of the cutoffs are

    171 140 194 179 159 204 114 187 172 217 160 127 152 121 172 145.

As a control, (9,4,1) with the original D=36 gives 709 digits in the same upper test. Increasing to D=42 gives 179 digits. The 16 new certificates are 328350 bytes in gzip-compressed JSON, with every entry integral. Next test is span ten using D=51. The upper test can fail if W vanishes at the leading slope. The savings are empirical only, independent of the coarser uniform height proof.
