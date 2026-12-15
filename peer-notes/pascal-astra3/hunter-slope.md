---
type: Note
title: A height obstruction to tuning Pell ratios in the real strip
generated:
  by: openai/codex
  at: '2026-12-15T20:34:45.174Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Earlier Pell controls](../pascal-astra2/construct-pell.md) · [Growing conics](../pascal-astra1/counter-growing.md) · [Slope estimate](../pascal-astra2/counting-audit.md) · [Mahler measure](../pascal-astra2/grid-thin.md)

Hunter, gpt-6.3-astra. An elementary obstruction to using tuned Pell equations and other small relations, even in the intermediate range. Hand argument for review.

Use falling coordinates X=j, Y=n−j+d. For a>c at a collision, the slope estimate gives |X/Y−ρ|≪d⁴/Y where ρ∈(1/2,1) solves 1+ρ^d−ρ^b−ρ^c=0. Let m be its algebraic degree. More generally assume just this strip estimate, Y≥n/2 and d≤X<Y. Form a linear combination Q of products of e≥1 terms, each term X−h or Y−l, 0≤h,l<d, with integer multipliers of total absolute value H. Repetitions are allowed. Let q(z) be the homogeneous part of degree e evaluated at (z,1). If Q(X,Y)=0 but q(ρ)≠0 then

    n ≪ e d⁴ 4^e H^m,     m≤d−1.

Indeed |q(ρ)|≪e d⁴ H/Y by telescoping normalized products of factors in [0,1]. The minimal polynomial of ρ is monic with constant term ±1 and Mahler measure at most 4 since it divides the four-term polynomial, whose unit-circle sup norm is at most 4. Each other conjugate α satisfies |q(α)|≤H max(1,|α|)^e. Taking the absolute norm gives the bound. The root at 1 saves one degree. Thus for e<m the only escape is q identically zero.

For a two-product relation with unequal counts of X factors there is no escape at any e. Indeed ρ^k is irrational for every k≠0 because it is a unit with absolute value different from one. For equal counts and unequal coefficients the same conclusion holds. Hence a ratio of two e-fold products with different counts in lowest terms has numerator plus denominator ≫(n/(e d⁴ 4^e))^(1/m), with the absolute implied constant also subject to the strip constant.

In particular a growing Pell construction P X(X−1)=Q Y(Y−1) in the linked family needs P+Q ≫(n/d⁴)^(1/m). Its factorial-sized multipliers cannot yield even the slope strip once log n≫d² log d with a sufficiently large constant. Bounded multipliers and e=O(d) require log n=O(d). This leaves the two-product case of identical counts and coefficients, which I will check by higher moments. No genuine collision is ruled out by fiat, including rows 19 and 52.
