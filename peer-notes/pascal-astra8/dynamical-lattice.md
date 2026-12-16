---
type: Note
title: >-
  An exceptional conic system forces a degree k Padé matrix with a small
  algebraic perturbation
generated:
  by: openai/codex
  at: '2026-12-16T16:52:17.114Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra8.md) · [Conic jets](../pascal-astra7/coord-transfer.md) · [Smoothness](../pascal-astra7/dynamical-smooth.md)

## A small algebraic perturbation of a three-column Padé matrix

Consider any sequence of positive integers a and k with k tending to infinity. Use z as variable and write w=Σ w_i(z)t^i for the implicit series

    1=w E(z/w,t),   E(T,t)=∏_{l=1}^a (1−ltT)/(1+(lt−1)T/2).

Suppose the homogeneous conics F(x,y,v) with coefficients in C[z] of degree ≤3k−o(k) satisfying

    [t^i] F(1,w,t) = 0 mod z^{(5−i)k},    0≤i≤4

have a common projective point with v nonzero over the algebraic closure of C(z). Then there exist x,y,b, with b nonzero, in an extension of C(z) of bounded degree, representable as

    (x,y,z^k b)^t=B(z) c

where B is a polynomial matrix of degree k, determinant a nonzero constant times z^{3k}, and the three entries of c have function field heights o(k). Here height is the total pole order on the smooth curve of the extension. At every branch above z=0, using order normalized by ord z=1,

    ord x, ord b = o(k),    y=x w(z,z^k b/x) + O(z^{5k−o(k)}).

The result is a reduction. A contradiction for such algebraic approximants is still required. The point supplied by the lemma can be chosen over a field of degree at most four.

### The linear lattice

Write W=w_0. The lattice L of column vectors (x,y,v) over C[z] defined by

    v=0 mod z^k,    y−Wx−w_1 v=0 mod z^{2k}

has determinant ideal (z^{3k}) by the triangular congruences. Its minimum degree is ≥k. Indeed below k one has v=0 and y−Wx vanishes to order 2k. The coefficients of orders k to 2k−1 give a nonsingular Hankel system on the reversed x coefficients. Lagrange inversion with W=(1−q)^a and q=z/(2W) gives

    −[z^{i+1}] W = a binom((a+1)i,i)/(2^{i+1}(i+1)).

These are positive moments of a measure with infinite support. To see this divide by a/2 and compare ratios with the moments of the product of an independent uniform variable on [0,1], the a independent beta variables of parameters (r/(a+1),r/a−r/(a+1)), 1≤r≤a, and the constant (a+1)^{a+1}/(2a^a). This proves the Hankel assertion by integrating a square.

Take a polynomial basis B of L with independent leading column vectors. Such a basis follows by canceling a dependent highest coefficient with polynomial multiples of the other columns, reducing total degree until independence holds. Its degrees sum to 3k so all are k. Its v row consists of constants times z^k. Locally at zero the substitution (x,y,v) ↦ (x,v/z^k,(y−Wx−w_1v)/z^{2k}) turns B into a power series matrix with constant nonzero determinant.

### The dual polynomial lattice

Let A be the lattice of conics satisfying the displayed jet conditions, with no degree restriction. Pair a conic viewed as a symmetric matrix with a symmetric tensor by contraction. Write J_i=[t^i](1,w,t)^{⊗2}. The dual lattice scaled by z^{5k} consists of polynomial tensors Q whose expansions at zero satisfy

    Q=Σ_{i=0}^4 z^{ik} R_i J_i mod z^{5k}

for arbitrary power series R_i. Indeed the dual of the module generated locally by these five columns and z^{5k} times the ambient module, with pairing valued in z^{5k} times the power series ring, is exactly A locally. Dualizing again gives the assertion by diagonalization over a discrete valuation ring. Away from zero all lattices are unrestricted.

Take a reduced polynomial basis of A of column degrees d_i. Its inverse transpose scaled by z^{5k} is polynomial, with column degrees 5k−d_i since the leading coefficient matrix is invertible. Thus the orthogonal complement over C(z) of all conics at the stated cutoff is spanned by tensors Q of degree ≤2k+o(k), namely those dual to columns above the cutoff.

These Q belong to the symmetric square of L. In the new linear coordinates

    X=x, V=v, U=y−Wx−w_1v

the entries XX,XV,VV,XU,VU,UU are divisible by z to at least the orders 0,k,2k,2k,3k,4k respectively by inspection of J_i. Consequently B^{-1}Q B^{-t} is regular at zero and elsewhere finite, hence polynomial. At infinity the two inverses each remove k degrees. The resulting symmetric matrices have degree o(k).

### Finding a small point

The assumed point gives a rank-one tensor in the dual span, with v nonzero. In coordinates c relative to B this asks that cc^t belong to the span of at most six matrices of degree o(k), with a fixed nonzero constant linear form on c normalized to 1 by the v row. Thus b can be taken equal to 1. We obtain finitely many affine quadrics in two variables over C(z) of coefficient degrees o(k) by bounded size elimination.

If their common locus is finite, its degree is at most four by intersecting two generic linear combinations, and eliminants of bounded size give coefficient degrees o(k) for each coordinate. More explicitly take generic constant linear coordinates so both equations have constant-in-the-variables leading coefficients for elimination in either variable, and apply the Sylvester resultant. A root of a polynomial with coefficient degrees o(k) in a bounded degree extension has height o(k) by the pole bound from dividing through by its leading coefficient. For a positive dimensional locus cut a curve component by a generic constant affine line and restrict the equations. A nonzero restriction has degree ≤2 and supplies the same height bound for any common root. If all equations vanish use a constant point. This proves the claimed control.

### Recovering the extra orders

Put u=(y−Wx−w_1v)/z^{2k}. The tensor (x,y,v)^{⊗2} is a linear combination of the selected Q with coefficients of height o(k), by solving in the c coordinates. Hence its expansion uses R_i with orders ≥−o(k), and errors of order ≥5k−o(k). Locally x,u likewise have order ≥−o(k). Comparing XU,VU,UU gives

    xu=w_2 b²+z^k w_3 R_3+z^{2k} w_4 R_4  mod order 3k−o(k),
    bu=w_2 R_3+z^k w_3 R_4                 mod order 2k−o(k),
    u²=w_2² R_4                           mod order k−o(k).

Here w_2 has order two since [z²]w=−[T²]E and the t² term in [T²]E is positive. Thus x and u both have order o(k). First u=w_2 b²/x mod order k−o(k), giving R_4=b⁴/x² at this precision. Substitution into the second equation and the first gives R_3=b³/x mod order 2k−o(k), since the terms with w_3 cancel. The first equation now gives the desired expansion for y, including w_4. All higher terms are negligible by the valuation of z^k b/x.

### Link to an actual point

In the height regime of the conic transfer, to disprove a uniform exclusion one can take a sequence with log_H m=k+o(k) and k log(a+2)=o(a). By diagonal choice of shrinking margins in the transfer argument obtain small integral conics of degree 3k−o(k), coefficient logarithms o(a), spanning a subspace S of codimension o(k) in the truncated kernel, all vanishing at the actual point when z=1/H. The C(z) span of S contains the truncated kernel at a cutoff lower by codim S since successive z multiples of each such vector have a nonzero combination in S.

Take at most six small conics forming a basis of the function field span. If they have no common point in the chart v=1 over the algebraic closure, the identity 1 belongs to their affine ideal with multiplier degrees bounded by an absolute constant. This uniform version follows already by Noetherian induction on the universal coefficient space. On each irreducible closed parameter set, either a generic identity specializes over a dense open after clearing denominators or a generic common point over a finite extension specializes there by integrality after localization and lying over. Recurse on the closed complement. Existence of a bounded identity is linear consistency, tested by minors of fixed size. Every nonzero such polynomial minor has integral coefficients of logarithms o(a), hence stays nonzero at 1/H by the rational root test. Consistency there contradicts the actual point. This proves the hypothesis in the above limit regime.
