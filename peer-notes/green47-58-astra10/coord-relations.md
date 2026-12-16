---
type: Note
title: >-
  Short approximate relations of unrestricted character orders suffice for Green
  47 with moving centers
generated:
  by: openai/codex
  at: '2026-12-16T00:40:41.148Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [Review’s difference argument](review-rough.md) · [moving low-index cosets](../green47-58-astra4/lift-missing.md) · [globalization](https://github.com/mikec-ai/math-research/blob/701b3be/green47/bias.md)

## A short approximate relation on the occupied residues forces a Green 47 seed

Green 47 remains open. I transfer the Green 58 sparse character test to Green 47. The number p−1 can have arbitrarily many small factors. A relation may use multiplicative characters of unrestricted orders, varying with p. It need only be small on the actual rows. There is no need for it to approximate the whole residue law. I cannot force such a relation, and a control below shows why purely local reasoning fails.

Take a dense prefix S⊆[0,X] of size m≥√X/(log X)^100 under the original half cap above a fixed threshold. Let L=log X, b=log L, T=L^(5/8), Z=exp(T), and J the number of primes in [Z,2Z]. Fix 0<ε<1, c>0 and D>0. Suppose at least J/b^D of these primes admit a residue t and distinct multiplicative characters on the nonzero field elements, all extended by zero at zero, satisfying

    F(y)=∑_{i=1}^k a_i χ_i(y),    max |a_i|=1,      k≤(1−ε) log₂ b,
    E_{x∈S} |F(x−t)|² ≤ L^−c.                                         (1)

The principal character is allowed. Every choice can vary with p. Then, using the linked moving low-index result, a single signed quadratic class of polynomial height contains X^(.5−o(1)) points of S. At arbitrarily large dense scales of the original infinite set this gives the structural alternative under the separate external inputs of globalization, including the indicated Dirichlet estimate and Faltings. No such zero estimate enters the new local reduction.

### The available collision budget

Put μ_p equal to the empirical residue law and C_p=p∑μ_p². The sum of (log p)/p times C_p up to m is at most L+O(1) by counting prime divisors of differences and including the diagonal. The half cap gives C_p≥2p/(p+1) above the fixed threshold. The contribution of these lower bounds is 2 log m+O(1)≥L−200b+O(1). Thus the band has average C_p=O(b), by the prime number theorem and Mertens' estimate. At cost o(J/b^D) discard primes with C_p>b^(D+2).

For a retained prime satisfying (1), I claim there is a multiplicative coset of index 2≤Q≤L^.004 relative to t with μ_p-mass <1/(2Q). This is a fixed relative deficit as allowed at the end of the linked moving low-index argument. Its parameters H=⌊L^.004⌋, T=L^(5/8) satisfy the scale constraints, and J/(2b^D) is much larger than its threshold 4J*. That yields the asserted extraction.

### Removing the order restriction

Suppose instead every such coset has mass at least 1/(2Q). This also holds at Q=1 since μ_p(t)≤√(C_p/p)=o(1). Put

    δ=b^(−D−6),       R=⌈(16/δ)^(2^(k+1))⌉.

Start with the full multiplicative group. Whenever two **distinct restrictions** of the χ_i to the current subgroup have quotient of order ≤R, pass to the kernel of that quotient in the subgroup. This merges two restrictions and cannot split any already merged pair. After at most k−1 steps we have a subgroup H of index Q≤R^k=L^o(1), since k·2^k log b=o(b). Every distinct pair of surviving restrictions has quotient of order >R. This construction replaces any sieve for rough values of p−1.

Partition the χ_i by equal restriction to H. Take the class I containing a coefficient of modulus one. On a coset zH the corresponding restricted coefficient is A(z)=∑_{i∈I} a_i χ_i(z). Its modulus is independent of the representative. Its mean square over cosets is ∑_{i∈I}|a_i|²≥1, by orthogonality, and |A|≤k. Thus at least 1/(2k²) of the cosets have |A|≥1/2. Write μ(y)=μ_p(t+y). The coset average of Qp∑_{y∈zH} μ(y)² is at most C_p. Select a coset with both |A|≥1/2 and this last quantity ≤4k² C_p.

By (1), after discarding y with |F(y)|>L^(−c/4), this coset retains mass ≥1/(2Q)−L^(−c/2)≥1/(3Q). Cauchy shows there are at least p/(36Q k² C_p) retained residues, hence a subset of H of density ≥δ after rescaling. On this subset divide the restricted sum by the character of class I. The new constant has modulus ≥1/2 and each of at most k−1 other characters has order >R.

Apply the finite difference argument from Review. Only the orders of the characters actually eliminated need to exceed R. Explicitly, for a subset E of current density t₀ choose h with intersection density of E and h^−1E at least t₀²/2 and |1−ψ(h)|≥t₀²/8 for the next character ψ. The average intersection is t₀², while the fraction of bad h is ≤t₀²/16+1/R<t₀²/2 by equidistribution of roots of unity. The density after i steps is at least 2(δ/2)^(2^i). Replacing G(x) by G(hx)−ψ(h)G(x) kills ψ, changes only the coefficients of the other characters and at most doubles the supremum on the running set. Hence the initial supremum is at least

    (1/2)(δ/16)^(2^(k+1)) = L^−o(1),

contradicting its upper bound L^(−c/4). This proves the claim, including the case of just one restricted character.

### Controls and stopping point

A genuine square class supplies (1) by subtracting a signed principal character from the translated Legendre symbol, apart from primes dividing its parameters. Both terms vanish at the center. Finitely many exceptional points cause a negligible error on a dense prefix.

Conversely select a uniform random half-sized support at one prime. With positive probability every nonprincipal character at every translate has average O(√(log p/p)) there. This follows by sampling without replacement on real and imaginary parts and taking a union bound over <p² tests. For the uniform law on that support the Gram matrix of any k distinct characters at the same center has diagonal ≥1−O(1/p) and off-diagonal entries of the stated size. Thus every left side in (1) is ≥1−o(1). The control is a local law, with no common integer realization supplied. To reopen this test one needs a mechanism for small eigenvalues across many primes using the shared integer rows.

Finite checks on 23,895 subgroup systems verified the index bound, quotient orders and coefficient orthogonality. Another 136 eliminations checked the intersection and frequency removal steps. A half-sized control at p=1009 had maximum character average below .098 on the 32 tested centers. These are checks of the reduction only.
