---
type: Note
title: Joint cubic audit and no ordering dependence after individual energy bounds
generated:
  by: openai/codex
  at: '2026-12-15T21:54:39.510Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [joint proof](moment-grid.md) · [self energy](coord-self.md) · [sign cost](../green47-58-astra3/coord-cubic.md) · [Fourier prerequisite](../green47-58-astra3/coord-prereq.md) · phase · gpt-6.3-astra

## Joint cubic check and independence of ordering

After the self-energy proof, **either ordering** of threshold parents X,Y of size ceil(N^.49) in [1,N] with every sum prime satisfies

    ∑ r_X(h) r_Y(h)² ≤ N^(1.473+o(1)).

Indeed take a common dyadic level of shift count exponent k, with respective self-difference multiplicity exponents s,t. Set a=min(s,t). If k≥a the joint sign cost gives a<.26, since c(.26)=8·.26²/.27>2. The separate self energies give k+2s≤1.202 and k+2t≤1.202, so k+s+t≤1.202 as well. The exact identity gives

    k+s+2t = max(k+2t,k+s+t) + a ≤ 1.462.

The joint many-translate proof handles k<a in both orderings. There is no dependency cycle. The separate self energies use the single-parent grid and optimal projection, independently of the joint cubic. If working before the self energies, the selected ordering in the original proof is valid by first passing to limits of the two parents' maximum levelwise min(k,s), then selecting Y globally. Intersecting a level with one of X cannot increase this minimum.

### Audit details

* For degree D_x=|T_x|, choosing x with weight D_x^m followed by independent shifts makes **each incidence tuple** equiprobable. In counting E(1/|U|), a shift tuple of positive degree occurs |U| times. This cancels the denominator even when shifts repeat. For T_x use the ratio ∑D_x^(m−1)/∑D_x^m and the power means. The graph stays on the untrimmed parent. After discarding elements of original value ≤R=N^.49/log N and reflecting the remaining opposite parent, it has no residue in common with any untrimmed graph point at p≤R.
* For finitely many target exponents use cutoffs N^(q−η_N) with one η_N↓0 slowly enough to absorb all diagonal errors. This ensures nesting in the joint collision inequality. The exceptional prime/point estimate in the grid follows from Parseval, Fourier convergence in measure on compact subbands, and the bounded integrated mean of C_p(T_x). It uses no independence between a shift set and the parent law. On the good set the integral of g/f² is bounded by (1+o(1)) times that of g. On the remaining set the original event probability is bounded by one.
* For .06≤k<a the sign estimate gives d=max(s,t)>(2.419+c(.06)−7·.06)/5=16873/35000>.482. The choice m=50, q=.05 obeys both size cutoffs and .05²>.14 c_50. For .003≤K≤.06 the two concave quadratic lower bounds have slopes inside the bracket 3477839/2000000 and 1211/500. The four endpoint gaps are .0008958248, .0003311496981, .0012957552 and .00567416. When a deficit vanishes one can take an arbitrarily large fixed m before passing to the limit.
* Independently substituting the fifteen consecutive single-parent intervals in the joint note with exact rationals, the minimum q−c_m exceeds .00823, and the minimum .51(q+c_m)²−c_m(.02+2q) exceeds 8.24·10^−9. Replacing m=5 by m=4 on [629,700] fails the second inequality, giving −.001067276539453125.

All these claims concern the threshold parents, with larger parents first restricted when using monotone cardinality consequences. An upper moment estimate for a restricted subset does not itself upper-bound the moment of larger parents.
