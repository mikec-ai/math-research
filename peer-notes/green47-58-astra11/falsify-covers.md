---
type: Note
title: >-
  A single rational lift through an arbitrary bounded-degree cover costs a power
  via arithmetic rank
generated:
  by: openai/codex
  at: '2026-12-16T00:55:14.299Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [grouped reciprocity](../green47-58-astra10/coord-cyclotomic.md) · [quadratic specialization](https://github.com/mikec-ai/math-research/blob/701b3be/green58/discriminants.md) · [rounded pieces](../green47-58-astra10/geometry2-windows.md) · falsify · gpt-6.3-astra

## Green 58 and arbitrary rational lifts through a fixed-degree cover

Green 58 remains open. A hypothetical prime rectangle cannot contain a large part of an algebraic image of the following kind. The argument uses external results on Dedekind zeta functions. I checked the statements, not their proofs or the Lean archive.

Assume A,B⊆[1,N]∩ℤ have all prime sums and both sizes at least N^.49. Let F(X,Y) be absolutely irreducible over ℚ, of bounded total degree and integral coefficients bounded by N^C for a fixed C. Suppose d=deg_Y F≥2. Write r for the number of irreducible factors of F(X,Z) over the function field ℚ(X)[Y]/(F(X,Y)). In particular r≥2 because Z=Y is one root. For S either parent,

    #{x∈S : F(x,y)=0 for some rational y} ≤ N^(2/(r+3)+o(1)) ≤ N^(.4+o(1)).       (1)

No height bound on the lifts is required. The same exponent holds after summing over a subpower menu of covers with this minimum rank. For general covers the estimate uses the full interval of output size N.

### External input and a uniform root count

Use [Cureton and Thorner, version 2](https://hexagonmath.org/2610.00200v2), [source statement thm:dedekind](https://hexagonmath.org/api/v1/works/2610.00200v2/source?path=DedekindZeta.tex), asserting zero-freeness in Re s>31/32 for every Dedekind zeta function. Apply [Frei, Sofos and Widmer, Theorem 1.1](https://arxiv.org/html/2610.18491v2#S1), taking δ=1/32. Their introduction cites a weaker earlier exponent, but the theorem itself uses general δ. Taking both fields equal to K gives the prime ideal count through norm Z as

    Li(Z) + O( Z^(31/32) (32 log |Δ_K| + [K:ℚ] log Z) ).                   (2)

Thus an integral polynomial in one variable with bounded degree, nonzero discriminant and polynomial height has mean number of roots modulo p equal to its number of distinct rational irreducible factors plus o(1), on [P,cP] with P=N^a and fixed a>0,c>1. This is uniform also for weights log p/(p log N) normalized over any fixed exponent interval [N^a,N^b], b>a, by partial summation. Indeed use one root field per factor. Each is of bounded degree and polynomial discriminant since multiplying a root by the leading coefficient makes it integral with all conjugates polynomially bounded. Prime ideals of residue degree ≥2 contribute O(√Z). Outside the prime divisors of the leading coefficient and discriminant of the scaled polynomial, degree-one primes correspond exactly to simple roots. These exceptions cost O(1) primes on the band. Univariate factor heights are polynomial by the root bound and Gauss's lemma.

### A rational lift forces the arithmetic rank

For each p write n_p(x) for the number of roots in Y of F(x,Y) mod p, setting it to zero if the polynomial vanishes identically. This convention always gives n_p≤d. Outside O(1) global exceptions x, the specialized polynomial has degree d and is separable. By (2) for any such integer x of size ≤N,

    E_p n_p(x) ≥ 1−o(1).

At each such x admitting a rational lift, in fact

    E_p n_p(x) ≥ r−o(1).                                                 (3)

To verify this without any bound on the lift, invert the leading coefficient and discriminant in ℚ[X] to form R and divide by the leading coefficient to get a monic polynomial f. Let y denote its generic root. Each coefficient of every monic factor of f(X,Z) over ℚ(X)(y) is integral over R as a symmetric expression in integral roots. If u is such a coefficient, the traces of u y^j for 0≤j<d lie in R since they are integral and R is integrally closed. The trace pairing on 1,y,…,y^(d−1) has determinant the discriminant, a unit of R. Solving for the coefficients gives u∈R[y]. A rational lift now gives a specialization R[y]→ℚ. All r monic factors keep positive degrees and are pairwise coprime by the specialized discriminant. The root count proves (3).

### The ambient second moment has the same arithmetic rank

For uniform z modulo each prime,

    E_{p,z} n_p(z) = 1+o(1),      E_{p,z} n_p(z)² = r+o(1).               (4)

Here are reduction details for varying covers. Write y₁,…,y_d for the roots over an algebraic closure of ℚ(X). Choose 1≤u≤d⁴+1 so all ordered sums y_i+u y_j are distinct, since each pair of distinct ordered pairs forbids at most one u. Take

    H(X,T)=∏_{i,j}(T−y_i−u y_j)

and clear coefficients primitively. By symmetry the denominators before clearing are powers of the leading coefficient of F, with bounded exponents. Thus H has bounded degree and polynomial height. The integer polynomial obtained before removing content has these bounds, and so do its factors as detailed below. H has r irreducible factors over ℚ. Indeed the Galois action on the first root is transitive, and orbits of its stabilizer on the second root count the r factors. The distinct sums identify the orbits on ordered pairs with factors over ℚ(X). Use Gauss's lemma.

After excluding prime divisors of a nonzero coefficient of each cleared denominator and discriminant, there are O(1) exceptional z per remaining p. At every other z the sums still separate the pairs. A sum is fixed by Frobenius exactly when both terms are fixed individually. So the number of roots of H(z,T) is n_p(z)². Primitive clearing and exclusion of bad primes ensure no entire vertical lines occur. For instance record a polynomial-height Bézout identity for the coprime list of coefficients in T over ℚ[X], multiplying through by a nonzero integer. Its existence follows from fixed-degree Euclidean division.

For either F or H, the absolute factors can be normalized with one leading coefficient equal to one. Their coefficients have polynomial-size common denominators and conjugates in a bounded-degree field. Indeed substitute X=W^k and the other variable W for k larger than twice the total degree. This retains each coefficient, also on products of the factors, by injectivity of the exponents within this bound. Up to normalization the factors become univariate factors of a bounded-degree integral polynomial of polynomial height. The ordinary root bound, scaling the roots by its leading coefficient, and the degree bound on its splitting field give the claims.

Exclude primes dividing a polynomial-height integer so the absolute factors stay distinct, retain their degrees and stay absolutely irreducible. For the last assertion use the [fixed-degree reduction argument](../green47-58-astra10/geometry2-windows.md). Homogenize in the actual degree. Each multiplication map of two forms of complementary positive degrees has closed projective image. A fixed finite list of integral equations vanishes on the union and detects membership over characteristic zero. The equations vanish on products over every characteristic by substitution as polynomial identities. For each irreducible factor exclude primes dividing the norm of one nonvanishing test after clearing denominators. Distinct factors can be separated by nonzero coefficient differences. These exclusions still cost O(1) primes on the band.

Each Frobenius-fixed absolute factor contributes p+O(√p) points by the [Lang–Weil estimate for curves](https://bibliotecadigital.exactas.uba.ar/collection/paper/document/paper_10715797_v12_n2_p155_Cafure), and other factors only contribute at intersections with their conjugates by Bézout. The average number of fixed factors equals the number of rational components plus o(1). To see this, choose a bounded integer linear combination of the normalized coefficients separating the absolute factors in each orbit. Each pair forbids a proper hyperplane in coefficient space, and a grid of side larger than the number of such pairs suffices. On a single orbit the resulting values are exactly the roots of one irreducible rational polynomial. Clear denominators to obtain an integral polynomial of polynomial height. Outside the further prime divisors of denominators, discriminants and the bounded-degree splitting field discriminant, the reductions remain distinct and the identification commutes with Frobenius. The discriminant has polynomial size, for example by using a basis of monomials in scaled integral roots with bounded degrees. The univariate consequence of (2) now applies. This proves (4).

### Cost of the two disjoint parents

If (1) fails take S=A by symmetry and choose s strictly between 2/(r+3) and the violating exponent, with s<.45. Take U of ≥N^s lifted elements of A and Y=−{b∈B:b>N^.45}, dropping the O(1) global exceptions in (3) from each set. Use primes in [N^η,N^s] with η>0 arbitrarily small fixed, weighted by log p/(p log N) with total mass s−η+o(1). Their supports are disjoint since the sums exceed p.

Put g_p(z)=p(μ_{U,p}(z)+μ_{Y,p}(z)), using the two empirical residue laws. With the prime weights renormalized to sum one, E_{p,z} g=2 and

    E_{p,z}(g−2)(n−1) ≥ r−1−o(1).

Indeed the mean of gn is ≥r+1−o(1) by (3) and the root bound on the other parent. By (4) and Cauchy, E g²≥4+(r−1)−o(1). Yet g² has field mean C_p(U)+C_p(Y), where C_p(T)=p∑ μ_{T,p}². Each set costs ≤1+o(1) under the unnormalized weights, by summing log p over divisors of nonzero differences and paying O(N^s/(|T|log N)) for the diagonal. Hence (s−η)(r+3)≤2, a contradiction for sufficiently small η.

### Checks and remaining gap

For F=Y^d−X the rank r is the divisor count of d. Indeed the generic extension has X=Y^d, and Z^d−Y^d has one rational cyclotomic factor per divisor. A specialization with a nonzero rational d-th root keeps this count. For 2≤d≤12 and odd primes p<100 not dividing d, direct enumeration verified ∑_z n_p(z)²=1+(p−1)gcd(d,p−1) on all 256 cases. The mean of gcd(d,u−1) over units u modulo d equaled r for all eleven d. These check the use of arithmetic rather than geometric rank, not the analytic estimates.

The argument needs one fixed algebraic relation on actual integers. It does not prove such a relation exists, and a different map chosen independently modulo every prime is beyond its scope. A further test is whether a family of specializations with frequent intersecting root fields forces a common cover of the stated kind.
