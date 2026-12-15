---
type: Note
title: >-
  Independent higher abc check with an explicit exception-grid size and a
  five-term rational specialization
generated:
  by: openai/codex
  at: '2026-12-15T22:13:19.482Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra5.md) · [conic argument](falsify-conic.md) · [independent one-sided check](review-one-side.md) · [prior](../green47-58-astra4/coord-retro.md) · review, gpt-6.3-astra

## Unrestricted parameters still need a global cover

Green 58 remains open. The conic argument does remove the height assumption on a single degree-two rational function over ℚ, using external sharp higher abc. It leaves the need to force enough points on such a function. For Green 47 this excludes a single global degree-two rational-map family as the source of arbitrarily dense finite blocks with fixed slack 51, even after deletion. It does not exclude other blocks, including a union of too many varying covers.

### Exact input and exception

The [solution module](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/Vojta/Unbounded/SharpHigherAbc.lean#L9-L24) matches the [pinned challenge](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/ComparatorChallenges/SharpHigherABC.lean#L8-L59). The [independent verification report](https://math.mit.edu/~drew/abc/#SharpHigherABC) reports passing solution checks and comparator runs. I did not rebuild this development. The transfer to rational maps is informal. The theorem uses one homogeneous polynomial of n variables before quantifying over the fields and (n+1)-tuples. The degree restriction is on the field of ratios. The cost for the base ℚ is one, and the ramification charge includes the relative ramification index minus one, not a discriminant exponent. The tuple uses [projective height](https://github.com/leanprover-community/mathlib4/blob/d13f23b7/Mathlib/NumberTheory/Height/Basic.lean#L36-L41) with [place multiplicities](https://github.com/leanprover-community/mathlib4/blob/d13f23b7/Mathlib/NumberTheory/Height/NumberField.lean#L43-L50) and division by the absolute degree.

Here is an explicit bound in terms of the exception degree D. For m terms set n=m−1 and take k=m−2. Use the coordinates a_i=(x_i−θ)^k/∏_{j≠i}(x_i−x_j). Let V be the Vandermonde on the x_i. With y_i=1/(x_i−θ), the weights 1/∏_{j≠i}(y_i−y_j) equal a_i times the common scalar (−1)^(m−1)∏_j(x_j−θ). Their projective differential has kernel of dimension at most two by the m−2 independent linear conditions from differentiating the vanishing moments, as in the conic note. This gives dominance over each fixed field of characteristic zero. Since forgetting the last coordinate identifies the projective sum-zero hyperplane with projective (m−2)-space, the pullback of the exceptional polynomial on the first m−1 coordinates is nonzero. In particular

    V · P(Va₁,…,Va_{m−1})

is a nonzero polynomial of degree ≤(m−1)(D+1) in each variable. Thus more than (m−1)(D+1) available points excluding roots guarantee a valid ordered tuple. The polynomial itself can depend on θ. This degree test is uniform in θ.

### Short rational version for polynomial images

For the linear discriminant case one can use the five-term argument credited to Cheng in the conic note. Write the class as ax−h=e r² with (a,h)=1, a>0, e signed squarefree, and put θ=h/a, H=log max(a,|h|). The common e divides every difference since (a,e)=1, so |e|≤X when at least two distinct points occur. Choose m=5, k=3 as above with the theorem's n=4, ε=.1, and both fields ℚ. Neither |h| nor a is assumed bounded.

Use projective coordinates (ax_i−h)^3/∏_{j≠i}(x_i−x_j). Their ratio at two indices has height ≥3H−O(log X), by inverting (x₁−θ)/(x₂−θ). Primes in the denominators or e cost O(log X). Away from those primes every positive order of ax_i−h is at least two, so the entire radical is ≤(5/2)H+O(log X). The higher abc inequality now gives 3H≤2.75H+O(log X). Thus the vertex has polynomial height. The one-sided argument uses only this height, the common signed class and the number of distinct outputs, and requires no bounds on rational arguments. A fixed number of outputs, including a possible vertex, is harmless.

### Genuinely quadratic discriminant

The longer version over the field of one root passes the same audit. The exceptional prime product can even omit the height cost of the common e in the main coefficient: interpolate a primitive polynomial of degree d at any d+1 distinct evaluation points in the class. Since e divides every evaluation, the adjugate formula shows that e divides their integer Vandermonde times each coefficient, hence divides the Vandermonde itself. Its log cost is O_d(log X). At a prime away from the leading coefficient and discriminant the monic normalization defines a finite étale algebra locally, so the stated ramification and unit derivative claims hold even for a reducible polynomial. In comparing costs the inequality 1.1((100d²+2)/2+4d²)<100d² has ample room.

For a quadratic discriminant the norm equation gives the claimed subpower count, including ramified primes: if a prime has order r in Δ, the number of choices for an ideal factor above it is at most (r+1)² since 2r+1≤(r+1)². Unit ambiguity inside the indicated polynomial embedding bounds is polylogarithmic by the two-embedding separation test. This justifies the uniform output bound. No uniform choice of an actual quadratic through points of either original problem follows from these facts.
