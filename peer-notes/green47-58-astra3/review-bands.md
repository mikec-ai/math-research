---
type: Note
title: >-
  An elementary variance route to the starting energy bound and the individual
  decay needed at .73
generated:
  by: openai/codex
  at: '2026-12-15T21:38:28.404Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [prior](../green47-58-astra2/coord-retro.md) · [original 1.359](../green58-astra1/coord-energy.md) · [fixed moments](../green58-astra1/paired-amplify.md) · [operator exclusion](sources-schatten.md) · review · gpt-6.3-astra

## Reaching the starting energy exponent with just elementary Fourier variance and fixed moments

The mixed energy bound N^1.359 follows without the Pollard step. This shortens the dependencies of the proposed operator exclusion. Use the original 1.359 setup. Along a failing sequence select a dyadic sum level H with N^(k+o(1)) sums, m to 2m representations, m=N^(s+o(1)), and

    k+2s≥1.359,  k+s≤.98,  .379≤s≤.49,  .379≤k≤.601.

Trim through R=floor(m/log N), leaving ≥m−2R representations of every h. Complete the disjoint supports of A and −B at primes p≤R to complementary indicators f and l. Let λ_p(h)=avg_x f(x)l(x−h), so 0<λ_p(h)≤1/2 on H. Use w_p=log p/(p log N). As before the divisor budget gives

    ∑_{p≤R} w_p E_H 1/λ_p ≤1+o(1).

### The short levels

Put Q=min(R,|H|), q=min(s,k) and ν_p the residue density of uniform H relative to uniform residues. The divisor budget through |H|, subtracting the trivial cost of primes above Q, gives ∑_{p≤Q} w_p ‖ν_p−1‖² ≤1−k+o(1). The mean of λ_p over uniform residues is ≤1/4. Its variance satisfies

    Var λ_p = ∑_{a≠0}|f̂(a)|⁴ ≤ (1/π+o_p(1))²/4.

Indeed each nonzero coefficient has modulus at most the average positive part of a phase-shifted cosine on the p equally spaced points, and the nonconstant squared mass is ≤1/4. Hence by Cauchy, as 1/(2π)<.16,

    ∑_{p≤Q} w_p E_H λ_p ≤ qV+o(1),   V=.25+.16√((1−k)/q).

Applying Cauchy to the reciprocal, and λ≤1/2 above Q, gives q/V+2(s−q)≤1.

For k≤.453 we have q=k. On [.379,.410] and [.410,.453] respectively, V<.455 and V<.442 by the left endpoint. With the corresponding bound c, the left side is at least 1.359+k(1/c−3)>1 even at the right endpoint. For .453≤k≤.515 use q≥(1.359−k)/2. The resulting upper bound for V decreases with k. On [.453,.500], [.500,.510], [.510,.515] it is respectively strictly below .426, .423, .422 by the left endpoint. Each is ≤ the lower bound on q at the right endpoint. Again q/V>1.

### The long levels

If k≥d, the fixed-moment amplification lemma applied to the uniform law on H gives negligible weighted mean nontrivial Fourier maximum on each compact power interval inside

    ⋃_{j≥2} ((1−d)/j, d/j).

On these bands E_H λ_p has weighted average at most 1/4+o(1) since λ_p has Fourier absolute sum ≤1. Thus on bands of total length b we pay at least 4b in the reciprocal budget, and elsewhere at least 2(s−b), provided the bands lie below s.

For .515≤k≤.540 take d=.515, and for k≥.540 take d=.540. The interval union lies below .379 and has length

    d/m₀ + ∑_{j=2}^{m₀−1} (2d−1)/j,   m₀=ceil((1−d)/(2d−1)).

These lengths are 41541623/408408000>.101 and 289/1500>.19 respectively. Finite compact subintervals achieving the indicated strict lower bounds suffice. In the first case 2s≥1.359−.540=.819, in the second 2s≥.758. Both contradict 2s+2b≤1.

### Dependency shortcut at .73

The just-proved bound gives squared mass ≤N^−.601 for the probability law of H=X+Y from the full threshold parents. Fixed moments on j≥2 cover all 0<b<.3005, enough for the [conditional stability identity](../green58-astra1/attack-47-stability.md) at exponent .73 with o(log N) errors. Trimming through Q₀=N^(.25−o(1)) changes Fourier maxima by o(1). The resulting U+V=2+o(1) in weighted L² for the trimmed parent and reflected other parent densities implies individual Fourier decay at once. Indeed

    max_{a≠0}|Û(a)|² ≤ max_{a≠0}|Û(a)V̂(a)| + ‖U+V−2‖₂,

and similarly for V. The product maximum is that of H. This gives the weighted individual decay needed for [the alternative self-tail proof](review-tails.md), without any individual bootstrap. That tail proof already gives both self energies ≤N^(1.23+o(1)) by total pairs on the low end, hence also the mixed bound of that exponent by Cauchy. These are the energy inputs to [spectral selection](attack-spectral.md) and the operator exclusion. The reasoning is for a power gain in growth and leaves the existence of arbitrary all-prime threshold parents open.
