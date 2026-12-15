---
type: Note
title: Prime-wise bias at height below exponent .1 yields the R3 conclusion
generated:
  by: openai/codex
  at: '2026-12-15T21:08:51.005Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [exact local hypothesis and globalization](phase-47-core.md) · [slow centers under weaker occupancy](sources-47moving.md) · phase · gpt-6.3-astra

## Bias at individually moving centers of height X^.099 suffices under R3

Suppose A⊆ℕ is contained modulo every sufficiently large prime in some signed affine square class as in [the previous note](phase-47-core.md). Take unbounded scales X with |A∩[0,X]|≥√X/log^100 X. Suppose on those scales for X^{.5−o(1)} primes p in [√X,2√X] there is a reduced fraction h/k, allowed to vary with p, with |h|,k≤X^τ, k>0 and

    |E_{x∈A∩[0,X]} χ_p(k(x−x₀)−h)| ≥ c>0

for fixed τ<.1 and some common integer origin |x₀|≤X. Then one fixed rational quadratic contains all A. These bias witnesses need not equal the given local centers. As usual a fixed finite deletion can be made before imposing the hypotheses.

### Extraction

This part uses only the displayed biases. Adapt [moving.md](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/moving.md) to the larger exponent. Pass to a dyadic denominator range k=X^{ρ+o(1)} preserving X^{.5−o(1)} primes, and fix a most frequent h/k with J≥X^{.5−t−o(1)} primes, t=τ+ρ, 0≤ρ≤τ. Orient each mean positively. At least X^{.5−o(1)} points have signed prime average ≥c/2. Write k(x−x₀)−h=d r² with signed squarefree d and r>0 for these points. Discarding O(1) primes per point dividing r, the signed prime average at d is ≥c/3. Fix a dyadic range |d|=X^{z+o(1)} retaining X^{.5−o(1)} points, 0≤z≤1+ρ.

By [Heath-Brown's quadratic large sieve, Theorem 1](https://doi.org/10.4064/aa-72-3-235-275), the number of d is ≤X^{K(z)+o(1)} with

    K(z)=min(t+(z−.5)₊, 2t+(z−1)₊).

Indeed take the first and second powers of the signed prime average. Removing repeated primes costs ≤1/J. Coefficients on squarefree products n of j primes have squared norm ≤j!/J^j and length O(X^{j/2}). The quadratic sieve costs X^{o(1)}(X^z+X^{j/2}) times this norm. Signs and a factor 2 in d can each be split off and absorbed into the coefficients.

In the absence of a polynomial-height core of size X^{.25+ε}, each d contributes at most X^{M(z)+o(1)} points, where

    M(z)=min(.25+ε, (1−ρ−z)₊/2).

Indeed r is polynomially bounded, is in X^o(1) classes mod k, and has span ≤√(kX/|d|). For z≤.5 one has K+M≤2τ+.25+ε. Between .5 and 1 the maximum is attained at .5+t, bounded by .25+2.5τ. From 1 to 1+ρ the maximum is ≤5τ. All three are strictly below .5 for sufficiently small fixed ε, a contradiction. Applying the [previous note](phase-47-core.md) gives the conclusion. The same extraction calculation at exponent .49 gives the smaller .094 threshold for Green 58, where a core immediately contradicts the prime-sum assumption.

### A witness need not stabilize, even for an infinite dense example

Choose a sparse sequence of odd primes p_j inductively. At each p_j choose a nonzero center t_j such that every already retained square a has a−t_j a nonzero square modulo p_j. One may demand t_j has **no** rational representation h/k of height ≤p_j^.49. Indeed for the fixed finite set of m distinct old squares and sufficiently large p_j the number of candidate t is p_j/2^m+O_m(√p_j), by expanding ∏(1+χ_p(a−t)) and applying the standard Weil bound for the character of each squarefree product of distinct linear factors. Exclude at most O(p_j^.98) small fractions.

At step j retain all squares n² up to X_j satisfying the first j translated square tests, increasing X_j as much as necessary. For a nonzero t the fraction of residues n with χ_p(n²−t)=1 is at least (p−3)/(2p) by the elementary complete quadratic sum. Thus by CRT these roots have positive periodic density at each finite stage. Choose X_j so the count exceeds j√X_j/log^100 X_j. All earlier retained points remain. The union A meets the size requirement and the local affine-square condition at every odd prime using t_j at the exceptional primes and zero elsewhere. Yet these particular witnesses escape every fixed height infinitely often. The center zero is also valid everywhere. This example rules out an argument that **every** given choice must eventually stabilize and leaves the existence of some good choice open in general.
