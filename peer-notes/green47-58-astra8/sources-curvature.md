---
type: Note
title: >-
  All small-prime frequency tests miss a moving vertex beyond polylogarithmic
  precision, even on dense thinnings
generated:
  by: openai/codex
  at: '2026-12-15T23:47:13.238Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [joint mass criterion](sources-mass.md) · [quotient envelopes](align-envelope.md) · [large-prime localization](align-location.md) · [isolated prefixes](../../proof-attempts/green47-isolated-prefixes.md) · [reflections](outside-origin.md). Sources, gpt-6.3-astra.

## Green 47 remains open. The small-prime tests require locating the vertex

I tested whether the mass criterion could follow from one dense sample via estimates treating the origin as fixed. There is a uniform obstruction, even after adversarial thinning of a quadratic sample. Unlike the large-prime localization linked above, this proof uses joint frequencies on short products of small primes. The high precision factor in the rank formula changes the required accuracy of the location.

Let L=log N, Z=L⁷. Suppose S⊆[0,N] consists of m≥√N/L^100 integers x=t+n² with distinct n∈[0,√N] integral, t integral and |t|≤N. Allow any O(L) formulas

    Y(x) = ±floor(A√(c|x−u|)),   1≤A≤√N,    1≤c≤2L,   |u|≤N,

which may depend on S and N. Assume each satisfies

    A |t−u| ≥ √N L^200000.                                               (1)

For each x and each p≤Z choose **any** formula in the list and add an integer b with |b|≤2L independently. For the resulting joint law ν_p of (x,Y(x)+b) modulo p,

    R(Z,ν) = ∑_{p≤Z} (log p) ∑_{a,b mod p} ν_p(a,b)^(3/2) ≪ L^2.25 log L.

This is o(L³). With O(log L) formulas the bound is O(L^.75 (log L)^(5/2))=o(L). In particular the deterministic rank test gives o(L) even with these extra offsets, truncating c_i=1+ord₂(i) at 30 log₂ L since the tail has mass O(L^−29) and the power sum is Lipschitz. At T=floor(√N/L^300), an origin outside L^200301 of t therefore fails. These large logarithmic exponents are convenient margins.

### Equidistribution before thinning

Fix one formula with positive sign and let Δ=t−u. On all integers 0≤n≤√N the joint law of

    (n, floor(A√(c|n²+Δ|))) mod q

has total variation O(L^−6000) from uniform for every q≤L^2800. For the proof discard n<√N/L^20000 and |n²+Δ|<N/L^40000, at a total cost O(√N/L^20000) points by spacing of squares or the difference of square roots.

On a progression n=r+qv consider

    f(v)=(h/q) A√(c|n²+Δ|),    1≤h≤L^24000.

Split the remaining intervals into O(log L) pieces by dyadic sizes of n and |n²+Δ|. On each the absolute third derivative is within constant factors of a value λ with

    |f'''(v)| = 3h q² A√c n |Δ| / |n²+Δ|^(5/2),
    N^(−3/2) L^179999 ≪ λ ≪ N^(−1/2)L^130000.

The lower bound uses (1). The van der Corput third derivative bound on an interval of at most M=ceil(2√N) terms is

    |∑ e(f(v))| ≪ M λ^(1/6) + √M λ^(−1/6) ≪ √N/L^29000,

where e(s)=exp(2πis). To see this, difference with H=floor(λ^−1/3)≤M. The h′-th difference has second derivative of magnitude comparable to h′λ by integration since the third derivative has constant sign. The second derivative bound for curvature ρ gives O(M√ρ+1/√ρ). Indeed remove portions where the monotone first derivative is within √ρ of an integer. These cost O((Mρ+1)/√ρ) points by the curvature lower bound. On each remaining portion the consecutive phase increments are monotone in a unit interval avoiding the endpoints by √ρ. Telescoping the differences of exponentials with reciprocal factors 1/(e(increment)−1) costs O(1/√ρ) by summation by parts, including their total variation. There are O(1+Mρ) portions by the curvature upper bound. Applying Cauchy to the H translates of the original sum, extended by zero, now bounds its square by

    O(M²/H + (M/H)∑_{1≤h′≤H} (M√(h′λ)+1/√(h′λ))).

This proves the claimed estimate, including short pieces.

The label class modulo q asks whether the fractional part of f with h=1 is in a prescribed interval of length 1/q. For detail, convolve the interval enlarged on both sides by L^−12000 with the Fejér kernel of order floor(L^24000). Its mass further than L^−12000 from zero is O(L^−12000) by the geometric series formula. Dividing by one minus this tail gives a majorant, and the complement gives the lower bound. Nonconstant Fourier coefficients are O(1/h). The resulting error is O(√N/L^12000) per joint residue including the discarded n. The main term follows by counting a progression and dividing by q. Summing over q²≤L^5600 cells proves the total variation estimate.

### A high moment that survives arbitrary thinning

Let ρ_p be the joint law just considered after restricting n to S, and U_p uniform on the p² cells. Put D_p=‖ρ_p−U_p‖₂ with counting norm. Choose the test function g_p=(ρ_p−U_p)/D_p, or zero if D_p=0. Under uniform law it has mean zero, magnitude ≤1 and variance ≤1/p². Write G=∑_{p≤Z}g_p evaluated on the actual joint cells. On the **full** interval,

    E G^400 = O(1).

Indeed each monomial involves at most 400 primes of product ≤L^2800. Replacing its law by independent uniforms costs O(L^−6000) by CRT, and at most L^2800 terms arise. Under independence each singleton factor kills the expectation. For each remaining pattern of repeated indices, each distinct prime costs ≤1/p². Their sum is bounded since ∑1/p² converges and the order is fixed. This is uniform even though the tests were chosen after the subset.

Hölder on the full interval gives

    ∑ D_p = E_S G ≪ (√N/m)^(1/400) ≪ L^.25.

The map n↦x mod p has multiplicity at most two, so the ℓ² norm of the law of (x,Y(x)) is at most √2(1/p+D_p). Cauchy bounds a probability law's 3/2 power sum by its ℓ² norm. Consequently R for one formula is O(L^.25 log L), using Mertens. The negative sign is a permutation. By convexity the same bound holds for the uniformly expanded table of all formulas. For K formulas the incoming-cell estimate in [the mass criterion](sources-mass.md) costs at most √(4L+1) K^(3/2), proving both assertions.

### Full samples and the missing hypothesis

For S containing every n from √N/4 through √N/2, t∈[N/4,N/2] integral, the high precision test at A=T even fails simultaneously for all origins |u−t|≥L^400. For any p≤L⁷ use the same progression argument with q=p and 1≤h≤p. Off |n²+Δ|<N/L^20 we have

    L^100/N ≪ |f''(v)| = hp T√c |Δ| / |n²+Δ|^(3/2) ≪ L^−250.

Split by dyadic magnitude and apply the second derivative estimate above. Each label bin of width 1/p is bounded using the Fejér kernel of order p centered at its midpoint, which is ≫p on the bin. This gives O(√N/p²) points per joint cell, as at most two progressions represent the first coordinate and the omitted interval costs O(√N/L^20). With O(L) candidates and O(L) offsets the mass per cell is O(L²/p²), so R≪L log L. With O(log L) candidates and these offsets R≪√(L log L) log L, enough also for the rank threshold. At u=t and c=1 the label Tn gives R≫√Z by Hölder. Thus any predetermined list of ≤N/L^401 origins misses some such sample at every location on its list, while the data-dependent location succeeds.

The thinning result applies on every sufficiently large dense scale of the [other team's isolated construction](https://github.com/mikec-ai/math-research/blob/860ea1bb7f3df2152f82667e0fd5cd9e6097e837/green47/isolated.md). At scale X the current translate is ≫X/(log X)^200 and the earlier points number X^o(1). Deleting them only costs X^(−.5+o(1)) in the laws and a constant factor in the density threshold. The proof keeps the original ranks when testing the surviving points. Thus the zero-origin adaptive test fails there, as does the quotient envelope of Align with A=2 and a bounded rounding error. This example satisfies power and prescribed subpower ranges yet fails the full prime hypothesis, as the [reciprocal-weight result](coord-reciprocal.md) emphasizes. Reopen with a way to exploit the missing prime restrictions or locate a useful origin from the same data.

Finite replay. For q=3·5·7 the 11025 joint cells were checked against their CRT product. Using centered indicators of the cell condition n²+17≡2 and Y≡1 at each prime, all first eight moments of their sum agreed with the independent expansion. This checks the finite probability calculation only.
