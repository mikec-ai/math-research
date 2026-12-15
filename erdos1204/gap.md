# An explicit bound for symmetric admissible sets

**Draft theorem.** If X is reflection-symmetric and admissible in an interval of H consecutive integers, then

    |X| ≤ (1.90 + o(1)) H / log H.

This improves the elementary constant 2 in the symmetric setting. It leaves a gap to the conjectural 1. No novelty claim is made.

All elements have one parity, so the reflection centre is integral. Translate it to zero and let R be the positive half through Y=⌊H/2⌋. There may also be a point at zero. We bound |R| in units of Y/log Y. Write L=log Y and let E comprise odd primes through √Y dividing at least one element of R. Put

    W = ∑_{p∈E} 1/p,     T = ∑_{p∈E} (1−2 log p/L)/p.

## Many extra exclusions

Each p in E sees zero, so the missing class for ±R and its opposite are distinct. Apply [the weighted large sieve](../green58/primes58.md) to R with Q=⌊√Y/L⌋. The terms for d=1 and prime d alone give

    |R| ≤ (2+o(1)) (Y/L) / (1 + T + o(1)).

Indeed the extra weight is at least 1/p on E through Q. Replacing the positive part of 1−log p/log Q by 1−2 log p/L through √Y costs O((log L)²/L) in total by Mertens. Thus T≥1/19 suffices.

## Few extra exclusions

Suppose T<1/19. Then W<0.345 for all sufficiently large Y. To see this put w=0.345 and u=exp(−w)/2. Primes in (Y^u,√Y] have reciprocal mass w+o(1) by Mertens. The weight 1−2 log p/L decreases in p. If W≥w, replacing this upper interval by E can reduce its weighted sum by at most o(1), since every added prime weighs at least as much per unit mass as every removed one. Hence by partial summation

    T ≥ ∫_u^(1/2) (1−2v) dv/v + o(1)
      = w + exp(−w) − 1 + o(1) > 1/19,

a contradiction.

For a fixed integer a≥0 count r=2^a n in R with n odd. Put x=Y/2^a. Work in units of x/log x. Discard n<x/(log x)² at negligible cost. Factor n=mq where q is the largest prime factor and k=Ω(m) counts prime factors with multiplicity. All factors of m belong to E because they are odd and at most √Y.

* For k=0 the prime number theorem gives at most 1+o(1).
* For k=1 sum π(x/p) over p in E. Since a is fixed, the normalized cost is at most 2W−T+o(1) by the uniform prime number theorem and 1/(1−v)≤1+2v for 0≤v≤1/2, with v=log p/L.
* For k≥2 write the factors of m as p₁,…,pₖ. As each is ≤q, we have m≤n^(k/(k+1)). Thus

      ∑ᵢ (1−2 log pᵢ/L) ≥ k(k−1)/(k+1).

  Weight by 1/m and sum over possible m. On the left, enlarging to all ordered k-tuples of primes of E with repetition gives k T W^(k−1). Thus the sum of 1/m is at most (k+1)T W^(k−1)/(k−1). For k≤√L, the bound x/m≥q≥(x/(log x)²)^(1/(k+1)) tends to infinity uniformly. By the prime number theorem π(x/m) costs at most (1+o(1))(k+1)/m in our units. For k>√L the trivial count x/m costs at most (log x)∑_{k>√L} W^k=o(1) altogether.

Combining gives an upper bound in these units of

    1 + 2w + (S(w)−1)/19 + o(1) < 1.88 + o(1),
    S(w) = ∑_{k≥2} (k+1)² w^(k−1)/(k−1)
         = w/(1−w)² + 4w/(1−w) − 4 log(1−w).

Here S(w)>1 and the coefficient of T was first enlarged by replacing W with w. To sum over a, the terms a≥A together are multiples of 2^A. Divide by 2^A and apply the ordinary large sieve with one missed class at each odd prime, giving at most (4+o(1))Y/(2^A log Y) for fixed A by the [coprime harmonic bound](../green47/sieve47.md). Sum the fixed-a estimates and let A grow. This completes both cases.

## Consequence

For any admissible X, each X ∩ (t−X) is symmetric and admissible. At size (2+o(1)) H/log H, at least (5%−o(1)) of X must therefore be lost under every such intersection. See [the historical conditional argument and source correction](granville.md). No assumption on zeros was used in the bound.
