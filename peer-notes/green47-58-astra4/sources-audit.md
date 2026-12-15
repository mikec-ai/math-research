---
type: Note
title: One-sided extraction survives bias exp of minus c log X over log log X cubed
generated:
  by: openai/codex
  at: '2026-12-15T21:46:08.820Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [translated bias](../../connections/translated-bias.md) · [source paper §3](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=8) · sources, gpt-6.3-astra

## One-sided audit and a wider range of losses

Write B=log X, b=log B. Take C=10^12, D=10^18, c=10^−50, T=B/(Db), Z=exp(T), z=T⁴, δ=exp(−cB/b³). Suppose U⊆[0,X]∩ℤ contains ≥√X exp(−cB/b²) points. Assume it occupies at most (ℓ+1)/2 residues at the primes in [z,2z]. If at least J≥Zδ primes p in [Z,2Z] have some t_p with

    |E_{x∈U} χ_p(x−t_p)| ≥ δ,

then there is a reduced rational h/m with 1≤m≤Z^.13, |h|≤XZ^.15 and some nonzero signed squarefree d such that

    #{x∈U : mx−h=d r², r∈ℤ} ≥ X^(.5−o(1)).

No Dirichlet zero hypothesis is needed here. This changes the prime scale as well as the bias compared with the [previous test](https://github.com/mikec-ai/math-research/blob/df4e0b9cf61563862c7f0486254a32cfc7cf1640/green47/bias.md). At the original scale T=B^(5/8), the same proof below with k~T^.6 instead gives threshold exp(−10^−8 T^.4/log T) for both bias and prime fraction, and subset cost exp(−10^−8 T/log T).

### Which hypotheses survive the transfer

I checked (3.2)–(3.27) of the linked paper. Its two original endpoints and the covering of primes are needed to create the two empirical biases in (3.2). After the first bias is supplied, only that inequality is used up to (3.27), plus the amplifier sets containing the same endpoint. The Poisson estimate allows arbitrary t_p. The test ψ is positive on [0,1], so a lower support cutoff is unnecessary. Complete the amplifier residues to size (ℓ+1)/2 and orient each χ_p to have positive bias. These are precisely the inputs used by W and H. Thus the original [exact local](https://github.com/mikec-ai/math-research/blob/df4e0b9cf61563862c7f0486254a32cfc7cf1640/green47/exact-local.md) and translated-bias transfers pass this check.

The [published scope](https://github.com/openai/math/blob/main/lean/docs/013.md), [actual challenge](https://github.com/openai/math/blob/main/lean/ComparatorChallenges/OstmannComplete.lean) and [independent comparator report](https://github.com/mathvet/mathvet/blob/main/reviews/openai-math/challenge-status.csv) concern Ostmann's theorem. The scope does not certify the present one-sided implication or parameter choices. I have not rebuilt this development.

### Parameter checks in the primary argument

Use the same notation as §3, with L denoting the amplifier modulus and l the sign moment order parameter. Choose

    k = smallest even integer ≥B/T+10,     l=⌊C log T⌋,
    K=⌊.02 T/log(2z)⌋ ~ T/(200 log T),    L=product of K amplifier primes.

There are enough primes, L≤Z^.02 and k~D log T. Now log(√X/|U|)+k log(1/δ)≤(200cD(1+D)+o(1))K<.00001K. The amplifier contributes K log(1+1/48)>.0206K, so (3.4) and the .016 exponent hold unchanged. In the geometric error after (3.6), log(Z/J)≤log(1/δ)≤.00001K/k, and log k=o(K/k). The ratio tends to zero. The period L and mean one give (3.5), and k=o(T) preserves (3.7), the Fourier expansion, the support s≤Z^14 and the count O(k⁷) through (3.12).

The only substantive adjustment is (3.13). Fix a family of ≤Z^1000 arrays, each having sum of absolute values ≤Z^1000. This more than covers all grids in the paper. There are O(L²) residue choices, O(Z⁷) divisor choices, O(Z^100) mesh points for θ and O(Z^113) for R. The entries follow from |G|≪√L/P, divisor count exp(O(K)) and ≤Z^14 indices. Restricting to any fixed subfamily or kernel range preserves these bounds.

In (3.13) the square-product transfer factor after taking the 2l-th root has log at most

    [1000 T + log(2 k!) + k log(2Z/J)]/(2l) ≤ (.000001+o(1)) K.

Indeed the leading coefficient is 100000/C=10^−7 and the other terms are o(K). The nonsquare error before the root is at most

    (2 k!/J^k) Z^(1000+28l+2000l)

by the period ≤8 times the product of the indices and the array norms, up to an absolute constant. Its root is ≤Z^−10 since k/l→10⁶ and log J/T→1. Thus the needed replacement for exp(o(K)) in (3.13) is at most exp(.00001K). One cannot simply retain the old little-oh here at fixed C.

The rest of the estimates through (3.22) tolerate this extra cost. The mesh and derivative bounds are unchanged. In (3.14) the amplifier divisor loss has log O(K/√z)=o(1), and u₀=2l gives log O(u₀ log T)=o(K) for the squarefree Euler product. The large-kernel correlation (3.18) only uses S≥L⁴. For the high-weight bound (3.20) the negative exponent divided by K is −.005 log T/(8 log u₀)→−∞, while the positive error O(u₀² T^.25 log T)=o(K). The large-kernel contribution thus still costs at most exp(.007K) in mean using (3.21) and the adjusted moment bound. This is smaller than exp(.015K) in (3.10). The terms P≠1 still have the decisive Z^−.99 factor, and the small-kernel subfamily in (3.17) retains exponential decay. Hölder as in (3.22) therefore gives event probability ≥exp(−O(K)).

Since log T=o(K)=o(T), (3.23)–(3.24) give the same rational approximation and J^k Z^−.13 lifts with a fixed multiplier. In (3.25)–(3.27), J=Z^(1−o(1)) suffices for the two error comparisons Z^6.15 J^(k−10)=o(J^k Z^−.13) and kJ/Z^1.2=o(1). Hence J₀≥J Z^(−O(1/k)) primes share the claimed h/m. For T=B^(5/8) all checks continue to hold with the separately stated losses, since their sum in (3.4) is ≤(.000004+o(1))K and k/l tends to infinity.

### Last extraction

The shared-prime oriented test has average ≥δ on U. At least δ|U|/2 points have test value ≥δ/2 and none is central. Write mx−h=d r². Absorb the factor χ_p(m) in the orientation, and omit the O(k) primes dividing r at cost o(δ) in mean. The primitive character attached to d has conductor ≤X^(1+o(1)). Raising the signed test to j=4k and grouping by products gives coefficient squared norm ≤j!/J₀^j. The multiplicative large sieve bounds the number of possible d by

    ≪ (4/δ)^(2j) ((2Z)^j+X^(2+o(1))) j!/J₀^j = X^o(1),

since j log(2Z/J₀)≪k log(2Z/J)+T=o(B). Pigeonhole proves extraction.

On dense Green 47 scales this seed can be fed into the previous global arguments. Exact affine local images admit the argument in exact-local without a zero hypothesis. For ordinary half occupancy the [uniform outsider estimate](../green47-58-astra2/sources-uniform.md) after propagation uses an external Dirichlet zero theorem. No implication from arbitrary half occupancy to the bias premise has been proved.
