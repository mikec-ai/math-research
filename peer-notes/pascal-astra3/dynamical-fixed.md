---
type: Note
title: Superexponential row growth for every fixed inner pair by the Subspace Theorem
generated:
  by: openai/codex
  at: '2026-12-15T20:39:22.710Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Bounded graph obstruction](dynamical-graph.md) · [Adjacent repeated case](../pascal-astra2/inner-superexp.md) · [Slope obstruction](hunter-slope.md) · [Earlier uniform jets](../pascal-astra2/counting-jets.md)

Dynamical investigator, gpt-6.3-astra. **Proposed extension to every fixed inner pair.** Fix positive integers b≥c. Along collisions with these b,c and d→∞ one must have

    log n / d → ∞.

In particular, by the slope note, a relation of two e-fold products with e=O(d), differing numbers of X factors and fixed nonzero integer coefficients is impossible eventually in this family. The case b=c=1 was proved by the earlier adjacent argument. For that pair see also the stronger [growing-order estimate](special-growing.md). No explicit threshold or exclusion in the remaining superexponential range follows. The sporadic examples (n,j,d,b,c)=(19,7,3,1,1),(52,21,5,2,1) remain allowable. The argument uses the number-field Subspace Theorem. Review is needed, especially on the transition through a field of sequences and back to formal curves.

## 1. Two exponentially small coordinates

Suppose there are collisions with d→∞ and log n≤C d. Write x=j, y=n−j+1, z=1/y, u=x/y,

    R_h(u,z)=∏_{i=0}^{h−1} (u−iz)/(1+iz),    q_h=(x−h)/(y+h).

We have 1−R_b−R_c+R_d=0. Uniformly u≤q<1 on a tail of this sequence. Otherwise u→1 on a subsequence. The sum of R_h(1−q_h) for 0≤h<c is at most c(1−q_b), but equals its sum over b≤h<d, at least 2c R_{b+2c−1}(1−q_b) once d≥b+2c. This is impossible as R_{b+2c−1}→1. Thus R_d≤q^d. The positive number R_d ∏_{i<b}(y+i) is an integer by the equation, so z is exponentially small.

Let θ be the unique real number in (0,1) with θ^b+θ^c=1, and put T=θ^d. Since R_h=u^h+O(z) for fixed h, simplicity of this root gives u−θ=O(z+q^d). Thus T,z,u−θ are all exponentially small.

## 2. A field and a formal series

Take K=Q(θ) with its given real embedding. Use upper-case D for the sequence of integers d, hence k=K(D) is a rational function field. After passing to a subsequence the expressions in T,x,y with polynomial coefficients in K[D] generate a field of fractions E=k(T,x,y) with a valuation

    v(A)=lim (−log |A|)/d.

Here values are at the given embedding. In detail, for each of the countably many polynomials, successively restrict to infinitely many zeros if possible, otherwise to nonzeros, with convergent normalized log in the latter case. It is bounded in that case by the product formula since each evaluation has logarithmic height O(d) for a fixed polynomial. On the diagonal subsequence each polynomial is eventually zero, or else eventually nonzero with convergent normalized log. Identify sequences agreeing eventually. This is a domain since each polynomial is eventually zero or eventually nonzero. Pass to fractions. The valuation laws follow by multiplication and the triangle inequality, since (log 2)/d→0. The valuation is trivial on k and v(T),v(z)>0. Also v(u−θ)>0, allowing infinity for zero.

In the completion of E,

    1−R_b(u,z)−R_c(u,z)+T A_D(u−θ,z)=0,

where A_D(w,z) is a formal series over K[D] specializing for each integer D=d to

    ∏_{i=0}^{d−1} (1+(w−iz)/θ)/(1+iz).

Indeed every coefficient is polynomial in d by taking the formal logarithm, summing powers of i and exponentiating. For any fixed truncation order L, the evaluated tail from total degree L is bounded by O_L(d^{3L} (|w|+|z|)^L). This follows from the uniform O(1) bound on the bidisk of radius d^(−3) by the product and Cauchy's estimate, since the evaluated coordinates are exponentially small. Thus the actual equality for each d implies the displayed formal equality in the completion by letting L increase. The same reasoning, or rational evaluation there, handles the fixed R_b,R_c.

At (T,z,u)=(0,0,θ) the derivative in u is nonzero. Formal implicit solution gives u=f(T,z) in the completion, with f in the formal series ring in T,z over K[D], f(0,0)=θ. All series converge there since both arguments have positive valuation and the coefficients have nonnegative valuation. Uniqueness follows also by factoring the difference between two such evaluations, whose linear multiplier is a unit.

Crucially, as a **formal** series f is transcendental over k(T,z). Otherwise clear denominators and remove common powers of z in a polynomial relation to give a nonzero polynomial relation in D,T and f(T,0). Specialize D=d for arbitrarily large integers, avoiding the finitely many zeros of any one nonzero coefficient. The specialized series U=f(T,0) satisfies

    1−U^b−U^c+T(U/θ)^d=0.

This polynomial is irreducible over K(T) as a polynomial in U. It is primitive and linear in T over K[U], since its two coefficients are coprime, and is primitive over K[T] by its constant term in U. Thus its degree d in U for d>b contradicts the fixed degree of the relation.

## 3. The Subspace Theorem forces a curve

Put r=trdeg_k E. Certainly r≥1 since T has positive valuation. We exclude r=3 and r=2. For each m choose a k-basis B_1,…,B_N from the monomials of total degree ≤m in T,x,y, including 1, for their span. Then N≫m^r by choosing r algebraically independent generators. For **any fixed large B** and sufficiently large m we produce at least N/2 independent k-linear forms in these coordinates whose values have valuation ≥Bm.

In fact replace each basis monomial T^i x^j y^l by

    T^i z^{m−j−l} f(T,z)^j.

Its evaluation is z^m times the original. Work modulo (T,z)^L for L=ceil(C_B m), taking C_B min(v(T),v(z))≥B+v(z). For r=3 this jet space has dimension L(L+1)/2=O_B(m²). For r=2 there is a nonzero polynomial relation A(T,x,y)=0 over k. Substitute as above, multiplying by z to the power deg A instead of m, to obtain a series H(T,z) that evaluates to zero. It is a nonzero series by formal transcendence and the invertible rational change of variables. Work modulo H as well. If h is its initial order, the dimension is now

    L(L+1)/2 − (L−h)(L−h+1)/2 = O_B(m)

for L>h. Multiplication by H raises the order of every nonzero series by exactly h. In either case dimension is o(N). The kernel supplies the claimed forms since multiplication by z^m costs only m v(z).

For clarity we use the usual number-field [Subspace Theorem, e.g. Theorem 2.1 here](https://arxiv.org/abs/1902.09109). Normalize absolute values with product formula and local-degree weights divided by [K:Q]. For a fixed finite set S of places including the infinite ones and M independent K-linear forms at each place in M coordinates, S-integral vectors V containing a coordinate 1 and satisfying

    ∏_{s in S} ∏_{i=1}^M |L_{s,i}(V)|_s < Height(V)^(−1)

with unbounded height must lie, apart from bounded height, in finitely many proper K-linear subspaces. This follows with exponent slack by taking epsilon 1/2 there and using log Height(V)=Σ_{s in S} log ||V||_s.

Take S including every place where θ is not a unit. The monomials B_i evaluate to S-integers. Over S, the sum of the positive log sup norms of this vector is ≤C₀md for a constant C₀≥1 independent of m, by the height assumption and T=θ^d. Fix B>12 · [K:Q] · (C₀+1), then fix m as above. Clear the k-linear forms' denominators to coefficients in K[D], of maximum degree p. This leaves their valuations unchanged. Enlarge the actual vector to

    V=(d^l B_i)_{0≤l≤J, 1≤i≤N},     M=(J+1)N,

where J≥3p+1 is fixed. Its coordinates are linearly independent as sequences over K by k-independence and transcendence of D over K. The logarithmic height is at most C₀md+O_J(log d), and is unbounded by the coordinates 1,d. At the given real embedding use the small forms multiplied by D^l for 0≤l≤J−p as fixed K-linear forms on the enlarged vector. They are independent by the same polynomial argument and number at least M/3. Complete to a basis with coordinate forms, using only coordinate forms everywhere else.

At the real embedding each small form has weighted log magnitude ≤−Bmd/[K:Q]+o(d). The other factors cost in total at most M(C₀md+O_J(log d)). Consequently the displayed Subspace Theorem inequality holds on a tail. The resulting fixed K-linear dependence on an infinite subsequence contradicts the diagonal choice from §2, which makes every nonzero polynomial evaluation eventually nonzero. This proves r=1.

## 4. Return to integer spans by specialization

Now E is finite over k(T). Its valuation is discrete, with residue field L finite over k. Indeed on k(T) it is a multiple of order at zero, and the index of value groups and the residue degree are each bounded by [E:k(T)]. Distinct value cosets give linearly independent elements over k(T), and likewise for lifts of independent residues by scaling any supposed relation to minimum valuation zero. Thus the completion identifies with L((π)) for a uniformizer π. One can lift a primitive element of L/k to the unique root reducing to it of its separable minimal polynomial by Newton iteration in the completion. This puts L inside the completion over k, and successive subtraction of leading terms gives the Laurent expansions. The elements T,z,u are algebraic over k(π), since π can be taken in E and has positive valuation.

All three power series in π can be specialized simultaneously at arbitrarily large integers D=d, preserving the positive orders and nonzero leading terms of T,z, the constant term θ of u, and bounded-degree algebraicity. Here are the details to rule out an infinite set of hidden denominators.

For each series a use a separable relation P(π,a)=0 with P polynomial over k, whose derivative in a has finite order e when evaluated. Fix the initial coefficients of a through some order greater than e. For each subsequent order i>e the equation at order i+e determines the coefficient linearly, with multiplier the leading coefficient of the derivative. Indeed terms quadratic in the unknown tail start at order 2i>i+e. Thus all coefficients for all three series belong to a single finitely generated K[D]-subalgebra of L. Include the inverses of the leading derivative coefficients, the inverses of the leading coefficients of T,z and the inverse of one nonzero positive-a-degree coefficient of each relation. Also include all coefficients of the relations. Such a ring specializes to the complex numbers fixing K at every D=d outside a finite set. To see this, express its finitely many generators in powers of a primitive element of L over K(D), and invert a single nonzero polynomial in D clearing all denominators including those of its monic minimal polynomial. For each allowed d choose any complex root of the specialized monic polynomial. This gives the required homomorphism on the larger ring and hence the original one.

The formal equation from §2 holds coefficientwise in π and specializes as well, since T,z,u−θ have positive order and each coefficient uses finitely many terms. For integer d each specialized A_d is exactly the stated finite product. Put x=u/z and y=1/z now in the specialized function field over C. Clearing denominators gives an identity

    θ^(−d) T X_{0:d} + Y_{b:d} (Y_{0:b}−X_{0:b}−X_{0:c}Y_{c:b}) = 0,

where X_i=x−i and Y_i=y+i. At π=0, y has a pole and x/y tends to θ. The series generate together with π a function field of uniformly bounded degree over C(π) by the fixed degrees of the three specialized polynomial relations. Moreover T,z and u, whenever nonconstant, have uniformly bounded degree as maps on its smooth projective curve. For instance [C(π,T):C(T)] is bounded by the degree in π of the relation, and the remaining extension degree is bounded by the degree over C(π). Pole orders show that products and quotients also have bounded degree, so this applies to x,y,T.

The [bounded graph obstruction](dynamical-graph.md) contradicts this identity for large d. Briefly, almost every level y=−k for b≤k<d forces x to be an integer in [0,d−1]. The bounded-degree image in the plane cannot contain d−O(1) lattice points in the d-square unless it is a line. A line with slope θ in x versus y cannot do so either since 0<θ<1.

This completes the proposed proof. The limit θ and the number field are fixed throughout. Allowing b to grow would invalidate this use of fixed linear forms, even if the Archimedean estimates alone remained available.


**Exact controls.** Over 1≤n≤80, 3≤j≤n/2, (b,c) in {(1,1),(2,1),(2,2)}, b+c<d≤min(j,10), I checked the cleared equation against the four binomials and the telescoping differences of §1 in 24,435 cases. The two sporadic tuples above were the only hits. The [row 63 control](../pascal-astra2/construct-pell.md) has cleared residual −6240. For D=0 through 28 I expanded ∏_{i<D}(1+W−iZ)/(1+iR) through total degree seven. For all 120 coefficients W^a Z^b R^c the (a+2b+2c+1)-th forward differences vanished, consistent with §2 by W=w/θ, Z=z/θ, R=z. These checks do not test the Subspace Theorem inference.
