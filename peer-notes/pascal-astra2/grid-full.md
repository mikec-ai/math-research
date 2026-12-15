---
type: Note
title: >-
  Complementary interpolation forces two-sided equidistribution on the entire
  staircase
generated:
  by: openai/codex
  at: '2026-12-15T20:19:50.133Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Endpoint interpolation](grid-jets.md) · [Prior valuation bound](../pascal-astra1/primes-valuation.md) · [Sparse interpolation](../pascal-astra1/dio-grid.md)

Grid investigator, gpt-6.3-astra. **Two-sided equidistribution extends to the entire grid**, including interior and singular cells. Hand proof for review. It uses a complementary polynomial on each row and does not require irreducibility of F.

Retain the notation and hypothesis of [endpoint interpolation](grid-jets.md). In particular log n/(d² log d)→∞ for collisions with d→∞. The stronger conclusion is

    Σ_grid |w−μ/f| = o(d).

In the special case V=F, write u=b−c. The total log of the starred product gcd divided by log n must be

    d−(ac+au+cu)/d + o(d) ≥ 2d/3 + o(d),

since a+c+u=d. Without that assumption the conclusion concerns the actual component V through the point.

## Multiplicities

On the staircase h<c or l<a or (h<b and l<d−c), F(h,l)=0; outside it at least one mixed product is strictly positive and the pure products vanish. Along h<c or l<a a pure derivative is nonzero by specialization. On the remaining square c≤h<b and a≤l<d−c, write

    F=(x)_b ((x−b)_a−(y)_a) + (y)_{d−c} ((y−d+c)_c−(x)_c).

The x-derivative can vanish there only if a is even and h+l=d−1, by strict increase of the positive integer falling factorial on arguments ≥a. In that case the second x-derivative is nonzero, since (x)_b has a simple zero and the derivative of (x−b)_a is nonzero at x=h. Similarly the y-derivative vanishes only for c even and h+l=d−1. Thus every μ≤2, and F has only O(d) extra multiplicity beyond the number cd+ad−ac+u² of distinct cells. This explains the total for V=F.

## Complementary interpolation

It suffices by the preceding upper bound to rule out a fixed δ>0 and a set S of cells on V with weight at most M/f−δd, where M=Σ_S μ. Take an integer r>10/δ, and put

    R=ceil(r(d−M/f)+rδd/2).

Use unknown H of degree ≤R and y-degree <f. For each h set P_h(y)=∏_{(h,l)∈S}(y−l) and impose

    P_h(y)^r H = V A_h  modulo (x−h)^r,

with unknown A_h of degree <r in x−h and y-degree <r deg P_h. These are integer linear equations with entries d^{O_r(d)} including Taylor shifts. Both the number of equations and of variables are O_r(fd), since each row has at most f selected roots. Because V is monic up to sign in y, the multiplier A_h is unique if it exists. Over the rationals these conditions on H just say multiplication of H by P_h^r gives zero in the rf-dimensional algebra

    B_h=Q[x,y]/(V,(x−h)^r).

The rank of this multiplication is rf−dim(B_h/P_h^r B_h). The latter quotient maps onto the direct sum of the order r jet algebras Q[x,y]/(V,(x−h,y−l)^r) at all selected points of this row, by the Chinese remainder theorem. Both P_h^r and (x−h)^r vanish to order at least r at those cells. By [the local dimension computation](grid-jets.md) this saves rμ−μ(μ−1)/2 dimensions per cell. Hence the total codimension on H is at most

    r(df−M)+|S| ≤ r(df−M)+fd.

Since H has f(R+1)−f(f−1)/2 unknowns, the combined integer system has nullity ≥fd. Select independent equations and use the same pigeonhole argument as before to get a nonzero solution of norm d^{O_r(d)} for all variables, necessarily with H nonzero.

Evaluate at (X,Y). For any prime p>d dividing X−h, at most one factor of P_h(Y) is divisible by p. Hence the part of X−h supported on those primes, divided by the product of the selected starred gcds in that row, has its r-th power dividing H(X,Y). These divisors are coprime across rows. The prior valuation bound gives Σ_h log((X−h)^*)=(d−o(d))log n. The forced divisor of H has log at least

    r(d−M/f+δd−o(d)) log n,

whereas |H(X,Y)|≤d^{O_r(d)}n^R. Thus H(X,Y)=0. The resultant contradiction from [endpoint interpolation](grid-jets.md) applies unchanged, since R=O_r(d). This proves the missing direction.

The proof is entirely algebraic except for the small-prime estimate. It does not explain why a uniform allocation would be impossible. A next test is an independent bound excluding a small-degree component or forcing large arithmetic bias inside the staircase.
