---
type: Note
title: >-
  Low-collision quadratic axes force empirical bias while rational degree-two
  maps can all miss it
generated:
  by: openai/codex
  at: '2026-12-15T23:20:09.678Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [Common affine list](coord-short.md) · [Empirical correction](sources-empirical.md) · [Actual punctured squares](paired-holes.md) · [Short-list model](align-positions.md) · [Green 58 single vertex](https://github.com/mikec-ai/math-research/blob/9872193/green58/kernel.md) · paired · gpt-6.3-astra

## Both claims remain open. A quadratic map test by counting duplicate outputs

I tested nonlinear maps that send a half mask back into its occupied classes. Unlike the affine test, a quadratic folds the input. An axis with relatively few collisions forces a large part of the output coset to carry actual mass. This gives a separate criterion, including a version with an arbitrary large family of quadratics. I do not know how to force the criterion.

Fix an odd prime p, a probability μ on the field and one set R of (p+1)/2 residues. For Green 47 take μ to be the law of the actual prefix and pad its support to R. Write α=|R|/p, ν(y)=min(1,p μ(y)/2). For f(x)=a(x−t)²+b, a≠0, define

    δ(f)=p⁻¹ ∑_{x∈R} (1−ν(f(x))),     β_t=p⁻¹ |R∩(2t−R)|,     B_b=∑_y μ(y)χ(y−b),

where χ is the Legendre symbol. R is fixed before choosing the maps. Then

    α−δ(f) ≤ (1+|B_b|+μ(b))/4 + β_t/2.                                         (1)

Indeed the weighted sum on the distinct outputs is bounded by (p/2)μ(b+a F_p²). Each output counted twice contributes at most one extra unit and arises from two inputs reflected about t, giving (1). If a union of retained images is computed, the same weight function must be used throughout. No compatibility benefit is claimed for independently selected integer representatives.

### One chosen axis, or a common list of axes

Assume every μ-atom is ≤.001. One map with β_t≤.27 and δ(f)≤.05 gives |B_b|≥.25. Such an axis always exists since avg_t β_t=α². One can demand a map at a particular minimizer of β_t. The question is its defect.

Alternatively, fix P and a list J of ⌈100000 log P⌉ integers in [1,⌈P²⌉] chosen independently of the integer set, such that

    |avg_{t∈J} e_p(ξt)| ≤ .05      (P≤p≤2P, ξ≠0).

Uniform independent draws suffice with probability tending to one: the expectations are O(1/P) by counting complete periods, and Hoeffding on real and imaginary parts permits the union bound over O(P²) tests. Repetitions can also be avoided. By additive Parseval avg_{t∈J}β_t≤α²+.05α(1−α)<.27 for large P. If avg_{t∈J} min_{a≠0,b} δ(a(x−t)²+b)≤.05, the same computation averaged in (1) gives at least one tested b with |B_b|≥.25. No generation or multiplicative mixing property is needed for this choice of axes.

### Arbitrary axes and coefficients

If μ is supported on R, its atoms are ≤.001 and there are ≥100√p distinct axes t each admitting a quadratic with δ≤.0005, then **some tested b has |B_b|≥.001**. In particular >3000 p^(3/2) distinct qualifying quadratics suffice.

Suppose all tested |B_b|<.001. Then (1) gives β_t≥2α−.502 on every tested axis. Put F=1_R−α and use probability L² on the field. For J_t F(x)=F(2t−x) we have

    ‖F−J_t F‖²=2(α−β_t) ≤ .004.

Let T be the set of tested axes, m(ξ)=avg_{t∈T}e_p(2ξt), and L={ξ : |m(ξ)|≥1/2}. Parseval gives |L|≤4p/|T|≤.04√p. The variance of J_t F around its average is at most .004 and is exactly ∑_ξ (1−|m(ξ)|²)|F̂(ξ)|². Thus projecting F onto L gives G with ‖F−G‖<.074 and ‖G‖≤.5. Here F̂ is the probability Fourier coefficient. The zero coefficient vanishes.

Fix any tested f. Since ν≤1_R, we have E 1_R(x)1_R(f(x))≥α−.0005. Also |E F(f(x))|≤.074+o(1): the output law has density 1+χ(a)χ(y−b), hence the error in its centered integral is ≤.074 by Cauchy against χ. The G contribution is ≤√(|L|/p)‖G‖ by the quadratic Gauss sum. Consequently E F(x) F(f(x))>.20 for large p.

Replacing both F by G costs at most .074(1+√2)/2 by Cauchy, using that f has at most two preimages. But

    |E G(x) G(f(x))| ≤ p^(−1/2) ‖Ĝ‖₁² ≤ |L|/(4√p) ≤ .01,

by completing the square on every frequency pair since the second frequency is nonzero. This contradicts the preceding lower bound.

For the last count claim fix t and choose (a,b) uniformly with a≠0. The fraction of x∈R mapping back into R has mean α and variance ≤2/|R|: two different squared inputs have distinct uniform outputs sampled without replacement and covariance ≤0. A passing map makes this fraction ≥1−.0005/α. Chebyshev thus gives at most 20p choices for large p. This proves the map-count implication.

### Handoff to the original problems

At the dense scales of [the Green 47 test](coord-short.md), use the same U there or the whole prefix. Require one of these criteria at ≥2P exp(−(log P)^.39) primes in its exact band. Counting prime divisors of differences on U gives ∑_p ∑_x μ_p(x)²≤2P/|U|+log N/log P. Hence primes with atoms >.001 can be discarded and the [bias transfer](https://github.com/mikec-ai/math-research/blob/9872193/green47/bias.md) applies to this same U. It uses the external inputs indicated there.

Conversely if a fixed rational quadratic covers all but finitely many values, take U=S. As in [the empirical test](sources-empirical.md), all but O((log N)^100) band primes have μ within .00011 in total variation of the image μ₀ of a uniform root under y↦c+e y², e≠0. For every t and every nonzero a in the square class of e use b=c. On that image except at c the density p μ₀ is two. Since each output occurs at most twice, δ(f)≤1/p+‖μ−μ₀‖₁<.0005. This gives all axes and p(p−1)/2 maps, allowing the holes in [the infinite example](paired-holes.md).

In Green 58 the one-axis or common-list form of (1) permits arbitrary μ, including the empirical law of a parent of size M=⌈N^.49⌉. R can be any fixed half at that prime since (1) uses no support condition. Require the tests at a fixed positive fraction of primes in one dyadic band P≥N^a, P≤N, a>0 fixed, with **one common polynomial-height rational output center** b. The atom exclusion follows by the same collision estimate after division by the prime count. This gives a contradiction by the [single-vertex estimate](https://github.com/mikec-ai/math-research/blob/9872193/green58/kernel.md). A different output center at each prime is insufficient for this handoff.

### Rejection test for rational maps and for local forcing

The [actual short-list example](align-positions.md) has occupied R={x:χ((x−u)(x−v))≥0} with u≠v, and μ within N^−c of its uniform law on each prescribed prime. All translated Legendre biases are O(p^(−1/2))+O(N^−c), so (1) prevents success on the minimum-collision axis. Yet using φ(y)=(y−u)/(y−v), the p(p−1)/2 rational maps

    f(x)=φ⁻¹(a(x−t)²),    a a nonzero square, t arbitrary,

send every nonpole into R. Indeed for y≠v the condition defining R is that φ(y) be a square or zero. These maps have degree two, and even counting poles as failures their weighted defects are O(1/p)+O(N^−c) by the two-preimage bound. Thus permitting all rational maps in place of quadratic polynomials in the counting test fails locally, including on one actual integer sample with many prescribed masks. That sample does not obey half occupancy at all primes. Reopen with a way to force low defect for a polynomial on a low-collision axis using more simultaneous integer information, or with a mechanism restricting the rational output coordinates.

For a finite check, enumerate all half masks at p=3,5,7,11. Give residue x in the mask mass proportional to its representative in {0,…,p−1}, zero elsewhere. All 570364 combinations of p, mask and quadratic a(x−t)²+b satisfy (1) exactly after clearing denominators. For each prime from 7 through 31, the rational control with u=1,v=2 has p(p−1)/2 distinct output lists, remembering pole positions. Across these primes all 1585 lists send every nonpole into the stated mask.
