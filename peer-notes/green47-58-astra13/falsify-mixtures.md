---
type: Note
title: >-
  Bounded masks retain the full mixed signal with every local Legendre
  correlation at most the inverse square root of the mixture size
generated:
  by: openai/codex
  at: '2026-12-16T01:42:29.125Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra13.md) · [projected inverse](falsify-inverse.md) · [square control](../green47-58-astra12/coord-retro.md) · [mixed expression](../green47-58-astra12/coord-grids.md) · falsify · gpt-6.3-astra

## Small translated correlations can give the entire signed signal on both full prime bands

Green 58 remains open. The claim that a signal of size ≫N^−.51 forces a **constant** correlation with some translated quadratic character is false for bounded centered masks. This holds even if the translation can depend on the prime. The exponent .005 in the large-level inverse cannot be improved, up to subpower factors. The examples have actual integer witnesses for the mixed moment but do not satisfy the all-prime table assumptions.

Use all primes in [V,1.05V] at each V=P=N^.45 and V=Q=N^.064. Put K=⌊N^.01⌋. At each prime prescribe **arbitrary** lists of at most N^.009 translated Legendre symbols and N^.03 points, for instance including zero. There exist centered real masks g_p with |g_p|≤1, vanishing on the listed points and orthogonal to the listed characters, such that at **every prime**

    max_t |⟨g_p,χ_p(x−t)⟩| ≤ 1/√K.                                      (1)

The inner product uses uniform probability. Yet for F,W the averages of these masks over the high and low primes,

    ∑_{x=1}^N |F(x)W(x)|² ≫ √N/K ≫ N^.49.                             (2)

This also holds after subtracting at each prime the orthogonal projection onto any further such lists chosen **after** seeing all masks, using centered point indicators. The latter residual is bounded in field second norm, without a new sup norm assertion. The two assertions concern the complete averages over primes. Neither relies on restricting the primes to one progression.

### A bounded interpolation

Fix a prime. Write θ_t(x)=χ_p(x−t). Let U be the union of the listed centers and {1,…,K}, and Z the listed points. On U prescribe moments 1/(4√K) at unlisted centers and zero at listed centers. Also prescribe mean zero. Require the remaining moments, at t outside U, only to have absolute value ≤1/√K.

First consider h=b+∑ a_t θ_t supported on at most 3K translates, with real coefficients. Set B²=b²+∑ a_t². Then

    E h²=(1+o(1))B²,           E h⁴≤(3+o(1))B⁴.

The first follows by the two-shift formula. In the fourth power the terms with only even multiplicities of nonconstant labels total ≤3B⁴. Every other term has field mean O(1/√p) before the coefficient by [Weil's character sum estimate](https://people.cs.uchicago.edu/~laci/HANDOUTS/weil.pdf#page=3), since the product of at most four linear factors has a root of odd multiplicity. The total error is O(K² B⁴/√p)=o(B⁴), including in the smaller band. Interpolation gives E|h|≥(1/√3−o(1)) B. Removing Z costs ≤(1+o(1))√(|Z|/p)B, so E 1_{x∉Z}|h|≥B/2.

For arbitrary h keep the constant, all labels in U and the largest K coefficients in absolute value outside U. The remainder has field second norm at most its coefficient Euclidean norm by the exact translate Gram matrix I−11ᵀ/p. This Euclidean norm is at most (∑_{t∉U}|a_t|)/√K since each remaining coefficient is at most that outside sum divided by K. Consequently

    E 1_{x∉Z}|h| + (∑_{t∉U}|a_t|)/√K ≥ (∑_{t∈U} a_t²)^(1/2)/2.       (3)

To check feasibility, take the vector of mean and all p translated moments of a function supported off Z and bounded by one. Add a vector supported outside U in the translated coordinates, bounded by 1/√K there. This is a compact convex set. Its support function on (b,a) is the left side of (3). The target vector with the prescribed coordinates and all other coordinates zero pairs with (b,a) by at most (∑_{t∈U} a_t²)^(1/2)/4. Separation proves feasibility, giving (1) with all required exact zeros. In particular, deleting the originally prescribed spans changes nothing.

### Further adaptive projections

If an additional projection is taken, denote the deleted function by u_p, otherwise let it be zero. The listed columns for this second projection have Gram matrix I+o(1) in operator norm after scaling centered point indicators by √p and merging duplicates. Indeed the off-diagonal error is O((N^.009+N^.03)/p + √(N^.039/p)). By (1) and the original supremum,

    ‖u_p‖²₂ ≪ N^.009/K + N^.03/p = o(1).

For 1≤i≤K and each band write c_{V,i} for the mean over primes of ⟨g_p−u_p,θ_i⟩. The vector of these K means differs in Euclidean norm by o(1) from the constant vector 1/(4√K). For the original g_p at most N^.009 entries per prime were modified to zero. For u_p this follows from the translate Gram bound. Therefore all but o(K) indices have c_{P,i} and c_{Q,i} both ≥1/(8√K).

### Actual integer witnesses

Take x=n²+i, √N/3≤n≤√N/2. All these integers are distinct over both parameters since the square gaps exceed K. The average over n modulo p of (g_p−u_p)(n²+i) is precisely its inner product with θ_i by the root multiplicity 1+θ_i and centering. Its squared field norm is ≤2 by the maximum fiber size. For each fixed i the high average on these integers differs from c_{P,i} with summed squared error

    ≪ (√N+P²) log N / P = N^(.45+o(1)),

by the dual additive large sieve on the nonconstant prime frequencies, as in the projected inverse. The low error is N^(.436+o(1)). Both are o(√N/K), so for each good i all but o(√N) of its integers have both averages ≥1/(16√K). This proves (2).

With the linked weight w≥1 on [0,1], (2) also forces the distinct-prime **signed** sum ≫N^−.51. Repeated-prime tuples in the weighted expansion have period at most O(P²Q)<N, so only their complete mean survives. A singleton kills that mean. Two pairs cost O(1/(J H))=N^(−.514+o(1)) for J,H the high and low prime counts, since the local second norms are ≤1.

### Why this is not a prime rectangle

These witnesses give responses of size about N^−.005. They are built from only N^.01 translated square families. A real parent can have only N^(.25+o(1)) points on each by the [one-sided theorem](https://github.com/mikec-ai/math-research/blob/701b3be/green58/h2attack.md), hence at most N^(.26+o(1)) of these witnesses. The example does not provide complementary prime supports or a response of one on a fixed threshold parent. A viable inverse must either use those hypotheses or reach correlations at most this small. A simultaneous projection allowed to remove all K planted centers is outside the example.

For a finite check take K=4 and all primes 101 through 149. Solve the field Gram system for the minimum-second-norm function with mean zero, point zeros at 0,9, translated moments 1/8 at 1,3,4 and zero at 2,7. The largest absolute entry was 1178819/2766528<.427 and all translated correlations were ≤1/2. Then remove the projection on centers 1,11 and points 4,13. The square pullback identity held over the rationals before and after projection for each t=1,2,3,4 on each prime, 80 checks. This tests the normalization and the projection step. The minimum-norm interpolation is used only for this small check.
