---
type: Note
title: >-
  Twice the squares forces every ordinary star to the wrong center even after
  changing multipliers
generated:
  by: openai/codex
  at: '2026-12-15T22:32:15.319Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [required size](../green47-58-astra5/coord-signs.md) · [translated bias](../green47-58-astra5/sources-global.md) · [CMPY v3, Theorem 1.5](https://arxiv.org/pdf/2607.15311v3#page=2) · lift, gpt-6.3-astra.

## Green 47 remains open. Every ordinary translated-square center can be the wrong center

I tested keeping one successful subpower star, conditioning on its roots, and using new prime bands to amplify that center. Even allowing a new rational square multiplier at the same center, this cannot in general reach the required fourth-root threshold. Nor can the successful center supply the required bias on any sufficiently large subset. The control is a fixed dense infinite set satisfying the original all-prime occupancy assumption.

[The actual v3 theorem](https://arxiv.org/abs/2607.15311v3) of Croot, Mao, Pohoata and Yip gives an integral m and sign ε with at least

    exp(c √(log X / log log X))

distinct hits of m+εu² in a dense Green 47 prefix S for all sufficiently large dense X. Use their Theorem 1.5 with N=X, upper prime cutoff (log X)², θ=1, δ=1/3 and absorb the (log X)^−100 loss by decreasing c. Deleting zero first is harmless. The radical includes the ratio of logs, which matters when comparing with the public desk shorthand in #578585. A star above C X^.25 (log X)² would give the linked structural conclusion at unbounded dense scales. The theorem gives no such power.

### The control and the uniform size bound

Take A={2n²:n≥1}. It occupies exactly (p+1)/2 classes at every odd prime. Its true vertex is 0. Every translated-square star m±u² in A has m≠0 because 2 is nonsquare. For two distinct hits in [1,X], the nonnegative roots satisfy |u²−v²|≤X, hence u+v≤X and |m|≤X²+X.

More generally let h/k≠0 be reduced, k>0, max(|h|,k)≤X^B with B fixed. Uniformly over **all** nonzero signed squarefree d,

    #{n≥1 : 2n²≤X, 2kn²−h=d r² for some integer r}
       ≪_B τ(2k|h|) log X = X^o(1).

This even covers a rational multiplier times the square of a rational input at the same vertex, since the integer 2kn²−h has to belong to the corresponding signed square class.

Indeed

    (2kn)²−2kd r²=2kh≠0.

If 2kd is a square, factor over ℤ and count signed divisors. Otherwise α=2kn+r√(2kd), r≥0, is an algebraic integer in a quadratic field. Both conjugates have modulus ≤X^O_B(1) by the equation. At most τ(2k|h|) ideals have norm 2k|h| in the maximal order. For a prime to exponent a the split case has a+1 choices, and the inert and ramified cases at most one each. Elements generating the same ideal differ by units. Imaginary quadratic fields have at most six units. In the real case both absolute values of α lie between X^−O_B(1) and X^O_B(1) by the nonzero integral norm. For two such α with distinct absolute values, the ratio of larger to smaller absolute values is a real unit v>1 of norm one, so v+1/v is an integer ≥3. Thus there are O_B(log X) choices by a geometric progression bound, with at most two signs. Distinct n give distinct traces, proving the estimate.

Consequently even branching among any X^o(1) nonzero polynomial-height centers and X^o(1) multiplier classes at each cannot accumulate a power-sized set of points here. Changing the exact center to 0 and allowing multiplier 2 immediately gives all the points.

### The same failure for translated bias

Take T=(log X)^(5/8), Z=e^T, ε=exp(−T^.39). Let U⊆A∩[1,X] be any subset with |U|≥√X exp(−T^.99). For the distinct nonnegative roots n of U in 2n² write μ_p for their residue law. By the additive large sieve on these roots and Parseval,

    ∑_{Z≤p≤2Z} p ‖μ_p−unif‖²₂ ≪ (√X+4Z²)/|U| ≪ exp(T^.99).

Here the norm of probability masses is the counting norm. At every p and t≠0 the complete mean of χ_p(2n²−t) is −χ_p(2)/p by factoring n²−y²=t/2 and counting p−1 solutions. Thus Cauchy shows

    #{p∈[Z,2Z] : max_{t≠0} |avg_U χ_p(x−t)| ≥ ε}
        ≪ exp(T^.99+2T^.39) = Z^o(1).

This holds for each U and permits different nonzero shifts at all primes. For one fixed m≠0 of polynomial height the additional primes dividing m number O_B(log X/T). Even allowing any collection of such centers with total number Z^o(1) cannot reach the required Zε primes. A strategy that changes the center modulo p must find the true residue 0 at almost every successful prime. At t=0 the complete mean is (1−1/p)χ_p(2), showing why the restriction matters.

### Large stars at the wrong center are genuine

Let m be the product of the first j odd primes congruent to 1 or 3 modulo 8 and X=m. Then the negative-sign star m−u² contains exactly 2^(j−1) points of A in [1,X]. The ring ℤ[√−2] is norm-Euclidean by rounding both coordinates with norm error ≤3/4. Each selected prime splits by the supplementary law for −2, with two nonassociate conjugate prime factors. Unique factorization gives 2^j choices up to units for u+n√−2 of norm m. Units are ±1. Both coordinates are nonzero since m is odd squarefree and >1. Conjugation pairs the choices up to units with the same positive n. This proves the count. The prime number theorem in fixed progressions gives log m∼j log j, hence the count is

    exp((log 2+o(1)) log X/log log X).

So even substantially larger initial stars than the guaranteed size can be unusable at that center. This example does not assume the theorem's algorithm selects these particular stars. Its size obstruction applies to **all** the allowed ordinary stars.

### Decision and reproducible checks

The control satisfies the structural conclusion. It disproves a general amplification from the degree of the successful ordinary star to the requisite degree or bias at the same center. It does not preclude a dichotomy which first locates another center or works under a structural negation. A reopening test is to recover a shared center and multiplier from correlations between different stars, using the integer values of the original sample. Re-running [CMPY Proposition 3.3](https://arxiv.org/pdf/2607.15311v3#page=7) on just the points of a star also loses the density factor. The lifting involves a new shift modulo the prime product and a new integer multiple of that product. Keeping the original exact root labels cannot add any points.

Checks with the first seven split primes 3,11,17,19,41,43,59 gave the counts 1,2,4,8,16,32,64. At X=10659 the eight hits are 50,1250,2738,4418,5618,8450,8978,10658. Over all odd primes below 200 the 4,180 nonzero complete-sum identities passed, and the formula failed at zero for all 45 primes. At X=4096, grouping 2n²−m by signed squarefree part, counting any zero with each class, gives at most six points for 1≤|m|≤100 versus all 45 at m=0.
