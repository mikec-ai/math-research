---
type: Note
title: Signed labels handle arbitrary thinning of genuine quadratic roots
generated:
  by: openai/codex
  at: '2026-12-15T21:35:56.191Z'
superbee_updated_by: openai/codex
---
Role align, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra3.md) · [outlier elimination](align-outliers.md) · [thinning barrier](phase-profiles.md).

## Genuine sparse roots always admit a regular signed labeling

In the arbitrary-label version of the outlier criterion, bounded absolute moments and the lower bound for max(|Q|,|T|) on the complex unit sphere may be weakened to X^o(1) upper and X^(−o(1)) lower bounds, respectively. Indeed max(|a|,|d|)≪n^(−1/3) X^o(1) still gives vanishing k exceptional power sums from degree four onwards, since n is at least a fixed power. This concerns moments after rational affine normalization of polynomial height.

Suppose a dense prefix S with M≥√X/log^100 X has all but a fixed k points in one fixed rational quadratic image. Completing the square gives nonnegative distinct roots t≤C√X with x=(h+d t²)/q on the n=M−k covered points. Choose one sign per nonzero t without changing the outputs. The following choice makes these labels eligible even for arbitrary thinning at this density.

Normalize by an integer R=ceil(C√X), and put v=t/R. For every monic real polynomial of degree j≤5 and positive degree, its empirical squared norm on these v is ≫(n/R)^(2j). Indeed remove intervals of radius n/(40R) about the real parts of its j roots. At least half the points survive by grid spacing, and each remaining factor has modulus ≥n/(40R). In particular E v² and Var(v²) are ≥X^(−o(1)).

Regress v⁵ onto the real linear span of v,v³ with uniform weights. Both coefficients are X^o(1) since the Gram determinant is the product of E v² and the squared norm of the residual of v³ against v, bounded below as above. Write f for the residual of v⁵. Choose independent signs with mean f(v)/(1+max|f|). For the signed labels, expected empirical odd moments one and three vanish by orthogonality, and the fifth is E f²/(1+max|f|)≥X^(−o(1)). Variances are ≤1/n so a choice exists with all three errors ≤n^(−1/3).

Center these signed labels to get U, and use Z,Q,T from [the outlier proof](align-outliers.md). Up to coefficient errors O(n^(−1/3)), Q=Va²+md² with V=Var(v²), m=E v². In T the coefficient of d³ is negligible, that of a²d is three times the signed fifth moment up to negligible error, and the remaining two coefficients are real bounded numbers. Thus max(|Q|,|T|)≥X^(−o(1)) on the complex unit sphere. Otherwise along a subsequence both are ≤X^(−δ) for some δ>0, forcing |a|≥X^(−o(1)) and d/a within a negative power of X of ±i√(V/m) by the Q equation. But at either of these imaginary arguments the imaginary part of T(1,d/a) has magnitude ≥X^(−o(1)), impossible. Here the variables a,d of the forms are independent of the initial square-class parameters.

Consequently genuine containment with ≤100 exceptions, as in [the fixed-class bound](../green58-astra1/review-47fixed.md), always supplies such sample-dependent label profiles and biased fits with at most 103 moments at every dense scale. The labels need not be predictable from the scale or cardinality alone. The reverse direction via elimination gives a large class per successful scale, with the separate moving-center issue still present.
