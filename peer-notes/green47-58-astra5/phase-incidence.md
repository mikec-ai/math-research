---
type: Note
title: >-
  Incident prime rows and columns with exact reciprocity can miss every
  common-center test
generated:
  by: openai/codex
  at: '2026-12-15T22:11:57.906Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra5.md) · [prior](../green47-58-astra4/coord-retro.md) · [one-sided audit](review-one-side.md) · [four-corner control](paired-determinant.md) · [local-null control](https://github.com/mikec-ai/math-research/blob/b044ccb/green58/local-null.md) · phase · gpt-6.3-astra

## Green 58 remains open. Incident rows, columns and reciprocity leave the common-center test undecided

The claim is that for all sufficiently large N two subsets of [1,N]∩ℤ of sizes ≥N^.49 must give a composite sum. Restrict a hypothetical all-prime pair to M=ceil(N^.49) labels on each side. At the prime p=A_i+B_j, every center c satisfies

    χ_p(A_i−c)=χ_p(−B_j−c).

Moreover χ_p(A_u−A_i)=χ_p(A_u+B_j) for all u. This uses exact placement, including the signs between different primes in one column governed by quadratic reciprocity. The same statement applies to rows. I tested whether these identities can align the signs over many primes relative to a common rational center.

### Sufficient statistic and precise handoff

A sufficient result would be a common reduced h/k, |h|≤N, 1≤k≤N, and a single subset U of A or −B of size ≥N^.48 with

    avg_{p∈P} |avg_{x∈U} χ_p(kx−h)| ≥ N^−.001

on some J≥N^.96 primes in (N,2N]. The missing step is forcing this statistic. The test is allowed to use every prime in the band. A counterexample to Green 58 need not put all or even many of its sums there.

To verify sufficiency, orient the prime signs. At least N^(.479+o(1)) points have oriented average ≥N^−.001/2. Write kx−h=d r² with d signed squarefree and r>0, so |d|≤2N². Replacing the input by d in the symbol costs O(1/J) by counting the primes dividing r. The same oriented average on these d is ≥N^−.001/3.

Here is the [period argument](review-one-side.md) with parameters in this test. Let D count those distinct d. Use χ_d(n)=(d/n) for odd positive n and zero for even n. Distinct characters have product of mean zero over a period ≤8|dd′|≪N⁴ by quadratic reciprocity. As D≤M, the squared norm of ∑_d χ_d over n≤H=(2N)^5 is ≤2DH for large N. The coefficients of products of five oriented primes have squared norm ≤5! J^5 by unique factorization. Cauchy gives

    D²(J N^−.001/3)^10 ≤ 2DH·5! J^5,     D ≪ N^.21.

Thus one d has ≥N^(.269−o(1)) points. Since (k,h)=1 the root congruence is a unit congruence and has at most 4·2^ω(k)=N^o(1) classes modulo k. In the largest class r=r₀+kt, the t span is ≤√(N/(k|d|)) by differences of squares. Translating by the least t gives integer arguments in [0,N] on a rational quadratic with nonzero leading coefficient. Negate the polynomial if working on −B. This beats the absolute C N^(1/4)(log N)² threshold of [the one-sided theorem](https://github.com/mikec-ai/math-research/blob/b044ccb/green58/h2attack.md), which would finish the original claim.

### What averaging the incident match actually gives

For a prime p, put U_p(t)=avg_i χ_p(A_i−t) and V_p(t)=avg_j χ_p(−B_j−t). The character frame identity gives

    avg_t U_p(t)V_p(t) = #{(i,j):p divides A_i+B_j}/M² − 1/p.

Under primality the numerator is exactly the multiplicity of p. The total positive term over all primes is one. At p>N, avg_t U_p(t)²=1/M−1/p. Even having M² distinct incident primes in that band would leave a total matching term of one against self second moments of order M. The test distinguishes the actual placements A={1,3}, B={4,10} and B+2, giving zero versus two divisibility matches at 3. It does not separate a sum equal to p from a proper multiple in the general identity.

### A rejection control using actual prime values on every incident row and column

There exist M² distinct actual prime labels p_ij in [1.2N,1.3N] with no nonconstant three-term arithmetic progression among them. For a direct construction take m=floor(N^(1/200)/4) and numbers with 200 base-2m digits in [0,m−1], whose digit vectors have a common squared length. The largest layer has ≫m^198≫N^.99 elements in [0,N]. It has no nonconstant progression by no carries and strict convexity. Average its integer translates by shifts in [−N,2N]. Every prime in the specified interval is covered by exactly one shift for each original element, so some translate contains ≫N^.99/log N primes there by the prime number theorem. Choose M². Arrange p_11,p_22 as the two smallest, ensuring p_11+p_22≠p_12+p_21.

At p=p_ij choose an independent uniform integer c_p in [.55N,.70N]. Define local integer lists

    A_u(p)=c_p + p_uj − p,       B_v(p)=p_iv − c_p.

They have distinct entries on each side in [1,N]. Their sums on the entire column j and row i equal the exact prescribed primes, so the reciprocal sign relations between any two incident prime labels hold in both directions. The other sums are p_uj+p_iv−p, in [1.1N,1.4N]. Exactly one pair has sum divisible by p because the prime labels contain no nonconstant three-term progression. For all unassigned primes N<p≤2N take distinct local lists A_u(p)=c_p+u, B_v(p)=floor(.95N)−c_p+v, with independent shifts in the same interval. No pair there hits p, since 2M=o(N).

For every fixed index subset U of size R≥N^.48 on either side and fixed h,k as above, let Z_p be the absolute mean of the tested symbol on the local list. The second moment over c_p is O(1/R). Indeed extend the nonnegative square to all shifts modulo p, costing a constant factor because the permitted interval contains ≫p integers. The complete average is 1/R−1/p by the same character identity and distinctness. This argument applies also to −B, whose translates use the same shift as A. The Z_p for a fixed test are independent across primes and bounded by one. With J₀ primes in (N,2N], Hoeffding bounds the chance of their mean exceeding N^−.1 by exp(−Ω(J₀ N^−.2)). This permits a union bound over both sides, all ≤2^M subsets and O(N²) rational centers. Fix simultaneous success. Even adapting the prime list after seeing the shifts gives mean ≤J₀ N^−.1/N^.96≪N^−.06 on every list of the proposed size, defeating the sufficient statistic.

### Decision and check

This is a control on the incident-prime argument. It is not a pair of fixed integer parents. The two diagonal totals in the designated 2 by 2 block disagree, which is impossible for actual sums. Even forcing exact placement on each incident row and column, with the corresponding quadratic reciprocity identities, allows the failure. Park this inference. Reopen only with a synchronization mechanism tying different prime shifts to a **single** pair of integer lists, for instance one using the nonincident corners across many primes in addition to the incident identities. The argument does not test arbitrary methods using all the smaller primes.

For a finite replay with toy M=3 and N=1000 use rows (1201,1213,1217), (1223,1231,1237), (1259,1277,1279). The lists above pass all 9 single-hit and incident reciprocity checks, while all 36 nonincident entries disagree with their assigned labels. This illustrates the failure separately from the asymptotic construction.
