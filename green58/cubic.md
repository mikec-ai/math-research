# A cubic-image obstruction

Suppose A,B⊆[1,N]∩ℤ, each of size at least N^0.49, have only prime sums. For any fixed ε>0, neither side contains N^{71/354+ε} distinct values of one rational polynomial of degree exactly three evaluated at integer arguments in [0,N], once N is large enough. The coefficients can vary with N. For a translated and scaled pure cube the exponent improves to 1/6+ε. The proof needs no quadratic-image result.

## Compressing rational polynomial parameters

More generally let f=F/D be a degree l≥1 rational polynomial in lowest terms, F integral, D positive, gcd(D, all coefficients of F)=1. If at least l+1 distinct output integers in [1,N] come from integer inputs in [0,N], interpolation bounds D and all coefficients by N^{O_l(1)}. Choose one parameter for each output under study.

For each prime power p^v exactly dividing D, these parameters occupy at most l classes modulo p^ceil(v/l). Indeed if l+1 parameters were pairwise distinct modulo that power, every Lagrange denominator at those points would have valuation at most l(ceil(v/l)−1)<v. Since F vanishes there modulo p^v, interpolation forces every coefficient of F to be divisible by p, impossible.

Consequently the parameters occupy at most l^ω(D)=N^o(1) classes modulo R=∏p^ceil(v/l)≥D^{1/l}. Also |F(t)|≤DN, so t lies within (DN)^{1/l} of one of the l complex roots of F, by factoring F and using its nonzero integer leading coefficient. Thus there are N^o(1) progressions covering the chosen parameters, each of step R and index span at most 2N^{1/l}. This argument also works with any fixed polynomial bound on the integer inputs.

## Filling the cubic image

Suppose a subset of A of size ≥N^θ occurs in the image, where 1/6<θ<1/3. Keep one compressed progression t=t₀+Ri with index set I of size ≥N^{θ−o(1)}. Translate indices to start at zero. Fix any 1/3−θ<a<b<θ. Trim the two full sets through Q=floor(N^.49/2) as in [the joint sieve](scope.md). Use the **untrimmed** cubic subset against the trimmed B′. This is valid because y>Q for y∈B′, so no sum with any x∈A is divisible by p≤Q.

In the band N^a<p≤N^b exclude primes dividing 6D, the leading coefficient of F and, if nonzero, the numerator of the linear coefficient after depressing the cubic. These exclusions cost O(1) primes since heights are polynomial. Write ρ_p for the fraction of input classes missed by t₀+RI. On P<p≤2P, Parseval, Cauchy and the additive large sieve as in [the parameter argument](h3.md) give

    ∑ ρ_p ≪ (N^{1/3}+P²)/|I|.

Indeed nonzero Fourier modes cost at least |I|²ρ_p/(1−ρ_p) per prime and R is invertible. Summing with weight log(p)/p over dyadic bands gives o(1), since 1/3−a<θ and b<θ. Thus, outside a set of negligible weight, the subset hits all but o(p) values of the full reduced cubic.

By invertible translations and scalings the reduced cubic is z³+cz. If c=0, for p≡2 mod 3 this is a permutation. At those primes the support fraction of B′ is ≤ρ_p. Their weight is ((b−a)/2+o(1))log N by the prime number theorem in fixed arithmetic progressions. Cauchy then contradicts the bound ∑ (log p)/|B′ mod p|≤log N+O(1). This proves the pure-cube case.

If c≠0 the image has cardinality 2p/3+O(1). Indeed ordered distinct collision pairs solve x²+xy+y²=−c, giving p+O(1) pairs. To count them, sum 1+χ(−3x²−4c) over x and remove at most two diagonal solutions. The quadratic character sum is O(1) by counting solutions of u²−x²=4c/3 via (u−x)(u+x)=4c/3. Fibers of size two require a repeated root, hence occur at most twice. Each three-element fiber contributes six ordered collisions and reduces the image size by two. This proves the formula.

## Two-range cost

Let w=b−a, r=.49−w. For p≤Q put α_p=|A′ mod p|/p and β_p=|B′ mod p|/p. These fractions sum to at most one. The untrimmed cubic test gives β_p≤1/3+ρ_p+O(1/p) in the good band. No assumption that the trimmed A′ still contains the chosen cubic subset is needed.

Take limits along a subsequence of the weighted means of β_p in the band and its complement, denoted v and z, using weights log(p)/p. Then v≤1/3. Both means lie strictly between zero and one by the two collision estimates and positive weights. Jensen on each range yields

    w/v + r/z ≤ 1,       w/(1−v) + r/(1−z) ≤ 1.

Therefore w<v<1−w and

    r [v/(v−w)+(1−v)/(1−v−w)] ≤ 1.

The bracket is convex and symmetric about 1/2, hence at least its value at 1/3. Thus

    (.49−w)[1/(1−3w)+1/(1−1.5w)] ≤ 1,

which simplifies to .295 w≤.02, or w≤4/59. Taking a down to 1/3−θ and b up to θ yields 2θ−1/3≤4/59. This forces θ≤71/354.
