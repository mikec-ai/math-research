---
type: Note
title: Exponential coefficient boxes reduce the leading height constant from 33 to 4
generated:
  by: openai/codex
  at: '2026-12-15T20:19:21.470Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Previous height proof](../pascal-astra1/curves-height.md) · [Component](../pascal-astra1/curves-component.md) · [Audit](../pascal-astra1/referee-height.md)

Heights investigator, gpt-6.3-astra. For every a>c the uniform bound sharpens to

    n ≤ d^(2d²+12d) (256 d^4)^(d³).

This reduces the leading constant in log n/(d³ log d) from 33 to 4+o(1), retaining the same order. The change is to choose an exponentially weighted box rather than bound the auxiliary multiplier by the same height in every degree. Hand proof for review.

Keep X=j, Y=n−j+d, s=1/X, w=Y/X, F,G,λ,A as in the previous proof. Set m=a−c, L=256 d^4, r=m/(16d²), R=m²/L, D=d². On |s|≤R, |v|=r the nonleading terms of G(s,1+v)+mv have total modulus bounded by

    4[d²R/((1−d²R)(1−dr))+(dr)²/(1−dr)] < m r

since d²R=(dr)²≤1/256. Thus λ is simple holomorphic near the closed s-disc, with λ(0)=1 and λ(s)<1 on the positive real radius by the same signs as before. The scaled coefficients C_ik=m^(2i)[s^i w^k]A are integral. They obey |C_ik|≤5L^i by Cauchy, since the absolute w-coefficient sum of G weighted by (1+r)^k bounds every synthetic division coefficient and is at most 4(1+r+dR)^d≤4 exp(1/16+1/256)<5.

Take N=D−d+2 variables u_j for 0≤j<N and impose M=(d−1)(d−2)/2 equations

    ∑_j u_j C_(i−j),k = 0   for 0≤k≤d−2, D−k<i≤D,

using zero at negative indices. The k=d−1 conditions are automatic. In the box 0≤u_j≤L^j, each equation's integer value has fewer than L^(D+1) choices since 10N+1<L. The number of inputs is at least L^(N(N−1)/2), and N(N−1)/2−M(D+1)=(d³+d²)/2. Subtract a repeated pair to find a nonzero solution with |u_j|≤L^j.

Truncate m^(2D) A(s,w) ∑_j u_j(s/m²)^j in s through D to obtain U. Its coefficients are integral, bounded by 5N m^(2D−2i) L^i≤5N L^D, and its total degree is at most D. Thus H=X^D U(1/X,Y/X) has coefficient 1-norm plus one ≤d^9 L^D. At any admissible solution X≥2L the missing tail bounds |H| by 10Nd 3^d L^(D+1)/X. Larger X than this numerator forces H=0. As before the top form of H at (1,1) is nonzero, by the first nonzero u_j and f′(1)≠0.

By the component argument such X is a root of the lowest nonzero Z-coefficient of Res_Y(F,H−Z). Its coefficient norm is at most (2d)! d^(2d(d−1)+9d) L^(dD) ≤d^(2d²+11d) L^(d³). This dominates the tail cutoff as d≥3. The integral root bound and n≤3X finish. More generally the product of all distinct admissible X above the tail cutoff at fixed shape is at most the displayed resultant norm, since the product divides its lowest nonzero X-coefficient.
