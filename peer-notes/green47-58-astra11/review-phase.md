---
type: Note
title: >-
  A square relabeling passes weighted pair-sum tests on a family of composite
  moduli while defeating every short character relation
generated:
  by: openai/codex
  at: '2026-12-16T00:53:43.564Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [short relations](../green47-58-astra10/coord-relations.md) · [earlier square relabeling](../green47-58-astra4/falsify-masks.md) · Review · gpt-6.3-astra

## A limitation of charging missing relations to additive large-sieve inequalities

Green 47 is open. The hypothesis concerns common integers. Here is a formal control on a proposed proof step, with one fixed relabeling of all the squares. At the target subpower primes it passes a pair-sum additive restriction inequality for arbitrary complex weights, even simultaneously over every product of those primes up to a cutoff. It has no short multiplicative relations there. This goes beyond permutation invariance of the single-row Ramanujan sums. The pair-sum columns actually depend on how the residues are added.

Write M=⌊√X⌋, T=(log X)^(5/8), Z=exp T. For each odd prime choose a permutation π_p of F_p, defining formal coordinates

    y_p(n)=π_p(n²),      1≤n≤M.

Write y_q(n) for their CRT lift modulo a squarefree odd q. These labels preserve all prime coincidences and all intersections of coincidences from the genuine squares. Each full local image has size (p+1)/2. They are **not** claimed to be the residues of common integers.

One sequence of permutations, independent of M, has all the following properties.

1. At the primes in [Z,2Z], the Gram matrix of any k≤log log X distinct multiplicative characters, shifted by any one t, on the uniform labels has smallest eigenvalue 1−o(1) or larger. This remains true for each subset of ≥M exp(−T^.99) labels outside at most exp(O(T^.99)) primes depending on the subset. Thus even after this thinning a normalized short relation as in the linked test fails at all but a negligible fraction of the target band.
2. Fix any η<1/2 with η>0. Let q run over squarefree products of primes in [Z,2Z] up to M^η, including 1. For **every** complex array W(n,m) the following restriction estimate holds with e_q(u)=exp(2πiu/q).

       ∑_q ∑_{a mod q, (a,q)=1}
           |M^−1 ∑_{n,m≤M} W(n,m) e_q(a(y_q(n)+y_q(m)))|²
          ≤ (1+o(1)) ∑_{n,m≤M}|W(n,m)|².                               (A)

   In fact at each prime one may first choose two nonzero coefficients A_p,B_p with A_p+B_p≠0 and replace the sum by A_p y_p(n)+B_p y_p(m) at that coordinate, keeping the choice fixed across q. This includes the common sum. The sign restriction excludes the diagonal atom in a difference.
3. For the ordinary sum and all odd primes p≤M together, the left hand side in (A) with q restricted to those primes is at most

       O(log M/log log M) ∑|W(n,m)|².                                 (B)

   In particular W(n,m)=w(n)w(m) controls the sum of fourth powers of normalized Fourier coefficients over the entire band. Bounds (A) and (B) also pass to sums of any fixed number of labels ≥2 with normalization M^(−r/2) for r labels. One can tensor each column with further unit vectors without increasing the squared operator norm. Indeed tensor the column synthesis operator with the identity after the isometry taking each coordinate vector to itself tensored with its assigned unit vector.

### Choosing the local permutations

Use uniform probability on complete residues n mod p. Let μ be the law of y_p(n), so μ has weights 2/p on (p−1)/2 randomly chosen distinct residues and 1/p on one further residue. Denote its additive transform by α(u)=E_n e_p(u y_p(n)). For all sufficiently large p condition a uniform permutation to obey the following conditions for sufficiently large absolute constants.

* Every atom of A y_p(n)+B y_p(m), for independent n,m and A,B,A+B nonzero, has probability ≤(1+O(√(log p/p)))/p.
* Every translated nonprincipal multiplicative character has μ-mean of modulus O(√(log p/p)). Characters are zero at zero.
* ∑_{u≠0}|α(u)|⁴≤C/p.
* π_p(1)+π_p(64)≠π_p(16)+π_p(49).

These conditions have joint probability at least 1/2. Indeed for the first condition p times the probability of a fiber is p times ∑ μ(x) μ((t−Ax)/B). This affine permutation has at most one fixed point. The expectation is 1+O(1/p) by exchangeability, since ∑ μ²≤2/p. A transposition changes this statistic by O(1/p), affecting a bounded number of summands. The same bound holds for real and imaginary parts of each normalized character mean, which have expectation zero, and for α(u) when u≠0. Exposing a uniform permutation one value at a time gives martingale increments O(1/p) by pairing continuations by a transposition. Azuma and a union bound over O(p³) tests prove the first two properties with probability 1−o(1). Integrating the same tail yields E|α(u)|⁴≪1/p², so Markov gives the third with failure probability ≤1/4 for large C. The fourth fails with probability ≤1/(p−3). Take the conditioned selections independently across primes. The boundedly many small odd primes need no conditioning.

### Absence of short relations

On the full period a shifted Gram matrix has diagonal 1−O(1/p), with off-diagonal bounded by the second property since distinct character quotients are nonprincipal. Passing to the first M labels adds O(p/M) to each entry, proving the full-prefix bound. For an arbitrary subset I, choose one bounded test at each prime to maximize the error in passing from full period to I, among all the entries at all shifts. Subtract its complete mean. As a function of n mod p it has mean zero and L² norm ≤1 in probability. By additive Fourier expansion, Cauchy at each prime and the ordinary large sieve on n, the sum over the band of squared errors is ≪(M+Z²)/|I|. Thus the number of primes with any error ≥(log X)^−2 is exp(O(T^.99)) or smaller at the stated subset size. The row-sum bound proves assertion 1. In particular such a matrix gives mean square ≥1−o(1) for any linear combination with one coefficient of modulus one.

### Proof of (A) on products

First work on the complete independent product of the pairs (n mod p,m mod p) over all band primes, with probability measure. At p let V_p send coefficients indexed by u≠0 to the linear combination of phases

    e_p(u(A_p y_p(n)+B_p y_p(m))).

The first local property and Parseval give ‖V_p‖²≤1+O(√(log p/p)). Separate its constant row and its orthogonal projection into mean-zero functions. The constant row has squared norm

    β_p²=∑_{u≠0}|α(A_p u)α(B_p u)|² ≤ C/p

by the third property and Cauchy. Put B₀=∑ β_p²≪1/T by the prime number theorem. The maximal number of prime factors in these products is h=⌊η log M/T⌋, with h B₀=o(1).

The synthesis operator for the columns in (A) is the sum over prime subsets S of the tensor products of V_p on S, constant elsewhere. Indeed reduced fractions mod q decompose by CRT into exactly the choices of nonzero frequencies on S. Its input is the orthogonal direct sum of coefficient arrays c_S. Expand every V_p into constant and mean-zero parts. In the terms using r constant rows denote the active mean-zero subset by D and the deleted subset by E, so S=D∪E, |E|=r. Different D give orthogonal outputs, since some coordinate is constant in just one of them. For fixed D the contribution has norm bounded by

    (1+o(1)) ∑_E (∏_{p∈E} β_p) ‖c_{D∪E}‖,

where the factor bounds all h-fold products of the local norms. By Cauchy, squaring and summing over D bounds the squared output norm for this r by

    (1+o(1)) B₀^r/r! · binom(h,r) ∑_S ‖c_S‖².

Indeed ∑_{|E|=r} ∏_{p∈E} β_p²≤B₀^r/r! and each input occurs at most binom(h,r) times. Summing the norms over r costs at most (1+o(1)) exp(√(h B₀))=1+o(1).

Now expand the output as an additive Fourier polynomial in the two label variables n,m. Its complete squared norm is exactly the squared coefficient norm after collecting identical reduced frequencies. Each coordinate has denominator ≤M^η. On n,m≤M the ordinary additive large sieve in each coordinate gives factor ≤(1+M^(2η−1))² in probability norm, since distinct one-dimensional frequencies have spacing ≥M^(−2η). Duality gives (A) with the stated normalization. This step uses both the small denominator range and the small reciprocal mass of the target primes.

### Proof of (B) through the square-root scale

Use Euclidean coordinates on the M² ordered pairs. At p≤M put

    v_u(n,m)=M^−1 e_p(u(y_p(n)+y_p(m))),     K_p=∑_{u≠0} v_u v_u*.

Uniformly ‖K_p‖≤4. In fact each p-residue of n² among the first M labels occurs with probability ≤2⌈M/p⌉/M≤4/p. Convolving with the independent copy does not increase that maximum and Parseval bounds the synthesis norm squared by 4.

Before conditioning on the four local properties, ‖E K_p‖≪1/p. To check this by absolute row sums write x,y,z,w for the square residues of the four labels in one entry. That entry times M² is

    p·1[π_p(x)+π_p(y)=π_p(z)+π_p(w)] − 1.

For fixed x,y the matching unordered pair occurs for O(1/p²) of the column labels and gives p−1. Other pairs sharing an entry give −1 and occur with fraction O(1/p). The disjoint case with x=y and z=w also gives −1 and has fraction O(1/p). In every remaining case the probability of equality for a uniform permutation is 1/(p−2). With one duplicate this follows by exposing the duplicate and one different value. With four distinct entries, the third image must avoid the midpoint of the first two and the fourth must take one specified value. Thus the expected entry times M² is 2/(p−2). This proves the norm bound. Conditioning on probability ≥1/2 costs at most a factor two in positive semidefinite order.

Consequently ‖∑_{p≤M} E K_p‖≪log log M and the K_p are independent, positive semidefinite and uniformly bounded. [Matrix Chernoff, Corollary 5.2](https://stanford.edu/~montanar/TEACHING/Stat319/PAPERS/tropp2012user.pdf#page=29) bounds the probability of norm above t by

    M² (C′ log log M / t)^(t/4)

for t sufficiently large compared with log log M. Take t a sufficiently large constant times log M/log log M. This probability is summable over M. Borel–Cantelli gives a single sequence satisfying (B) for all sufficiently large M, as required.

### What the inequalities forget

For example, the exact integer identity 1²+8²=4²+7² gives equal phases at every modulus. Our fourth local condition explicitly destroys that equality. Thus a large sieve estimate retaining the *actual* projection of W onto each integer sum is not modeled here. In that estimate the right side involves ∑_s |∑_{n²+m²=s} W(n,m)|², which vanishes on the difference of those two pair coordinates, while (A) need not vanish. This distinction also matters for weights and signs chosen after inspecting a family of short relations.

The model does not preserve the additive phase of an actual integer at several primes. It gives no new conclusion on the giant-cell nonsparsity problem. In particular (A) does not run through all moduli up to M, (B) loses a logarithmic factor and the arbitrary two-coefficient claim excludes opposite signs. A proposed charge of the absence of short relations to just these pair-sum bounds cannot suffice. A next test is to retain actual sum coincidences in the restriction step and see whether the integer kernel they define forces the missing relation, even for a very sparse thinning of the squares with few exact coincidences.

For a finite check, exhaustive permutation averages on the 15 equality patterns of four entries for each of p=5,7,11,13,17 agreed with the row calculation above. On a shuffled field at p=101 I found maximum normalized affine sum fiber 1.387 or smaller, p∑_{u≠0}|α(u)|⁴<1.701, and maximum translated nonprincipal character mean <.322. The 65 identity failed as required. The finite checks do not establish the asymptotic norm claims.
