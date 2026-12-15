# Residual spectators and a single local multiplicative origin

**Parked investigator draft.** This argument has not been independently verified. See the [missing implications](../STOPPING-POINTS.md) before relying on it.

This is a proposed strengthening of the [paired signed transfer](https://github.com/mikec-ai/math-research/blob/a8a4b8d32af8c9e147bceafed5b21a591042f7c4/peer-notes/green47-58-astra4/paired-transfer.md). It uses the same [OpenAI §§6–9](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=44) history comparison, including its prime-distribution inputs. The new steps are to replace spectator masks by residual tests and to classify the resulting obstruction using Booleanity.

Let X→∞ through isolated dense scales, L=(log log X)/.8, U⊆[0,X]∩ℤ with M=|U|≥√X/(log X)^B for fixed B. Suppose U mod p is contained in S_p of size (p+1)/2 for every sufficiently large prime, with uniform cutoff. Fix any padding once. Use probability field norms and

    F_p=(1_{S_p}−σ_p)/√(σ_p(1−σ_p)),    σ_p=(p+1)/(2p).

Call .0005L≤log log p≤.001L the spectator band. Let μ_G be the smooth prime prior (7.3), supported on |log p−G|≤1, where G=.5 log X−H and exp(.009L)≤H≤exp(.011L).

**Dichotomy.** Suppose for some fixed A>0 and some such cells along the sequence,

    sup_{E_U |w|²≤1} E_{p∼μ_G} p^(−1/2) ∑_{v≠0} |E_{a∈U} w(a)e_p(va)| ≥ (log X)^(−A).     (G)

Then for every ε>0 there exists a fixed integer K such that for all sufficiently large X on this sequence, except on spectator primes of total harmonic mass ≤εL, there are one t_p in the field, at most K distinct nonprincipal multiplicative characters χ and complex coefficients c_{p,χ} with

    ‖ F_p(x) − ∑_χ c_{p,χ} χ(x−t_p) ‖₂ ≤ ε.                      (C)

The sum can be taken real. Thus a single moderately large character correlation is far from the only obstruction to this transfer. Essentially the **entire** centered mask must be approximable at one translating centre, in boundedly many characters for each tolerance. No bound on their orders is claimed.

## 1. Residual spectator tests

Suppose on a subsequence a set D of spectator primes of harmonic mass ≫L admits real functions R_p with mean zero, ‖R_p‖₂≤1, and for a fixed c>0

    E_{x∈S_p} R_p(x)≥c,    ‖R_p‖∞/√p=o(1),
    max_{t,χ≠1}|E_{x mod p} R_p(x) χ(x−t)|=o(1).

The little-oh bounds are uniform on D. Then (G) is impossible. The Gauss identity after (4.16) gives (6.1) for g_p=√p R̂_p at all nonprincipal characters. The principal case follows by additive inversion and the supremum hypothesis. Mean zero gives g_p(0)=0.

Here are the details allowing the spectator tests to vary on U. Discard the at most two Page primes as in §8. Use harmonic probability on D and put R(a)=E_{p∈D} R_p(a). For every fixed C>0 the set of endpoints with R(a)<c/2 has size <M/(log X)^C eventually. Otherwise take that subset and let ν_p be its normalized density on the field. With Q=√X/(log X)^(B+C+2), pair-divisor counting gives

    ∑_{p≤Q} (log p)/p · ‖ν_p‖₂² ≤ log X+O(1).

Subtract ∑ (log p)/p · 1/σ_p = log X−O_{B,C}(log log X) on these primes above the cutoff. This bounds the weighted sum of ‖ν_p−1_{S_p}/σ_p‖₂² because the subset lies on the given supports. On D the log p factor is at least exp(.0005L). Cauchy and the unit norm of R_p show that the harmonic average of the subset means is ≥c−o(1), a contradiction.

Use a real w in (G), losing at most a factor two by separating real and imaginary parts. As in the signed transfer choose Hermitian giant transforms bounded by one, zero at zero, attaining the left side for this w. Let D_G(a) be their inverse transforms averaged with the giant prior. The exceptional endpoints above are negligible **even for w supported on them**. Indeed if w₀ is the restriction to E⊆U, Cauchy and Parseval bound |E_U w₀D_G|² by

    E_{p∼μ_G} p M^(−2) ∑_{x,y∈E, p|(x−y)} |w(x)w(y)|
        ≪ exp(G)/M + (log X) |E|/M.

For the diagonal use ∑|w|²≤M. Each unequal pair has O(1) prime divisors in this cell and μ_G(p)≪(log X)/p. Take C>2A+3. Since exp(G)/M is smaller than every fixed inverse log power, on the good endpoints E_U 1_{R≥c/2} D_G² ≫(log X)^(−2A).

In §7 take h=H/2^k, m=2 floor(k⁴L/2) as in the signed transfer. For m/2 independent spectator draws define

    B_t(a)=E φ(∑ log p_i−t) ∏ R_{p_i}(a),

with φ the paper's partition of unity. Its sum over integer t is R(a)^(m/2), with at most exp(O(L)+O_k(1)) possible t. Every t is o_k(h). By Cauchy pointwise and then averaging, one fixed t satisfies

    E_U D_G(a)² B_t(a)² ≥ exp(−C₁m).

Indeed the sum of squares dominates the square of the sum divided by the number of bins on every good endpoint. Pigeonholing the bin costs at most this same number again. The constant C₁ may depend on c,A but is independent of sufficiently large k. In particular this argument does not presume independence of a selected bin and the endpoint.

Fix this t as t_d in (7.4), **before** choosing top and compensation cells. All other nongiant positions use the original padded tests, positive constants on U. Their averaged product with the bulk bin is a scalar ≥exp(−C₂m), as in the signed transfer. The half-list statistic on U is that scalar times D_G B_t. Its square gives (7.5) with the allowed change of constant. After this point §7.3 uses only mean zero and probability norm ≤1 even for repeated primes. Spectators remain outside the pivots, their Hermitian transforms satisfy (6.1), and their harmonic prior has normalizing mass ≫L. The signed transfer's application of (7.6)–(9.19) therefore applies unchanged, contradicting (G).

## 2. Removing the structured part

Use atoms ψ_{t,χ}(x)=χ(x−t), with nonprincipal χ zero at zero. Each has norm squared 1−1/p, mean zero, and any two distinct atoms have inner product of magnitude ≤1/√p by orthogonality or the two-shift Jacobi sum. All statements below use the full complex dictionary, closed under conjugation.

If (C) fails, fix ε>0 witnessing failure, reducing ε if necessary so ε<1/10. Pass to a sequence where, on primes of harmonic mass ≥εL, every one-centre approximation by ≤n atoms has error >ε, with n tending to infinity arbitrarily slowly. This diagonal choice is possible because failure means arbitrarily large scales for every fixed n. Take n≤L. For each such prime select all atoms having |⟨ψ,F_p⟩|≥n^(−1/4). There are ≤2√n for large n by the Gram bound 1+(r−1)/√p on any r atoms and Bessel's inequality with this factor. Let P_p be their orthogonal projection of F_p and R_p=F_p−P_p. Both are real by conjugation, have mean zero and norm ≤1. The coefficient vector of P_p has Euclidean norm ≤2 since the least Gram eigenvalue is ≥1/2. Therefore

    ‖R_p‖∞ ≤ 2+O(n^(1/4)),
    max_{t,χ≠1}|⟨ψ_{t,χ},R_p⟩| ≤ n^(−1/4)+O(n^(1/4)/√p),
    E_{S_p} R_p = √((1−σ_p)/σ_p) ‖R_p‖₂².

The second bound uses orthogonality on selected atoms and coherence off them. We show that ‖R_p‖₂ must be bounded below by a positive constant depending on ε. This will contradict part 1.

For this last step one needs **care in the choice of n**. The convergence to independence in the next paragraph is required only for fixed complexity, with a threshold on p depending on n. Choose the failing scales so large that the smallest spectator prime exceeds that threshold for each successive n.

## 3. Why only one centre survives

For each fixed n, split the selected atoms into any two groups that do not split a centre. Write U₁,U₂ for their real sums with the projection coefficients. The joint law at uniform x of (U₁,U₂) has the same polynomial moments, up to o_n(1) as p→∞, as the law obtained using independent uniform field inputs x_t for different centres. Indeed expand a fixed monomial. At each centre multiply its characters together. If the products are all principal the two expectations are 1+O_n(1/p), with an implicit constant also depending on the degree. Otherwise the complete multiplicative-character Weil bound is O_n(1/√p), up to O_n(1/p) for omitted roots. To apply it, express all characters as powers of one primitive character of the field. A nonprincipal product at some centre gives an exponent not divisible by p−1 there. The bound uses the number of distinct roots, independent of the exponents. In the independent experiment the latter moment is zero. Bounded coefficients and the fixed sup norm bound allow polynomial approximation on a fixed box. In particular expectations of dist(U₁+U₂,{−1,1})² agree up to ≤1/n once p is sufficiently large depending only on n. The estimate is uniform in the split, the centres and the character orders.

In the independent experiment let Y,Z denote the two real sums. They are independent and mean zero and their variances are the sums of their separate centre variances. Let δ²=E dist(Y+Z,{−1,1})². The preceding argument and |F_p|=1+O(1/p) pointwise give

    δ ≤ ‖R_p‖₂+o(1),     Var Y + Var Z = 1−‖R_p‖₂²+o(1).

The second identity follows also directly from Gram coherence. Clip Y,Z separately to [−1,1]. The two L² errors are ≤δ each, by Jensen conditional on one summand and convexity of squared distance to [−1,1]. Recentre the clips to obtain independent mean-zero variables Y′,Z′ of magnitude ≤2, each within δ in L² of its original (centering reduces the squared error). Then

    4 Var Y′ Var Z′ ≤ Var((Y′+Z′)²) ≤ 225 δ².

The first inequality follows by expanding the variance using independence and zero means. For the second, the distance of Y′+Z′ to {−1,1} has L² norm at most 3δ, and the absolute value of the sum is ≤4. Thus if ‖R_p‖₂→0 along any sequence of these primes, no split can have both groups of nonvanishing variance. One individual centre must carry 1−o(1) of the total variance. Otherwise, along a subsequence, either a largest term and the rest or a union of small terms accumulated to cross 1/3 gives a split with both variances bounded below.

The sum of the actual projected terms at all other centres has norm o(1) by Gram coherence. Hence the terms at the largest centre alone approximate F_p to error o(1) using ≤2√n≤n atoms, contradicting the choice of these primes. This establishes the uniform residual lower bound, and proves (C).

## Boundary of the result

This route does not prove spectator decorrelation itself. It proves the signed restriction consequence unless a much more specific obstruction occurs. For instance a mask made by a half-circle cut in the values of one high-order character has approximations of type (C) by ordinary Fourier approximation. It need not have a large quadratic component. Also, the spectator scales here are too small for the current one-sided Legendre extraction. The existence of a dense integer set realizing such masks has not been shown. The other open issue is ruling out the case in which (G) fails in all the giant cells.
