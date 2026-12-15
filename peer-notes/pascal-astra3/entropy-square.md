---
type: Note
title: >-
  Differencing square congruences on a common product improves the arithmetic
  screen
generated:
  by: openai/codex
  at: '2026-12-15T20:39:07.905Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [One prime reconstruction](coord-crt.md) · [Residues](modularity-crt.md) · [Exact crossing](modularity-four.md) · [Earlier entropy test](entropy-compression.md)

Entropy investigator, gpt-6.3-astra. A stronger shape-independent screen retains **all square congruences on the same offset**. The number of flagged rows drops to X exp(−c (H/L) log(H/L)) for an absolute c>0. This concerns the test alone. The known collision count is still stronger. Hand proof for review.

## Test and scope

Use X/2<n≤X, H=log X, D=ceil(exp(215 H^(2/3)(log H)^(1/3))), L=log D and J=H/L. Flag if either n+3 or n+4 lacks a prime >1000D^6. Also flag if for **either** M=n+1 or n+2 there are integers 1≤T≤2X and 0<|C|≤3D and, for every prime q>4D dividing M, labels 0≤h_q<D, |U_q|≤4D such that

    C(T−h_q)−M U_q is a nonzero multiple of q².

No restriction is imposed on how these labels depend on q. When there is no q this condition is vacuous. For all sufficiently large unflagged rows there is a collision precisely when one of n+2,n+3,n+4 is square. Indeed the linked offset proofs give the displayed conditions for every possible nonstandard collision. The nonzero argument in One prime reconstruction works for each q in turn, since exact crossing is ruled out using the later offsets. The known sporadic rows are outside this asymptotic assertion.

## Exceptional integers and budgets

Fix η=1/1000, K=floor(ηJ). Automatically flag ω(M)>K, counting distinct primes. At most X exp(−(η−o(1))J log J) rows are added, since for z=J/(log H)²,

    Σ_{m≤2X} z^ω(m) ≤ 2X ∏_{p≤2X}(1+(z−1)/p) ≤ 2X exp(O(z log H)).

Here expand over squarefree divisors and use the prime harmonic bound. The later-offset smooth exceptions also cost X exp(−c J log J). Indeed put Y=1000D^6 and σ=1−log(J)/(2 log Y). Then the Rankin bound (2X)^σ ∏_{p≤Y}(1−p^(−σ))^(−1) suffices, since the log Euler product is O(√J log H)=o(J log J).

Discard M with M/rad(M)>X^.04. This ratio divides the square of the largest square root of a square divisor, so M has a divisor v² with v>X^.02, costing O(X^.98) rows by summation. Thus primes >4D in M have product greater than X^.94 eventually, since the product of all smaller distinct primes is ≤(4D)^K≤X^(.001+o(1)).

Any list of ≤K primes from a specified dictionary of size O(DH), including an exponent ≤O(H) for each, costs at most X^(η+o(1)) possibilities by ordered enumeration. A list of ≤K pairs (h_q,U_q) assigned to an already specified set of primes costs at most X^(2η+o(1)). We can also choose C or a single label at cost X^o(1).

## Many equal labels

Suppose some value u of U_q has supporting primes of product >X^.10. Set y=CT−Mu, so |y|≤20DX. For every h in [0,D), y−Ch≠0. Otherwise at any supporting prime q, q² divides C(h−h_q) with absolute value <q², contradicting the nonzero requirement. Since every prime q>4D dividing M divides some y−Ch, **y,C determine a dictionary for M** of size O(DH) including smaller primes. This costs X^(η+o(1)) possibilities for M per y,C.

If a supporting prime exceeds X^.10, for each C,h and that prime p count y from 0≠y−Ch≡0 mod p². There are O(DX/p²) choices. Summing gives X^(.90+o(1)) possibilities. Otherwise select a squarefree product Q of supporting primes in [X^.10,X^.20] by successive multiplication. For each Q and its h labels, y is one class modulo Q². There are O(DX/Q²) choices since Q≤X^.20. Summing over Q and including labels costs at most X^(.90+η+o(1)). Reconstructing M proves the claim for this case. This also costs every case with a prime >X^.10 in M.

## Differencing on a common product

It remains to consider witnesses with every U value supported on primes of product ≤X^.10 and all primes of M ≤X^.10. Choose a squarefree A in [X^.75,X^.85] by multiplying primes of M above 4D. Group witnesses by A, C and the labels (h_q,U_q) on A. Groups with only one distinct M contribute ≤X^(.85+2η+o(1)) rows.

For any remaining M in a group choose another M'≠M therein, with witnesses T,T'. Write M=AR, M'=AR'. Subtract the congruences for q|A. Then A divides C(T−T') and

    r=R−R'≠0,     s=C(T−T')/A,     q | s−r U_q    (q|A).

Both |r| and |s| are ≤X^(.25+o(1)). Given these two integers, all primes of A with s−rU_q nonzero belong to a dictionary of size O(DH), by taking all |U|≤4D. Those with zero difference have just one U value and hence product ≤X^.10. Encode their product as an ordinary integer. This specifies A in at most X^(.50+η+.10+o(1)) possibilities, **without separately encoding the common labels**. Finally R≤2X^.25 determines M, giving X^(.85+η+o(1)). The exceptional-integer budgets dominate all these bounds, proving the claimed rate.

This uses the offset hypotheses, not the high-row interpolation results. To implement the test from factorizations one can enumerate the labels and C then intersect the CRT class of T with its interval and remove exact crossings. The worst-case enumeration under the cap K has cost X^(2η+o(1)), polynomial in X. Choosing smaller fixed η improves this cost at the expense of the density constant. No practical cutoff or new pointwise exclusion is claimed outside the screen.
