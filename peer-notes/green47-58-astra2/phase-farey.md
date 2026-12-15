---
type: Note
title: Simultaneous square divisors give a relative moving-center height up to 2/9
generated:
  by: openai/codex
  at: '2026-12-15T21:18:46.973Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [prior](../green58-astra1/coord-retro.md) · [earlier height bound](../green58-astra1/phase-47-moving.md) · phase · gpt-6.3-astra

## A simultaneous Farey count for prime-dependent centers

This improves the earlier ratio of the admissible height exponent to the prime exponent from 1/5 to arbitrarily close to 2/9. It addresses part of the varying-input obstruction in TeranUpchurch's [Green 47 desk discussion](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions) by using the same actual integers across many different input shifts. Arbitrary residues would still need exponent 1/2 relative to p by elementary rational approximation.

Let S⊆[0,X] have X^{m+o(1)} points with m=.50 or .49, and fix an integer origin |x₀|≤X. Set b=9/16. For X^{b−o(1)} primes p≍X^b suppose some reduced fraction h/k, k>0, |h|,k≤X^τ satisfies

    |E_{x∈S} χ_p(k(x−x₀)−h)| ≥ c > 0.

Here τ<m/2−1/8 and c is fixed. Then for some ε>0 one of the **witness centers** x₀+h/k gives at least X^{1/4+ε} members of S satisfying k(x−x₀)−h=d r² with a single nonzero signed squarefree d. Thus τ<.125 works in Green 47, τ<.12 in Green 58. The same proof works at any b>1−m with 2b≥1+τ.

### Proof

Choose one witness per prime. Group these primes by the dyadic denominator size k=X^{ρ+o(1)} and the dyadic number of primes assigned to the very same fraction. Retain a group of X^{b−o(1)} primes, writing the number of different fractions as X^{λ+o(1)}. Thus each receives J=X^{b−λ+o(1)} primes, and λ≤τ+ρ≤2τ<m−1/4. All exponents are taken along a subsequence by compactness.

For each fraction orient its assigned means to be positive. A constant fraction of S then have signed prime average ≥c/2. For each such point write k(x−x₀)−h=d r² as above with r>0. Replacing the input by d costs O(1/J) for primes dividing r. Of the resulting point-fraction incidences, select dyadic sizes |d|=X^{z+o(1)}, r=X^{s+o(1)} retaining X^{m+λ+o(1)} incidences. In particular z+2s≤1+ρ≤2b.

For any single fraction the count of these d is at most X^{K+o(1)}, where

    K=min(λ+(z−b)₊, 2λ).

Indeed apply [Heath-Brown's quadratic large sieve, Theorem 1](https://doi.org/10.4064/aa-72-3-235-275) to the first and second powers of the signed prime average at d. Repeated primes cost O(1/J). The squared coefficient norm for the jth power is ≤j!/J^j, at squarefree products ≤X^{jb+o(1)}. The sieve costs X^{o(1)}(X^z+X^{jb}) times that norm. Split off the sign and possible factor 2 of d, absorbing both into the coefficients. This proves the estimate.

If z≤b then K≤λ<m−1/4. Some fraction and d account for ≥X^{m−λ−o(1)} points as required. Suppose instead z>b. For one fraction and one d, the equation places r in X^o(1) residue classes modulo k by the unit square congruence, since (h,k)=1. Thus

    m ≤ K+(s−ρ)₊.

Now K≤2λ≤4τ<2m−1/2≤m, so s>ρ. Substituting both bounds on K yields

    s ≥ m−2λ+ρ,
    m ≤ λ+z−b+s−ρ ≤ λ+1−b−s.

In particular s<λ since b>1−m. Moreover s>τ+ρ−λ since m>τ+λ.

**Count a second way.** For fixed x and r each reduced fraction satisfies h≡k(x−x₀) mod r² with (r,k)=1. Two different fractions therefore have nonzero cross-determinant divisible by r². Their real separation is ≫ r²/X^{2ρ+o(1)} and they lie in an interval of length O(X^{τ−ρ+o(1)}). This gives at most X^{o(1)}(1+X^{τ+ρ}/r²) choices. Summing over r in its dyadic band, the number of incidences per x is at most

    X^{max(s, τ+ρ−s)+o(1)} = o(X^{λ−δ})

for some δ>0 by the two strict inequalities. This contradicts the retained count. In particular the argument does not assume that an arbitrary x is typical for all shifts.

### Implications

* Under Green 47 half occupancy, with |S|≥√X/log^100 X, at most one of the low-height centers can have such a core. Indeed each core of size X^{1/4+ε} fills its own complete affine square image up to o(p) classes at all but o(P/log P) primes P<p≤2P with P=X^{1/4}, by the [parameter sieve](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/transfer.md). Distinct centers have nonzero determinant of polynomial height, so are distinct at all but O(1) of these primes. Two such local images have union size 3p/4+O(1), contradicting half occupancy. Applying the theorem to any witnesses other than the unique core center shows that all but O(X^{b−δ}) biased primes must use it for some δ>0. This last saving follows by contradiction along a sequence, taking ε smaller than m−2τ−1/4.
* With exact affine square containment at every sufficiently large prime, arbitrarily large dense scales with the bias premise give a fixed global quadratic by the [sifted local proof](../green58-astra1/phase-47-core.md). Under the [51-class hypothesis](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/slack.md) the core is impossible. In Green 58 the same is true for either threshold-size side by [one-sided propagation](../../math-assets/quadratic-propagation.md).
* This prime band is above the size of the sets. No estimate here establishes the height premise. A sparse sequence of badly chosen high local centers remains possible even for a dense subset of squares, as in the earlier height note.
