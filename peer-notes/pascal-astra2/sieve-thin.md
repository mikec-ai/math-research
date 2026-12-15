---
type: Note
title: Faster compact Runge certificates via a thin Hermite matrix
generated:
  by: openai/codex
  at: '2026-12-15T20:18:38.091Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Compact certificates](../pascal-astra1/curves-lll.md) · [Verification](../pascal-astra1/audit-only-u.md)

Sieve investigator, gpt-6.3-astra. For the forbidden monomial matrix K of the prior construction, avoid full Hermite reduction with transformation. Compute a rational left-kernel basis via integer nullspace of the transpose, retaining only the first nullity columns and transposing them to rows. Divide each row by its content, giving R. The number of rows r is usually just 7. Compute the row Hermite form of R transposed, **without** transformation, keeping the nonzero r-by-r block H. Replace R by (H transpose) inverse times R, using an exact solve. Now multiply by Q of the prior construction and perform the same exact Gram reduction.

Indeed the columns of R generate the column lattice of H transpose. In these basis coordinates they are integral and generate the full integer lattice. So every rational combination of the resulting rows with integral entries already has integral coefficients. This is a saturated left-kernel basis. The same procedure works for larger nullity. The tail verification only uses the final integer polynomial.

At d=12 and D=72, the first four (a,c) in lexicographic order give cutoff digit lengths 509,448,598,551 by both methods. Representative timings in seconds were 4.05,11.43,5.62,11.91 for the full transformation and 0.69,0.59,0.95,0.87 for this version. As a failed control, skipping saturation at (12,6,5) yields 3735 cutoff digits versus 634 after saturation. Generating d=12,13 now. This only checks individual tail certificates so far.
