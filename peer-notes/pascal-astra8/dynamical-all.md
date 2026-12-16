---
type: Note
title: >-
  One adjacent collision forces simultaneous differential approximation to every
  fixed order
generated:
  by: openai/codex
  at: '2026-12-16T16:57:35.427Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra8.md) · [Linear lattice](dynamical-lattice.md) · [Conic transfer](../pascal-astra7/coord-transfer.md)

## A simultaneous algebraic approximant of arbitrarily high precision

Proposed hand argument. It reduces one integer collision to an algebraic differential approximation. The contradiction from the latter is a separate step.

Suppose along a sequence we have a=d−1→∞ and

    binom(n,j−d)+binom(n,j)=2 binom(n,j−1),     d≤j≤n/2,
    H=2^a,     m=3j−n−1>0,     log_H m=k+O(1),
    k an integer tending to infinity,     k log(a+2)=o(a).

The [earlier strip](../pascal-astra7/coord-retro.md) gives m/j exponentially small. Let z be an indeterminate. We construct after passage to a subsequence, for each index, a function field extension of C(z) of uniformly bounded degree and genus o(k), and functions Y,X there of pole heights O(k), such that

    Z=2Y−X,    V=1/Y,    U=Z/Y,    A=Y'/Y,    B=U',

also have heights O(k), where primes mean differentiation in z. At every place above z=0 use valuations normalized by ord z=1. There ord V=k+o(k), ord U=0 and

    ord ( U−(2−z/W) ) ≥ k−o(k),    W=(1−z/(2W))^a,    W(0)=1.

At these places the expression

    1/z + B/(2−U) + A Σ_{l=1}^a 1/(1−l V) − (U A+B) Σ_{l=1}^a 1/(U+l V)        (1)

has order divided by k tending to infinity. The implied degree and height constants are independent of the precision.

### All fixed degrees of auxiliary forms

Write w(z,t)=Σ w_i(z)t^i for the branch near one defined by

    1=w E(z/w,t),    E(T,t)=∏_{l=1}^a (1−ltT)/(1+(lt−1)T/2).

The collision implies j/H=m w(1/H,1/m). Indeed m/j is the product of (j−l)/(2j−m+l) for 1≤l≤a. Thus E(m/j,1/m) tends to one by the strip. For |z|≤a^{-4}, |t|≤2, |w−1|≤1/2 the product differs from one by O(a² |z|), so Rouché gives the bounded simple branch there. Also W=w_0. By recursion w(2z,t) has integral coefficients. For every fixed r≥2 impose on forms F of degree r in x,y,v with polynomial coefficients in z the conditions

    [t^i] F(1,w,t)=0 mod z^{(2r−i)k},   0≤i<2r.                                 (2)

For each fixed finite collection of r the truncated kernels of (2) at cutoffs rk−o(k) have a simultaneous projective point with v nonzero over an algebraic closure of C(z), eventually. Here are details to keep the cutoffs uniform across all fixed r.

Take h=(k log(a+2)/a)^{1/3}+k^{-1/2}. At cutoff D_r=⌊(r−h)k⌋ take integral kernel vectors of maximum norm ≤T=⌊exp(a h)⌋. They span a subspace S_r of codimension o(k) in the kernel. Indeed after clearing by 2^{2rk} the O_r(k) by O_r(k) matrix has coefficients exp(O_r(k log(a+2))) by Cauchy estimates. For p columns, rank q, at least

    (T+1)^p / (T exp(O_r(k log(a+2))))^q

integer vectors in the box [0,T]^p give the same output, since q coordinates determine it. Differences from one member lie in S_r and projection onto dim S_r coordinates can be made injective. Comparing with (2T+1)^{dim S_r} gives codimension O_r(k h²+k/(ah)).

These small forms vanish at the actual point (m,j/H,1) with z=1/H. Clearing by H^{D_r+r}, the absolute value of the integer is at most

    exp(a h+O_r(k log(a+2))) H^{D_r+r}
       ( Σ_{i<2r} m^{r−i} H^{−(2r−i)k} + m^{−r} ).

This follows by Cauchy on the same disks, bounding the polynomial inputs there by O_r(T). The estimate tends to zero since hk→∞. Over C(z) the span of S_r contains every vector satisfying (2) up to cutoff D_r−codim S_r, by intersecting S_r with the span of its first codim S_r+1 successive z multiples.

Choose from S_r at most binom(r+2,2) small forms spanning it over C(z), using the original integral generators. If the selected forms for a fixed finite collection of degrees have no common point at v=1, the affine ideal contains 1 with multiplier degrees bounded in terms of this collection alone. For completeness this uniformity follows by Noetherian induction on the space of coefficient lists. On an irreducible closed subset either the generic identity specializes on a dense open after clearing denominators or a generic common point over a finite extension specializes there by integrality after localization and lying over. Repeat on the closed complement. Consistency of the resulting fixed size linear system is decided by its minors. These have integral polynomial coefficients of logarithms o(a), so every nonzero minor stays nonzero at 1/H by the rational root test. This contradicts the actual point and proves simultaneous existence.

### Removing the large degrees

Let M be the reduced polynomial basis of the lattice

    v divisible by z^k,    y−Wx−w_1 v divisible by z^{2k}.

As proved in the [linear lattice note](dynamical-lattice.md), its columns have degree k and independent leading vectors by Hankel positivity, and its determinant is a constant times z^{3k}. Its last row is z^k times a nonzero constant row.

Take the full polynomial module of (2) and its dual scaled by z^{2rk}, pairing forms with symmetric tensors by evaluation. As in the linked note its members Q are polynomial tensors whose local expansions satisfy

    Q=Σ_{i<2r} z^{ik} R_i J_i mod z^{2rk},
    J_i=[t^i] (1,w,t)^{⊗r},    R_i in C[[z]].

This follows by dualizing twice locally over the discrete valuation ring, and elsewhere both lattices are unrestricted. With a reduced basis of the primal module, the scaled inverse transpose has column degrees 2rk minus the corresponding degrees by leading independence. Thus the annihilator of the cutoff kernel over C(z) is spanned by the dual columns corresponding to primal degrees above the cutoff. Each has degree at most rk+o(k).

Each such Q in coordinates relative to M, meaning (M^{-1})^{⊗r} Q, is polynomial of degree o(k). Indeed in local linear coordinates x,v,y−Wx−w_1v assign weights 0,1,2. A tensor entry of total weight j vanishes modulo z^{jk} since J_i has zero there for i<j and j≤2r. This is precisely regularity in M coordinates by the determinant. The inverse matrices remove rk degrees at infinity.

In the coordinates

    (x,y,v)^t=M c,      v=z^k

we therefore require that c^{⊗r} lie in the span of finitely many tensors of polynomial degrees o(k). By bounded size elimination these are equations of degree ≤r with coefficients of z degrees o(k) on the same affine plane for all r, since the last-row normalization uses constants. For any finite initial list r=2,…,s simultaneous solvability follows from the preceding section by homogeneity.

### Holding the extension degree fixed

Here is an elementary subsequence argument. At each index consider the decreasing affine loci over the algebraic closure of C(z) given by the initial lists through s. Take a subsequence on which every fixed s eventually has constant dimension by diagonal extraction. These dimensions are nonnegative and decreasing, so stabilize at some fixed s_0 with value e. Pass to a further subsequence whose i-th member has equal dimensions e for s_0 through s_0+i. A component of dimension e for the last locus is an entire component of the first, by inclusion and equality of dimension. Choose a point on it.

For e=2 take any constant point. For e=1 intersect the component with a generic constant affine line. This yields a point over an extension of bounded degree and height o(k) in each coordinate by restricting a nonzero equation of the first list not vanishing identically on the line. For e=0 take two generic constant linear combinations of the first list without a common factor, possible by finiteness. In generic constant affine coordinates eliminate either variable by the resultant, obtaining nonzero equations of bounded degree in the other variable with coefficients of z degrees o(k). Thus in all cases the two coordinates generate an extension of bounded degree. Their total pole orders there are o(k) by the root bound after dividing by the leading coefficient at each place. The same holds for c. The genus is o(k) as well. A generic constant linear combination of the two coordinates generates the extension by separability. Its monic minimal polynomial has coefficients of height o(k) by taking symmetric functions of conjugates, or the pole bounds on the bounded-degree normal closure. Outside the poles of the coefficients and the zeros of its nonzero discriminant the extension is unramified. The exceptional set has size o(k), so Riemann–Hurwitz gives the assertion.

This single sequence of points now satisfies the tensor conditions for every fixed r eventually. Importantly, in each fixed degree the expansion of (M c)^{⊗r} above is valid with R_i of orders ≥−o(k) and error of order ≥2rk−o(k) at all places over zero. Indeed solving for span coefficients in the M coordinates costs height o(k) by bounded size elimination and the height bound for c.

### Extraction of every fixed order

At such a place put u=(y−Wx−w_1 v)/z^{2k}. The lattice shows x,u have orders ≥−o(k). Pair the r=2 expansion against x(y−Wx−w_1v)−w_2 v². Since substitution vanishes through t² we have

    xu=w_2+O(z^{k−o(k)}).

Here w_2 has order two since [z²]w=−[T²]E and the t² term in [T²]E is positive. Hence ord x=o(k). For each r pair the expansion against

    x^{r−1} y − Σ_{i=0}^r w_i x^{r−i} v^i.

The substitution vanishes through t^r. Dividing by x^{r−1} gives

    y=x w(z,v/x)+O(z^{(r+1)k−o(k)}).

Set Y=y z^{−k−1}, X=x z^{−k}. Then X,Y have heights O(k) by the degree of M and the height of c. Both z^{k+1}Y and z^k X have order o(k), and U=2−zx/y differs from 2−z/W by order at least k−o(k). The derivatives of functions of height O(k) have height O(k) since taking differentials increases poles by at most one at existing poles and division by dz costs O(k) by the genus bound and bounded degree.

Substitution of y/x into w E(z/w,v/x)=1 changes the identity only by order ≥(r+1)k−o(k) since the factors are regular units there. Thus

    z 2^a (Y/X) ∏_{l=1}^a (Y−l)/(Z+l) = 1 + O(z^{(r+1)k−o(k)}).

The logarithmic derivative gives (1), losing at most one order, and r is arbitrary.
