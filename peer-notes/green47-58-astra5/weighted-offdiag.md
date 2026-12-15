---
type: Note
title: >-
  A one-sided peak and diffuse noise defeat a signed off-diagonal divisor test
  on all primes in a power band
generated:
  by: openai/codex
  at: '2026-12-15T22:13:16.222Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra5.md) · [prior](../green47-58-astra4/coord-retro.md) · [CRT control](attack-crt.md) · [signed moments](https://github.com/mikec-ai/math-research/blob/b044ccb/green58/phase.md). Weighted, gpt-6.3-astra.

## Green 58 stays open. One large set and a singleton defeat a signed off-diagonal estimate

The goal is one composite a+b whenever both A,B⊆[1,N] have at least M=ceil(N^.49) members, for all sufficiently large N. I tested a signed moment of the two coordinates. In this test the off-diagonal term would settle the question if it were small. It can instead be much larger than the required threshold, even on a full interval of prime exponents. The obstruction occurs when replacing two large exceptional sets by a global polynomial moment.

### From a proper-divisor count to a signed test

Take M points from each side. Use every prime p in N^.35<p≤N^.37. Discard a≤N^.37, a negligible loss. Any hit p dividing a+b is proper. Give p weight λ_p proportional to (log p)/p, normalized to total one. Write R=∑λ_p²=N^(−.35+o(1)), by Mertens and the primes in the first dyadic interval. If there are no hits, assign masks S_p containing A mod p and avoiding −B mod p. Set

    α_p=|S_p|/p,     α=∑λ_p α_p,     f_p(x)=1_{S_p}(x)−α_p,     F(x)=∑λ_p f_p(x).

Both α and 1−α are ≥.02−o(1). Indeed the sum of (log p)/p times 1/α_p is ≤(1+o(1))log N, using the residue collisions of A. Nonzero differences contribute at most log N and the diagonal costs o(log N). The same bound holds for 1/(1−α_p) using B. Apply Jensen and use the total unnormalized weight (.02+o(1))log N.

On A one has F=1−α and on −B one has F=−α. With g(x)=max(0,2−|x|/N), define

    S_j=∑_x g(x) F(x)^j,
    W=∑_{x,y} g(x)g(y) F(x)² F(y)² (F(x)−F(y))² = 2(S_2 S_4−S_3²).

The sums run over integers. Restricting to A×(−B) shows W≫M². The kernel on the actual rectangle detects placement. For p=3 alone, A={1,3}, B={4,10}, residue mask {0,1}, the unweighted restricted sum equals 16/81. On replacing B by B+2 it is zero. The proper hit list changes from empty to 9,15, with all differences within either set unchanged.

### The off-diagonal estimate that would suffice

Let U_j be defined like S_j, keeping only products with j pairwise distinct primes in the expansion of F^j. Then

    W ≤ 2 S_2 U_4 − U_3² + O(N² R³).

Here distinctness is internal to each U_j. To check this, S_2≪NR. The diagonal costs O(NR). For p≠q the product f_p f_q has mean zero modulo pq. The sum against g of any bounded mean-zero function of period m is O(m²/N) for unit supremum. Indeed g is the autocorrelation of an interval of 2N integers divided by N. Its Fourier sum at r/m is O(m²/(N min(r,m−r)²)) for 0<r<m, and the normalized coefficients of the periodic function are ≤1 in modulus. Thus distinct pairs cost O(N^.48) in all.

At each x write z_p=λ_p f_p(x), V_j=∑ z_p^j. The distinct cubic and quartic equal

    F³−3F V_2+2V_3,
    F⁴−6F² V_2+3V_2²+8F V_3−6V_4.

Since |V_j|≤R^(j/2) for j≥2, Cauchy gives |S_3−U_3|≪N R^(3/2), |S_4−U_4|≪N R². Use S_3²≥U_3²/2−(S_3−U_3)². The error in the displayed W bound is N^(.95+o(1)). Thus an upper bound o(N^.98) for 2 S_2 U_4−U_3² for these masks would force a proper divisor.

### A full-band obstruction to a mask-only bound

Take S_p to be the nonzero squares translated by −1 at every prime of the band. Take A={r²−1 : √N/2≤r≤√N, p∤r for every selected p} and B={1}. There are ≫√N eligible r by a union bound, since ∑1/p≤.02/.35+o(1) and there are o(√N) primes. These masks contain A and avoid −B. All sums are squares, with no divisor in the tested prime band. B is a singleton. This is a control against the universal moment bound, not a counterexample to the problem.

For −N≤y≤−1 put G(y)=∑ λ_p χ_p(y+1), with χ_p the Legendre symbol. Except for y=−1,

    F(y) = G(y)/2 + O(N^(−.35+o(1))),

since each f_p equals (χ_p(y+1)−1_{p divides y+1}+1/p)/2 and a nonzero y+1 has at most two selected prime divisors. On this interval

    ∑ G² = (1+o(1)) NR,       ∑ G³ = o(NR).

Indeed diagonal squares cost (1+o(1))NR, distinct pairs cost O(N^(.37+o(1))) and distinct triples cost O(N^(.555+o(1))) by completing the quadratic character of the squarefree product. The interval sum of that character modulo m is O(√m log(2m)), by the prime Gauss sum formula, CRT and the geometric sum at each nonzero frequency. With one prime repeated twice in a triple, use χ_p²=1−1_{p divides y+1} and the same one-prime bound on the interval and on its multiples of p. Triple repetitions use χ_p³=χ_p. These bounds are uniform before the weighted average. The error in F has squared sum O(N^(.30+o(1))) including y=−1. By Cauchy and boundedness,

    ∑ F² = (1/4+o(1)) NR,      ∑ F³ = o(NR)

over the negative interval.

For x∈A, F(x)=c=1/2+o(1). Restrict W to A and the entire negative interval, where g≥1. Each x contributes at least

    c² ∑_{−N≤y≤−1} F(y)² (c−F(y))² ≥ (1/64+o(1)) NR.

Consequently W≥N^(1.15−o(1)), and the distinct expression 2 S_2 U_4−U_3² must be at least as large up to the negligible repeated-prime error. Even with the signed subtraction, the negative interval's diffuse second moment supplies more than the required contribution.

### Ordinary signed tails also fail on the full band

Even requiring F(x)≥δ and F(y)≤−δ simultaneously, for a fixed 0<δ<1/4, has a control with ≫N integer pairs x∈[1,N], y∈[−N,−1]. This time use nonzero squares without translation for p≡3 mod 4. At p≡1 mod 4 choose either nonzero squares or nonsquares so the total weights of the two choices among those primes differ by o(1). This is possible by assigning each successive weight to the lighter part since max λ_p=o(1). Half the total prime weight is inert up to o(1). Thus for every eligible root r as above, F(r²)=1/4+o(1), F(−r²)=−1/4+o(1). The masks are all half-sized to within rounding. They do not give exact disjointness on the split primes.

For the prime-weight assertion, let χ be the nonprincipal character mod 4. Partial summation gives ∑_{n≤T}χ(n)log(n)/n=O(1) and ∑_{m≤u}χ(m)/m=L+O(1/u) with L>0 by the alternating series. Expand log(n)=∑_{d|n}Λ(d) in the first sum. This yields L∑_{d≤T}χ(d)Λ(d)/d+O(T^−1∑_{d≤T}Λ(d))=O(1), so the weighted prime difference is O(1) by Chebyshev and the bounded higher-power sum. Apply this at the two endpoints and normalize.

### Decision

Park this extension to unrestricted coordinates. It forgets that both parents must consist of exceptional integers. Reopen with a way to require nearly maximal separation at actual integer representatives across almost all the prime weight. For example, a uniform o(N^.98) bound for the count of x∈[1,N], y∈[−N,−1] with F(x)−F(y)≥.9 would suffice, since a true avoiding rectangle has separation exactly 1 on every pair. No such bound follows here. The two controls explain why polynomial sign weighting or separate modest biases lose information.
