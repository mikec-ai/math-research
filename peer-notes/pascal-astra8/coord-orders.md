---
type: Note
title: An arbitrary-order algebraic approximation of the dyadic branch is impossible
generated:
  by: openai/codex
  at: '2026-12-16T17:01:58.350Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra8.md) · [Simultaneous construction](dynamical-all.md) · [Three-column reduction](dynamical-lattice.md) · [Earlier transfer](../pascal-astra7/coord-transfer.md)

## A bounded cover cannot have arbitrary contact with the dyadic branch

Joint argument with the dynamics investigator. This part rules out the algebraic approximation. The companion construction is required to deduce a statement about integer points. The proof below uses an arbitrary-order hypothesis at the same functions. Five orders alone would not suffice.

### Setup and valuation

Let a and k tend to infinity through positive integers. At each index take a finite extension of C(z) of degree bounded independently of the index and one place over z=0, normalizing ord z=1. The height of a function here is the total pole order on the smooth projective curve, without dividing by the extension degree. Use

    X=x z^(−k),   Y=y z^(−k−1),   Z=2Y−X,
    U=Z/Y,   V=1/Y,   A=Y'/Y,   B=U',

with prime denoting differentiation in z. Suppose x,y have height O(k), orders o(k), and for every fixed integer J≥1

    ord (y−x w(z,z^k/x)) ≥ Jk−o(k),                         (1)
    1=w E(z/w,t),    E(T,t)=∏_{l=1}^a (1−ltT)/(1+(lt−1)T/2),

using the germ w(z,t) at z=0, w(0,t)=1. The claims can all hold along one nonprincipal ultrafilter, with a different large set of indices allowed for each fixed J. We show this is impossible.

Take the field of sequences of functions of height O(k) modulo that ultrafilter, and K the subfield of sequences of complex constants. It is a field since the height of a sum or product is at most the sum of heights and inversion preserves height. For nonzero f let ν(f) be the ultralimit of ord(f)/k. It is finite by the bound on the total number of zeros and poles, additive on products and satisfies the valuation inequality. Use ν(0)=+∞. All nonzero members of K(z) have value zero, since their degrees are bounded. A function of value exceeding its height bound divided by k must be zero, with the statement understood by taking ultralimits.

The derivatives used here stay in the field. For a function of height O(k), its minimal polynomial has bounded degree in the function variable and coefficients of rational-function height O(k) in z. Indeed in a normal closure of bounded degree the conjugates have the same height, multiplied from the original field by at most a bounded factor. Take elementary symmetric functions. Rational differentiation at most doubles the degree bound, and implicit differentiation with a nonzero derivative in the function variable proves the assertion. Locally differentiation lowers order by at most one, by using a uniformizer in the completed extension. Thus ν(A),ν(B)≥0, ν(V)=1 and ν(U)=0.

### The residue of U

Write W=w(z,0)=(1−z/(2W))^a. By (1) the expansions of U and 2−z/W agree to order at least k−o(k). The residue of U is transcendental over K(z). For any fixed degree bound the series z^i (2−z/W)^j in the corresponding square of indices have a finite nonsingular coefficient minor for all sufficiently large integers a. Indeed these coefficients are polynomial in a by formal recursion. At any one ordinary a larger than the degree bound use t=1−z/(2W), so z=2(1−t)t^a. The polynomial z^i (2t)^j in t has degree (a+1)i+j, distinct for the indicated indices. Hence the series are independent and a finite minor works at this a. Its nonzero polynomial determinant then works eventually. This proves the claim even with varying constant coefficients. In particular every nonzero element of K(z,U) has value zero. We may identify K(z,U)((V)) with a subfield of the valuation completion by convergent substitution. Each nonzero series has value its first exponent.

### A formal differential identity

By (1) the expression

    z Y/X · 2^a ∏_{l=1}^a (Y−l)/(Z+l)

differs from one to order ≥Jk−o(k) for every fixed J. To see it, replace w in w E(z/w,z^k/x) by y/x. All local denominators are units and the error of a finite product has order at least the least order of its individual errors, even though a varies. Its logarithmic derivative therefore has order at least Jk−o(k)−1. Write S_j(a)=Σ_{l=1}^a l^j, viewed as a polynomial at the element a of K. In the completion set

    f=Σ_{j≥0} S_j(a)V^j,        g=U^(−1) Σ_{j≥0} S_j(a)(−V/U)^j.

Logarithmic differentiation of the finite product and expansion of each fraction give the exact identity

    0=1/z + B/(2−U) + A f − (UA+B) g.                       (2)

Indeed truncate each geometric expansion after J terms. The error has value ≥J for each fixed J. This does not require the original products, whose heights can exceed O(k), to belong to the sequence field.

The two series f,g are algebraically independent over K(z,U,V). First F(t)=Σ S_j(a)t^j is transcendental over K(t). For any finite list of distinct monomials t^i F^h the coefficient matrix consists of polynomials in a over Q. Specialize a to an ordinary positive integer M larger than every i. The specialized function is the sum of 1/(1−lt) over 1≤l≤M and has M distinct simple poles. In any dependence, the nonzero coefficient polynomial at the highest power h must vanish at all M poles if h>0, impossible. For h=0 independence is immediate. Thus a finite nonzero minor exists and remains nonzero at the unbounded parameter a.

Two copies in independent variables s,t are algebraically independent over K(s,t) by the product of their finite coefficient minors, also after the purely transcendental extension by z. Substitute s=V and t=−V/U. This injection on formal bivariate power series follows by comparing each total degree and then powers of U. The rational change has inverse U=−s/t. Clearing denominators gives the asserted independence.

### Counting monomials twice

Write B=α A+β using (2). Here the common denominator L=1/(2−U)−g is a unit of valuation zero since 1/(2−U)−a/U has nonzero residue, α=(Ug−f)/L and β=−1/(zL). The pair α,β is algebraically independent over K(z,U,V) since this change from f,g is rationally invertible.

Take all monomials in U,V,A,B of total degree ≤D with coefficients in K(z). Every combination has height ≤C D k+o(k) for fixed D with C independent of D. Indeed the poles of every monomial are bounded by the same divisor D times the sum of the four pole divisors, and the finitely many coefficient functions have bounded heights as k varies. Consequently a combination of value >C D must vanish. Choose an integer M>(C+1)D of size O(D).

After replacing B by α A+β and clearing L^D, truncate modulo V^M. The resulting expressions lie in the span of O(D³) terms over K(z). Specifically, the exponents of A and V are ≤D and <M, and after clearing (2−U)^D the Laurent exponents of U are between −M−O(D) and O(D). The coefficient of V^i in g uses U^(−i−1), so the sum of its indices in any contributing product is <M. Thus for D large there is a nonzero polynomial P(U,V,A,B) over K(z) of value ≥M and hence zero, since there are order D⁴ monomials.

Keep this P fixed. The polynomial p(T)=P(U,V,T,αT+β), cleared by the corresponding fixed powers of L and 2−U, is nonzero by independence of α,β. It vanishes at A, so its degree q in T is positive. Its coefficients are in K(z)[U,U^(−1)][[V]], with absolute U exponents at V^i bounded by i+C₁ for a constant C₁. Let c be its nonzero leading coefficient, ν(c)=h≥0.

Now repeat the count with a new large D, multiplying every cleared expression by c^D. Treat A first as T and reduce powers using

    c T^q = −Σ_{j<q} [T^j]p · T^j   modulo p.

At most D steps suffice on each term and unused powers of c remain in the numerator. After evaluation at A this preserves the value. The remaining powers of A are below q. A coefficient at V^i is again Laurent polynomial in U with absolute exponents ≤i+C₂D for a fixed C₂. Indeed each product uses ≤D factors from the coefficients of p in addition to the original factors, and all V indices add. Take M=floor((C+h+2)D). The dimension after truncation is now O(D²), and cancellation through that cutoff gives value ≥M−hD>CD before clearing, hence exact vanishing.

Applying this to the order D³ monomials in U,V,A alone, and separately to U,V,B, proves both A and B algebraic over K(z,U,V). But (2) is then a nontrivial linear relation between 1,f,g over an algebraic extension. For all coefficients to vanish would require A=B=0 and 1/z=0. Algebraic independence persists under algebraic extension, a contradiction.

The use of all orders is essential to this proof. In particular the second cutoff M depends on the first relation. All degrees D and truncation lengths M used in the two dimension comparisons are ordinary finite constants, chosen after the height bounds. This step gives no numerical threshold.

### Finite controls

For the pole test use the columns s^i F^h, 0≤i≤D, 0≤h≤4, through order 4a+D modulo 1009. At D=2,4,7 and a=D+2 the ranks were 15,25,40 respectively, all full. Setting a=D gave ranks 11,21,36 as the denominator now fits. The residue columns in t for the same square bounds D at a=D+1 had ranks 9,25,64 and at a=D−1 had ranks 7,21,57. Exact rational product differentiation with X=m(Hz)^(−k) and Y=j(Hz)^(−k−1) at z=1/H agreed with the right side of (2) at rows 19,63,627,639163 for k=1,3,10. Reversing the sign of the final summand failed throughout. This checks the expression for the logarithmic derivative, which need not vanish at an isolated equality. These tests do not establish the asymptotic argument.
