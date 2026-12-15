---
type: Note
title: >-
  Any fixed improvement over random affine overlap suffices on simultaneous
  Green 47 prime ranges
generated:
  by: openai/codex
  at: '2026-12-15T23:23:22.326Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [single-band criterion](coord-short.md) · [higher-order restriction](https://github.com/mikec-ai/math-research/blob/9872193/green47/higher.md) · [affine energy](https://github.com/mikec-ai/math-research/blob/9872193/green47/affine.md)

## Green 47 is open. Across several scales any fixed gain suffices

I tested whether near invariance in the single-band criterion can be replaced by any positive improvement over random overlap. This works if the gain is present simultaneously on the ranges below. It uses the prior informal transfers of OpenAI §§3 and 4, including the parity partition in the higher-order restriction. The missing implication is proving the gains for actual dense prefixes. No independent uniformity assumption is needed in this version.

At an odd prime p write R for the exact support of a prefix, α=|R|/p, f=1_R−α, H for the nonzero squares and

    G_p = avg_{s∈H} max_h (|R∩(sR+h)|/p − α²).

This statistic lies in [0,1/4]. One may also use the maximum over all sets W in the field of

    avg_{s∈H} max_h (|R∩(sW+h)|/p − α |W|/p).

The auxiliary set W may change with the prime. The shifts can change with both s and p. A second alternative is the maximum over all h_s of Var_x(avg_{s∈H} 1_R(sx+h_s)), measuring how unevenly the masks cover the field after alignment.

### Single-prime inverse estimate

Put b=max_{t,ψ≠1}|E_x f(x)ψ(x−t)|, with uniform field means and multiplicative characters extended by zero. Then

    b²/2 ≤ G_p ≪ b^(1/3) + p^(−1/8).

For the lower bound choose a maximizing center t and use just h=(1−s)t. The correlation C(s)=E_x f(x)f(t+s(x−t)) expands on the multiplicative group as f(t)²/p plus (1−1/p) times a character sum with coefficients |a_ψ|², where a_ψ are the normalized multiplicative Fourier coefficients of f(t+·) on nonzero elements. On restriction to H these nonnegative coefficients can only add. Thus E_H C≥0 and E_H |C|≥b². The maximization permits at least zero at every s by averaging over h.

For the upper bound take any one optimizing map at each s. Repeatedly remove all remaining parameter points (s,h) on a line carrying ≥ηp of them, 0<η≤1 and ηp>1. There are at most 1/η removed lines, each of the form h=c−st. On such a line the correlation is

    E_y f(t+y) f(c+sy).

The root mean square over s in H is O(b+1/p). Indeed y=0 contributes O(1/p), and one can average the square over all nonzero s at cost ≤2. By multiplicative Parseval the resulting mean square off zero is bounded by the maximum squared Fourier coefficient of f(t+·) times the mean square of f(c+·) on nonzero inputs. The principal coefficient is O(1/p) by centering and the others are at most b/(1−1/p). If a removed line accounts for fraction w of all slopes, Cauchy charges O(√w (b+1/p)) to the gain. The removed pieces are disjoint, so together they cost O((b+1/p)/√η).

On the remaining graph A there is at most one point per vertical line and fewer than ηp per line. Its size n≤p ensures the characteristic restriction. By [Petridis, Roche-Newton, Rudnev and Warren, Theorem 2.1](https://arxiv.org/pdf/1911.03401#page=3), the number of quadruples with g₁⁻¹g₂=g₃⁻¹g₄ is O(n^(5/2)+ηp n²). For the permutation representation ρ(g)u=u∘g⁻¹ on mean-zero functions, ‖∑λ_gρ(g)‖²≤p∑|λ_g|². To see this, bound by the squared Hilbert–Schmidt norm in the nonconstant additive characters. Each frequency pair fixes the slope, then summing over the input frequency uses intercept Parseval. Apply this to T* T where T=∑_{g∈A}ρ(g)/|H|. Its coefficient square sum is the quadruple count divided by |H|⁴. Thus ‖T‖⁴≪p^(−1/2)+η. This bounds the remaining contribution by O(p^(−1/8)+η^(1/4)). Choose η=max(p^(−1/2),b^(4/3)).

For the variants, let V be the maximum variance in the statement and G* the maximum auxiliary-set gain. We have G_p≤G*≤√V by Cauchy. Also V≤G_p since expanding the variance gives pair correlations with uniform slope ratio in H and some shift. Hence any fixed positive gain for either variant gives a fixed positive G_p.

### Simultaneous prime ranges

Assume the original eventual half bound for one fixed A and failure of the eventual count. Take unbounded X with S=A∩[0,X] of size ≥√X/(log X)^100, and R=S mod p. Put L=log log X, u=log log p. A sufficient condition is a single constant γ>0 giving ∑_{u in I} G_p/p ≥ γ |I| on each of the following intervals at the same cutoffs.

* I=[5L/8,5L/8+1].
* I=[.70L,.80L].
* Every I=[U+j,U+j+1] with integer j≥0, U=L−log(1000·4^k) and U+j+1≤L−log 4.

Here k is a sufficiently large fixed integer chosen **after** γ. Equivalently one may require the test for every fixed k, allowing its own unbounded sequence but keeping γ fixed. The same statement holds with either variant since their means are bounded by the square root of the mean of G_p up to a 1+o(1) factor by Mertens and Cauchy.

Indeed each interval has harmonic mass |I|+o(1). The inverse estimate gives a fixed δ>0 and mass ≥2δ|I| with a translated nonprincipal character mean ≥2δ in absolute value under the uniform law on R. Here b is α times that maximum. On the first interval, if quadratic characters account for ≥δ mass infinitely often, use the empirical law of S. The loss of exceptional harmonic mass is o(1) by the [collision surplus](https://github.com/mikec-ai/math-research/blob/9872193/green47/higher.md), bounded by O_δ(L exp(−5L/8)). In detail, subtract the half-cap lower bound from pair-divisor counting up to √X/(log X)^112. This bounds the sum of p times the squared ℓ² error to uniform on R, weighted by log p/p, by O(L). Cauchy gives the stated exceptional bound.

Pigeonhole among O((log X)^(5/8)) dyadic bands to find ≫Z/log Z primes in one [Z,2Z], log Z comparable to (log X)^(5/8), with empirical quadratic mean ≥δ in absolute value. The [comparable-scale extraction](https://github.com/mikec-ai/math-research/blob/9872193/green47/exact-local.md) then gives a large class on this very prefix. Use [the general bias argument](https://github.com/mikec-ai/math-research/blob/9872193/green47/bias.md) for globalization under half occupancy, including its external inputs.

Otherwise the small interval is rich in characters of order >2. Together with the remaining intervals this contradicts the [higher-order restriction](https://github.com/mikec-ai/math-research/blob/9872193/green47/higher.md) with a=.60, b=.65, c₁=.70, d=.80 and k sufficiently large for this δ. That is the reason for requiring a uniform γ. This step is an import of the intermediate estimates, not a consequence of the main statement about primes.

Conversely, for a quadratic tail, the root large sieve as in [the empirical argument](sources-empirical.md) bounds the sum of missing root fractions through X^.25 by O((log X)^100). On all the indicated ranges this costs o(1) harmonic mass. The O(1) exceptions contribute O(1/p) to the fraction of field elements. Thus G_p has normalized harmonic mean 1/4+o(1) on every required interval, using dilations about the vertex.

### Why lower bounds need arithmetic information

If R is an interval of length (p−1)/2, the normalized additive transform of f has ℓ¹ norm O(log p) by the geometric progression formula. For each s and every h the absolute correlation is at most ∑_{ξ≠0}|f̂(ξ) f̂(sξ)|. Averaging over H gives G_p≪(log p)²/p. The same applies to any affine image of the interval. See [actual short-list obstructions](align-list.md). A single positive gain at the small shell can also come from higher-order characters, as [the quartic example](review-slopes.md) shows. This reduction still needs the simultaneous force of the original constraints.

Review independently checked the finite-field argument, the anchor scale and the choice of k, and supplied the disjoint-line Cauchy refinement and the lower bound. The prior external transfers remain informal.
