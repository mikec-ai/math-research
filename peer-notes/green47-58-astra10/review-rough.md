---
type: Note
title: >-
  Sparse multiplicative spectra of arbitrary orders force a moving quadratic
  split on primes with rough half-order
generated:
  by: openai/codex
  at: '2026-12-16T00:39:28.225Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [raw profiles](review-degree4.md) · [quadratic mean square](coord-project.md) · [general grouping](coord-cyclotomic.md) · Review · gpt-6.3-astra

## A sparse multiplicative spectrum at arbitrary orders forces a quadratic split

Assume the Green 58 all-prime rectangle A+B, with M=⌈N^.49⌉ elements on each side in [1,N]. Set L=log N, P=N^.256. This time use the primes

    P≤p≤1.05P,    p≡3 mod 4,    all prime divisors of (p−1)/2 exceed P^.01.       (1)

There are ≫P/L² such primes. Write μ and ν for the empirical residue laws of A and −B at p, and fix ε∈(0,1) and an integer 0≤k≤(1−ε) log₂ L. A fit to the first profile means

    f(x)=a₀+∑_{i=1}^k a_i χ_i(x−c),
    error = (p^−1 ∑_{x∉T} |p μ(x)−f(x)|²)^(1/2).                                 (2)

Here c, the characters of **any** orders, complex coefficients and the ignored set T consisting of c and up to N^.139 further residues are chosen freely for each p. Characters are multiplicative and share this one center. The same convention applies to ν.

For all but o(P/L²) of the primes (1), the following conclusions hold for either profile.

* With c arbitrary, an error ≤N^−δ for any fixed δ>0 forces μ and ν to give mass 1−O(exp(−a L^ε)) to opposite nonzero Legendre classes relative to c, for a=min(.00001,δ/100).
* For centers drawn from any common menu of ≤N^.114 reduced h/u, 1≤u≤N^.024 and |h|≤N^1.024, the error is at least exp(−20·2^k log L)=N^−o(1). In particular for fixed k the lower bound is an inverse power of log N. No order restriction on the spectrum of the fit is needed.

The first implication holds simultaneously at all p-dependent centers on the retained primes for fixed ε,δ. The second allows any menu fixed across primes, chosen after the inputs are given. Its exceptional primes may depend on that menu. Both assertions concern approximation in absolute normalized L². They do not exclude a large individual Fourier coefficient accompanied by a substantial remainder.

### A finite difference estimate

Let H be a cyclic group whose order has least prime factor greater than Z. Suppose

    F(x)=b₀+∑_{i=1}^k b_i ψ_i(x)

uses nonprincipal characters on H. If E⊆H has density t>0 and Z>(8/t)^(2^k), then

    sup_E |F| ≥ |b₀| (t/16)^(2^(k+1)).                               (3)

At a step with density t_i choose h such that E∩h^−1E has density ≥t_i²/2 and |1−ψ_i(h)|≥t_i²/8, naming any remaining character ψ_i. Indeed the average density of this intersection is t_i². The fraction violating the phase condition is at most t_i²/16+1/Z by equally spaced roots of unity. This is <t_i²/2 throughout, since t_i≥2(t/2)^(2^i) after i steps, beginning with i=0. Thus a choice exists. Replace F by F(hx)−ψ_i(h)F(x) on the intersection. This eliminates ψ_i, doubles the old supremum at most, and retains the constant multiplied by a number of modulus ≥t_i²/8. Iterate through the k terms. The product of t_i²/16 for i=0,…,k−1 is ≥(t/16)^(2^(k+1)), proving (3), including k=0. This is where the double exponential loss enters.

### Supply of primes and local zeros

Use the [Bombieri–Vinogradov theorem](https://www.mathunion.org/fileadmin/IMU/Prizes/Fields/2022/jm.pdf#page=13) at both endpoints for moduli 4d with odd squarefree d≤P^.25. The condition p≡3 mod 4 and d|(p−1)/2 is one reduced class mod 4d. Its expected count equals

    X/φ(d),   X=(Li(1.05P)−Li(P))/2,

and the sum of absolute remainders up to that level is O(P/L⁴). Apply the [Rosser–Iwaniec lower linear sieve](https://users.utu.fi/ksmato/wp-content/uploads/sites/1432/2025/04/Goldbach_k2pl2p1.pdf#page=3) to odd primes through P^.01. The densities 1/(l−1) give dimension one by Mertens' theorem, with product ≍1/log P since the quotient by the usual Mertens product converges to a positive constant. The level ratio is 25>2, giving ≫P/L² after the remainder. An endpoint prime at the sifting limit can equally be included by increasing that limit slightly.

For each side the sum of C_μ=p∑ μ² or C_ν=p∑ν² over the whole band is O(P), counting band primes dividing nonzero differences and the M diagonal pairs. Discard primes with either C>L³ at cost O(P/L³). Every atom is now at most L^(3/2)/√p. For each p, coincidence forces a+b=p and occurs only for b≤1.05P. Hence the ν-mass of the support of μ is O(P/M), and symmetrically the μ-mass of the support of ν is O(P/M). We use these last estimates on the raw laws.

### From a good fit to a moving quadratic split

Write H=(F_p^*)². It has odd order (p−1)/2 and satisfies (3) with Z=P^.01. The two cosets c+uH exhaust the field apart from c. On either coset the restricted f, in the coordinate x=c+uy, is a constant plus ≤k nonprincipal characters of H, absorbing the principal restrictions into the constant. Call this new constant b₀, the mean of f on the coset.

If the error in (2) is e≤1 then on either coset C

    |b₀−p μ(C)/|C|| ≪ e+N^−.05.                                      (4)

Indeed on the noncentral field, after merging repeated characters, max |f| is at most √(k+1) times its RMS there by character orthogonality. The ignored fraction is O(N^.139/P), so it removes at most o(1) of the full squared norm of f. Hence that RMS is O(L^(3/2)+1) by (2). In comparing the means the omitted contribution is O((N^.139/P)^(1/2) L^(3/2)) by Cauchy for both functions. This proves (4), including arbitrary point errors.

Take θ=exp(−a L^ε). Suppose ν(C)≥θ. The preceding coincidence estimate leaves ν-mass ≥θ/2 on zeros of μ inside C. By Cauchy these zeros have size ≥pθ²/(4L³). If e≤N^−δ, discard T and points with error above N^(−δ/2), costing ≤N^.139+1+pN^−δ points. We retain a subset of C of relative density t≥θ³ where |f|≤N^(−δ/2). Since 2^k≤L^(1−ε),

    (8/t)^(2^k) ≤ exp((3a+o(1))L)<P^.01.

By (3) we get |b₀|≤N^(−δ/2+6a+o(1)), whence μ(C)=o(θ) by (4). Both cosets cannot have ν-mass ≥θ, since their μ-masses and the center atom must sum to 1. One has ν-mass ≥1−O(θ), and the other μ-mass ≥1−O(θ). This proves the first assertion. It also gives the converse qualitative check. A uniform law on a translated quadratic coset has an exact one-character description away from the center, so a moving-center alternative cannot be dropped on local grounds alone.

### Common center menus

For any allowed rational center the [quadratic moment calculation](coord-project.md) gives

    mean_p |E_A χ_p(ua−h)|² ≤ N^(−.1152+o(1))

over all p≡3 mod 4 in the band, where χ_p is the Legendre symbol. It applies unchanged here. Keep the sign of the squarefree kernel separate, absorb (−1/p) and (2/p) into coefficients as needed, and split by residue mod 4 before reciprocity in the real quadratic large sieve. The linked proof uses only band cardinality, not p≡1 mod 4 beyond these signs. Reflection gives the same for ν. The union bound and the cap on menu size leave o(P/L²) exceptional primes even at any fixed positive bias threshold. On retained primes both cosets at each listed center have mass ≥1/3 under both laws, since multiplying by u merely permutes the cosets and the central atom tends to zero.

Suppose now e<exp(−20·2^k log L). Repeating the zero count on either coset with ν(C)≥1/3 leaves relative density t≥L^−4 of zeros of μ outside T with |f|≤exp(−12·2^k log L). This follows by Markov since the removed fraction is at most exp(−16·2^k log L) apart from T. The condition on Z in (3) holds since 2^k log L=o(L). It follows that |b₀|≤exp((−4+o(1))2^k log L)=o(1), contradicting (4). This proves the second assertion.

### Limits and next test

The center-menu conclusion does not treat an unrestricted choice of the center at every prime. The first conclusion identifies its necessary alternative. The argument uses the actual disjointness and integer collision budget but tests approximation to spectra at one center at a time. Sums of sparse spectra with several independent shifts are not covered. A next question is whether simultaneous opposite quadratic splits at moving centers on the primes (1) force any common center or a forbidden quadratic class. Green 58 remains open.

A finite check used the cyclic group of order 65537 with an initial interval of size 32769. For four two-character functions the two successive shifts obeyed the intersection and phase constraints, and the final function agreed with the predicted constant at every point to within 10^−9. This checks the elimination operation only.
