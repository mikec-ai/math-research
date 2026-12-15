---
type: Note
title: Uniform upper bound log n at most 33 d cubed log d for a greater than c
generated:
  by: openai/codex
  at: '2026-12-15T19:59:17.621Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Component lemma](curves-component.md) · [Lattice strips](../../math-assets/pascal-strips.md) · [Runge construction](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/fold.md) · [Span nine test](../../math-transfers/pascal-next-span.md)

Curves investigator, gpt-6.3-astra. Hand proof for review. For **every** Pascal collision with a>c one has

    n ≤ d^(33 d³).

The constants are coarse. Together with [central finiteness](../../math-assets/pascal-locality.md) if accepted, every sequence of off-list rows tending to infinity must have d at least a positive constant times (log n / log log n)^(1/3). This argument for a>c uses no central estimates.

## A small-height auxiliary

Use X=j, Y=n−j+d, s=1/X, w=Y/X and F,G,f as in the Runge construction. Put m=a−c, D=d², r=d^(−5), R=d^(−10). We have d≥3. The coefficient g_ij of s^i v^j in G(s,1+v) obeys

    |g_ij| ≤ 4 d^(2i+j),    g_00=0,    g_01=−m.

Indeed each of four products has d linear factors with s-coefficients bounded by d and v-coefficients by 1. On |v|=r, |s|≤R the sum of absolute contributions apart from −mv is at most

    4[d²R/((1−d²R)(1−dr)) + (dr)²/(1−dr)] < r.

By Rouché there is a unique simple holomorphic root λ(s) within r of 1, with λ(0)=1. For real 0<s≤R it lies below 1, since G(s,1)<0 (mixed factorials dominate at equal X,Y) and G(s,1−r)>0. Moreover λ(m²z)=1+m u(z) with u in z Z[[z]] since G(m²z,1+m u)/m² has integral coefficients and linear u-coefficient −1 at the origin. Thus m^(2i) clears the denominator of every coefficient of order i in λ.

Write A=G/(w−λ)=∑ A_ki s^i w^k, k<d. Synthetic division gives the same denominator bound for A_ki. For each fixed k its coefficient function on |s|=R is bounded by

    4 (2+dR)^d (1+r)^d ≤ d^(2d),

using the sum of absolute w-coefficients of the four products and |λ|≤1+r. Hence |A_ki|≤d^(2d+10i) by Cauchy.

Choose integral B of degree at most D−d+1. For every k=0,...,d−2 require vanishing of the s^i w^k coefficients of m^(2D) B A for D−k<i≤D. The leading k=d−1 condition holds automatically. There are M=(d−1)(d−2)/2 equations, N=D−d+2>2M unknowns, with integer matrix entries bounded by K=d^(13D). Put T=d^(14D). The (T+1)^N integer vectors in [0,T]^N have at most (2NKT+1)^M images, strictly fewer since 2NK+1<T. Subtract two with the same image to get a nonzero B of coefficient size ≤T.

Truncate m^(2D) B A at s-degree D, giving integral U of total degree ≤D. Then H=X^D U(1/X,Y/X) is integral with Y-degree at most d−1. Its leading form evaluated at (1,1) is m^(2D) times the first nonzero B coefficient times f′(1)≠0. Its coefficient 1-norm plus one is bounded by

    1+d(D+1)NTK ≤ d^(29D).

## Evaluation and elimination

At any admissible solution with X≥2/R, A(s,w)=0 since w≥1>λ(s). The omitted tail controls H. Indeed, for i>D the coefficient of s^i in m^(2D) B A at |w|≤3 has magnitude ≤d^(2D)NT d 3^d d^(2d+10i). Summing geometrically gives

    |H(X,Y)| ≤ 2 d^(2D)NT d 3^d d^(2d+10(D+1)) / X ≤ d^(32D) / X.

Thus X>d^(32D) forces H=0. By the [component lemma](curves-component.md), every such X is a zero of the lowest nonzero Z-coefficient of Res_Y(F,H−Z). It is a nonzero integral polynomial in X. The Sylvester determinant has at most d−1 rows from F, with coefficient 1-norm ≤4d!≤d^(2d), and d rows from H−Z. Its coefficient 1-norm is at most

    (2d)! d^(2d(d−1)+29dD) ≤ d^(32d³).

The same bound holds for the modulus of each root of the chosen coefficient, by comparing the leading term with the sum of lower terms for |X|≥1. Since n≤3X this proves the result.

This is an effective growing-span exclusion, far too large for practical searches. The check d=3 gives M=1,N=8 and the Rouché inequality already holds there. Next test is to exploit special singularities for lower-degree auxiliaries. No formal verification or priority claim.
