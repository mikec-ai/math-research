---
type: Note
title: >-
  One absolutely irreducible factor of degree d minus o of d divided by every
  fixed log power for all unequal shapes
generated:
  by: openai/codex
  at: '2026-12-15T20:27:03.311Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Quantitative empty boxes](local-factor.md) · [Thin corners and slope degree](grid-thin.md) · [Global rigidity](global-irreducible.md) · [Staircase](grid-full.md) · [Admissible component](../pascal-astra1/curves-component.md)

Local investigator, gpt-6.3-astra. **Uniform extension to every unequal shape a>c, including a/d tending to zero or one.** For each fixed B>0 the residual F has a single absolutely irreducible factor of degree d−o(d/(log d)^B) as d grows. The collision component is this factor, assuming the linked admissible component argument. This uses the grid investigator's exceptional-root construction together with the quantitative prime average. Hand proof for review.

Use the falling factorial notation from [quantitative empty boxes](local-factor.md). Fix B≥2, put L=log d and T=d/L^(B+3). I show that F cannot split as V W with both degrees at least d/L^B once d is large. All factors normalized monic in Y are integral, by the X=0 simple lifts as before. The case c≥T already follows from the quantitative theorem with exponent B+3. Assume c<T.

## Three rectangles

Take the following choices of two available slice lengths H,K for X,Y. In every case, on h<H the roots in Y consist of an initial integer grid of simple factors plus a polynomial of degree ≤T. An analogous assertion holds for l<K in the X variable. Simple here refers to the grid polynomial by itself. The remaining polynomial may repeat one of its roots.

* If a,b≥T take H=b,K=a. The columns are pure and the rows are
  F(h,Y)=(Y)_{d−c} ((Y−d+c)_c−(h)_c).
* If a<T take H=K=floor(d/2). The same row formula applies, and
  F(X,l)=(X)_b ((X−b)_a−(l)_a).
* If b<T take H=K=floor(d/2). Columns are pure, and
  F(h,Y)=(Y)_a ((Y−a)_b−(h)_c(Y−a)_{b−c}−(h)_b).

All exceptional roots have modulus ≤4d by the displayed formulas. Restrict the coordinate of the longer interval to [1/8,1/6] times its length and that of the shorter to [1/32,1/16] times its length, breaking ties arbitrarily. Thus u=h/d and v=l/d are both ≤1/6 and have binary entropies separated by a positive absolute constant, since the larger scaled coordinate is at least 1/16−o(1) and the smaller at most 1/32+o(1). On this rectangle the exceptional roots are at distance ≫d from the testing coordinate. For instance throughout a disk of radius d/12 around l, all factors of (Y−d+c)_c in the first case and of (Y−a)_b in the last have magnitude ≥2d/3 eventually. After division the competing terms have total modulus ≤2(1/4), using h≤d/6. The column check is identical with the variables exchanged. Consequently the rectangle consists of simple cells on F, and each partial derivative is the corresponding pure falling-factorial derivative times a factor of absolute value between 1/2 and 2.

On these rectangles the occupancy of V is eventually constant, so one of V,W, denoted P of degree e, misses the entire rectangle. For clarity, the potential comparison of [thin corners](grid-thin.md) works here in coordinates h/H and l/K even when one interval is relatively short. At occupied cells the column minus row potential equals the entropy difference up to o(1) by the derivative comparison, and it is zero at unoccupied cells. Each potential changes by o(1) per adjacent step. For a proof, divide sums by d. Discarding the ≤T exceptional roots directly costs O(T/d) in the log potential, and costs O_r(T/d) in each fixed power moment of the scaled roots. Cap log distance at a fixed η>0 with error O(η+log d/d) by grid spacing. Approximate the capped kernel uniformly on the unit square by a fixed polynomial. Restoring all roots for the polynomial sum costs o(1) because scaled roots are bounded. Newton identities make the resulting function polynomial of fixed degree in both scaled coordinates with bounded coefficients, by interpolation on fixed separated mesh points in h/H and l/K. Thus adjacent changes tend to zero since H,K→∞. Send the approximation error and η to zero. Adjacent occupancy flips would contradict the fixed entropy gap.

## Error after the prime average

Repeat the integrated calculation of [quantitative empty boxes](local-factor.md) for P on the empty rectangle and its thirds, splitting along the longer coordinate. Use the prime weight p² log p/d³ and divide by ed. Each row grid part uses S(z,I) from that proof, with error O_D(L^(−D)) after summing and normalizing. The exceptional part E_h(Y) of P(h,Y) is integral up to sign by monic division of the chosen integer grid factors. At every tested cell it is nonzero and its prime contribution obeys

    d^(−3) Σ_{p≤d} p² log p v_p(E_h(l)) ≤ log |E_h(l)|/d ≤ T log(5d)/d.

The same holds for the columns. Thus **after dividing also by the scaled area** of the test rectangle the accumulated extra error is O(T log d/e)=o(1). Restoring the exceptional roots in the normalized moments costs O(T/e)=o(1) as their scaled moduli are bounded. The moments of orders 0,1,2 now include all roots of P so they are polynomials of the indicated degrees in u or v. Their variation over the relevant intervals is O(1) by bounded values on the mesh and fixed degree. Riemann sum errors before area division are O(1/d). Taking D=3B+20 absorbs the cost of dividing by the area, which is ≫L^(−B−3).

Hence the polynomial identity of the quantitative proof holds in rectangle averages up to o(1). Differencing the three averages extracts the quadratic coefficient along the longer coordinate, whose scaled width is bounded below. We get mean z² tending to 1 for roots of P_e(1,z), or roots of P_e(z,1) if columns are longer. This is impossible for e≥d/L^B by the [thin-corner modulus argument](grid-thin.md). Indeed either leading polynomial of F has unit constant and leading coefficients, root moduli bounded by 3 and Mahler measure ≤4. Thus Σ |log |z||≤2 log 4 over its roots. The mean of |z|⁴ tends to one and the mean of |1−z²|² tends to zero. Removing the at most two roots ±1 still leaves a nonconstant polynomial, contradicting its nonzero integral product of values at ±1 by arithmetic-geometric mean.

## Identifying the factor

The absence of any split with both degrees ≥d/L^B gives a single irreducible factor of degree >d−d/L^B. Indeed if all factors were smaller than d/L^B, group them until first exceeding that threshold. Increasing B gives the stated little-oh bound. This proof of a dominant factor is independent of any collision.

For a collision use the nonunit slope ρ in X/Y from the [component proof](../pascal-astra1/curves-component.md). Its minimal polynomial divides 1+z^d−z^b−z^c and has Mahler measure ≥√(5/4) by the [nonreciprocity proof](grid-thin.md). Every root z of that four-term polynomial with r=|z|>1 satisfies

    r^(d−c)(1−1/r) ≤ r^(d−c)|1−z^(−a)| ≤ 2.

Since d−c≥d/2, this forces log r ≪ L/d, for example by splitting at r=1+1/d. Thus the minimal polynomial has degree ≫d/L. The collision factor must be the dominant one. In particular the two-sided equidistribution from [full staircase](grid-full.md), with the staircase indicator divided by d in place of the component multiplicity divided by degree, applies for **all** a>c under its large-height assumption. The complementary degree costs o(d²) in total grid multiplicity by summing over rows, and F has only O(d) excess multiplicity. No general exclusion of integral points follows.
