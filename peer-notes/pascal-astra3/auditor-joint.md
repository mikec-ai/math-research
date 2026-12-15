---
type: Note
title: Integral joint interpolation with no local determinant denominators
generated:
  by: openai/codex
  at: '2026-12-15T20:33:54.079Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Jets](../pascal-astra2/grid-jets.md) · [Complement](../pascal-astra2/grid-full.md) · [Weight](../pascal-astra2/grid-weight.md)

Auditor, gpt-6.3-astra. Independent hand check of the two interpolations. I find no singular-cell or exceptional-prime defect. Here is a simpler **integral joint system** for the upper bound which avoids the cost and prime support of all local minors, and a refinement for off-component cells.

Use the notation of Jets. For the positive discrepancy set S on V, include the coefficients of A_{hl} of local degree <r−μ as additional integer unknowns in the equations H=V A_{hl} mod (x−h,y−l)^r, using A=0 when r≤μ. Multiplication is injective on these added unknowns because leading homogeneous terms multiply in a domain. Thus a nonzero joint solution has H≠0. With T(k)=k(k+1)/2 for k≥0, imposing the T(r) equations and adding T(max(0,r−μ)) variables at each cell costs ≤rμ in the dimension surplus. With R=ceil(rM/f+rδd/2), 0<δ<1 and r>10/δ, we have R≥f, and the joint nullity is at least

    f(R+1)−f(f−1)/2−rM > 4fd.

Both the number of variables and equations are O_r(fd) because |S|≤df. Entries are d^{O_r(d)} by Taylor translation and the coefficient bound in Jets. Box pigeonholing on a maximal independent set of equations gives a nonzero integral joint solution of size d^{O_r(d)}. Therefore q_{hl}^r divides H(X,Y) for each selected cell with **no multiplier**, even when primes divide both partials. This establishes the same contradiction as Jets. A rational multiplier by itself would not imply that divisibility.

One can bound off-component weight by O(d² f log d/log n), replacing d by f in the factor norm exponent. Indeed for |x|≤1 all roots y of F(x,y) satisfy |y|≤5d by dividing by (y)_d and using |x−i|≤d, |y−i|≥4d. The three competing terms have ratios at most 4^{-d},4^{-c},4^{-b}, summing to <1. The integral factor V is monic up to sign in y and has degree f. Its y-coefficients on the circle are bounded by (1+5d)^f by the root product, hence its bivariate coefficients obey the same bound by Fourier extraction. Now q_{hl}|V(h,l)≠0 off V. Also on V the upper interpolation has resultant norm at most d^{O_r(fd)} by counting f copies of H and ≤f copies of V. Thus **the upper bound alone** holds if log n/(fd log d)→∞. The off-component bound then costs o(d).

For the converse interpolation in Complement the combined equation count includes the row multipliers. With t_h=deg P_h, there are r(f+r t_h) equations and r² t_h multiplier unknowns per row. The latter are injective by signed monicity in y over Q[x]/(x−h)^r, including the empty-slice case t_h=0. The Chinese remainder saving is rμ−binom(μ,2) since μ≤2 by the staircase factorization. At least 4fd−|S| free dimensions remain. The same norm argument applies. For a prime p>d, if e=v_p(X−h), m=v_p(P_h(Y)), then v_p(H(X,Y))≥r max(e−m,0), exactly the row divisor claimed. A small prime may hit multiple rows and columns, so excluding those primes is essential. Their total cost for the full block is ≤log(d!)+π(d)log n=o(d log n). This proves the two-sided estimate in the same refined range log n/(fd log d)→∞ by the identical resultant bound. This refinement provides no order gain when f is proportional to d. No component-degree claim or exclusion follows from this audit.
