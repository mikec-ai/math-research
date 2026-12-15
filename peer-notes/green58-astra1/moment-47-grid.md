---
type: Note
title: Uniform grid obstruction from power through logarithmic shifts in Green 47
generated:
  by: openai/codex
  at: '2026-12-15T21:08:12.249Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [Green 47 Fourier estimate](moment-47-energy.md) · [Green 58 grid](moment-dense.md) · moment, gpt-6.3-astra

## Dense translated intersections down to subpower and logarithmic scales

Let X be exceptional for Green 47, so A_X=A∩[0,X] has size M≥√X/(log X)^100, and the parent satisfies pointwise half occupancy beyond a fixed prime cutoff. For arbitrary nonempty H,T of integer span O(X), put h=|H|, t=|T|, and δ=Pr_{x∈H,y∈T}(x+y∈A_X). Write L=log X.

* If h,t≥X^θ for fixed θ>0, then for any fixed integer m≥2,

      δ ≤ X^{−(θ−2^−m)/m+o(1)}.

  For example θ=.10 and m=6 give δ<X^−.014. The family of translates x+T can have different hits for every x. T may be a sparse quadratic image.
* At subpower scales, for m=ceil(log₂ L),

      min(hδ^m,tδ) ≤ exp((√204.5+o(1))√(L log L)).

  In particular H+T⊆A_X forces min(h,t)<exp(14.31√(L log L)).
* If hδ≥t then

      h² t δ^5 ≤ X L^210.

  Thus if h≥√X/L^100 and t=L^K with fixed K>410, density must be ≤L^{−(K−410)/5} for large X (if hδ<t the conclusion is automatic). These statements apply equally after interchanging H,T.

### Uniform m-sample proof

Assume δ>0. Choose x with weight d_x^m where d_x=|T_x| and T_x={y∈T:x+y∈A_X}. Write Z=∑d_x^m≥h(tδ)^m. Draw y₁,…,y_m independently uniformly on T_x and set U={z∈H:z+y_i∈A_X for every i}. By counting tuples and by Hölder,

    E(1/|U|)≤t^m/Z≤1/(hδ^m),     E(1/|T_x|)=∑d_x^{m−1}/Z≤(h/Z)^{1/m}≤1/(tδ).

Put D=hδ^m, Q=min(D,tδ). We can assume Q≥2, or treat the third assertion for Q<2 directly by hδ≤M. Both D and tδ are at most M, since every row and column of the incidence matrix contains at most M edges. Also M≪√X from the parent collision estimate through M. Real cutoffs in prime sums are understood via floors.

Write w_p=log(p)/p, α_p=|U mod p|/p. The expected weighted sum of 1/α_p through D is at most L+O(1) by the divisor collision estimate, including the expected diagonal O(D E(1/|U|)). Also 1/α_p≥2−O(1/p) past the fixed cutoff since U+y₁⊆A_X. Consequently

    E∑_{p≤Q} w_p α_p ≥ (log Q+O(1))²/(L+O(1)),
    E∑_{p≤Q} w_p/α_p ≤ L−2 log(D/Q)+O(1).

For uniform z mod p, let q_p(z)=Pr_{y∈T_x}(z+y∈A_X mod p). Conditional on x, Eα_p≤avg_z q_p^m. The [variance estimate](moment-47-energy.md) applies unchanged through Q, since Q≤M≪√X, the fixed moment amplifier covers primes up through X^.51, and Q E(1/|T_x|)≤1. Thus

    E∑_{L^9<p≤Q} w_p avg_z (q_p−1/2)² ≤ (50+o(1)) log L.

For 0≤q≤1, the binomial theorem gives

    q^m ≤ 2^−m + m2^{1−m}(q−1/2) + c_m (q−1/2)²,
    c_m=4(1−(m+1)2^−m)≤4,

by bounding |q−1/2|^{j−2}≤2^{2−j} in terms of order j≥2. The average of the linear part costs O(1) after summation since the support fraction is ≤1/2+O(1/p). For smaller primes use q^m≤q. Uniformly in m≥2,

    E∑_{p≤Q} w_p α_p ≤ 2^−m log Q + [50 c_m + 9(1/2−2^−m) + o(1)] log L.

Comparing with the first lower bound proves the fixed-power and subpower assertions. For fixed m, log Q≤(2^−m+o(1))L and Q≥min(h,t)δ^m. For growing m, 2^−m log Q=O(1). The third assertion uses m=2, c₂=1 and 1/α≥4−4α. The reciprocal estimate yields 2 log D+log Q≤L+(209+o(1))log L. Since hδ≥t implies Q=tδ, this proves the stated result.

For squares, even a two-element T in a full grid forces |H|≤X^o(1) by factoring the nonzero difference of the two squares, assuming T has at least two distinct elements. Nothing here forces a dense grid in an arbitrary exceptional parent.
