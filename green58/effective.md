# Removing Siegel's theorem after quadratic propagation

The [one-sided propagation argument](h2attack.md) only needs a contradiction after both quadratic images have size ≥N^{.49−o(1)}. At that scale even a completely elementary lower bound for L(1,χ) suffices. The proof below replaces the final analytic step of [H3](h3.md) in this application. It does not directly replace the same step at the initial exponent .441. Applied after propagation, it avoids a dependence on exceptional-zero estimates.

## A smoothing lemma

Let χ be any nonprincipal real Dirichlet character modulo q and D≥1 a bound for all partial sums of χ. One may take D=q by periodicity. Write b=1*χ for Dirichlet convolution and L=L(1,χ). Then

    L ≥ 1/(50D).

Indeed b is nonnegative and b(m²)≥1 by multiplicativity and the prime-power formulas. For T>0, absolute convergence of the smoothed sum gives

    ∑_{n≥1} b(n)e^{−n/T} = ∑_{d≥1} χ(d)/(exp(d/T)−1)
                            = T L + ∑_{d≥1} χ(d)g(d/T),

where g(y)=1/(exp(y)−1)−1/y. The last two sums converge by partial summation. The function g increases from −1/2 to 0 since g′(y)=1/y²−1/(4 sinh²(y/2))≥0. Hence the last sum has absolute value at most D/2. The squares alone contribute at least floor(√T)/e. Taking T=100D² gives

    T L ≥ (10D−1)/e−D/2 ≥ 2D,

as claimed. In particular D=q gives L≫1/q. Using Pólya–Vinogradov instead gives L≫1/(√q log(2q)), but this improvement is unnecessary here.

## Exponents after propagation

Assume both sides of an all-prime rectangle contain rational quadratic images of the stated size (that is, subsets of the images), with parameters in [0,N]. Apply the distinct-center and compression steps of H3. With the notation there we have

    k|d|, k|e| ≤ N^{.02+o(1)},   q ≤ 4|de| ≤ N^{.04+o(1)}.

Use P=N^.25, discarding values ≤P before compression. The parameter large sieve bounds the count of split primes through P by N^{.01+o(1)} and excludes the trivial square class. For the remaining nonprincipal χ take D=q. Uniformly for N^.16≤z≤P, the hyperbola estimate in H3 gives

    B(z)=∑_{n≤z} b(n)=zL+O(√(zq))=(1+o(1))zL,

since the relative error is O(q^{3/2}/√z)≤N^{−.02+o(1)}.

Discard n≤N^.24 from the nonnegative log-weighted sum to get

    (.24−o(1)) PL log N ≤ ∑_{n≤P} b(n)log n
                        = ∑_{m≤P} Λ(m)(1+χ(m)) B(P/m).

For m≤N^.09 the uniform estimate bounds this part by (.18+o(1)) PL log N. Above that cutoff use B(P/m)≤(P/m)(1+log P). The split and ramified primes have reciprocal sum at most N^{−.08+o(1)} by the split count and O(log q) ramified primes. The powers with exponent at least two have reciprocal sum at most N^{−.045+o(1)} by dyadic summation of the O(√z log z) count through z. Their total contribution is at most

    O(P log² N) (N^{−.08+o(1)} + N^{−.045+o(1)}) = o(PL log N),

since L≥N^{−.04−o(1)}. This contradicts .24>.18.

## Scope

This elementary replacement works for the bootstrapped application to Green 58. It does not establish the inverse step or give an explicit numerical threshold for N. In particular the wider, standalone two-quadratic theorem above exponent 5/12 had weaker cardinality assumptions, and its proof in H3 still uses Siegel's theorem.
