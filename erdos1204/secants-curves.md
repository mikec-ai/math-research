# Integer secants to bounded-degree curves

Let P grow and fix ε>0 with P^ε≤K≤P^(1−ε). Consider points (p,h_p) with distinct positive integer abscissas p≤C P, each a prime times a positive integer ≤C, and integer heights |h_p|≤C P. There is no assumption about the density or spacing of these primes. For p≠q count the **distinct integers** j with |j|≤3K such that

    h_q − h_p = −j(q−p).

Let F∈ℤ[X,Y] be absolutely irreducible of degree 1≤d≤D with coefficients of magnitude ≤P^B. The constants C,D,B are fixed. The points and F can vary with P.

* From any point off F=0, at most P^o(1) points on F=0 give such secants.
* From any nonsingular point on F=0, the points on that same curve give o(K) distinct j, uniformly. For d≥3 there are O(K^(3/4)) pairs (q,j). For d=2 there are O(K log log P/log K) distinct j. For d=1 there is at most one.
* At most d(d−1) graph points on F=0 are singular. Even bounding their individual counts by 6K+1 costs O_D(K) incidences in total.

For points off the curve one may also drop the primality, slope range and irreducibility assumptions. Only integrality, distinct abscissas and polynomial size are needed there.

## Points off the curve

For an integral secant to a point (q,h_q) on the curve,

    F(p,h_p) ≡ F(q,h_q) = 0  (mod |q−p|).

The nonzero integer on the left has magnitude P^O(1), hence P^o(1) divisors. Each positive divisor permits at most two values of q. This counts partners, which is important when bounding incidences in the reverse direction as well.

## Projecting from a point on the curve

Fix a nonsingular point (p,h_p) on F=0. Write

    G(Z,J) = F(p+Z,h_p−JZ)/Z.

This is an integer polynomial. The constant coefficient in Z is F_X(p,h_p)−J F_Y(p,h_p), nonzero as a polynomial in J. Thus Z does not divide G. Over the algebraic closure of the rationals the substitution is invertible after inverting Z, with inverse Z=X−p and J=(h_p−Y)/(X−p). For d≥2 the original irreducible F does not become a unit in this localization. Hence G is irreducible after inverting Z and, since it has no factor Z, absolutely irreducible before localization as well. Its degree in Z is d−1 because its leading coefficient is the nonzero polynomial F_d(1,−J), with F_d the top homogeneous part of F. Its total degree is at most 2d−1 and its height is P^O(1).

Every partner gives an integral point (Z,J)=(q−p,j) on G=0. If d=1, two distinct points on a line determine its unique direction, so we need only discuss d≥2.

## Degree at least three

Apply the rectangular integral-point estimate in [Browning and Heath-Brown, equation (3), pp. 1–2](https://arxiv.org/pdf/math/0506497#page=2). Their notation and uniformity convention on page 1 give a constant depending only on degree and the arbitrary positive exponent η. Homogenize G in the variables (1,J,Z) to its actual total degree. The form stays absolutely irreducible, since its homogenizing variable is not a factor. All triples (1,j,q−p) are primitive.

Choose the sides (1,3K,P₀) with P₀=max(1,C)P. They are ordered for sufficiently large P. The maximum T of the monomial sizes in that estimate is at least P₀^(d−1). Thus the number of triples is

    ≪_{D,η} P₀^η exp(log(3K) log P₀ / log T)
       ≤ P₀^η (3K)^(1/(d−1)).

Taking η=ε/4 gives the claimed O(K^(3/4)). This uses the rectangular estimate, since a square box of side P₀ alone could give a bound larger than K.

## Conics

Here G(Z,J)=a(J)Z+b(J), with deg a≤2 and deg b≤1. The polynomials are coprime over the rationals by irreducibility. At an integral solution a(j) is nonzero and divides b(j). If a is nonconstant it follows that a(j) divides the nonzero resultant of a,b, by the integer polynomial Bézout identity for the resultant. This integer has magnitude P^O(1), giving P^o(1) possibilities for j since each signed divisor has at most two preimages.

If a is constant, q=p−b(j)/a is a nonconstant rational affine function of j. Indeed constant b would make G independent of J, contradicting absolute irreducibility of the original conic after reversing the substitution. The indices giving integer q are either empty or one residue class modulo a positive integer. In increasing order these indices yield a progression of distinct integers q=q₀+tr over an interval of at most 6K+1 integer parameters r, with 0<|t|≤P^O(1).

Put Q=⌊K^(1/4)⌋. There are O_C(Q) possible partners q≤C Q. For q>C Q its prime factor in the assumed representation exceeds Q. Hence the indices r miss one residue modulo every prime C<l≤Q not dividing t. The ordinary [large sieve](../green58/primes58.md) on the index interval gives at most

    ≪_C (K+Q²) / ∑_{m≤Q squarefree, gcd(m,t)=1} 1/φ(m)
       ≪ K (|t|/φ(|t|)) / log K.

The finitely many primes ≤C change the estimate by at most a constant depending on C. Indeed the unrestricted denominator dominates the harmonic sum by grouping by squarefree kernel, and dropping primes dividing t costs a factor at most |t|/φ(|t|). This factor is O(log log P) by Mertens and the polynomial size of t. This proves the conic bound.

## Exceptional points and extracting a component

By Bézout's theorem a nonzero partial derivative of F has at most d(d−1) common points with F over the algebraic closure, since the derivative has smaller degree and F is irreducible. This bounds the number of singular points. No corresponding secant estimate for an individual singular centre is required.

If one starts instead with a rational polynomial of degree ≤D vanishing at many graph points, one can choose an absolutely irreducible component containing at least a 1/D fraction of those points. Provided this number exceeds D², the component admits an integer equation of height P^O(1) without any height hypothesis on the initial polynomial. Indeed among polynomials up to the actual degree of that component the space vanishing at those points is one-dimensional over the algebraic closure, by Bézout. Its evaluation matrix is integral with bounded dimension in the columns and entries P^O(1). Maximal minors of independent rows give the required nonzero integer coefficient vector.
