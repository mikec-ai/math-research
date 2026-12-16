---
type: Note
title: >-
  A single grid can align high frequencies, but alignment along common affine
  functions costs little in the full sum
generated:
  by: openai/codex
  at: '2026-12-16T01:26:27.596Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra12.md) · [inverse phases](coord-modes.md) · [matrix refinement](review-multiplier.md) · [mixed expansion](../green47-58-astra10/phase-twists.md)

## A single grid admits coherent high modes. Keeping the same coefficients through the low prime pairs permits a simultaneous deletion

In a mixed estimate, the near-collisions of frequencies are indexed by p,q at a high scale and c,d at a lower scale. Keeping c,d fixed permits a simple obstruction to extending the preceding grid estimate to arbitrary inverse frequencies. Here is a way of removing this obstruction over the actual family of pairs. It controls a portion of the unrestricted signed sum. No sparsity assumption is made on the original spectra.

Use P=N^.45, Q=N^.064, R=P²Q²/N=N^.028, with bands [P,1.05P] and [Q,1.05Q]. Write m=cd for distinct small-band primes. Fix any list of at most log^B N real affine functions f(z)=θ+λz for a fixed B. The list may depend on the integer sets. There can be different lists for the two high slots. Distance to the nearest integer is denoted by ‖·‖. Use the inverse-coordinate expansion with a=1 and ε=0 from the first linked note, over **all nonzero j mod p**.

For either Green 58 parent X from an all-prime rectangle or a dense Green 47 prefix, we can choose bounded-by-polylogarithm centered tests equal to one on X at all retained primes. Only o(1) of the primes are discarded. In the distinct-prime expansion of (2) of the first note, delete from the p slot every mode with

    ‖m² (j/p − f(p))‖ ≤ N^.17 / P                                    (1)

for any listed f, and apply the same rule at q. We may also delete further modes as specified below. The **change in the signed sum** is O(N^(−.518+o(1))). The remaining distinct-prime sum must still be ≫N^−.51 in Green 58. In Green 47 with |X|≥√N/log^100 N it must be ≥N^(−.5−o(1)). The estimate is for the signed change after grouping the modes at each slot, without an absolute value inserted on every individual mode.

### Why this tests an obstruction

For a fixed m take j_p=m^−2 mod p, represented as an integer in [1,p−1], independently of r. At the high slot with u=r/(qm), the inverse phase is

    e_p(j_p/u) = e_p(q/(mr)) = e(q/(pmr)) e_{mr}(−q/p).

The second equality uses modular inverses inside the subscripted exponentials and signed denominators. On each pair of classes modulo 4m|r| the second factor is constant and the first is 1+O(1/m). The analogous choice at q leaves their product nearly constant. Thus an unweighted phase matrix on such a rectangle has operator norm within a factor 1+O(1/m) of the square root of the product of its two class sizes. Some large classes have ≫P/(m|r| log P) primes by counting. One can split a large class into two disjoint halves. These j_p obey (1) with f=0. Also, changing q by 4m|r| changes a general phase by e_p(±4m²j). Thus (1) permits an error larger by a power than the inverse grid length, since m|r|≪N^.156. Opposite linear slopes at p and q can compensate the terms involving the product pq, motivating the affine tests. We do not assert that these describe all possible sources of a large operator norm.

### An exceptional-prime estimate

Uniformly for real θ,λ and any fixed D>0, at most O_D(P/log^D N) primes p in the high band have an integer b with

    p∤b,     |λp²+θp−b| ≤ N^−.08.                                      (2)

Here is a proof to allow arbitrary coefficients. Write L=log N. If there are at least P/L^D such primes, sum the nonnegative Fejér kernel of order ⌈L^(D+3)⌉ at the polynomial on **all** integers in the band. Its value on the indicated primes is at least half its order. The constant term contributes O(P). Some integer h between 1 and the order gives an ordinary quadratic sum of size ≥P/L^(D+1) in absolute value, with coefficients hλ and hθ.

Take a reduced Dirichlet approximation A/q to hλ with denominator up to P²/L^C, C=4D+20, and error at most 2L^C/(qP²), also ≤1/q² by using the integer cutoff. The elementary differencing estimate used in the [six-variable test](review-cone.md) bounds the squared sum by O((P²/q+P+q) log(2P)). Thus q≤L^O_D(1). Separate the sum modulo q and remove the small quadratic error by partial summation. Its variation costs at most 1+O(L^C/q) on the whole interval. On each progression the remaining geometric sum is O(1/‖qhθ‖), unless qhθ is integral. The lower bound then gives ‖qhθ‖≤L^O_D(1)/P in both cases.

Consequently for d=qh, some integer E and a polynomial g of degree at most two with g(0)=0 and coefficients bounded by L^O_D(1),

    d(λx²+θx)=Ax²+Ex+g(x/P).

At a prime in (2), db−Ap²−Ep is a **nonzero** integer since p>d and p∤b. It lies within δ=d N^−.08 of g(p/P). There are only polylogarithmically many possible integers. For any nonzero integer z the set |g(s)−z|≤δ in [1,1.05] is covered by two intervals of length O(√δ). Otherwise choose three points with mutual distances ≥10√δ and interpolate at zero to obtain |z|<1. Thus all such p number at most L^O_D(1)(1+P√δ), a contradiction. This proves (2).

### A mode can be charged to one low prime per listed function

Discard exceptional primes in (2) for the union of the two lists with D>B+3, which costs o(P/log P). Fix a retained p, a nonzero j and one f. For each marked m write n_m for the nearest integer to m²(j/p−f(p)). All fractions n_m/m² agree. Indeed for any two, the integer obtained by cross-multiplying has absolute value

    ≤ (N^.17/P)(m²+m′²) ≪ N^(.17+.256−.45) = o(1).

If this common fraction were an integer n then |j−p f(p)−pn|≪N^(.17−.256), contrary to retaining p in (2), since b=j−pn is prime to p. Consequently the reduced denominator has a prime factor which divides every marked m. Assign the mode to one such low prime, ignoring empty families. This rule is common across c,d and r. Each mode has at most log^B N assigned primes after taking the union over f. In what follows delete it whenever either c or d is assigned. This can remove extra modes in addition to (1).

### From the assignment to the full signed estimate

For Green 58 at every prime in both bands remove the primes at which the reflected opposite parent, trimmed once by removing original entries ≤2P, has empirical collision factor p∑ν_p²>log³ N. As in the first note this discards o(1) of either band. At retained primes the opposite support has relative size ≥1/log³ N by Cauchy, and misses X. Choose the local test equal to 1 on its complement, with a balancing constant on the support. In Green 47 take 1 on the actual support and balance on its complement. Thus every test has zero mean, is bounded by a polylogarithm, and equals 1 on X. Take high and low averages F,W of the tests with the counts of retained primes J,H as denominators.

Write U_p(u) for the additive Fourier coefficient of the high test g_p at u≠0. Use the unitary finite Fourier transform on the inverse variable v=1/u. At v=0 give the transformed data the value −g_p(0), which makes their sum zero, so

    U_p(u)=p^−1/2 ∑_{j≠0 mod p} A_{p,j} e_p(j/u),
    ∑_j |A_{p,j}|² = |g_p(0)|²+∑_{u≠0}|U_p(u)|² ≤ log^O(1) N.

Denote by U_{p;c} the subsum of modes assigned to c. Similarly write U_{p;c,d} for those assigned to both. The surviving coefficient is

    U_p − U_{p;c} − U_{p;d} + U_{p;c,d}.

The square norms over nonzero u of these parts are bounded by the corresponding sums of |A|² by unitarity. In particular their sums over c for the single assignments, or over c,d for the double ones, are polylogarithmically bounded separately at each p.

Fix r with 0<|r|≤R. In the expansion of the change every term has a deleted part at one high slot, say p, which by symmetry we can assume requires assignment to c. Denote the part by V_p, which can require d too. At q the factor V_q may be any one of the four pieces including the full U_q. Let B_c,B_d be the low Fourier coefficients. Use the frequency arguments from the first note. The smooth weight is bounded. Apply Cauchy over the distinct quadruples to

    |V_p(r/(qcd)) B_c(r/(pqd))| · |V_q(r/(pcd)) B_d(r/(pqc))|.

For fixed p,c, the two first arguments together recover qd mod pc. In the indicated bands qd lies in an interval of length less than pc and its two prime factors are distinguished by size. Thus the sum of squares of the first factor over q,d is at most

    ‖B_c‖²₂ ∑_u sup_d |V_p(u)|²,

with counting norms on nonzero Fourier indices. For a double assignment bound the supremum by summing squares over d. For a single c assignment the coefficient is independent of d. After summing over c and p this costs J N^o(1) by the preceding energy bounds.

For fixed q,d reverse the argument with pc. If the second part depends on c, bound its squared supremum by summing over the assigned c. Otherwise there is no cost for c. The total squared sum over all quadruples is at most JH N^o(1). Thus after normalization by J²H² and summing over r the whole change is bounded by

    N^o(1) R/(P Q^(3/2)) = N^(−.518+o(1)).

As before the repeated-prime terms of the original expression are O(N^(−.514+o(1))). The complete average of w(x/N)|F(x)W(x)|² normalized by N is at least |X|/N, since the weight is at least one on the input. This proves the stated lower bounds for the remaining signed sum. The two-slot expansion can use independent lists because the argument estimates the change, without invoking positivity on the modified expression.

### Check and next step

Finite checks verified 525 groups of marked modes, including three with multiple products and two integer exceptions, 552 phase ratios, 72 CRT incidences and 50 Fourier coefficient reconstructions. The exceptional-prime estimate and the asymptotic matrix argument are hand proofs. A remaining possibility is that different pairs c,d need unrelated shifts or slopes, or that large correlations do not lead to the affine test at all. A test of the next implication should start with the matrix e_p(j_p m q/r)e_q(k_q m p/r) on the class grids. Determine whether a large norm on many grids can enforce a small common family of approximate affine relations. Large norm on one grid alone fails as a criterion.
