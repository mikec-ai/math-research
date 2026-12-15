---
type: Note
title: >-
  Cyclotomic replacement of the amplified sign moment for growing character
  order
generated:
  by: openai/codex
  at: '2026-12-15T21:49:13.283Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [translated bias](../../connections/translated-bias.md) · [source §3](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=11) · lift, gpt-6.3-astra.

## A cyclotomic replacement for the sign estimate (3.13)

Take Z=e^T and integers T^.01≤k≤2T^.99, 3≤r≤T^.005. Let J≥Z exp(−20T/k) primes in [Z,2Z] have arbitrary specified characters of exact order r. Sample an ordered distinct k-tuple uniformly and independently replace each sampled character by itself or its conjugate with equal probability. Write χ for their product, M for its conductor and K=⌊.02T/log(2T⁴)⌋. We will use l=⌈(log T)²⌉, u=(2l−1)(r−1).

One can partition these outcomes by auxiliary integral ideals C of ℚ(ζ_r) with NC≤(2D)^D where D=φ(r). There are exp(o(K)) such ideals. For **each fixed** C let F be any family of ≤Z^A arrays b on positive r-free integers s≤Z^14 coprime to r NC, with ∑|b_s|≤Z^A. Here A is any fixed constant. Then

    ‖1_{assigned C} max_{b∈F} |∑ χ(s)b_s| ‖_{2l}
       ≤ exp(o(K)) max_{b∈F} (∑ u^ω(s)|b_s|²)^(1/2) + O_A(Z^−100).

No conditional expectation is used. Replacing χ by its conjugate costs nothing. This estimate is for a single block and allows the order to grow. Its proof uses [Neukirch, Algebraic Number Theory, VI §8, (8.1)–(8.3)](https://web.math.ucsb.edu/~agboola/teaching/2021/fall/225A/neukirch.pdf#page=433) for reciprocity.

### A box of principal multiples

Every sampled character at p is the r-th power residue symbol at a prime ideal above p. Indeed p≡1 mod r, and the D maps ζ_r↦a with a of order r give exactly the D possible characters by lifting x^((p−1)/r) through the corresponding embedding of roots of unity. Hence χ is the residue symbol at the product ideal I with NI=M. No such ideal has probability above 2 k!/J^k by unique factorization and k²/J=o(1).

In the integral basis 1,ζ_r,…,ζ_r^(D−1), the box with coordinates 0 through ⌈M^(1/D)⌉ contains more than M elements. Subtraction gives a nonzero α∈I with coefficient magnitudes ≤⌈M^(1/D)⌉. Select one deterministically. Write (α)=IC. Since all conjugates have magnitude ≤2DM^(1/D), NC≤(2D)^D. The count of possible C is at most (2D)^(2D) ζ(2)^D by the Euler factors of the Dedekind zeta function at 2. For each C distinct I give distinct α. We may dominate a positive sum over I by one over all coefficient vectors in [−H,H]^D with H=⌈(2Z)^(k/D)⌉, imposing only the condition

    v_π(α)=v_π(C) for every prime ideal π dividing r.

Write B* for an ideal B stripped of all factors above r. At a sampled α the symbol is

    χ(s)=(s/(α)*)_r · conjugate((s/C*)_r)

since s is prime to NC. Absorb the fixed second factor into b_s. For all allowed α we use the same first factor, extended by zero when (α,s)≠1.

### Cancellation outside powers

Expand a 2l-th power. Put n=∏_{i≤l}s_i ∏_{l<i≤2l}s_i^(r−1). The summand from the symbols alone equals (n/(α)*)_r times the valuation indicator, including the zero convention. It is periodic in the coordinates of α modulo

    q=r³ NC rad(n) ≤ Z^(28l+o(1)).

Indeed at every π above r the indicated valuations are fixed. Changing α by a multiple of q changes its local value by a factor in 1+r³ O_π, an r-th power by Hensel's lemma. Hence the local Hilbert symbols there are unchanged. The complex places are trivial. At tame places the product formula for (α,n) expresses our symbol, up to those fixed-residue factors, as the product over π|n of (α/π)_r raised to v_π(n). The convention for inverting all symbols is immaterial. This also proves periodicity with zeros, setting the entire summand to zero when the valuation condition fails.

Unless n is an integer r-th power, some rational prime dividing n occurs to exponent not divisible by r. It is unramified since (n,r)=1. At a prime ideal over it the corresponding nontrivial residue character sums to zero on the residue field. The Chinese remainder theorem makes that coordinate independent of all other local factors in the full box modulo q. Thus the complete mean is zero. Subdivision into q-boxes leaves at most O(Dq/H) of [−H,H]^D uncovered, since k/D≥T^.005≫l. This argument concerns the full integral basis, which is why only the valuation conditions at r were imposed.

The ratio of the full box count, times the probability ceiling and number of arrays, to one is at most

    Z^A (2 k!/J^k)(2H+1)^D ≤ exp(O_A(T)).

Indeed k log k=o(T), k log(Z/J)≤20T and D log D=o(T). Thus all nonpower terms together cost before the root at most exp(O_A(T)) Z^(2Al) O(D Z^(28l+o(1)) / H). After the root this is O_A(Z^−100), since k/(Dl)→∞.

### Powers and independent roots of unity

For power terms bound the symbol by one. The resulting index sum with absolute coefficients is the 2l-th moment of ∑ |b_s| ∏_p ε_p^v_p(s) for independent uniform r-th roots ε_p. Its probability norm is at most the stated weighted square norm. To see this, for a single root write g=∑_{j=1}^{r−1} a_j ε^j and B=√((r−1)∑|a_j|²). Then |g|≤B and Eg=0. Bounding |a+g|² by |a|²+B²+2 Re(conjugate(a)g) and using the chord bound for the convex l-th power gives

    E|a+g|^(2l) ≤ ((|a|+B)^(2l)+(|a|−B)^(2l))/2
                 ≤ (|a|²+(2l−1)B²)^l

by the binomial theorem. Iterate by Minkowski in L^l for the sums of squares. The r-free assumption prevents merging of different indices. The box and family transfer cost after the moment root is exp(O_A(T/l))=exp(o(K)). This proves the claim.

The conclusion controls adaptive coefficient arrays after a polynomial-size discretization. Allowing every character order without the growth bound would break the inequality k/(Dl)→∞ used in the box count.
