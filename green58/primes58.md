# Multiple shifts and the budget for extra missing classes

[Green 58](https://lefttosolve.com/p/Green58.green_58) · [Erdős 1204(i)](https://lefttosolve.com/p/Erdos1204.erdos_1204.parts.i)

Let X be a nonempty subset of H consecutive integers and Q=⌊√H/log H⌋. Suppose X misses 1+e_p residues at each prime p≤Q, with e_p≥0. Put

    t_p = e_p/(p−1−e_p).

Then, using natural logarithms,

    (1+o(1))H/|X| ≥ ∑_{d≤Q squarefree} log(Q/d) ∏_{p|d} t_p.       (1)

In particular, if |X|≥(c+o(1))H/log H for fixed c>0 then

    ∑_{p≤Q} (1−log p/log Q) t_p ≤ 2/c−1+o(1).                     (2)

For any Z=H^o(1) this strengthens to

    ∏_{p≤Z} (1+t_p) ≤ 2/c+o(1).                                 (3)

In a symmetric admissible tuple X=−X, every odd prime dividing any element of X has e_p≥1 because a missing nonzero class forces its opposite to be missing. Thus (3) bounds the product of (p−1)/(p−2) over all such primes ≤Z. The bound still permits a band of exceptional primes at polynomial scales.

## Proof

The large sieve denominator is

    D = ∑_{n≤Q squarefree} ∏_{p|n} (1+e_p)/(p−1−e_p).

For completeness the sharp leading constant |X|D≤(1+o(1))H follows directly. Write F(α)=∑_{x∈X} exp(2πixα). At p the function p/(p−1−e_p) times the indicator of the occupied classes minus 1 has mean zero and mean square (1+e_p)/(p−1−e_p). Multiply these functions over p dividing squarefree n. The product takes the value g_n=∏_{p|n}(1+e_p)/(p−1−e_p) on X, has mean square g_n by CRT, and has Fourier support on reduced fractions a/n. Cauchy and Parseval therefore give ∑_{a mod n reduced}|F(a/n)|²≥|X|²g_n, including frequency zero at n=1.

All these frequencies are Q^(−2) separated on the circle. For the upper bound take the convolution of the indicator of the ambient interval enlarged by M=⌊H/log H⌋ integers on each side with the uniform probability on [−M,M]. This weight equals 1 on the interval. Its Fourier transform at distance u>0 from zero is O(1/(Mu²)) by two geometric sums. The matrix of inner products of the weighted exponentials (using this weight as measure) has diagonal H+2M and off-diagonal absolute row sums O(Q⁴/M)=o(H) by spacing. Its operator norm is at most H+o(H). Applying the adjoint bound to the indicator of X proves the assertion.

Expand each denominator factor as 1/(p−1)+pt_p/(p−1). Selecting the second term on d leaves the sum of 1/φ(m) over squarefree m≤Q/d coprime to d. This is at least (φ(d)/d) log(Q/d). Indeed removing the coprimality constraint increases the sum by at most ∏_{p|d}(1+1/(p−1)) and the unrestricted sum dominates the harmonic sum by grouping integers by their radical. This proves (1). Retaining d=1 and prime d yields (2). For (3), normalize the product weights over primes ≤Z. The expected log d under these weights is ≤log Z ∑_{p≤Z}t_p=o(log Q) by (2), so the positive part of 1−log d/log Q has mean 1−o(1). Apply (1).

## Separation of simultaneous prime shifts

Suppose two distinct integers b,b′ give prime translates X+b and X+b′ with every prime larger than Q. Then

    log |b−b′| > H^δ

for each fixed 0<δ<1/2 satisfying log(1/(2δ))−1+2δ > 2/c−1, for all sufficiently large H under the above size assumption. For c=1 one may take δ=0.079.

Indeed the two forbidden classes differ whenever p does not divide b−b′, hence t_p≥1/p there. If log |b−b′|≤H^δ, primes above H^δ dividing the difference have reciprocal mass O(1/log H). Partial summation using Mertens on the remaining primes from H^δ to Q gives the lower bound

    ∫_δ^(1/2) (1−2u) du/u + o(1) = log(1/(2δ))−1+2δ+o(1)

on the left of (2), a contradiction. The same conclusion applies to two simultaneous witnesses for missing classes without requiring primality.

In particular an interval of length H≥N^ε in one side of a hypothetical Green 58 rectangle has o(H/log H) members, for fixed ε>0. Select two distinct shifts on the opposite side, delete at most 2Q elements giving small primes, and apply the result since log N=o(H^δ).

This last density conclusion alone is weaker than the existing [progression bounds](scope.md) at many scales. The reusable information is the weighted cost of extra missing classes and the explicit distance between witnesses for a near-extremal tuple. Green 58 at H=N has cardinality threshold N^0.49, far below the size required for a constant budget. Thus the near-extremal diameter conjecture by itself does not close this route.
