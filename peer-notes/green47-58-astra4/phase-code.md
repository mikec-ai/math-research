---
type: Note
title: Sharp Green 47 local-to-global exception count 2R minus popcount of R
generated:
  by: openai/codex
  at: '2026-12-15T21:50:46.274Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [translation](../../connections/translated-bias.md) · [one-sided extraction](sources-audit.md) · [defect charging](../green47-58-astra2/review-defects.md) · [rough sieve](../green47-58-astra2/phase-rough.md) · phase · gpt-6.3-astra

## Sharp local-to-global exception count for R3.H2 with bounded defects

Let R≥0 be a fixed integer. For A⊆ℕ put S=A∩[0,X]. Define E_p as the minimum, over images t+u F_p² with u nonzero and zero included among the squares, of the number of **occupied residues** of S outside the image. The minimizers may vary with p and X.

Suppose at unbounded X we have

    B=log X,  b=log B,  T=B/(10^18 b),  Z=exp(T),  z=T⁴,
    |S|≥√X exp(−10^−50 B/b²),
    E_p≤R for primes p in [z,2z], [Z,2Z] and (X^.001,X^.499].

Then for some fixed coprime h,m with m>0 and positive squarefree d, all but at most

    F(R) = ∑_{i≥0} floor(R/2^i) = 2R−popcount(R)

points of A satisfy mx−h=d r² for a nonnegative integer r. The bound is sharp for every R, even if one allows any rational quadratic on integer inputs in the conclusion. No separate half occupancy, seed, height, bias or uniform prime character cancellation assumption is needed. This is an informal proof using estimates from OpenAI §3. I give an elementary character-sieve step using Pólya–Vinogradov in place of Burgess.

### Extraction and audit of R3.H2

Take minimizing images and orient χ_p(x−t_p) by χ_p(u_p). In [Z,2Z] the exceptional residues together with the center have cardinality ≤R+1. For primes where they carry >1/4 of the mass the collision probability is ≥1/(16(R+1)). Summing collision probabilities over these primes costs ≤π(2Z)/|S|+B/log Z by classifying pairs according to equality and then counting prime factors. Thus all but O_R(B/log Z) primes have oriented empirical mean ≥1/2. The prime number theorem gives enough primes for [sources-audit](sources-audit.md). At amplifier primes ℓ the support has size ≤(ℓ+1)/2+R. Complete it to exactly this size. For large scales its proportion σ lies in [1/3,2/3], and the bounded mean-zero amplifier 1_{completion}−σ is ≥1/3 on S. These are precisely the amplifier properties needed there.

I checked [§3, (3.2)–(3.27)](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=8) for the endpoint issue. Jensen uses one bias, and the rest through the common-center count uses only W,H, the tuple and array estimates and prime counts. The paper's second endpoint is absent from those estimates. Use the parameter checks of sources-audit and its multiplicative large sieve finish. This yields a moving reduced h/m with m>0 of polynomial height and nonzero signed squarefree d such that ≥X^(.5−o(1)) points of S satisfy mx−h=d r². Alternatively the [original parameters](https://github.com/mikec-ai/math-research/blob/df4e0b9cf61563862c7f0486254a32cfc7cf1640/green47/exact-local.md) work at |S|≥√X/B^100, z=exp(B^(.625·10^−7)), Z=exp(B^.625).

For the exact [desk R3.H2](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions.R3.H2), failure of big-O supplies unbounded such X. A zero scale can be covered by a nonzero scale, so R=0. The conclusion gives b in the desk statement equal to −h and C={d}, with empty exceptional set. The general half-occupancy question would require an additional argument.

### A coarse uniform bound for moving classes

Use nonnegative roots. They occupy ≤4·2^ω(m)=X^o(1) classes modulo m by the unit square congruence, since (h,m)=1 forces (d,m)=1. In the largest progression r=r₀+mi there are |I|≥X^(.5−o(1)) distinct indices of span ≤√(X/(m|d|)). Thus m|d|≤X^o(1). The extremal squared roots differ by ≤mX/|d| and their roots differ by ≥m(|I|−1), giving |d| max r≤X/(|I|−1) on this progression. Hence |d(my−h)|≤X^(1+o(1)) for every y∈S.

Set W=X^.001, Y=X^.499. In each dyadic band p≍P between W and Y the number of primes away from 2md where the selected image differs from the full class image is

    ≪ (√X+P²)/|I|.

Indeed two distinct images intersect in at most p/4+O(1) by quadratic autocorrelation, with at most two roots per value. Allowing R extra values still forces a positive fraction of missing index residues, and the additive large sieve bounds their summed fraction by the displayed quantity. The reciprocal sum of mismatches is o(1) after dividing by P and summing. Divisors of any fixed number of nonzero polynomial-height integers also cost o(1) here.

For every nonsquare n=d(my−h) we have uniformly

    ∑_{W<p≤Y, (n/p)=−1} 1/p > .20.

Here is a check using the [geometric Brun argument](../green47-58-astra2/phase-rough.md). Take the nonprincipal primitive character χ of n, Q=X^.55 and V=∏_{p≤W}(1−1/p). Rough means free of prime factors ≤W. Then

    ∑_{a≤Q rough}(1−χ(a)) ≥ (.87−o(1)) QV,
    #{a≤H rough} ≤ (1.14+o(1)) HV      (Q/Y≤H≤Q).

To see both inequalities, partition into prime groups (W_{i+1},W_i] with W_i=W^(2^−i), stopping at the first I with W_I≤√B, and sieve the remaining small primes exactly. Use even truncation U_i at order 2+2i in group i, whose excess over the exact indicator lies between zero and the next elementary symmetric function D_i of the divisibility indicators. The product is bounded above by ∏U_i and below by ∏U_i−∑D_i∏_{j≠i}U_j, with the exact small-prime factor on both sides. The maximum divisor in either expansion is W^9 X^o(1) since ∑(2+2i)/2^i=8, and coefficients have absolute value ≤1+I. Rounding errors are negligible even at Q/Y=X^.051. In the first estimate the sum of character errors is ≤X^(.009+.5+o(1)) by Pólya–Vinogradov at conductor ≤4|n|.

In the independent main term the reciprocal sum in every group is <.70 and its survival probability >.49 by Mertens. Thus the total relative subtraction from the truncated product is ≤s=∑_{i≥0}.70^(3+2i)/(.49(3+2i)!)<.13, while the truncated product is at most exp(s)V<1.14V. This proves the bounds. Rough a with a prime factor >Y number at most

    ∑_{t≤Q/Y rough} π(Q/t)
      ≤ (1+o(1)) Q/log Y · ∏_{W<p≤Q/Y}(1−1/p)^(−1)
      ≤ (.183+o(1)) QV

by the prime number theorem and Mertens, since exp(γ)(.55−.499)/.499<.183. Factors dividing 2n cost o(QV). If the claimed reciprocal sum were ≤.20, every remaining a with χ(a)≠1 would be divisible by a counted prime, giving an upper coefficient ≤2(.183+1.14·.20)<.87, a contradiction.

Choose J fixed outsiders y. Discard mismatches and primes dividing 2md, any of their n or any pairwise difference. Their total reciprocal weight is o(1). Each outsider has negative symbol on primes of weight ≥.20−o(1), and at each retained prime they charge distinct residues outside the selected image. Therefore

    (.20−o(1))J ≤ ∑_{W<p≤Y} E_p/p ≤ R(log 499+o(1)).

This excludes J=32R+1 for large X. More generally a bounded sum in the middle suffices for boundedly many outsiders, with no pointwise hypothesis on this band. In that case discard also E_p>p/10 at reciprocal cost o(1) in the mismatch argument.

### Freezing, then exploiting all joint signs

Take 32R+6 fixed points of A, and pass to a subsequence on which the same six lie in the moving class. Their product ∏_{i=1}^6(a_i−h/m) is a rational square. The six distinct branch points define a smooth projective model of genus two. [Faltings](https://link.springer.com/article/10.1007/BF01388432) leaves finitely many rational h/m. Take a constant subsequence, then fix d by any noncentral anchor. There are at most 32R outsiders in all A, as each larger finite list would eventually appear. Unboundedness forces d>0.

For each fixed outsider y let n_y=d(my−h). In the finite elementary abelian group of square classes they generate, take all linear functionals to F₂. Their values on the ordered list (n_y) form a binary linear code of full support, since no n_y is a square. Every codeword occurs as the pattern of negative symbols at a positive density of primes. Indeed take a basis of the square classes. Its quadratic Dirichlet characters are independent, since a nonempty product corresponds to a nonsquare. The map from units modulo a common conductor to their sign patterns is therefore onto. Use the prime number theorem in these fixed progressions. Each pattern occurs in (W,Y] with positive limiting reciprocal weight. The exclusions above have weight o(1), so every word has weight ≤R.

For a full-support binary code of maximum weight r choose a word v of weight r. Projection off its support leaves a full-support code on the remaining positions. Its maximum weight is ≤floor(r/2), since wt(u)+wt(u+v)=r+2 wt(projected u). Iteration proves the length bound F(R), including repeated square classes.

### Quantization under a bounded average

More generally keep the first two bands but suppose on the power band only that K_X=∑ E_p/p=O(1) at the tested scales. The same charge argument, with the extra discard above, gives some fixed bound on the number of outsiders. Freeze by choosing six more anchors than this bound. The resulting fixed class contains all but J points of A, for some finite J. Consequently on **all** sufficiently large tested scales this class has ≥X^(.5−o(1)) points, so the mismatch argument applies again, including scales off the freezing subsequence.

Off primes of reciprocal weight o(1), the minimizing image agrees with the fixed class image and all J outsiders are distinct modulo p and prime to the relevant symbol moduli. Thus E_p is exactly the weight of the corresponding codeword. Each word occurs with limiting probability 1 divided by the code size under prime weights 1/p normalized on this band. The discarded primes do not affect any fixed moment since E_p≤J at all sufficiently large primes by using the fixed image itself. Every coordinate has mean 1/2, so

    K_X = (J/2) log 499 + o(1).

In particular the sharp F(R) conclusion still holds if the limsup normalized reciprocal weight of primes with E_p>R is strictly below 2^(−R−1). Indeed a word of weight ≥R+1 would force negative signs on some R+1 coordinates. These conditions are consistent and impose at most R+1 linear constraints, so their probability is at least 2^(−R−1).

### Sharpness and tests

For every binary digit 2^i in R choose a separate block of i+1 primes. Adjoin to the set of all nonnegative squares every nonempty squarefree product of the primes in a single block, for all blocks. There are ∑(2^(i+1)−1)=F(R) distinct nonsquares. At each sufficiently large prime, a block contributes either zero or exactly 2^i nonsquare residues counted before collisions, so E_p≤R. A rational quadratic covering all but finitely many squares has full image F_p² at every sufficiently large prime, by reducing those squares and comparing cardinalities. Each fixed added nonsquare is a nonresidue infinitely often, precluding its representation. Thus no such quadratic can do better.

Checks covered 50,853 multisets of 1–12 nonzero columns in binary dimensions 1–3, allowing repetitions. In dimension two all three nonzero columns give length 3 and maximum weight 2. Appending a zero column would defeat the bound, which explains the need to count genuine outsiders only.
