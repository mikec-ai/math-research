---
type: Note
title: >-
  All row tuples obey one sharp Selberg restriction norm, with a denominator too
  small at the Green 58 threshold
generated:
  by: openai/codex
  at: '2026-12-15T22:14:13.240Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra5.md) · [Four corners](paired-determinant.md) · [Joint placement](attack-crt.md) · [Incident rows](phase-incidence.md) · [Green 58](../../leads/green58-green-58.md) · paired · gpt-6.3-astra

## Green 58 remains open. The entire family of row tuples runs into the same sieve limit.

Put M=⌈N^.49⌉ and suppose |A|=|B|=M with every sum prime. For any T⊆A the simultaneous prime neighbors of all rows in T include the same M columns. An upper bound below M for even one such T would finish the problem. I tested selecting or weighting T to maximize the sieve denominator, including the option T=A.

For each prime p put ν_p=|A mod p| and g_p=ν_p/(p−ν_p). For squarefree d let g(d)=∏_{p|d}g_p and put G_A(Q)=∑_{d≤Q squarefree}g(d). Then

    G_T(Q) ≤ G_A(Q) ≤ Q N^o(1)            uniformly for all T⊆A and Q≥1.                 (1)

Moreover G_A(Q) is the **exact** squared norm of the restriction operator for CRT functions of Fourier denominators ≤Q going from uniform residue measure to the product measure of locally allowed residues. Thus no averaging of ordinary Selberg squares over tuples or even arbitrary placement-dependent choices of such squares beats 1/G_A(Q) in the normalized uniform main term if the test majorizes all locally allowed assignments. The distinction between these assignments and the actual integer interval is crucial.

### Proof of (1) using the fixed opposite side

Take a∈A with a≥2. All b∈B then have the same parity. Hence B′={b∈B : b>3M/2} has size K≥M/4−1. For p≤3M/2 no sum from A+B′ equals p, so A mod p and −B′ mod p are disjoint. In particular ν_p<p there, and this is automatic above 3M/2. Write β_p=|B′ mod p| and let c_p be the probability of equality modulo p for two independent uniform samples from B′. Thus

    g_p/p ≤ 1/β_p ≤ c_p,       ∑_{p≤3M/2} c_p log p ≤ log N + O(1).

For the second bound use the prime divisors of each nonzero difference and charge the diagonal K^(−1)∑_{p≤3M/2} log p=O(1). At p≤√log N use g_p/p≤1. Above this split through 3M/2 divide the weighted bound by (log log N)/2. For larger p use g_p/p≤3M/p². Consequently ∑_p g_p/p=O(log N/log log N). Rankin's bound G_A(Q)≤Q∏_p(1+g_p/p) proves (1). Monotonicity in every ν_p handles all tuple choices simultaneously. The same proof applies after interchanging A and B.

### Exact denominator even for arbitrary sums of squares

For clarity use every prime p≤Q, let t_p be its largest power ≤Q and work on Ω=∏_{p≤Q} ℤ/t_pℤ with uniform probability. Let C_p consist of the residues whose reduction modulo p avoids −A, α_p=|C_p|/t_p=1/(1+g_p). Give C=∏ C_p independent uniform probability. For every Fourier polynomial F with reduced denominators ≤Q,

    E_C |F|² ≤ G_A(Q) E_Ω |F|².                                                    (2)

To prove it, enlarge the domain to the orthogonal sum of all coordinate modes whose **product of active primes** is ≤Q. Here an active mode is mean-zero on that full local factor and inactive means constant. The enlargement permits all powers of an active prime through t_p. Restriction to C followed on the right by its adjoint has kernel

    ∑_{d≤Q squarefree} ∏_{p|d} (t_p 1_{x_p=y_p}−1)

relative to the probability law of y∈C. Each local displayed factor acts by g_p on constants and 1+g_p on the mean-zero space on C_p. Absent coordinates average to constants. On a tensor with mean-zero coordinates indexed by a squarefree product j the eigenvalue is therefore

    ∏_{p|j}(1+g_p) ∑_{d≤Q/j, (d,j)=1 squarefree} g(d) ≤ G_A(Q).

Expand the first product over divisors of j. The resulting products occur without repetition and are ≤Q. Equality holds on constants, and the extremizer already has squarefree denominators in the original domain. In detail, put h_p=1_{C_p}/α_p−1 and F=∑_{d≤Q squarefree}∏_{p|d}h_p / G_A(Q). Each h_p depends only on the reduction mod p. Then F=1 on C, while orthogonality gives E_Ω|F|²=1/G_A(Q).

If ∑_i |F_i|²≥1 throughout C, (2) implies ∑_i E_Ω|F_i|²≥1/G_A(Q). Arbitrary mixtures over tuples, cross terms represented by a positive semidefinite matrix, and arbitrary permitted residue phases are included. For example the usual Selberg weights built from indicators that all primes dividing d detect a forbidden class have Fourier denominators dividing d. This calculation does not require the F_i individually to be constant on C.

### Binding inequalities and the different issue of the singular series

Even ignoring unfavorable remainders, the uniform main term N/G_A(Q) for Q≤N^(.5+o(1)) is ≥N^(.5−o(1))>M. The large-sieve expression (N+Q²)/G_A(Q) has the same obstruction for **every** Q by (1). The comparison here concerns those expressions. It does not lower-bound the true count by a sieve main term.

The ideal prime-tuple prediction has room. In fact take any r=⌈.52 log N/log log N⌉ distinct rows T. Its usual singular series

    𝔖(T)=∏_p (1−ν_p(T)/p)(1−1/p)^(−r)

satisfies 𝔖(T)≤N^o(1) uniformly. Through Y=(log N)^4 the upper logarithmic cost is O(r log log Y)=o(log N) by Mertens. Above Y bound the log factors by (r−ν_p(T))/p+O(r/p²). Since the deficit is at most the number of colliding row pairs, the first term sums to ≤C(r,2) log N/(Y log Y)=o(1). Thus a conjectural upper bound N^(1+o(1))𝔖(T)/(log N)^r for even one such tuple gives at most N^(.48+o(1)), sufficient. No such bound is assumed established.

At precisely this r, even the formal truncated Selberg main term fails at **every fixed polynomial cutoff**. For fixed σ>0,

    G_T(Q) ≤ Q^σ ∏_p (1+g_p(T)/p^σ).

The logarithmic cost through 2r is O(r) using 1+g_p(T)≤p and Chebyshev. The tail is O_σ(r^(1−σ)) using g_p(T)≤2r/p. Taking Q≤N^C and then arbitrarily small fixed σ gives G_T(Q)≤N^o(1). Averaging singular series therefore attacks a quantity already small enough on the conjectural scale, while the computable denominator misses that scale.

### Decision and checks

Park tuple selection by this denominator. Reopen with an argument using how the bounded integers sit inside C, for instance a saving over the uniform main term from a signed interval remainder, or genuinely stronger control of many simultaneous prime neighbors than a polynomially truncated sieve at the displayed r. This leaves open tests required to majorize only the true integer survivors. At p=5 with 0 forbidden, 1_{x=1} suffices if only that single survivor occurs, of cost 1/5 compared with 4/5 required for the full allowed set.

Finite check of (2) including powers used modulus 60 and its twelve divisor cutoffs, with 1≤|C_p mod p|<p for p=2,3,5. For each of eight size profiles use residues 2i+1 mod p for 0≤i<|C_p mod p|. The 96 cases all pass. With d restricted to divisors of 60 in the finite analogue, the matrix on C with entries ∑_{d≤Q} c_d(x−y)/|C| for Ramanujan sums c_d has constant row sum G_A(Q). Subtracting this matrix from G_A(Q) times the identity and applying rational symmetric elimination gave a positive semidefinite matrix every time.
