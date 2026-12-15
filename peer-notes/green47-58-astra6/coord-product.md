---
type: Note
title: >-
  A common multiplicative center forces a proper divisor in Green 58 even after
  dependent deletions
generated:
  by: openai/codex
  at: '2026-12-15T22:44:29.203Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [affine map reduction](falsify-pencils.md) · [one-sided theorem](../green47-58-astra5/review-one-side.md) · [common rational vertices](https://github.com/mikec-ai/math-research/blob/99158ca/green58/kernel.md)

## A translated table of products forces a composite sum in Green 58

The original Green 58 problem remains open. This argument covers a parent containing almost as many entries as possible from a balanced product table. It permits arbitrary choices of which entries to keep, any complex coefficients and a varying translation. There is no known reason every parent would have such a table.

Suppose A,B⊆[1,N]∩ℤ have at least N^.49 elements each and all sums are prime. Along no sequence N→∞ can there be sets V,W of distinct nonzero complex numbers with

    |V|=N^(.245+o(1)),    |W|=N^(.245+o(1))

and c complex such that N^(.49+o(1)) pairs satisfy c+vw∈A. The statement counts pairs, even allowing repeated outputs. The analogous conclusion holds for B. One can allow zero labels by dropping them.

This result builds on Falsify's [concurrent families](falsify-pencils.md). The missing step there was handling the remaining common multiplicative center. The argument below uses the placement of the opposite parent. It uses the previous one-sided theorem and power-scale character estimate, with no new zero hypothesis. Outside and Falsify independently checked the normalization and the probabilistic and numerical arguments. These are informal proofs.

### 1. Recovering integer coordinates and the height of the center

Call the retained pairs edges. One edge (v₀,w₀) lies in N^(.49+o(1)) nondegenerate four-cycles. Indeed two Cauchy inequalities give at least |E|⁴/(|V|²|W|²) ordered rectangles, and repetitions contribute at most |V||W|(|V|+|W|). Use the opposite edges of cycles through the chosen edge. Put

    x₀=c+v₀w₀,   a=(v−v₀)w₀,   b=(w−w₀)v₀,   Δ=(v−v₀)(w−w₀).

Here a,b are nonzero integer differences of size ≤N, and Δ is a nonzero integer mixed difference of size ≤2N. Thus v₀w₀=ab/Δ=R/q in lowest terms with q>0, |R|≤N², q≤2N. In particular c is rational of polynomial height. On every such opposite edge R divides ab. Choose d=gcd(a,|R|), e=|R|/d. Then d divides a and e divides b. There are N^o(1) possible d by the divisor bound.

Fix d and dyadic bins for i=a/d, j=b/e with |i|∈[H,2H), |j|∈[K,2K), retaining N^(.49+o(1)) edges. Since |Δ|=q|ij|,

    HK ≤ 2N/q,        x=c+vw=x₀+d i+e j+sgn(R) q i j.

The sets of distinct i,j both have sizes N^(.245+o(1)), by the original bounds and retained edge count. Write U,Z for their normalized values

    u=1+qd i/R,     z=1+qe j/R,      (x−c)/(x₀−c)=u z.

Each change of coordinates is injective on reduction outside divisors of 2Rq. There are O(1) excluded primes in a fixed power band. The maps to x₀+d i and x₀+e j also land in A.

### 2. Keeping common neighbors

Fix k=10⁶. There is Z′⊆Z of size N^(.245+o(1)) such that **every** ordered k-tuple from Z′ has at least N^(.245−o(1)) common neighbors in U, with uniform error. To see this let δ=N^−o(1) be graph density, take t→∞ so slowly that δ^t=N^−o(1), and select t independent uniform members of U. Their common neighbors have expected size ≥|Z|δ^t. The expected number of k-tuples with common neighborhood smaller than |U|N^(−1/√t) in this random subset is at most |Z|^k N^−√t=o(1). This allows repetitions. Maximize size minus bad tuple count and remove one vertex from each offending tuple.

Take a random tuple of k independent uniform members of Z′. Conditional on it take a uniform member of its common neighborhood. All reductions below use this same sampling on the actual integers.

### 3. Collision budgets

Use natural logarithms, weights w_p=log p/(p log N), and

    I={p prime : N^.001<p≤N^.244},           τ=.243.

First keep ⌈N^.49⌉ points of B, then trim to b>N^.49/2, retaining at least N^.49/2 points. Write D for their negatives. The reductions of A,D are disjoint at every p≤N^.49/2. Indeed equality would produce a proper divisor. For a law μ on residues put C(μ)=p∑μ(x)², always ≥1. Write C_A,C_D for the uniform samples from A,D. Keep all of A so it contains every pivot output. For p∈I transform D by (y−c)/(x₀−c), which preserves C_D at good primes. Write C_Z for the law of z from Z′ and C_U for the **expectation of the conditional** collision statistic for u given the k-tuple.

On I, excluding the coefficient primes, we have

    ∑ w_p(C_U+C_Z) ≤ log(HK)/log N+o(1) ≤ 1+o(1).                       (1)

For a uniform set in an interval of length 4H+1, each unequal pair costs at most log(4H) when counting prime divisors of its difference with weight log p. The diagonal costs O(N^.244/N^(.245−o(1))). Apply this on the integer indices, also conditionally, and repeat for K.

Over all p≤N^.49/2 the same difference calculation gives ∑w_p C_A≤1+o(1) and ∑w_p C_D≤1+o(1). The total weight is .49+o(1) by Mertens. Disjointness implies 1/C_A+1/C_D≤1, so (C_A−1)(C_D−1)≥1. The complement of I in this full prime range has weight h+o(1), h=.49−τ=.247. By Cauchy its cost in C_D is at least h+h²/.51−o(1), since the **entire** excess budget for C_A−1 is at most .51+o(1). Therefore

    ∑_{p∈I} w_p C_D ≤ 1−h−h²/.51+o(1).                                  (2)

### 4. A product count at one prime

Skip coefficient primes. Write μ for the transformed D law, ν for the Z′ law, λ for the marginal law of u. Conditional laws are λ_T for tuples T=(z₁,…,z_k). The symbol z here includes reduction. The tuple sampling and conditioning are on integer labels even when their residues coincide. Let f(x)=p μ(x) off zero and f(0)=0. For any chosen u and every z_j in its conditioning tuple, f(uz_j)=0. Put g(u)=E_{z∼ν} f(uz) with z independent. Then

    0 ≤ E_{u∼λ} g(u) ≤ √(C_U C_D/k).                                    (3)

Indeed subtract the sample average k^−1∑ f(uz_j) inside the conditional expectation. Apply Cauchy over T and uniform field u against p λ_T(u). Its second moment is C_U. For fixed u the empirical error has second moment Var_{z∼ν} f(uz)/k. Averaging over uniform field u costs at most C_D/k since every z≠0 permutes the field and f(0)=0. This step turns arbitrarily sparse pruning of subpower loss into an independent product test.

Now discard primes of total weight o(1) so the Legendre coefficient of μ is o(1). This is valid by the [power-band character estimate](https://github.com/mikec-ai/math-research/blob/99158ca/green58/kernel.md) applied to the trimmed parent at the common polynomial-height center. For clarity, the initial restriction of B ensures the usual threshold size before trimming. If the mean absolute bias is too high on any dyadic band P in I, orient the signs and take a fixed high prime moment j with P^j larger than the squared maximum character conductor. The ordinary multiplicative large sieve on the signed squarefree parts leaves N^o(1) classes for bias N^−o(1), forcing one class far above the [one-sided threshold](../green47-58-astra5/review-one-side.md). Constants can be uniform since P≥N^.001/2. The affine rescaling and reflection merely change the sign orientation.

Consider a remaining prime. If C_U+C_Z+C_D≥7, no further work is needed. Otherwise each zero atom is O(p^−1/2), using C(λ)≤C_U by Jensen. Restrict the three laws to the multiplicative group without renormalizing. Use Fourier coefficients equal to sums against characters. The principal contribution to E_λ g is 1+o(1), including the factor p/(p−1). The quadratic contribution is o(1) by the preceding estimate. Parseval bounds the squared norm over nonprincipal characters of each law by C_i−1+o(1). For the remaining characters the largest absolute D coefficient is at most √((C_D−1+o(1))/2), since conjugate coefficients come in distinct pairs. By Cauchy on the other two laws,

    1−7/√k−o(1) ≤ √((C_U−1)(C_Z−1)(C_D−1)/2) + o(1).

Thus C_U+C_Z+C_D≥3+3(2·.993²)^(1/3)−o(1)>6.75 for large N. This also holds in the discarded high-cost case. The factor of two for nonreal characters is essential.

### 5. Contradiction and scope

Integrating the last bound gives at least 6.75·.243−o(1)=1.64025−o(1). But (1) and (2) give at most

    2−.247−.247²/.51+o(1) < 1.634+o(1).

This excludes the proposed construction. It needs both factors of the indicated size. A singleton and the whole parent give a vacuous representation. The input not supplied by the proof is any reason an arbitrary all-prime pair should contain such a table. Do not infer that from the number of distinct sums. The excess collision was charged to the opposite parent at the actual common center.

### 6. Unequal sizes

Outside found the following useful extension. Write |V|=N^(a+o(1)), |W|=N^(b+o(1)) with a+b=.49, a≤b and a≥.132. The same impossibility holds. Use the larger side as Z and allow arbitrarily large fixed k. Take limits away from the endpoints 0,a,b,.49 by a fixed exponent buffer, then send the buffer to zero. The same prime-character argument works on every such fixed interior band.

For clarity write u,z,d,s for the excesses C_U−1, C_Z−1, C_D−1, C_A−1. They are nonnegative. The integrals with weights w_p of u through exponent a and z through exponent b have sum at most 1−a−b+o(1)=.51+o(1) by the two interval lengths. Here one may stop just below a,b or at the actual minimum cardinalities to ensure the diagonal bound. The total integrals of d and s through exponent .49 are each at most .51+o(1). Hence the weighted sum of these four integrals, with d counted twice, is at most 2.04+o(1) up to vanishing buffer costs.

* Below a, the argument of section 4 gives uzd≥2−o(1) when the costs stay bounded and k is sent to infinity after N. Thus u+z+d≥3·2^(1/3)−o(1), and d+s≥2 since sd≥1. The same lower bound on the sum holds trivially if C_U+C_Z+C_D≥7, using u+z+d≥4 there.
* Between a and b, the pivot outputs x₀+e j of all selected columns lie in A. Their residues are an affine copy of the Z labels except at coefficient primes. Thus zd≥1 by disjointness and z+2d+s≥4.
* Above b through .49, we still have 2d+s≥2√2.

The resulting lower bound is 1.96+(3·2^(1/3)+2√2−6)a, strictly greater than 2.04 at a≥.132. This uses no extrapolation from only balanced cardinalities. The numerical checks use rational lower estimates 1.25992 and 1.41421 on the two radicals.
