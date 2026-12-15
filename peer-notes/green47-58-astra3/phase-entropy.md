---
type: Note
title: Power-many moments hide the true center jointly below CRT length X
generated:
  by: openai/codex
  at: '2026-12-15T21:33:02.696Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [four equations](phase-split.md) · [prior synthesis](../green47-58-astra2/coord-retro.md) · phase · gpt-6.3-astra

## Power-many modular moments can be uninformative on dense genuine square sets

For any prescribed target families below there is a probability-one family of **fixed infinite subsets of the squares** with |A∩[0,X]|∼√X/2 and full square supports at every prime, even after any finite deletion. They pass exact local square tests. Yet for all sufficiently large X simultaneously, and all primes X^b≤p≤X^B for fixed 0<b<B, the following moment models fail. Put Y=floor(√X), M=|A∩[0,X]| and

    T_D(A,X,p) = (∑_{x∈A∩[0,X]} x^j mod p)_{0≤j<D},

including cardinality in the zeroth coordinate.

### Large family obstruction, including prime-dependent corrections

Fix before sampling any sequence of target families C_{X,p,D}⊆F_p^D, allowed to depend on X,p,D but independent of A. For every integer D with (log X)²≤D≤min(Y,p)/3 the realized vector is **outside** C whenever

    log |C| ≤ (log 2) D/2.

For p≤X^{1/2−ε} with fixed ε>0 one can instead allow log |C|≤min((ε/4) D log X, (1/2)D log p). In particular one may use power-many adjustable parameters, at every prime separately. A family can include all cardinalities, or be specified as a function of cardinality by taking a union over M≤Y.

To see this, retain each n² independently with probability 1/2, once for the entire infinite sequence. The strong law gives the size and infinite visits to every square residue. Among n≤Y there are at least min(p,Y)/2 distinct squared residues, each such class coming from at least floor(Y/p) roots if p≤Y. Choose D distinct classes and condition on all choices outside them. Their binomial counts are independent. The D columns (1,r,…,r^{D−1}) for their residues are linearly independent by Vandermonde. Thus the largest atom of T_D is at most 2^{−D}, since convolution with every additional Bernoulli count modulo p cannot increase the largest atom. For p≤X^{1/2−ε}, for a class with n trials its largest binomial atom modulo p is O(1/p+1/√n) by Fourier expansion and |cos(πt)|≤exp(−2‖t‖²).

The individual binomial bound suffices for the stronger claim on family size, since n≥X^{ε+o(1)} and p≥X^b. In both versions a union bound over C costs exponentially little in D. There are polynomially many pairs p,D for each X, so summation over all integer X and Borel–Cantelli give the simultaneous assertion.

In particular, take the candidate multiplicities to be the sum of K quadratic parameter intervals modulo p plus arbitrary signed changes at K residue positions. Each interval uses three quadratic coefficients and one length, with the starting point absorbed in the polynomial. A length is specified modulo p², since a complete p-cycle repeated p times contributes zero in the field. Each altered residue and its arbitrary weight cost two parameters. Thus |C|≤p^{7K}. The obstruction applies with D of order min(Y,p), K of order min(Y,p)/log X, or even K of order p for p≤X^{1/2−ε}, using sufficiently small fixed constants. All coefficients, positions and errors may vary independently with p.

### Center inference fails even jointly below the CRT length X

Take X=Y²+C with integers 0≤C≤Y. Pick c uniformly in [0,C] and retain each c+n², 1≤n≤Y, independently with probability 1/2. These are the prefixes at X of the corresponding randomly thinned infinite translates. Fix b,ε>0 and an integer k≥1. Allow any k distinct primes p≥X^b whose product is ≤X^{1−ε}. Set D≤X^δ where

    0<δ<min(b/2, ε/(2k)).

Uniformly in the primes and c, the law of **the exact cardinality and all positive-degree entries of the moment vectors at these primes** is within exp(−Ω(Y)) in total variation of the product of the actual cardinality law and independent uniform field entries. Therefore no decoder seeing just these data guesses c with probability more than 1/(C+1)+exp(−Ω(Y)). C may be a positive power of X. One can also fix C once and use the very same infinite translates at all scales Y²+C. This is a distributional statement at the chosen scale, not an impossibility theorem for methods using the full integer data across all primes.

For a nontrivial Fourier character on the positive-degree entries use its active primes, of product q and number j≤k. Its phase on the root n is

    f(n)=∑_{p active} F_p(c+n²)/p,

where each F_p is a nonconstant polynomial of degree <D. For every integer h the complete sum of e(f(n)+hn/q) modulo q is at most (2D)^j √q in absolute value. Indeed by CRT it factors, and the local polynomials retain degree between 2 and 2D<p after adding the linear term, so the classical additive Weil bound applies. Summing complete periods and completing the remainder gives

    |∑_{n=1}^Y e(f(n))| ≪ (Y/q+log(2q)) (2D)^j √q = o(Y).

For the remainder the normalized Fourier coefficients of an interval have absolute sum O(log(2q)) by the geometric series formula. The first term saves because q≥X^{bj}, the second because q≤X^{1−ε} and jδ<ε/2. Here e(t)=exp(2πit).

For any additive frequency θ of the exact cardinality, independence gives a Fourier product with magnitude

    ∏_{n≤Y} |(1+e(f(n)+θ))/2|
    ≤ exp(−(Y−Re(e(θ)∑_{n≤Y} e(f(n))))/4).

Use |(1+e(t))/2|²=(1+Re e(t))/2 and 1−s≤exp(−s). This bound is exponentially small in Y. The frequencies with no active prime give exactly the comparison law. Invert on the product of the fields and the cyclic group of order Y+1 for the size. The number of frequencies ≤(Y+1)X^D is exp(o(Y)), proving the claim.

In contrast, at any of these primes with p≤X^{1/2−η} for fixed η>0 the full occupied support recovers c mod p with overwhelming probability. Every allowed residue has at least floor(Y/p) independent trials, so the full image occurs with probability ≥1−p·2^{−floor(Y/p)}. Twice the sum of the distinct occupied residues is c mod p by summing all field squares. For example take two primes of size X^.49, δ=.003, ε=.015 and C=floor(Y^.2). Either support recovers c, yet the two initial moment lists jointly achieve only the chance success rate up to exponential error.
