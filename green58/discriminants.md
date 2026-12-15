# Polynomial square classes and arbitrary quartics in Green 58

**Draft.** Assume A,B⊂[1,N] consist of integers, each of size at least N^.49, with all sums prime. Fix a degree bound and a coefficient height exponent. For every nonconstant integer polynomial D of bounded degree and polynomial height which is not a constant times a square over the algebraic closure, each nonzero signed square class of D(x) occurs on at most N^(.4+o(1)) members of A. This holds for B too. The [second use of the budgets](bootstrap.md) improves .4 to approximately .30205.

Consequently for every rational quartic F on integer inputs of size at most N^C, A contains at most O_C(N^(1/8) log N) distinct values of F. This includes the irreducible cubic discriminant case. The estimate is a restriction on putative examples, with no assertion that an arbitrary A has such an intersection.

The argument uses an external theorem on Dirichlet L-functions. [Sutherland's verification report, statement 3](https://math.mit.edu/~drew/grh/) records the primitive-character GRH statement and independent checks. We did not build that archive locally. We use its standard explicit-formula consequence

    ∑_{p≤P} χ(p) log p ≪ √P log²(2qP)

for nonprincipal primitive quadratic characters of conductor q. In particular a nonsquare signed integer n of polynomial height satisfies ∑ (n/p) log p / p = o(1) on any interval of primes above N^η and below N, for fixed η>0. Use partial summation, with an extra O(N^(−η)log N) cost at prime divisors of 2n. This bound is uniform. All logarithms are natural.

## Single-class bound using the other parent

Take X⊂A with D(x)=d r² nonzero, for a fixed signed squarefree d. It suffices to exclude |X|≥N^(.4+ε) for fixed 0<ε<.05. Here d automatically has polynomial height. Put Y=−{b∈B:b>N^.46}, discarding also the boundedly many roots of D. For primes p in [N^(ε/4),N^(.4+ε/2)] the supports of X and Y are disjoint since their positive differences are prime and exceed p.

For any finite set S write C_p(S)=p∑_r Pr(S mod p=r)² for the residue law of a uniform point. With weight log p/(p log N) on the indicated primes, each of X,Y has total weighted collision ≤1+o(1). Off the diagonal sum log p over prime divisors of the difference, bounded by log N. On the diagonal the cost is O(N^(.4+ε/2)/(|S|log N)) by Chebyshev.

Split the field into the positive cell where (dD(y)/p) is +1 or 0, and the negative cell. Each has size p/2+O(√p) by the Weil bound. Primes dividing d or causing degeneration may be discarded. Indeed the squarefree decomposition in characteristic zero has a nonconstant odd part, and outside divisors of a polynomial-height integer made from contents, leading coefficients, discriminants and pairwise resultants, the factorization preserves this property. Factor heights are polynomial by the fixed degree and the usual root bound with Gauss's lemma. Thus these exceptions have negligible weight.

All of X is positive. Let z_p be Y's probability of the positive cell. Its weighted mean is at least 1/2−o(1), since for each y either dD(y) is a square or the uniform character estimate applies. Because of disjointness, the combined residue law of total mass two has squared norm equal to the sum of the separate squared norms. By Cauchy on the two cells,

    C_p(X)+C_p(Y) ≥ 2(1+z_p)² + 2(1−z_p)² − o(1) = 4+4z_p²−o(1).

The mean is ≥5−o(1) by Jensen. The prime weight is .4+ε/4+o(1), contradicting the total budget 2+o(1).

For either full parent or its reflection, even after deleting ≤N^.49/2 points, the mean absolute Legendre bias of D on primes in [N^η,N^.49] is o(1), with the same weights. Expand the mean square. Pairs with nonzero square product have probability at most N^(−.09+o(1)) by the single-class bound. All other nonzero pairs give o(1) uniformly. Zeros modulo p have negligible mean mass by the divisor bound and the bounded number of integer roots. Thus on all except o(1) weight of primes the two cells both have mass 1/2+o(1) for each parent.

## Local quartic counts

Assume m≥N^(1/8) distinct values occur. Interpolation at five inputs bounds all coefficient heights by N^O_C(1). Write the polynomial after translating the input as A₀(u⁴+a u²+b u)+C₀. In this section omit small primes and divisors of all fixed nonzero numerators and denominators needed for valid reductions, with negligible weight in each fixed polynomial band.

When b≠0, use D(y)=disc_t(F(t)−y), cleared by a square. This has degree three and satisfies the preceding theorem regardless of factorization. Two distinct inputs with equal value have sum s≠0 and product (s²+a+b/s)/2. Their discriminant is E(s)=−s²−2a−2b/s, and the complementary pair has discriminant E(−s). The functions E(s), E(−s) and their product are nonsquares up to scaling. Indeed each has an odd pole at zero and the product has relatively prime cubic numerator factors s³+2as±2b of odd degree. Thus by Weil there are p+O(√p) ordered collisions between distinct inputs, and p/4+O(√p) nonzero sums giving two split distinct pairs. Critical values affect O(1) counts. Each regular four-point fiber contributes six such sums, since a sum determines an unordered pair. For regular fibers the numbers of size four, two and one are therefore p/24, p/4, p/3 respectively up to O(√p), by counting collisions and total inputs. Frobenius acts on the Vandermonde by its sign, hence a regular fiber with one or four roots has positive discriminant symbol, while two roots give negative. The image fills 3p/8+O(√p) positive residues.

When b=0 use D(y)=A₀(y−h) up to square scaling, h=C₀−A₀a²/4. The image is h+A₀V² with V=a/2+𝔽_p². For a≠0 we have |V∩(−V)|=p/4+O(1) by complete quadratic autocorrelation at distinct shifts. Hence the image occupies 3p/8+O(1) positive residues. For a=0 it fills the positive cell at p≡3 mod 4, and we use only those primes for the parameter test.

## Compression

Write F=f/D₀ in primitive terms with f integral, D₀>0. Fix one input per output. For each p^v exactly dividing D₀ take e=ceil(v/4). At most four classes modulo p^e occur. Otherwise interpolation at representatives of five classes has every denominator of valuation ≤4(e−1)<v, forcing every coefficient of f divisible by p. When 4 divides v and at least two such classes occur, increase e by one. Still at most four classes occur, since five representatives using at least two old classes would give denominators with all four differences of valuation ≤v/4 and at least one strictly smaller.

Put R=∏p^e and G=R/D₀^(1/4)≥1. Every prime with more than one class contributes ≥p^(1/4) to G. The total class count is therefore O(√G) and also N^o(1) by the divisor bound. Every input lies within (D₀N)^(1/4) of one of four complex roots of f by factorization. Selecting one root and one progression gives a set I of indices with span at most H=2N^(1/4)/G, size ≫m/√G and size ≥m N^−o(1).

## Bad prime budget

Trim both parents above N^.49/2, reflect B, and take all primes between N^η and N^.49/2 for arbitrarily small fixed η. Even the untrimmed A is disjoint from the reflected trimmed B modulo these primes. Call a prime bad if I occupies more than (1−c)p residues for a sufficiently small fixed c>0. Except for divisors of R and the negligible exceptional primes above, at most cp residues of the full image can then disappear. Thus at a bad prime the reflected trimmed B occupies a fraction at most v=1/4+2c+o(1) of the positive cell. For pure fourth powers this is v=2c+o(1) on p≡3 mod 4.

Here is the quantitative calculation. Give each cell half the prime weight and let u be the fraction of it occupied by the reflected trimmed B. By the balanced masses above, Cauchy within each cell and disjointness give weighted sums of 1/u and 1/(1−u) both ≤1+o(1) on the retained cells. Their total weight tends to t=.49−η. For cells of weight w with u≤v<1/2 let y≤v be their mean and z the mean elsewhere. Jensen gives

    w/y+(t−w)/z ≤ 1,      w/(1−y)+(t−w)/(1−z) ≤ 1

in the limit. Hence (t−w)(y/(y−w)+(1−y)/(1−y−w))≤1. For w>0 the bracket decreases up to y=1/2. Substitution yields w≤(1−2t)v(1−v)/(1−t−2v(1−v)). Letting η and c tend to zero bounds the bad prime weight by twice this value, tending to 1/18 in the ordinary cases and zero in the pure restricted case. Choose η,c sufficiently small for weight below .057 or .01 respectively, including discarded primes in this range.

## Products of two primes

Take Q=max(√H,N^.121). Use primes in [N^.001,Q/N^.001], restricting to 3 mod 4 only in the pure case. For Q/2<uv≤Q with both primes in this range, the total ordered weight (log u)/u · (log v)/v is

    ((q−.002) log 2 + o(1)) log N,     q=log Q/log N,

by PNT and weighted Mertens. Endpoint dyadic ranges cost O(1). In the restricted case multiply by 1/4 by PNT in fixed progressions. Removing pairs with a bad prime costs at most twice its total normalized weight times (log 2+o(1)) log N by summing over the other factor. Diagonals are negligible. Thus ≫Q/log N distinct products of two good primes remain, each having weight O((log N)²/Q).

At each good prime the fraction missed by I is at least c. The large sieve denominator at a product of two such primes is at least (c/(1−c))², by the product of mean-zero local tests as in [the Fourier proof](primes58.md). The additive large sieve yields |I| ≪ (H+Q²) log N / Q ≪ Q log N. If √H<N^.121 this contradicts |I|≥N^(.125−o(1)). Otherwise |I|≫m/√G gives the claimed bound.

This combines the other team's Superbee arguments geometry2-compress, geometry2-quartic, geometry2-quartic58 and coord-discriminant in green47-58-astra2 with the single-class argument above. The new input avoids reducing an irreducible discriminant to a linear factor.
