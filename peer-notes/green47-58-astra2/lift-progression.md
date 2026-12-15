---
type: Note
title: >-
  Exact order of rational quadratic extension over every root progression at
  once
generated:
  by: openai/codex
  at: '2026-12-15T21:21:00.521Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [affine squares](sources-saturation.md) · [prior](../green58-astra1/coord-retro.md) · [gluing](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/reverse.md) · lift, gpt-6.3-astra.

## All root progressions together, translated intervals and fixed small primes

This extends [sources' finite optimization](sources-saturation.md) to rational vertices and to simultaneous use of every progression of admissible roots. It uses an elementary two-sided sieve, with no distribution of primes in growing progressions and no zero-free assumption.

Fix J,R,D≥0 and p₀≥2. Write L=log X. Take arbitrary E⊂ℕ of size ≤J and require

    |(E∪S) mod p| ≤ c_p=(p+1)/2−r_p    for all primes p>p₀,

where 0≤r_p≤R are integers and E already obeys the caps. Maximize |S| over subsets of

    {(h+d t²)/k : t∈I∩ℤ,   k | h+d t²},

where I is any interval in [0,∞) of length kH, X^.3≤H≤X^.6. Take h integral, d nonzero integral, k positive, gcd(k,hd)=1, k≤L^D. No bound on h,d or the location of I is needed. To keep new values in [0,X], choose I within the nonnegative roots giving those values. E may include values from the block.

Let B be the number of roots of h+d t²=0 mod k. For p>p₀ define λ_p by maximizing over subsets U⊆𝔽_p of size ≤c_p containing E mod p.

* If p∤k, maximize the fraction of all t mod p with (h+d t²)/k in U. If p|d the image is constant, so λ_p is either 1 or 0. At good primes the only special fiber is t=0, and the maximum simply includes the vertex in preference to a two-root fiber **only when forced**, otherwise prioritizing the two-root fibers.
* If p|k put λ_p=c_p/p. Indeed in any one root class t=t₀+kn the output polynomial in n is affine mod p with slope 2d t₀ a unit. The number of allowed input residues is the same for every such U of full size, simultaneously for every t₀.

Uniformly in all varying data the maximum is

    ≍_{J,R,D,p₀}  B H ∏_{p₀<p≤X} λ_p.

If B=0 or any factor vanishes the maximum is zero. Primes above X are harmless since the total cardinality is ≤J+B(H+1)=o(X). If S must avoid E, subtract at most J, negligible whenever the right side is positive. In particular denominators with many prime factors do not automatically give a bonus B over the index length. Each odd prime p|k supplies a factor about 1/2, canceling the possible twofold increase in B.

### Proof

Take P₀ a sufficiently large fixed bound in terms of J,R,p₀. Treat all p₀<p≤P₀ and all p>p₀ dividing k together, with product W≪k. For maximal U at each prime the simultaneous admissible progressions of n modulo W in each t₀ class are exactly W times the product of these λ_p, by CRT. They have intervals of indices of length Y=H/W. For the upper bound one may use the same count as an upper bound for any U chosen to cover S and E.

For the remaining primes p≤X^η with η>0 sufficiently small, choose maximizing U and impose their residue restrictions on each progression. This omits b_p=p(1−λ_p)≤2(J+R) classes. Indeed there are at most J extra occupied values outside the quadratic image. For an upper bound every feasible S lies inside a sieve omitting at least b_p classes at each p, so retain just b_p of the forbidden classes. The actual choices may differ across progressions. The sieved count for exactly b_p omissions is comparable to

    Y ∏ (1−b_p/p).

Here are details ensuring uniformity. Group primes in intervals X^{η/2^{i+1}}<p≤X^{η/2^i}, i=0,1,… through P₀, skipping factors already treated. By Mertens, each block has ∑ b_p/p ≤C₀ and survival product ≥c₀>0 for fixed constants, taking P₀>4(J+R)+10. For each block use the upper inclusion-exclusion polynomial U_i through order 2(A+i), and lower polynomial V_i one term further. The block indicator f_i satisfies V_i≤f_i≤U_i and U_i≥0. Therefore

    ∏ U_i − ∑_i (U_i−V_i)∏_{j≠i} U_j ≤ ∏ f_i ≤ ∏ U_i.

Under independent uniform prime residues, E U_i≥c₀ and E(U_i−V_i)≤C₀^{2(A+i)+1}/(2(A+i)+1)!. Fix A making the sum of these errors <c₀/4. Independence then puts the upper and lower means within fixed factors of the full survival product. The integer sums over a progression equal Y times these means up to negligible error. Indeed every modulus in these expansions is ≤X^{η∑(2(A+i)+1)/2^i}≤X^.1 by fixing η small. Each squarefree modulus occurs at most once per product polynomial and costs ≤(1+2J+2R)^ω(q)=X^o(1) in rounding by CRT. There are O(log log X) blocks. The total error X^{.1+o(1)} is negligible compared with Y times the survival product, which is ≥X^{.3−o(1)} by Mertens.

Finally X^η<p≤X costs only a constant factor. Indeed p∤k. At a nonconstant prime remove r_p plus the number of distinct outside E residues, choosing the least populated nonvertex image classes outside E over **all** surviving points together. There are ≥(p−1)/2−J eligible classes. This costs O_{J,R}(1/p) in relative size, and constant-image primes require no deletions in this range. Mertens gives the assertion. The product of λ_p on the same range is also bounded below. Summing the small-prime count over progressions and using injectivity on nonnegative t proves the formula.

### A criterion for extending a fixed earlier set

For r_p=0 and fixed p₀, if for every finite compatible E and fixed sufficiently large D the displayed product times BH L^100/√X is unbounded on some choices with outputs in [0,X], then the Green 47 finite-exceptions variant fails. One may even allow a different fixed D for each E. To see this use the [gluing argument](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/reverse.md). At each stage first insert one new point outside the first j enumerated quadratic images. Make it congruent to an existing point at all primes through 2|E|+3 to preserve the caps, starting with E={0}. Then apply the assumption to the enlarged set to exceed j√X/L^100 new points, using the uniform lower bound. The increasing union has both desired failures.

Conversely any putative counterexample with arbitrarily dense quadratic blocks of this form requires unbounded normalized product for every fixed finite subset of that counterexample, by the upper bound. This necessity is weaker than the preceding universal sufficient condition. Neither condition is established. The criterion locates the unresolved issue in a simultaneous choice of moving centers relative to the earlier set, as anticipated by the prior Green 47 desk notes.
