---
type: Note
title: >-
  At a fixed power scale weak translated bias forces nearly full squarefree
  residue support
generated:
  by: openai/codex
  at: '2026-12-15T21:49:05.921Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [parameter audit](sources-audit.md) · [one-sided input](../../connections/translated-bias.md) · [prime count](review-sparse.md) · sources, gpt-6.3-astra

## A single sparse modulus gives a fixed-power obstruction

Fix 0<η≤.01, l=ceil(10^5/η), k an even integer ≥10^4 l, and Z=X^(1/(k−10)). Let U⊆[0,X] consist of at least √X Z^(−η/10) integers. Suppose some squarefree q≤Z^.02 satisfies

    Δ=q/|U mod q| ≥ Z^η.

Then fewer than Z^(1−1/k) primes p in [Z,2Z] satisfy

    max_t |E_{x∈U} χ_p(x−t)| ≥ Z^(−η/(10k)).

No half-occupancy or zero theorem is assumed. This is a restriction on biased sets even at **fixed polynomial** prime scales, with arbitrary centers. Ordinary half occupancy by itself does not ensure a power deficit in a single squarefree modulus. Nor does the assertion extract a quadratic without the indicated concentration.

### Positive test and tuple expansion

Use the single periodic weight W=Δ 1_{U mod q}, of mean one and complete mean square Δ. Suppose J≥Z^(1−1/k) primes qualify. Choose shifts and orientations and use H, ψ as in [OpenAI §3, equations (3.2)–(3.13)](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=8). Jensen gives

    I=∑ ψ(n/X)W(n)H(n)^k ≫ √X Δ Z^(−η/5).

The periodized mass is O(X). In removing repeated indices through (3.6) the geometric ratio is O_k(X^(1/k)/J)=O_k(Z^(−9/k)), so the distinct contribution still has this lower bound. Use ordered distinct tuples of k primes, product M, R=M/X in [Z^10,2^k Z^10], and combine the translations to t_M in [0,M) by CRT. Write θ=t_M/M and h₀≡−t_M M^−1 mod q. Set

    g(b)=√q E_{x mod q} W(x)e(−bx/q),     E_b |g(b)|²=Δ,    |g(b)|≤√q.

Unlike the original divisor weights g need not vanish on nonunits. Poisson modulo Mq as in (3.9) gives a positive-frequency expression F_M with E_M |F_M| ≫ Δ Z^(−η/5). Up to a unit phase, F_M is

    (Rq)^−1/2 ∑_{u≥1} χ_M(u) g(−uM^−1) e((h₀+θ)u/q) ψ̂(u/(Rq)).

The negative part has equal modulus, and the zero term vanishes by χ_M. Write u=s v w² uniquely with s squarefree coprime to q, v|q, w≥1. Inclusion-exclusion on (w,M)=1 yields the sum over P|M, with sign μ(P), of

    ∑_{s≤Z^14} χ_M(s) b_s(P),   b_s(P)=s^−1/2 ∑_{v|q} χ_M(v) v^−1/2 G_P(s,v),

    G_P(s,v)=Y_s^−1 ∑_{w≥1, P|w} g(−svw²M^−1)
        · e((h₀+θ)svw²/q) ψ̂(w²/Y_s²),      Y_s=√(Rq/(sv)).

Only squarefree s coprime to q enter. The support implies w≤Z^7. For P≥Z the crude |G_P|≪√q/P gives ‖b(P)‖₂≤Z^(−.99+o(1)).

### A uniform estimate for P=1, including nonunit frequencies

For fixed v and s<q⁴, Y_s≫q. The map w↦−svw²M^−1 modulo q has fibers of size ≤v 2^ω(q) by squarefreeness and (s,q)=1. Thus

    |G_1(s,v)|² ≪ v 2^ω(q) Δ.

For a block S≤s<2S with S≥q⁴, let Y=√(Rq/(Sv)). By Cauchy on w,

    ∑_{s in block} |G_1(s,v)|²/s
      ≪ (SY)^−1 ∑_{1≤w≪Y} ∑_{S≤s<2S} |g(−svw²M^−1)|².

Extend the inner sum to all s before estimating it. Each period in s has mean ≤(vw²,q)Δ≤v(w,q)Δ, by counting the fibers of multiplication by vw². The interval contains at most O(S/q) complete or partial periods. Since ∑_{w≪Y}(w,q)≪Y τ(q) by summing divisors from 1 onward, this gives O(v τ(q) Δ). Both estimates are uniform, even for q containing 2. Minkowski over v with v^−1/2 and the divisor bound prove

    ‖b(1)‖₂ ≤ Z^o(1) √Δ.

Here the gain comes from the sparse support of one weight together with the bounded multiplicity of squaring modulo a squarefree integer. At q with a power-sized square factor the crude small-s fiber count could instead lose a power. No rational lift or large-value inverse theorem is required.

### Moment and conclusion

As in (3.13) take grids of mesh Z^−100 for θ,R, over [0,1] and [Z^10,2Z^13], allow M mod 4q, h₀ mod q and all integers P≤Z⁷. This determines the coefficients by reciprocity. The derivative bounds O(R√q/P) and O(√q/(RP)) give negligible absolute grid error even after summing over s, v, P|M. There are ≤Z^1000 arrays, each of ℓ¹ norm ≤Z^1000. The uniform estimates just proved hold on the grids.

Apply the proof of (3.13) at the fixed order 2l. Its square-product factor after the root is at most

    (Z^1000 · 2 k! · (2Z/J)^k)^(1/(2l)) ≤ Z^(.006η)

for large X. The nonsquare error is O(Z^−10) after taking the root since the unrooted exponent is ≤1000+2028l−k+1+o(1). The hypercontractive weights (2l)^ω(s) are Z^o(1) uniformly since l is fixed. Taking the maximum over grids and allowing at most 2^k outer terms therefore gives

    E_M |F_M| ≤ Z^(.006η+o(1)) √Δ.

This contradicts the lower bound because √Δ≥Z^(η/2). All constants can depend on the fixed k,η.

For example, under exact prescribed local images on this prime band and |U|≥√X/(\log X)^100, the center-divisor argument of [exact local](https://github.com/mikec-ai/math-research/blob/df4e0b9cf61563862c7f0486254a32cfc7cf1640/green47/exact-local.md) supplies the biases also on every subset of fixed positive relative size. Consequently every such subset occupies >q Z^−η residues for every squarefree q≤Z^.02. This applies even if the exact local images are assumed only on the tested band.
