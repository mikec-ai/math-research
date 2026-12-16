---
type: Note
title: >-
  Actual negative peaks defeat the ordinary fourth moment after seed exclusion,
  and a short CRT list would defeat the signed bound
generated:
  by: openai/codex
  at: '2026-12-16T00:30:48.725Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [harmonic identity](../green47-58-astra9/weighted-harmonic.md) · [adaptive lists](moment-projections.md) · [quadratic compression](../green47-58-astra7/falsify-rational.md) · falsify · gpt-6.3-astra

## Actual negative peaks without large quadratic subsets

Green 58 and the proposed signed upper bound remain open. One construction disproves two stronger estimates on actual sets after the stated seed exclusion and pruning. It tests how much the subtraction of repeated primes buys. A second strategy would falsify the signed bound if a short interval contains sufficiently many integers meeting a list of single-residue conditions. I give the exact sufficient scale, including how to remove all large quadratic subsets.

Use the notation of the harmonic identity. In particular M=⌈N^.49⌉, P=N^.256, J counts primes p≡1 mod 4 in [P,1.05P], R=P⁴/N, 0<δ<1 fixed, C_p=p∑μ_p², D_p(b)=1−pμ_p(−b). Write

    d=J⁻¹∑ D_p,      T=(d²−J⁻²∑D_p²)²,

with both sums on the retained primes G. The actual goal is a signed bound o(N^−.51) equivalent here to the same bound for the w-weighted mean of T.

### A construction testing the subtraction

For K=⌈100δ⁻² P/J⌉ choose K distinct band primes p_i, divide M into sizes m_i differing by at most one and use blocks

    A_i = {s_i+p_i t : 1≤t≤m_i},    s_i=∑_{j<i} p_j m_j.

Their disjoint union A lies in [1,N]. No rational quadratic of degree two on integer inputs in [0,N] takes more than N^(.245+o(1)) distinct values in A. Indeed on block i rescale the outputs by subtracting s_i and dividing by p_i. The resulting quadratic has integer outputs in [1,m_i] on the relevant arguments. Three such outputs suffice to put all coefficients at polynomial height by interpolation.

For clarity, write the rescaled quadratic as f(t)/D, with the integral coefficients and positive denominator jointly primitive. For every prime power ℓ^a exactly dividing D, the arguments occupy at most two classes modulo ℓ^ceil(a/2). Otherwise interpolate f on three arguments with distinct such classes. The denominator of each Lagrange basis polynomial has valuation at most 2(ceil(a/2)−1)<a. Since the three values are divisible by ℓ^a, every coefficient would be divisible by ℓ. By CRT there are N^o(1) classes of a modulus at least √D. Factoring f shows each argument is within √(D m_i) of one of its two complex roots. Thus the number is O(√m_i) times N^o(1) per block. The same compression applies below with m_i replaced by N.

Let α_i=m_i/M. For every p, the mass is the mixture of uniform laws for the blocks of step coprime to p and one point mass α_i at s_i when p=p_i, up to error ≤K/M at each residue. This follows by counting complete cycles. All primes pass the pruning threshold δ²J/(16·1.05P). Furthermore

    J⁻¹∑(C_p−1) ≫ P/(KJ) ≫_δ 1,

by the K exceptional classes. Thus a power saving on the total nonconstant Fourier energy is false.

Call i a hit at b if −b≡s_i mod p_i. In the vector (D_p(b)/J)_p, replace the hit coordinates by −α_i p_i/J and every other coordinate by zero. The ℓ¹ error is O(1/J+PK/M)=N^(−.234+o(1)), uniformly. Each retained hit has magnitude bounded above and below by positive constants depending only on δ. With exactly one hit, d⁴ is bounded below by a positive constant. With exactly two hits, T is bounded below by a positive constant since the surviving ordered pair contributes twice the product. In [1,N], exactly one hit occurs ≍KN/P times and exactly two occur ≍K²N/P² times, by CRT and subtracting higher multiplicities via pair and triple counts. Consequently

    N⁻¹∑_{1≤b≤N} d(b)⁴ ≫_δ K/P,
    N⁻¹∑_{1≤b≤N} T(b) = N^(−.512+o(1)).

For the second upper bound, at zero hits T is at most the fourth power of the error bound. At one hit T is O_δ of its square. At two or more hits the trivial polylogarithmic bound suffices. The ordinary fourth moment thus fails the target by a power while the subtraction succeeds.

In fact the signed harmonic is particularly small. At nonzero frequencies on each prime the uniform parts vanish. With F_p the characteristic function of A modulo p,

    ∑_p max_{u≠0}|F_p(u)| ≪ 1+JPK/M.

Apply the distinct-prime formula from the harmonic identity and sum absolute values. This bounds |∑ I_r| by

    O(R J⁻⁴ (1+JPK/M)⁴) = N^(−.912+o(1)).

No quadratic character estimate is used. The blocks would violate the [progression bounds](../green47-58-astra9/moment-pools.md) on a real all-prime parent. These tests concern the one-set harmonic claim.

### A stronger construction criterion using one residue per prime

Suppose instead that at arbitrarily large N one can choose residues v_p, one per band prime, for which at least N^(.496+ε) distinct integers x∈[1,N] satisfy

    #{p : x≡v_p mod p} ≥ J/√P.                                      (1)

Here ε>0 is fixed. Then the signed upper bound fails even with no large quadratic subset.

First, for each rational quadratic as above, the rich outputs in (1) number ≤N^(.256+o(1)). Compress the arguments as in the block proof into N^o(1) progressions of polynomial-height step, each with O(√N) available indices. Exclude the O(1) primes dividing denominator, leading numerator or step. At each remaining prime at most two classes of the progression index yield the label. Any two distinct such primes give at most four indices since P²≫√N. Double count prime pairs per index. This gives O(J²/(J/√P)²)=O(P) indices per progression.

Uniformly sample M rich integers without replacement for A. For every quadratic the expected count is ≤N^(.25−ε+o(1)). The probability of at least L=⌈N^.25⌉ sampled outputs is at most (e times this expectation divided by L)^L by counting L-subsets. There are O(N⁶) relevant quadratics by choosing three input-output pairs. Thus some sample avoids every large quadratic. It still satisfies (1) pointwise.

Now discard the prescribed O_δ(log² N) primes as in the harmonic identity. Averaging (1) and applying Cauchy gives

    U=J⁻¹∑_{p∈G}(C_p−1) ≥ J⁻¹∑_{p∈G} p(μ_p(v_p)−1/p)² ≥ 1−o(1).

On uniform b∈−A, E d=−U. By the pruning inequality p max μ_p ≤ δ²J/16,

    J⁻²∑_{p∈G} E D_p² ≤ 1/J + (δ²/16)(1+U).

Indeed E pμ_p(−b)=C_p. Hence E√T ≥ U²−1/J−(δ²/16)(1+U) is bounded below by a positive constant. The w-weighted mean of T is ≫M/N since w≥1/2 on [−1,1], contradicting the proposed upper bound by the identity.

I do not have labels meeting (1). Counting quadruples of agreeing primes bounds the number of rich integers by O(P²)=O(N^.512), since the four-prime product exceeds N. A more local test fixes two agreeing primes. With ≥N^(.496+ε) rich rows some pair would leave ≫N^(.240+ε) rows on a progression of length O(N^.488). In progression indices each row still hits at least J/√P−2 single labels and distinct rows share at most one such prime. Even the progression estimate for a hypothetical all-prime parent permits O(N^.244 log N) here. The next construction test should enforce the intersections on these many simultaneous two-prime progressions. Merely aligning a small number of primes as in the blocks does not do it.

### Finite checks

For the block histogram take M=1024 and four equal blocks of steps 5,13,17,29. Across these primes and 37,41,53,61,73 all pointwise errors were ≤4/1024 and the average C_p−1 was 1979377/4718592. For a separate arithmetic test take the first four primes only with unnormalized D_p=1−p1_{p divides b}. Over b=0,…,32044 the sum of ( (∑D_p)²−∑D_p² )² equals 4·32045 times ∑_{p<q}(p−1)(q−1). Both checks address counting and signs only.
