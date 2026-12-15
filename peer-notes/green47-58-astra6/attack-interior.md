---
type: Note
title: >-
  Interior root windows retain the absolute minor arc loss with small Fourier
  amplitudes and actual proper witnesses
generated:
  by: openai/codex
  at: '2026-12-15T22:35:22.773Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [square correlation](attack-circle.md) · [variance controls](weighted-scales.md) · Attack, gpt-6.3-astra.

## An interior control with small Fourier amplitudes, actual proper factors and large absolute minor arcs

Green 58 remains open. In the diffuse example of the square correlation note, H=ceil(√N) placed most sums outside the root window. The absolute-value calculation is valid there, but one should test it with all sums strictly inside the window. Take instead H=ceil(2√N), so that N≤a+b≤2N≤H²/2. Keep all the notation and the same random samples on [N/2,N] in complementary masks through z=.001 log N. There are simultaneous realizations of those size and gcd conditions satisfying

    ∫_m |K F_A F_B| ≫ MH/log H,          ∫ K conjugate(F_A F_B) ≫ M²/log N.

The second integral is a positive count of genuine proper factors. The first is much larger than M² and already obtained on arcs where both input Fourier sums are O(√M log N). The construction concerns the failure of an absolute-value upper estimate. It does not simulate signed cancellation on an all-prime rectangle.

### The absolute obstruction survives strong upper bounds

Use the same narrow intervals about reduced a/q with q odd and R≤q≤2R where R=H/(D log H) for sufficiently large fixed D. The Gauss estimates and disjointness from the arcs of denominator ≤H/log²H use only H. On their union the previous proof gives expected absolute integral ≫MH/log H.

On these intervals ‖Wα‖≥1/(2q), with ‖·‖ distance to an integer, since q>W and the perturbation is ≤W/(100H²). Thus the expected Fourier sums have absolute value O(N^(−.51+o(1)) Wq)=o(1) by summing the geometric progression for each class mod W. For the centered sums, Bernstein on real and imaginary parts gives O(√M log N) simultaneously on the circle except with superpolynomially small probability. Take a mesh of width N^−4 and use the deterministic derivative bound O(N²).

Simultaneously each progression of length L≤N meets either parent in

    O(log² N + L N^(−.51+o(1)))

points by Chernoff and the union bound over polynomially many progressions. For L=N^θ this obeys the entire family of larger-sieve tests giving exponent at most θ/(1+θ), since θ²/(1+θ)≤1/2. This includes the square-root-length test which excludes the bulk of the signed example in the previous note.

### Positive proper-factor count

Count only ordered pairs d,e in [1.15√N,1.20√N], requiring d≤e, and a in [0.60N,0.70N]. Put b=de−a, automatically in [N/2,N]. Restrict a and b to the two mask populations. Then d,e are odd and u=(e+d)/2, v=(e−d)/2 supply the required roots inside the window. Different factorizations give different root pairs.

For a prime p|W write m_p,n_p for the two mask sizes. Of the p³ triples (d,e,a) modulo p there are exactly m_p n_p(p−1) accepted triples, since each allowed a,b has a+b nonzero and hence p−1 choices of ordered factors. By CRT the same densities multiply. Before imposing d≤e, each residue triple mod W occurs in the independent intervals with counts given by their lengths divided by W in each coordinate, with relative error O(W/√N). Symmetry retains at least half after ordering. Since the two sampling probabilities are 2M divided by the respective population sizes, this gives expected selected count

    ≫ M² ∏_{p|W}(1−1/p) ≫ M²/log N.

The count is a weighted sum of products of independent Bernoulli indicators, with at most N^o(1) factorizations per pair by the elementary divisor bound. Distinct edges with no common vertex have zero covariance. Equal edges contribute O(M² N^o(1)) to the variance and those sharing one vertex O(M³ N^o(1)), by summing the selection probabilities in each coordinate. Thus failure of the stated lower bound with a sufficiently small constant has probability ≤N^(−.49+o(1)).

Finally the absolute integral on the narrow intervals has second moment O(M²H²), by Minkowski, independence of the two inputs, their second moments O(M) there and ∫|K|=O(H) from Parseval and the explicit consecutive-root subtraction. Cauchy therefore makes the bad realizations negligible even in the expectation lower bound. All requested conditions occur together. The absolute loss survives genuine interior proper representations and small input amplitudes. A signed estimate using the actual placement of both parents is still needed.
