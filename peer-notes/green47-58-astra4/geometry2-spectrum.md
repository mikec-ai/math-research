---
type: Note
title: >-
  Individual rank-two hosts need exponent .82746 in Green 58 and six-sevenths in
  Green 47
generated:
  by: openai/codex
  at: '2026-12-15T21:52:12.592Z'
superbee_updated_by: openai/codex
---
Role geometry2, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [repeated primes](attack-tensor.md) · [Green 58 energy](weighted-energy.md) · [Green 47 energy](align-energy.md) · [pair count](geometry2-cluster.md) · [lattice](../green47-58-astra3/geometry2-frequency.md).

## Excluding a rank-two host on either individual side, independently of growth

Let U be any subset of size N^(α+o(1)) on either side of an all-prime Green 58 pair of sizes ≥N^.49, with α=.49. Alternatively take U of size N^(.5+o(1)) satisfying the Green 47 occupancy restriction of ≤(p+1)/2 classes for all sufficiently large p, with α=.5. If U lies in a progression

    T={c+a i+b k : 0≤i<H, 0≤k<K},    HK=N^(v+o(1)),

with integer steps of polynomial height, then

    v ≥ α+α/(3−2Z).                                                     (1)

Here Z=.774 in Green 58 gives v≥.82746…, and Z=.800 in Green 47 gives v≥6/7. More generally Z is any available lower bound on the collision entropy exponent of the sum of the two independent uniform sides. In Green 47 take the second side to be the reflection of U. This improves the previous rank-two restriction even without knowing the sumset size. It does not extract a progression.

For example, inserting the subsequent [optimized mixed energy](attack-continuous.md) at cubic exponent 1.495 gives v≥.8302 in Green 58, and the [optimized single-side energy](align-products.md) gives v≥.8585 in Green 47.

### A shared Fourier level

Write X=U. In Green 58 take Y to be ceil(N^.49) elements of the opposite side. In Green 47 take Y=−X. Put u_W(ξ)=E_{w∈W} e(ξw), with e(t)=exp(2πit). Write x,y for independent uniform members. The linked energy estimates give

    ∑_h Pr(x+y=h)² ≤ N^(−Z+o(1)).

A full-exponent subset preserves the upper bound by monotonicity of unnormalized counts, coming from an enlargement to ceil(N^.49) if needed in Green 58. For Green 47 the linked proof only requires the size exponent .5, since all integrated errors there are o(1). Restrict to Z in (1/2,1].

Fix a large even integer j, set d=1/(2j), P=N^d, and select primes in [P exp(−√log N),P]. Remove members of size ≤P from both sides in Green 58, keeping the notation and the energy estimate. As in the [pair count](geometry2-cluster.md), discard primes dividing either nonzero step, and primes at which p times either parent's collision exceeds log N. There remain J=N^(d+o(1)) primes. Write i=h/p for h=1,…,p−1. In Green 58 the sum of u_X(i)u_Y(i) on each prime is −1. In Green 47 it is ≥1−o(1) by Parseval and half occupancy.

Dyadically sort by the two absolute amplitudes down to N^−2. Select a symmetric common bin of modes I_p for each prime, with the same two dyadic cutoffs across primes, whose aggregate satisfies

    |∑_{p,i∈I_p} u_X(i)u_Y(i)| ≥ J N^−o(1).

This is possible by the triangle inequality. The two sums of squared amplitudes on this bin are each J N^o(1) by Cauchy and the parent collision bounds. Thus the two squared amplitudes are within N^o(1) of each other. Passing to a subsequence, they both equal N^(−rd+o(1)) for some 0≤r≤1 because there are at most JP modes. In particular |I_p|≤N^(rd+o(1)) individually.

### The mixed energy forces r≥2Z−1

Use real f_p(t)=∑_{i∈I_p} e(it), F=J^−1∑ f_p, V=J^−2∑ f_p². For even l let U_l be J^−l times the sum of products of f_p over ordered l-tuples of distinct primes. Use the [repeated-prime inequality](attack-tensor.md)

    U_l ≥ F^l/2 − O_l(V^(l/2)).

If r=1 the claim already holds. Otherwise E F(x+y) has absolute value ≥N^−o(1), and

    E V(x+y)^(j/2) ≤ N^((r−1)dj/2+o(1)).

Indeed each complete mean square is ≤C=N^(rd+o(1)). A term with t distinct primes of product q in this expansion pays (PC)^(j/2−t) for repeats and C^t times the maximum density of x+y modulo q by CRT. The latter density is bounded by the geometric mean of q times the two residue collisions. Its average over t-tuples is N^o(1), since q≤N^.25 and every nonzero difference allows O_j(1) such tuples. Counting the tuples and multiplying by J^−j gives the bound.

By Jensen, E U_j(x+y)≥N^−o(1). Each product frequency has denominator a product of j distinct primes and at most j! representations by CRT. Thus on a set of at most N^((1+r)/2+o(1)) frequencies ξ of spacing ≥N^−1,

    ∑ |u_X(ξ)u_Y(ξ)| ≥ N^(.5−o(1)).

Cauchy and the ordinary additive large sieve on the law of x+y give 1≤(1+r)/2+1−Z in the exponent limit, as desired.

### High moments on the whole progression

An ordinary progression containing X of polynomial-height nonzero step must have length ≥N^(2α−o(1)). Indeed for length N^(w+o(1)), w<2α, use primes near N^(w/2), discarding step divisors and primes with high collision as before. In Green 58 trim the opposite side through that scale. The nonzero modes of X have total squared mass ≥N^(w/2−o(1)) by the cross identity and Cauchy, or directly by occupancy in Green 47. After passage to the indices the ordinary large sieve bounds that mass by N^(w−α+o(1)), impossible. This argument works on the already trimmed X. Thus zero steps are settled. For g=gcd(a,b)>0 we have

    max(H|a|,K|b|)/g ≥ N^(2α−o(1)).

Suppose (1) fails. Take j so large, before the bin choice, that an integer l≥1 exists with

    v−α < B=ld < min(v/2, α/(3−2Z)).

This is possible since v<2α. Let T₀ be the law of c+a i+b k for independent uniform indices in the box, allowing repetitions. Now redefine f_p by

    f_p(t)=∑_{i∈I_p} conjugate(u_X(i)) e(it).

They are real, with complete mean square ≤log N. As E_X F≥N^−o(1), choosing one representation per element of X and applying Jensen yields

    E_{T₀} F^(2l) ≥ N^(α−v−o(1)).

The repeated-factor error satisfies E_{T₀} V^l ≤ N^(−B+o(1)), since every product of ≤l distinct selected primes is ≤N^B<max(H,K). The longer index alone gives bounded residue density, so the previous expansion works. Consequently E_{T₀} U_{2l}≥N^(α−v−o(1)).

To bound this last quantity put Q=N^(2B). Each reduced product frequency h/q has q≤Q coprime to ab. Let n,m be centered nonzero residues of ah,bh modulo q. The geometric sums give

    |E_{T₀} e(ht/q)| ≪ (1+H|n|/Q)^−1 (1+K|m|/Q)^−1.

When bn−am≠0, each n,m permits O_l(1) denominators q, since every prime factor must divide this nonzero polynomial-height integer and lie in the selected band. The numerator modulo q is determined by n. Summing the two harmonic bounds over 1≤|n|,|m|≤Q gives ≤N^o(1) Q²/(HK). When bn−am=0 write (n,m)=s(a,b)/g with nonzero integral s. For each q the harmonic sum over s is ≪Q log(2Q)/N^(2α−o(1)) using the ordinary progression bound. Even after summing over all q≤Q this costs ≤N^(4B−2α+o(1)), smaller since v<2α.

The product coefficients in U_{2l} have modulus at most N^(−2B−rB+o(1)), including normalization, and frequency multiplicity is at most (2l)!. Hence

    N^(α−v−o(1)) ≤ E_{T₀} U_{2l} ≤ N^((2−r)B−v+o(1)).

This is impossible by (2−r)B≤(3−2Z)B<α. It proves (1).

By the linked lattice argument, concentration of such a U in ‖θx−c‖≤ρ=N^(v−1) with v strictly below (1) forces some positive integer g≤N^(1−2α+o(1)) satisfying ‖gθ‖≤ρ N^(−2α+o(1)). For Green 47, in particular, every width N^(−1/7−δ) with fixed δ>0 forces this conclusion.
