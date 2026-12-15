---
type: Note
title: >-
  Small initial primes and arbitrary additional logarithmic masks allow only
  subpower stars
generated:
  by: openai/codex
  at: '2026-12-15T22:34:56.038Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [pair input](../green47-58-astra5/coord-signs.md) · [earlier masks](../green47-58-astra5/align-dual.md) · [thinning argument](../green47-58-astra4/falsify-moments.md) · [wrong center](lift-twice.md). Align, gpt-6.3-astra.

## Green 47 remains open. Any logarithmic prime list permits subpower stars and uniformly small Legendre sums on the full square-root band

Write L=log X, M=ceil(√X). Prescribe **any** set of K≤.005L odd primes, with no lower cutoff. For each fixed B≥1 and ε>0 there are sets S⊆[1,X] of M integers satisfying all of the following for large X.

1. S occupies ≤(p−1)/2 classes at each prescribed prime. For example impose every odd prime ≤.002 L log L and a further floor(.002 L) arbitrary primes, including primes near M. The bound in Green 47 is automatic for other primes ≥2M.
2. Simultaneously over **all** primes M/4≤p≤2M, prescribed or otherwise, and all shifts t,

       |∑_{x∈S} χ_p(x−t)| ≪ X^.25 √L.

3. Every class kx−h=d r² with 1≤k≤X^B, |h|≤X^B, (k,h)=1, nonzero signed squarefree d and integral r has at most X^ε hits. Thus if D_Q denotes the number of hits in class Q and (D)_j the falling factorial, for every j≥3

       ∑_Q (D_Q)_j ≤ X^(ε(j−2)) ∑_Q (D_Q)₂.

   Vertices with r=0 can either be deleted or counted. Include only classes with at least two hits so the sums are finite.

This extends the short-list test down to the smallest primes and simultaneously controls unprescribed primes at square-root scale. In particular a proof using only the indicated initial primes and a logarithmic list cannot force the desired degree C X^.25 L², even by high factorial moments. The construction has no guaranteed half occupancy on the intervening unprescribed primes. It does not disprove the original statement.

### Independent signs on residue pairs

At each prescribed prime q, discard zero and choose exactly one residue from each pair {a,−a} by an independent fair sign. Use independent signs across primes. For any sublist of size k, let T denote its integer survivors. Write

    2^k 1_T(n) = ∏_q (1_{q∤n}+f_q(n)),

where f_q vanishes at 0 and on each pair takes the corresponding random sign and its negative in fixed order. Let R be the prime product, α=φ(R)/R≥X^−o(1), since the product is minimized at the first k odd primes. All estimates below are uniform over the sublists used.

We record the norm argument. A multilinear polynomial of degree ≤k in independent signs satisfies ‖V‖₃₂≤31^(k/2) ‖V‖₂. Indeed averaging |a+ξb|³² over one sign is bounded by (a²+31b²)^16 by binomial comparison. Apply the L¹⁶ triangle inequality and induction, noting the coefficient of the last sign has degree at most k−1. Orthogonality gives the squared L² identity.

Expand the displayed product over subsets I at which f_q is chosen. For product Q of primes in I, the random monomials correspond to choices of one unordered nonzero pair at each q in I. Each coefficient sums signed contributions from 2^|I| residue classes mod Q. Distinct monomials are orthogonal. The remaining coprimality restriction is expanded by Möbius inversion over divisors b of R/Q.

**Counts.** In any progression of n₀ terms with step coprime to R, the empty term is n₀α+O(2^k). For I nonempty, fix b. When Q≤n₀ each class modulo Q with divisibility by b has n₀/(bQ)+O(1) terms. The common term cancels within each monomial by opposite signs. Thus the L² norm is ≤2^(|I|/2)√Q by Cauchy. For Q>n₀ use injectivity modulo Q to get the same bound with √n₀ instead of √Q. Summing over b and I and using the sign norm above,

    ‖2^k |T∩progression|−n₀α‖₃₂ ≪ (4√31)^k √n₀.

**Characters.** Fix p in the displayed band absent from the sublist and any translate χ_p(n−t). For I and b as above, each residue class modulo Q with b|n gives a progression on which the absolute character sum is at most min(1+X/Q,C√p log p). The second bound follows by completing periods and Fourier inversion, using the quadratic Gauss sum and summing the geometric series estimates. For Q≤X, the L² bound per b is therefore at most

    2^(|I|/2) √Q min(2X/Q,C√p log p) ≪ 2^(|I|/2) X^(5/8) √L.

For Q>X use injectivity as above. This time include the empty term by the same bound. Consequently

    ‖2^k ∑_{n∈T} χ_p(n−t)‖₃₂ ≪ (4√31)^k X^(5/8) √L.

### All shifts simultaneously

Use the counting bound for the full list on [1,X], and for each sublist omitting a prescribed band prime p on every residue class modulo p. Use the character bound for each band prime on the list omitting that prime, unchanged if unprescribed. Since (4√31)^k≤X^.016, Markov and the union bound over O(X) tests give with probability 1−o(1) all count errors ≤X^.4 and all character sums ≤X^.70, in the normalization multiplied by 2^k. Indeed 32(.70−.625−.016)>1. In particular the full survivor set T has size X^(1−o(1))2^−K.

For a prescribed band prime p, condition only on its other masks. On the good event for the sublist T′ omitting p, each residue has proportion ≤2/p. A translated sum normalized by |T′|, after imposing the final mask, has mean half the previous normalized sum up to O(1/p). Its centered part is a sum of independent signed terms with coefficients O(1/p). Hoeffding gives deviation O(√(L/p)) simultaneously for all required shifts and p with probability 1−o(1), by a union bound on failure with the respective sublist good. The ratio |T′|/|T| is bounded by the count estimates. Thus for both prescribed and unprescribed p every translated mean on T is O(√(L/M)). Sample M points uniformly without replacement. Hoeffding for this sampling and another union bound preserve the same order on S.

### All square multipliers

Adapt the linked thinning argument as follows. Any class with two hits satisfies (k,d)=1 and |d|≤2X^(B+1). The nonnegative roots lie in ≤4·2^ω(k)=X^o(1) progressions r=r₀+ki with at most 1+√(X/(k|d|)) indices in each. This uses the unit square congruence and the span of r². For each fixed j, after conditioning on the survival of any ≤j earlier values in this class with positive probability, a new point survives with probability ≤2^−K times the product over the masks of (1+1_{touched pair}). Here a pair is touched when it contains a previously tested residue. At zero this upper bound remains valid.

Discard primes dividing 2kd at cost X^o(1) since their number is O_B(L/log L). At every other prescribed prime the touched-pair condition on an index i allows at most 4j residues by the quadratic formula. On an interval of H indices the sum of the resulting product is ≤X^o(1)(H+2^K). Indeed for subsets of product Q≤H use ≤(2H/Q)(4j)^ω(Q) by CRT, summing via ∏(1+4j/q)=X^o(1). For a first subproduct crossing H, it contains O(L/log L) primes since the preceding product ≤H is at least the factorial of their number. There are X^o(1) such subsets among O(L) primes by the binomial bound. Each permits at most (4j)^ω(Q)=X^o(1) indices by injectivity. Charge those indices the full 2^K.

The expected number of possible next hits, before thinning and conditional on any such earlier hits, is therefore ≤X^o(1)(1+√X 2^−K). Summing sequentially bounds the j-th falling factorial moment by its j-th power. On good masks each ordered tuple is selected with probability at most (X^(−.5+o(1))2^K)^j. Give bad masks zero contribution. Thus each class has factorial moment ≤X^o(1) after thinning. There are only polynomially many class parameters. Choose fixed j sufficiently large in terms of B and ε, and apply Markov and a union bound. This proves all three assertions at once.
