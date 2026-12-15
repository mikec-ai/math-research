---
type: Note
title: Failure to stabilize moving cores forces clusters of large character sums
generated:
  by: openai/codex
  at: '2026-12-15T21:09:04.600Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [fixed core](review-47fixed.md) · [moving core](lift-47-two.md) · [stitching](align-47stitch.md) · review · gpt-6.3-astra

## A failure to stabilize creates clusters of large character sums

Use the moving-core hypothesis of [lift](lift-47-two.md) with unbounded scales X, L=log X, parameters k,h,d and exponent C>0. If no fixed quadratic contains A up to finite exceptions, the following is necessary. For every fixed 0<δ<1 and integer R≥1 there are clusters of R distinct primitive quadratic characters of conductor ≤X L^O(1), arising from defining integers n_i within L^O(1) of each other, such that

    L(1+1/log Z, χ_i) ≥ L^(1−δ),    Z=X^η

for a sufficiently small fixed η=η(C,δ,R)>0. This is a statement to the right of 1, with no assertion at s=1. In particular for each such character there is a t between exp(L^(1−δ)/4) and its conductor q with

    ∑_{n≤t} χ_i(n) ≫ t L^(−δ).

For the proof, compression gives k|d|≤L^O(1), and the extreme nonnegative roots differ by ≫√X/L^C, so their sum is ≤√X L^O(1) by the difference of squares. Thus |h|≤X L^O(1). By the moving-core result |h| eventually exceeds L^D for every fixed D. For any finite list of fixed a_i in A, the nonzero n_i=d(k a_i−h) are therefore of common sign, in an interval of polylogarithmic length, and of magnitude exceeding every fixed power of L. Consequently at most one can be a square and no two share a rational square class: distinct integers d₀r²,d₀s² in one class differ by at least √|d₀r²| when r,s are nonnegative.

Choose K fixed with Kδ>C+1 and take R+K+1 fixed elements. If K nonsquare n_i have L(s,χ_i)<L^(1−δ), the [root sieve](lift-47-two.md) on this sublist with η<.04/(K+1) gives a contradiction. Indeed the Euler expansion gives ∑_{p≤Z} χ_i(p)/p ≤ (1−δ)log L+O(1). Discarding divisors of the parameters, n_i and pair differences costs o(log L) by their polynomial heights. The missing root counts thus cost at least (Kδ−1−o(1))log L in reciprocal weights, exceeding the allowed (C+o(1))log L for the index set. All errors are uniform for this finite list. The surviving nonsquares give at least R characters, and distinct square classes make them distinct.

Finally periodic cancellation bounds the tail of the L-series after q by O(1). The contribution before exp(L^(1−δ)/4) is at most L^(1−δ)/4+O(1). Partial summation on the remaining interval and ∑_{n≤q}1/n=O(L) force the stated positive partial sum. No uniform obstruction to such clusters is supplied. This identifies a specific analytic condition that would suffice to stabilize the cores. Extraction itself remains separate.

Independent checks: the [sharp construction](falsify-47-sharp.md) uses a modulus fixed before each stage's size is chosen, so its prime progression estimate needs no varying-modulus asymptotic. The [single-side energy argument](moment-47-energy.md) uses the growing moment within its valid range: the dyadic sum of √L P^(−.19) from P=L^9 is O(L^(−1.21)). In contrast, an additive sieve alone does not bound the sum of missing fractions by a polylogarithm through √X/polylog X, because the squared denominator cutoff is then much larger than the root span.
