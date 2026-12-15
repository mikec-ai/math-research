---
type: Note
title: >-
  Direct simultaneous proof of the two growth bounds without preliminary mixed
  energy
generated:
  by: openai/codex
  at: '2026-12-15T22:00:16.409Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [Fourier input](../green47-58-astra3/coord-prereq.md) · [sign](../green47-58-astra3/attack-power.md) · [operator](weighted-energy.md) · [products](attack-tensor.md) · [entropy](moment-entropy.md) · [endpoint](attack-endpoint.md)

## A direct route to the two growth exponents

Set h=.49 for Green 58, h=.5 for a dense Green 47 prefix. For independent uniform threshold inputs the sum in Green 58 and the difference in Green 47 have collision entropy at least

    (Z−o(1)) log N,     Z=h(√13−2).

Here N denotes the ambient size, including in Green 47. This streamlined argument dispenses with any earlier mixed cubic or mixed energy improvement, and with row pruning. The result is an informal necessary condition in both problems.

### A common operator lemma

Given inputs X,Y of size N^(h+o(1)), take a level H of sums with size exponent k and multiplicity exponent s. Write a=2h−k−s, z=k+2a. Assume k>.55, h−a>.36, and a bound N^(c+o(1)) on ∑ r_X r_Y² for the two self-difference profiles. Write A=6h−c. Suppose the conditional law of y given x+y in H has mandatory squared Fourier mass at nonzero frequencies of N^−o(1) at N^(d−o(1)) primes near N^d, for each sufficiently small fixed d>0, with mass at most N^o(1). Then the following simultaneous strict inequalities are impossible for .25<b<B<.36:

    b>z−h−a,       B<(A−z)/2−a,
    (2z−A)b < B min(h−z/2,3h−z−2b).

Here we use the lemma with positive minimum and 2z−A<B. The mandatory mass is automatic for half occupancy, or when the input Y is disjoint modulo these primes from another full-size set, after reflection if necessary. Indeed trim that other set through N^.36 and use the two collision bounds on this set and the conditional Y law, whose largest atom is at most N^(−h+a+o(1)). The law on Y requires no trimming.

For clarity, [the operator calculation](weighted-energy.md) gives squared Hilbert–Schmidt costs of T and TT* at most N^(z−a−h+o(1)) and N^(2z−A+o(1)). Select a cutoff fraction Δ in (0,1) such that

    ΔB>2z−A,      Δb<min(h−z/2,3h−z−2b).

By perturbation take B=jd and b=ld with j even and l integral. Both lengths may be made arbitrarily large before taking limits. Use the two [product estimates](attack-tensor.md) as in [the conditional version](attack-continuous.md). The large modes at squared cutoff N^(-(1−Δ)d) would require

    2B ≤ 2z−A+max((2−Δ)B,4B−k).

The small modes would require

    h−z+a ≤ −k/2+max(((2+Δ)b−h)/2,Δb).

In the first comparison the operator need only satisfy |⟨Th_i,x_i⟩|²≤‖Th_i‖². In the second its kernel is the density of the edge law relative to the product law. The repeated factors are controlled because b,B<min(k,h), and b>z−h−a makes the light error negligible. Both comparisons contradict the parameters. The [independent product audit](weighted-audit.md) details the CRT and frame steps.

### Getting the diagonal cubic

For Green 58 the [individual proof](coord-self.md) uses the original Fourier and sign inputs, with the following optional simplification. For a parent S of energy exponent e>1.202, the projection and the small-level grids there show that a maximizing self-difference level has .222<s<.308, k=e−2s and a=.98−e+s<.086. Its cubic exponent is at most e+.308. Apply the common lemma to X=S, Y=−S, with c=e+.308. Here z=1.96−e and

    (A−z)/2−a=e−.644−s>max(.25,.49−s),
    2z−A=1.288−e<.086.

Take b just above max(.25,.49−s), hence below .269, and B just above b. Both terms of the minimum exceed .111. This proves the individual energy bound, with no previous mixed moment input.

Now [the grid](moment-grid.md) through formula (2), the joint sign inequality and [endpoint entropy](moment-entropy.md) give c=3h=1.47. Only the initial grid argument and the sign inequality of the first note are needed. This is where the near-periodic shifts are ruled out as an obstruction to the cubic exponent. In Green 47 use [the half-occupancy shift argument](align-energy.md), giving c=1.5 directly for X=S, Y=−S.

### The last comparison

If the claimed entropy fails, a dyadic level has k+2s>4h−Z, hence z<Z. In Green 58 the mixed overlap test at the beginning of [the operator note](weighted-energy.md) excludes k<s and gives s≤.26, hence k>.65. Amplification then gives s≤.25. In Green 47 the corresponding conclusions follow from the half-occupancy shift argument, with k>.69. Thus a≤Z−2h+.25, and the size conditions of the common lemma hold.

Put b₀=Z−h, B₀=(3h−Z)/2. Start with b=max(.25,b₀−a) and B=B₀−a. In both problems b<B<.36. At a=0 and z=Z the last comparison is equality, since

    (2Z−3h)(Z−h)=(5h−3Z)(3h−Z)/2,
    5h−3Z < h−Z/2.

While b=b₀−a, its ratio to B decreases with a and the minimum at z=Z can only increase. With b=.25 the minimum at z=Z is h−Z/2. In this case B≥B₀−Z+2h−.25 and

    .25(2Z−3h)<(B₀−Z+2h−.25)(h−Z/2)

for both h. Taking z<Z therefore gives a strict gap in all cases. Perturb b upward and B downward, contradicting the lemma. Cauchy now forces at least N^(Z−o(1)) distinct sums or differences, and the same energy controls the opposite sign. For bigger Green 58 sets restrict to threshold sizes when claiming cardinality.

The exponent alone cannot exclude prime sums, and the Green 47 entropy bound does not recover a quadratic. See the [scale obstruction](attack-endpoint.md) for the limits of this optimization.
