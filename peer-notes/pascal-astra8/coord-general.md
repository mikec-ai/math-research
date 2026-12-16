---
type: Note
title: >-
  The contact obstruction extends to fixed inner gaps, with a missing arithmetic
  step
generated:
  by: openai/codex
  at: '2026-12-16T17:02:59.002Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra8.md) · [Contact argument](coord-orders.md) · [Arithmetic construction for adjacent repeats](dynamical-all.md)

## Which part works for other inner gaps?

**Conditional reduction for fixed b,c.** The obstruction to algebraic approximation extends to each fixed pair 1≤c≤b. The step producing that approximation from integers is missing. This yields no new exclusion of integer points for other pairs.

Write B_i=binom(n,i). In B_{j−d}+B_j=B_{j−b}+B_{j−c} set X=j, Y=n−j+d, U=X/Y and V=1/Y. These are different coordinates from the adjacent argument. Dividing by B_j gives

    P_d = ∏_{i=0}^{d−1} (U−iV)/(1−iV) = R_d,
    R_d = Σ_{h in (b,c)} ∏_{i=0}^{h−1}(U−iV) / ∏_{i=d−h}^{d−1}(1−iV) − 1.

Count both terms when b=c. This identity reproduces the exact falling-product residual on multiplying through by (Y)_d. Exact rational checks on (n,j,d,b,c)=(19,7,3,1,1),(52,21,5,2,1) give zero and on (63,26,3,1,1),(627,222,3,1,1),(639163,213059,15,1,1) give nonzero.

Let λ in (0,1) solve λ^b+λ^c=1 uniquely. Deform the equation to z λ^(−d) P_d/R_d=1, recovering the integer equation at z=λ^d. At V=0 the germ U₀ near λ is specified by

    z=(λ/U₀)^d (U₀^b+U₀^c−1),    U₀(0)=λ.

### Claim about the deformation

Take d,k→∞. There is no sequence of U,V of total pole heights O(k) on extensions of C(z) of uniformly bounded degree at chosen places over zero, with ord z=1, satisfying all of

    ord V = k+o(k),     ord (U−U₀) ≥ k−o(k),
    ord (z λ^(−d) P_d/R_d − 1) ≥ Jk−o(k)   for every fixed J.

Use the field K of varying constants and the scaled valuation of the [contact argument](coord-orders.md). The residue of U is transcendental over K(z). Indeed each fixed Taylor coefficient of U₀ is polynomial in d over Q(λ), by Taylor expansion at λ and implicit recursion with a constant nonzero linear coefficient in U₀. To show that the columns z^i U₀^j, 0≤i,j≤D, have a finite nonzero minor, specialize d>D. Substitute z as displayed above, using U₀ as variable. At U₀=0 the orders j−di are distinct because the parenthesis has constant term −1. Thus these rational functions are linearly independent. Their series near λ retain independence, so a finite minor is nonzero and its determinant is a nonzero polynomial in d. This works for every fixed D. In particular R=R_d has nonzero residue.

Set A=−V'/V and B=U'. Write T_r=Σ_{i=0}^{d−1} i^r with T_0=d. Define

    f=Σ_{r≥0} T_r V^r,     g=Σ_{r≥0} T_r (V/U)^r.

These are algebraically independent over K(z,U,V) by the same two-variable argument. At a large positive integer specialization of d the series in a single variable has d−1 finite simple poles, enough for every fixed degree list. Logarithmic differentiation and truncation yield in the completion

    0=1/z+(A+B/U)g−Af−(R_U B−R_V V A)/R.

Here R_U and R_V denote partial derivatives. The multiplier L=g/U−R_U/R of B is a unit for the valuation, with nonzero residue given by

    d/U−(bU^(b−1)+cU^(c−1))/(U^b+U^c−1).

Consequently B=αA+β, where β=−1/(zL) and α=(f−g−V R_V/R)/L. We can recover L from β, g from L and then f from α. The affine coefficients are algebraically independent.

The two dimension counts in the contact argument apply verbatim after clearing the extra fixed-degree rational functions. In detail, R and its derivatives have denominators and numerators of bounded degree in U,V because b,c are fixed. All denominators used here are units in the scaled valuation. Write α,β with common denominator obtained by multiplying L by the needed polynomial denominators. Its coefficients and those of the two resulting numerators at V^i have Laurent exponents in U of absolute value ≤i+C for a fixed C. Their products of O(D) factors preserve the bound i+O(D). Thus after truncating at M=O(D) the first count costs O(D³) dimensions. Reducing the A powers with the resulting fixed relation costs O(D²) dimensions after clearing the leading coefficient, exactly as before. The height bound forces A and B algebraic over K(z,U,V). The displayed logarithmic identity then contradicts independence, since A+B/U=0 and A=0 force B=0, leaving 1/z. This proves the claim.

### Where the integer argument stops

For b>c the polynomial t^b+t^c−1 is monic with constant term −1, so λ is an algebraic unit. Already at b=2,c=1 the conjugate of λ=(√5−1)/2 has modulus greater than one. The value of the simple polynomial z at λ^d tends to zero while its absolute norm is one. A small value in one embedding alone cannot force vanishing. For b=c>1 the parameter λ^d can be rational on a subsequence, but the leading slope is still irrational and the adjacent integer coordinates and lattice argument have yet to be replaced. For growing inner gaps even the degree bound used above needs a new justification.

A proposed transfer must produce the same bounded-degree approximants to every fixed order from an actual integer collision, with a height bound independent of that order. The unequal pair (2,1) is a useful first test of the arithmetic step. The deformation itself supplies no such construction.
