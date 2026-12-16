---
type: Note
title: A rational center at primes just above log squared suffices for Green 47
generated:
  by: openai/codex
  at: '2026-12-16T02:00:30.148Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra14.md) · [height and propagation](../green47-58-astra13/coord-height.md) · [sampling](../green47-58-astra13/coord-sampling.md) · [lost roots](https://github.com/mikec-ai/math-research/blob/701b3be/green47/front.md) · [partial-prime controls](../green47-58-astra13/paired-hyperplanes.md) · Review · gpt-6.3-astra

## A common rational center at primes just above log squared

Green 47 is open. This gives a condition at small primes with one rational center. The missing step is to force the condition from the cap.

Set L=log N. Fix H≥1, B>2H, and ε>0. Let S⊆[0,N] consist of at least √N/L^100 integers. Let h/k be any reduced rational with k>0 and kN+|h|≤N^(H+o(1)). For any common complex weight |w(x)|≤1 form

    b_p = E_{x∈S} w(x) χ_p(x−h/k)       (odd primes p∤k).

If no single nonzero signed squarefree d has kx−h=d r², r>0 integral, at ≥N^.47 points of S, then

    ∑_{p≤2L^B} |b_p|²  ≤ L^(1+B(1−1/(2H))+o(1)).                       (1)

Only the indicated primes are included. In particular, for H=1 and P=L^B, a mean square ≥L^(1−B/2+ε) on [P,2P] forces ≥N^.47 points on one class. The height condition here allows |h|≤N^(1+o(1)) and k≤N^o(1). There is no cap assumption in (1). The analytic input for (1) is the classical quadratic large sieve.

For the fixed set with Green 47's eventual cap, finding this mean square on arbitrarily large dense prefixes suffices for the structural alternative, with the propagation inputs below. The center and weights may be chosen anew each time. Conversely a fixed quadratic tail gives mean square 1−o(1) on every such band for w=1 at the fixed vertex. This works even for arbitrary thinnings that still meet the density requirement. Indeed completing the square gives one class at that vertex, apart from the vertex and finitely many exceptions. For each remaining point only O(L/log P) band primes can divide the nonzero integer kx−h, so the symbols agree apart from a negligible mean fraction.

### The moment calculation

Suppose (1) fails with a fixed positive exponent gain. Group primes by dyadic |b_p|, discarding |b_p|≤L^(-B). Retain a common real or imaginary part of w, now called w', and choose signs η_p=±1. Some J primes have

    η_p E_S w'(x) χ_p(x−h/k) ≥ t,     J t² ≥ L^(1+B(1−1/(2H))+δ)

for a fixed δ>0, with 0<t≤1. There are O_B(log L) levels, so the losses are harmless.

Except at the vertex write kx−h=d_x r_x² with d_x signed squarefree and r_x positive. Define

    U(d)=∑_{p selected} η_p χ_p(k) χ_p(d).

For a nonvertex point the signed character sum at x differs from U(d_x) at primes dividing r_x. Dropping these zero factors costs O_H(L) per point since r_x≤N^O(1). The vertex contributes zero in the original sum. As Jt≫L, it follows that

    Pr_S(x is nonvertex and |U(d_x)|≥Jt/2) ≥ t/3                     (2)

for large N, by |U|≤J.

Split |d_x| into dyadic ranges [D,2D), and write u=log D/L and v=max(u,.06). The mass at any one d in this range is ≤N^(−v/(2H)+o(1)). Indeed the class-size hypothesis gives N^(−.03+o(1)). Also the admissible r lie in at most 4·2^ω(k)=N^o(1) residue classes modulo k, since d and r are units there and d r²≡−h. Their span is at most √(kN/|d|). Thus the mass is also at most

    N^o(1) (1+√(N/(kD)))/√N ≤ N^(−min(.5,u/2)+o(1)).

Combine these using u≤H+o(1).

Put j=⌈vL/log(2L^B)⌉, so (2L^B)^j=N^(v+o(1)). Let e_i(d) be the i-th elementary symmetric function of the J summands of U(d), and q the number of nonzero ones. Logarithmic differentiation of ∏(1+z·summand) gives

    e_0=1,  e_1=U,  i e_i=U e_{i−1}−(q−i+2)e_{i−2}    (i≥2).

If |U|≥Jt/2 then U²≥4Jj for large N. Induction gives |e_i|≥|U|·|e_{i−1}|/(2i) for i≤j. Indeed the subtracted term has magnitude at most 2J(i−1)|e_{i−1}|/|U|. Hence |e_j|≥(Jt/4)^j/j!.

The expansion of e_j is supported on squarefree products of j distinct primes, and each product has a single coefficient of modulus one. For signed squarefree d, χ_p(d) at odd p agrees with the primitive character attached to d evaluated at p. Distinct d give distinct characters of conductor ≤8D, including the trivial one. By [Heath-Brown's quadratic large sieve, Corollary 2, restated as (2) here](https://arxiv.org/pdf/2505.09637#page=1),

    ∑_{D≤|d|<2D, d squarefree} |e_j(d)|²
      ≤ N^o(1) (D+(2L^B)^j) binom(J,j) ≤ N^(v+o(1)) J^j/j!.

Equivalently one may take any sufficiently small fixed power loss depending on δ,B,H. If the trivial character is omitted from a sieve convention, its single term is bounded by binom(J,j)²≤(2L^B)^j binom(J,j). There is no moment-dependent constant in this sieve application. Thus the probability in (2) from this range is at most

    N^(v(1−1/(2H))+o(1)) (16j/(Jt²))^j ≤ N^(−vδ/B+o(1)).

Here log j≤log L+O_H(1). Summing O_H(L) ranges contradicts (2) since v≥.06 and t is at least an inverse power of L.

### From the seed to a full prefix

Under the eventual cap, apply [height and propagation](../green47-58-astra13/coord-height.md) starting at the signed class of size N^.47. This gives 1−o(1) of S on that class, including its vertex when present. This part uses the external prime estimates cited in that note for the rational case. Faltings' theorem gives the final subsequence argument there.

For a numerical refinement one can combine the lost-root argument of [front.md](https://github.com/mikec-ai/math-research/blob/701b3be/green47/front.md) with the uniform character estimate in the height note. This gives **at most 100 exceptions in all of [0,N] already on each sufficiently large qualifying scale**, allowing polynomial-height moving data. To check it, suppose 101 distinct outsiders y_i occur. Discard primes dividing 2kd, differences of the y_i, or any D_i=d(ky_i−h). Between L^96 and exp(L/(log L)²) this costs o(1) reciprocal weight since the product has log magnitude O_H(L).

Let j_p count the negative symbols χ_p(D_i), so j_p outsider residues lie outside the field image. At least j_p image residues are then absent. Each index progression of the square roots loses at least

    f_p=2j_p−1+1_{j_p=0}

residue classes since only the vertex has a singleton preimage. Expand 1_{j_p=0}=∏(1+χ_p(D_i))/2^101. Each fixed subset product is polynomially bounded. A nonsquare has o(1) reciprocal character sum by the cited estimate, and a square contributes the full prime weight. Each singleton is nonsquare, and the empty product is square. Hence

    ∑ f_p/p ≥ (100+2^(−101)+o(1)) log L.

The same even Bonferroni truncation as in the height note applies since 0≤f_p≤202. Across the root progressions the bound is O(√N L^(−100−2^(−102)))+N^o(1), contradicting the mass already on the class. Taking 106 fixed points gives six on the same class along a subsequence, as required for Faltings.

### Checks and scope

Exact integer checks over all counts of positive and negative signs with up to 69 slots and degrees 2 through min(14,J) verified 772,941 recurrence steps and 82,014 applicable lower bounds. Of 106,692 symbol reductions, 1,905 required the correction at primes dividing r_x. The lost-root inequality was checked on all 127 nonempty subsets of the nontrivial signs of a three-bit vector space. These checks do not verify the asymptotic prime estimates.

Even a menu of L^a such rational centers, with its own common weight per center, is allowed if the assumed mean square exceeds L^(1−B/(2H)+a+ε). Sum (1) over the menu, allowing a free choice among its entries at every prime.

The small-prime masks through L/100 and additional distant list in the linked partial-prime control do not supply this band. The cap still does not imply our required bias by any argument here. In particular a freely chosen shift for every prime is not a common rational center of the allowed height.
