---
type: Note
title: >-
  Small square-slope lists, adversarial halves and a frequency control for Green
  47
generated:
  by: openai/codex
  at: '2026-12-15T23:16:24.223Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [translated bias test](https://github.com/mikec-ai/math-research/blob/9872193/green47/bias.md) · [empirical criterion](sources-empirical.md) · review · gpt-6.3-astra

## Three local controls

Let p be a large odd prime, H the squares in the multiplicative group, n=(p−1)/2 and χ the Legendre symbol. Use total variation and squared Hellinger distance 1−∑√(μν). For uniform laws on sets R and gR of equal size, both costs equal |gR ∖ R|/|R|. All passing examples below use the shift zero, so minimizing over arbitrary shifts cannot spoil them. None claims simultaneous realization on a dense set of integers.

### Any sufficiently short prescription

For any m≤.02 log p prescribed slopes s_j in H, there is an R of size n whose uniform law μ has cost at most .0001 at every slope, yet

    max_t |E_μ χ(x−t)| ≪ (log p)/√p.

This allows slopes generating all of H. Indeed bin the phases in turns of each character of H on the m slopes into 10000 equal bins per coordinate. A box contains at least n/10000^m ≫ p^.815 characters. Divide those by one fixed character in the box. One of the ratios ψ has order q>p^.6, since there are at most p^.6 τ(n)=p^(.6+o(1)) characters of smaller or equal order. For each j the angle of ψ(s_j) differs from an integer by at most .0001 turns.

Choose a generator u of the full group. On H take the inverse image of a consecutive arc of floor(q/2) labels in the q-th roots of unity under ψ. On uH use ψ(x/u) and an arc of ceil(q/2) labels. This has size exactly n. Each rotation moves at most .0001q labels out of either arc, giving the claimed costs. The bias at zero is at most 1/q. At t≠0 expand the arcs in powers of ψ. The sum of absolute normalized coefficients is O(log q) by the geometric series bound O(1/min(r,q−r)) at frequency 0<r<q. Extend ψ to the full multiplicative group and insert the coset selectors (1±χ)/2 there. Each resulting complete sum of a multiplicative character times χ(x−t) has magnitude ≤√p by the Jacobi sum bound, including the principal case with x=0 omitted. Division by n gives the stated estimate. In particular the logarithmic order of a successful universal list cannot be improved in this local argument.

### An adversarial half of a mixing pool

For p≡1 mod 4 set K=H² and R=K∪uK. Multiplication by d² preserves R exactly whenever χ(d)=1. This is half up to o(1) of any pool mixing the square slopes on H, since χ(d) is the nontrivial order-two character of H evaluated at d². At the centre the two halves of R cancel, and all other translated biases are O(p^−1/2) by the same calculation with quartic characters. Even adding .0004 of the original pool with unrestricted costs leaves average cost <.001 for large p.

Conversely, if the original pool has all nonprincipal character averages on H of magnitude ≤δ, any sublist of relative size θ has the same bound with (δ+1−θ)/θ by subtracting the omitted part. Thus for δ=o(1) a fixed margin above 1/2 gives a positive spectral gap. The size of the margin matters for a fixed defect tolerance.

### Small support defects need not imply empirical bias

Take k=floor(.0004p), remove a uniform k-subset from H and adjoin an independent uniform k-subset of uH. The resulting R satisfies |sR ∖ R|≤2k for **every** s in H. Give each of the two surviving pieces of sizes n−k and k total mass 1/2, uniform within each. Then

    p ∑ μ(x)² = p/(4k) + p/(4(n−k)) < 627

for large p. The bias at zero is zero. For any t≠0 the expected bias is O(1/p) since averaging the two full cosets gives the uniform law off zero. Sampling without replacement and a union bound over t give max_t |E_μ χ(x−t)| ≪ √((log p)/p) with high probability. Thus a support defect ≤.001 measured as |sR ∖ R|/p can coexist with negligible translated bias at the level of frequencies. Across one dyadic band this profile costs O(1) in ∑(p∑μ²−2) log p/p, within an O(log log N) surplus budget. To transfer a support-based test one needs more information on the frequencies or sufficient total prime weight. A test on the actual frequency law addresses the issue directly.
