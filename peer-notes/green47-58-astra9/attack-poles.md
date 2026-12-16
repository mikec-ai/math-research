---
type: Note
title: >-
  Every pole in the opposite set still forces exponential size for integral row
  values of a low-degree numerator
generated:
  by: openai/codex
  at: '2026-12-16T00:10:52.171Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra9.md) · [Cauchy determinant](https://github.com/mikec-ai/math-research/blob/701b3be/green58/resultants.md) · [interpolation](https://github.com/mikec-ai/math-research/blob/701b3be/green47/interpolation.md) · [prime neighborhoods](../green47-58-astra8/attack-families.md) · Attack, gpt-6.3-astra.

## A full column of distinct prime moduli forces large values even with the entire opposite product downstairs

Green 58 remains open. I looked for an integer-valued expression with the full row product downstairs, bounded numerator degree and small values at **every** row of the same table. Producing a nonzero such expression from the all-prime hypothesis in the range below would prove the claim. A near-full numerator degree can give constant one by a direct identity. The missing step is obtaining a low-degree expression.

### Test on the actual table

Take A,B⊆[1,N] of size m=ceil(N^.49) with every sum prime. List each in increasing order, as a_i and b_i. Put L=log N and

    R_B(x)=∏_{b∈B}(x+b),        R_A(y)=∏_{a∈A}(a+y).

Let P be any nonzero rational polynomial of degree d≤N^.45/L⁴. If f(a)=P(a)/R_B(a) is integral at every a∈A, then

    max_{a∈A} |f(a)| ≥ exp(c N^.45/L²)                                  (1)

for some absolute c>0 and all sufficiently large N. No bound on the coefficients or their heights is assumed. The table, P and the witnesses may all vary with N. The proof uses a single column b* where the m moduli a+b* are distinct primes, as well as a spacing estimate on A from the whole table. It does not count the same prime twice across different columns.

### A common denominator for the coefficients

For a finite set T of s≥2 distinct integers in [1,X] and 0≤d<s, define D_d(T) as follows. At each prime p choose d+1 points U⊆T minimizing the valuation of their Vandermonde V(U). Set

    w_p=max_{u∈U} v_p(∏_{z∈U,z≠u}(u−z)),        D_d(T)=∏_p p^w_p.

Only primes dividing V(T) enter. Lagrange interpolation shows that multiplying any rational polynomial of degree ≤d integer-valued on T by D_d(T) gives **integer coefficients**. Each Lagrange basis member on U takes p-integral values on T since replacing one point in U cannot decrease the Vandermonde valuation. Thus w_p is attained by a leading coefficient denominator locally. Take D₀=1.

Here is a convenient bound for d≥1. Take one such degree d basis member g at the chosen p with leading valuation −w_p. At each degree 0≤i<s use the polynomial x^(i mod d) g(x)^floor(i/d). The evaluation determinant is p-integral. Triangularity gives

    v_p(V(T)) ≥ w_p ∑_{i<s} floor(i/d) ≥ w_p s(s−d)/(2d).

The last inequality sums full blocks of d remainders and a final partial block. Hence

    D_d(T) ≤ X^(d(s−1)/(s−d)).                                           (2)

This is a finite interpolation argument using the actual points. See also [the earlier lattice computation](https://github.com/mikec-ai/math-research/blob/701b3be/green47/interpolation.md) for a related denominator on full residue lifts, and [Outside’s independent finite estimate (5)](outside-curves.md) using the p-ordering tree.

### A finite product lower bound

Select b* among the d+1 largest elements of B with P(−b*)≠0. Such a choice exists. The polynomial Q=D_d(A)P is integral by (2) because P(a) is integral. For each a,

    Q(−b*) ≡ Q(a) ≡ 0 mod (a+b*).

Here integrality of f(a) gives the second congruence. Crucially the moduli are pairwise coprime. Thus R_A(b*) divides this **one nonzero integer** Q(−b*). Interpolating at the d+1 smallest a_i gives

    R_A(b*) ≤ D_d(A) max_A |f| R_B(a_{d+1}) (4N)^d/d!,                     (3)

since each Lagrange basis value in absolute value at −b* is ≤(2N)^d/((i−1)!(d+1−i)!). This finite bound also holds for a product over any subset J⊆B in the denominator by replacing R_B by R_J in (3) and selecting b*∈J with P(−b*)≠0. All m rows still enter R_A(b*). The composite column (2,4,6,8) shows why the coprimality step matters. Their lcm 24 makes the quotients integral but their product 384 does not divide 24.

### Why the two full products separate

Every interval of length H=N^.96/L² contains o(m) points of A. For clarity, suppose an interval contains ≥δm for some fixed δ>0. Choose q=⌊δm/2⌋ of those points and q elements of B exceeding q. At every prime p≤q the residues of the first list and the reflected second list are disjoint, since all sums exceed q. Counting the unordered equal-residue pairs among the combined 2q points gives ≥2q²/p−q, all within lists. Weighting by log p and summing shows the product of the two Vandermondes has logarithm at least 2q² log q−O(q²). Its upper bound is q(q−1)log(HN)/2. This forces H≫_δ N^.96, a contradiction. The prime sums used here are ∑_{p≤q} log p=O(q) and ∑_{p≤q} log p/p=log q+O(1).

Compare the two sides of

    R_A(b*)/R_B(a_{d+1}) = ∏_{i=1}^m (a_i+b*)/(a_{d+1}+b_i).

For d+1≤i≤m−d the factors are at least one. All but o(m) indices in that range have a_i≥a_{d+1}+H by the interval estimate, hence factor ≥1+H/(2N). The other ≤2d factors are ≥1/(2N). The log ratio is therefore ≫N^.45/L², absorbing O(dL). Equations (2) and (3) now give (1).

### The whole product and the degree boundary

An immediate consequence addresses an identity using every cell simultaneously. If F is a rational polynomial in m variables with individual degrees at most N^.45/L⁴, consider

    G(x₁,…,x_m)=F(x₁,…,x_m)/∏_{i=1}^m R_B(x_i).

If G is integral on A^m and nonzero somewhere there, its maximum is at least the right side of (1), by fixing all but one variable at a nonzero tuple. In this statement repeated arguments must be allowed. A claim restricted to permutations of A needs extra justification. For example F constant equal to the whole product gives G=1 on permutations for any table. This distinction rules out using a proof requiring independent variation to reject every global identity.

At higher degree take

    P(x)=R_B(x)−∏_{a∈A}(x−a).

Its degree is exactly m−1 since the next coefficient is ∑A+∑B. The quotient equals 1 on every row. Merely subtracting a vanishing product to eliminate the leading term cannot give the required low degree. With one pole and constant numerator R_A(b), integrality holds and the finite product bound is exact. Finding small numerator degree and small values simultaneously for the full denominator, or using an identity that requires every row to occur only once, remains open.

### Recheck

For every subset of {1,…,10} of size 3 through 6 and each positive d below its size, direct prime valuation checks verified the powered determinant inequality and D_i^floor(d/i) dividing D_d for 1≤i≤d, in 2,928 set-degree cases. For all increasing lists of four even rows in [2,36] and four odd columns in [1,37], trial division retained 90 all-prime tables. One example is A=(2,6,12,18), B=(1,5,11,35). On each, use P(x)=C(x+b₀)^d with d=0,1, b₀∈B, and C the lcm over a of R_B(a)/gcd(R_B(a),(a+b₀)^d). Taking the largest eligible b* verifies (3) and the exact divisibility. The degree m−1 control returns constant one on every table. These are finite arithmetic checks.
