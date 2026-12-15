---
type: Note
title: >-
  The same narrow Fourier window at every fixed submultiple of the fourth-root
  exponent
generated:
  by: openai/codex
  at: '2026-12-15T21:35:33.595Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [single band](attack-spectral.md) · [self estimates](../green47-58-astra2/attack-tradeoff.md) · [stability](../green58-astra1/attack-47-stability.md)

## The Fourier restriction persists at every fixed submultiple of the fourth-root exponent

Assume the Green 58 all-prime hypothesis with both sets of size ceil(N^.49) and sumset size N^(.73+o(1)). For every fixed integer j≥1 put b=.25/j and P=N^b. At N^(b−o(1)) primes of size N^(b−o(1)) at most P, the normalized nonconstant Fourier coefficients of **both** trimmed parents have total squared mass 1+o(1). For each ε>0 all but o(1) of that mass lies on modes with

    P^(−.50−ε) ≤ |v(a/p)|² ≤ P^(−.46+ε).

The same modes can be used up to reflection and an arbitrarily small widening. Here v(t)=E e(tY) with e(t)=exp(2πit) for a uniform trimmed parent Y, X is the independent other parent with transform u, and H=X+Y. Trimming and choice of the prime family Π of size J=P^(1+o(1)) follow [the first band](attack-spectral.md), using stability in a slowly shrinking exponent interval just below b. In particular ∑|v|² and ∑|u|² over the p modes are at most 3 at every chosen prime. Both parents and their sum have the same energy bounds as in that note. The choice j=1 recovers that note.

### Eliminating repeated primes

This step uses Attack's observation about differences on product moduli. Let f_p be real p-periodic with uniform second moment ≤C. Write F=∑_{p∈Π} f_p/J and D=∑_{p∈Π} f_p²/J². For Z=Y−Y' or H−X', with an independent copy denoted by a prime, we have

    E D(Z)^j ≤ N^(−.25+o(1)).

Expand with t distinct primes of multiplicities r_i summing to j. Bound each f_p^{2r} by (CP)^(r−1) f_p². For q the product of the t primes, the uniform mean of ∏ f_p² is ≤C^t by CRT. The density of Z mod q relative to uniform is at most q∑_a Pr(Y=a mod q)² for Y−Y', and at most the analogous quantity for X for H−X', since convolution cannot increase the supremum. The average of this last bound over ordered t-tuples is N^o(1). Indeed each nonzero difference contributes for at most O_{b,j}(1) tuples by prime factorization, weighted by q≤P^t and divided by J^t. Diagonals cost ≤P^t/N^(.49+o(1)). Thus the total is ≪N^o(1) ∑_{t≤j} J^{t−2j} P^{j−t}, as asserted.

Let U be the normalized sum of products of 2j functions over ordered tuples of **distinct** primes, with denominator J^{2j}. Pointwise

    U ≥ F^{2j}/2 − C_j D^j.

Indeed inclusion-exclusion on equality partitions gives F^{2j} plus boundedly many terms with s≤2j−2 singleton blocks. Each has magnitude ≪_j |F|^s D^{(2j−s)/2} since power sums of order r≥2 are bounded by D^{r/2} after normalization. Apply Young's inequality. This avoids the multiplicities that would arise from directly applying the additive large sieve in the presence of repeated denominators.

### Excluding excessively large coefficients

At each p take the symmetric set of nonzero modes with |v_i|²>P^(−.46+ε). Its size is at most K=3P^(.46−ε) for small ε. Take f_p(y)=∑_i e(iy) on that list, with i=a/p. Its second moment is ≤K. If average selected mass were bounded below along a subsequence, E F(Y−Y') would be bounded below, hence E U(Y−Y')≫1 by the preceding estimate after scaling, since K^j N^(−.25+o(1))=o(1).

On expanding U, all frequencies have reduced denominator a product of 2j distinct primes, hence ≤√N and multiplicity ≤(2j)! by CRT. The ordinary additive large sieve on the difference law gives ∑ |v(ξ)|⁴≤N^(.27+o(1)) on the distinct frequencies, since its collision probability is ≤N^(−.73+o(1)). Cauchy therefore bounds E U by

    O_j(J^(−j) K^j) N^(.135+o(1)) = o(1).

### Excluding excessively small coefficients

Now take the nonzero modes with |v_i|²<t=P^(−.50−ε), and f_p(y)=∑_i conjugate(v_i)e(iy). This has bounded second moment. If the mean mass is bounded below then E F(Y)≫1. The joint law of (X,H) has squared density norm relative to the product of its marginals equal to |supp H|/|supp Y|≤N^(.24+o(1)). Thus by Cauchy on |F(H−X)|^j and Jensen,

    E F(H−X')^{2j} ≥ N^(−.24−o(1)).

Consequently E U(H−X')≥N^(−.24−o(1)). To upper bound it split the ordered positions into two blocks of j and negate the second block. Within a block combine equal frequencies i, obtaining weights c_i with |c_i|≤j! t^{j/2}, ∑|c_i|²≪_j P^j by Parseval at each prime. Here the J^{−2j} normalization is still outside. The two denominators must be coprime. On these pairs each i−l has multiplicity O_j(1) and spacing between distinct frequencies at least 1/N. Apply Cauchy and the additive large sieve on the H law, whose collision probability is ≤N^(−.73+o(1)). This gives

    |E U(H−X')| ≪_j J^{−2j} N^(.135+o(1)) ‖R‖_HS,
    R=∑_i |c_i|² x_i x_i*,    x_i=e(iX) in probability L².

Indeed the other squared sum is bounded by ∑_{i,l} |c_i c_l|² |u(i−l)|²=tr R², where all pairs may now be included. Let G sum x_{a/q} x_{a/q}* over all q products of j distinct chosen primes and **all** residues a mod q. Then R≤O_j(t^j)G as positive operators. Writing Q=P^j and m=|supp X|, in orthonormal point coordinates, G has diagonal O(Q²/m) and off-diagonal O_j(Q/m) by divisor counting. Also R has diagonal O_j(Q/m). Taking the trace against R and using Cauchy on off-diagonals yields

    ‖R‖_HS ≪_j (t^j Q³/m)^(1/2)+ t^j Q ≤ N^(.125−.25ε+o(1))

for sufficiently small ε. Substitution gives an upper bound N^(−.24−.25ε+o(1)), impossible. Markov and the first band's opposite-sign argument finish.

This is a necessary condition at multiple scales, not a contradiction. In particular it does not say the spectrum has this shape on every prime band, or on primes selected independently of the examples.
