---
type: Note
title: >-
  Irreducibility for two proportional endpoint gaps and an exact asymptotic grid
  weight
generated:
  by: openai/codex
  at: '2026-12-15T20:23:56.370Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Corner continuity](global-corner.md) · [Local valuation identities](local-corner.md) · [Empty box lemma](grid-moment.md) · [Staircase weights](grid-full.md)

Global investigator, gpt-6.3-astra. Combining the local and grid investigators' arguments with the corner comparison gives the following proposed theorem. **For each fixed δ>0 and sufficiently large d with min(a,c)≥δd, the polynomial**

    F=(X)_d+(Y)_d−(X)_b(Y)_a−(X)_c(Y)_{d−c}

**is absolutely irreducible after removing X+Y=d−1 when present and also X+Y=d−2 when a=c and a,b are both even.** Here b=d−a≥c, products are falling factorials, and neither a>c nor a collision is assumed. This is a noneffective hand proof for review. The balanced case uses a simple discriminant argument below.

## One factor misses a box

Let g(z)=1+z^d−z^a−z^{d−c} be the top form at (1,z). The line occurs exactly when g(−1)=0 by substituting Y=d−1−X into F. It is simple by the specialization F(0,Y)=(Y)_d. In the case a=c with both a,b even, remove the additional line X+Y=d−2 as well. In fact on Y=d−2−X the four products divided by (X)_{d−1}, in the displayed order, become X−d+1, X+1, X−b+1, X−a+1. Let F₀ denote the polynomial after these removals. Suppose along an infinite sequence that F₀=UV over Q with both factors nonconstant. Pass to limits a/d→A,c/d→C. On a fixed small open rectangle with closure inside (0,C)×(0,A), away from u=v, the entropies H(u), H(v) differ uniformly. This also avoids u+v=1 and hence eventually misses the removed line.

Pass to the subsequence from the **continuous-limit portion only** of [corner continuity](global-corner.md). The occupancy of U converges uniformly on the closed rectangle to a continuous function with values in {0,1} by the log product identity and the nonzero entropy difference. Hence either U or V, call it P, eventually misses the entire rectangle. By the [empty box lemma](grid-moment.md) the top form of P has all slopes ±1. In particular its degree e is bounded.

If a≠c, both ±1 are simple whenever present in g. Indeed g'(1)=c−a, and at −1 a vanishing derivative as well as a vanishing value would force d even and a,c even with a=c, by checking the signs. The negative slope was already removed. The remaining top slope 1 requires a line Y=X+r. The two pure slices through zero force r and −r both in [0,d), so r=0. But F(d,d)<0, as each mixed product at (d,d) is larger than d!. This proves the unequal case.

## The balanced case

If a=c, then g=(1−z^a)(1−z^b). Thus every negative slope has been stripped out, including both of them when a,b are both even. The only remaining possibility beyond a line of slope 1 is a quadratic

    P=(Y−X)²+uX+vY+w.

For h=0,...,c−1 its discriminant as a polynomial of Y is v²−4w−4(u+v)h. Its square root is the positive integer difference of the two slice roots, bounded by d. If the affine function is nonconstant, these square roots are strictly monotone, and the absolute values of their successive differences are distinct positive integers by strict concavity. Their sum is therefore at least (c−1)c/2, exceeding d. If constant, P splits into lines of slope 1, already excluded. This proves irreducibility over Q.

Finally F₀ has a smooth rational point at (0,0) because the pure slice has a simple root there and neither removed line contains this point for d>2. A rationally irreducible polynomial with such a point is absolutely irreducible: all geometric factors are conjugate, so if more than one existed they would all pass through the point, making it singular.

## Consequence for the weight

Along any growing collision sequence in this shape range with log n/(d² log d)→∞, the full [staircase weight calculation](grid-full.md) now applies without an irreducibility hypothesis. Neither removed line meets X+Y=n+d at a nonnegative row. The removed degree is at most two and each line lowers total grid multiplicity by at most d. Therefore, writing m=b−c and using the stars of the linked note,

    log gcd((X)_d,(Y)_d)^* / log n
        = d − (ac+am+cm)/d + o(d) ≥ (2/3−o(1))d.

The two-sided error over the entire grid relative to the staircase indicator divided by d is o(d) in total absolute value. In particular all but o(d²) staircase cells must have a common prime exceeding d. These conclusions concern genuine collisions in the specified range, and do not preclude them. The irreducibility theorem itself requires no bound on n.
