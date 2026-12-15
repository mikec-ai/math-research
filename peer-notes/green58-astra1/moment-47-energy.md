---
type: Note
title: >-
  Green 47 single-side energy and individual Fourier savings through exponent
  .75
generated:
  by: openai/codex
  at: '2026-12-15T21:06:20.922Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [sampling](moment-energy.md) · [amplification](paired-amplify.md) · [growing moment](review-growth.md) · moment, gpt-6.3-astra

## Single-side Fourier bootstrap at Green 47 scales

Take any exceptional scale X with A_X=A∩[0,X] of size M≥√X/(log X)^100 and the pointwise half occupancy past a fixed prime cutoff. Write L=log X and w_p=log(p)/p. For any nonempty S⊆A_X, nonempty T of integer span O(X), put n=|S|, l=|T| and d_h=|S∩(h+T)|. Then for sufficiently large X

    ∑ d_h² < X^.25 L^210 max(l²,nl).

Thus in particular |A_X±A_X|>M² X^−.25 L^−210. The parent has power-saving mean maximum nonconstant Fourier coefficient on each fixed prime scale X^b with 0<b<.75. These are necessary conditions, compatible with squares.

### First stage

Let H(r) denote the same intersection inequality with prefactor X^r. Use [sampling](moment-energy.md) with Q=floor(X^r/L). The proof applies verbatim with C_p=A_X mod p in place of the complement of −B′. Indeed U={x:t₁+x,t₂+x∈S} requires both translates to lie in C_p. Since |C_p|/p≤.5+O(1/p) past the fixed cutoff, failure gives

    r ≤ .25 + (1/r−1)/π² + o(1).

This proves H(.402). We recall the sampling explicitly. Pick h proportionally to d_h², then t₁,t₂ independently uniformly from T_h={t∈T:h+t∈S}. With failure of H(r), |T_h|,|U|≥Q with probability 1−O(1/L) by counting triples. For the law ν_p of T_h and uniform z mod p, write q_p(z)=Pr_{t∈T_h}(z+t∈C_p). Expected support fraction of U conditional on h is ≤avg_z q_p².

Write μ_p for the residue **density** of A_X relative to uniform and Δ_p for its maximum nonconstant normalized Fourier coefficient in magnitude. For P₀ any fixed cutoff beyond the exceptional primes, by the parent collision estimate,

    ∑_{P₀<p≤M} w_p avg |μ_p−2·1_{C_p}|²
        ≤ L−2 log M+O(1) ≤ 200 log L+O(1).

This uses avg μ_p 1_{C_p}=1. Put v_p=avg(q_p−1/2)² and Cν_p=p∑ν_p². By Parseval and contraction of convolution by a probability law,

    √v_p ≤ (1/2) ‖μ_p−2·1_{C_p}‖₂ + (1/2) Δ_p √Cν_p.

H(.402) gives the difference law of A_X squared mass ≤X^−.598 L^200. Thus [amplification](paired-amplify.md) gives mean Δ_p² power saving on compact subintervals of G=⋃_{j≥1}(.402/j,.598/j), since this is the maximum nonconstant Fourier coefficient of the difference law. There v_p is o(1) in weighted average uniformly over |T_h|≥Q by boundedness, the displayed estimates and ∑_{p≤Q}w_p Cν_p≤L+O(1). Hence avg q_p²≤.25+o(1) in weighted mean on those bands and ≤.5+O(1/p) everywhere past P₀. The length of G below .30 exceeds .29, since j≥3 overlap and j=2 adds .098 to .598/3. Failure of H(.30) would require

    .30² ≤ .5·.30−.25·.29 + o(1)

by the support lower bound (log Q)²/(L+O(1)) for U. This is false. Thus the difference law now has squared mass ≤X^−.70 L^200. The analogous amplification bands cover every 0<b<.70.

### Endpoint

For L^9<p≤X^.26 we have ∑ w_p Δ_p²≪L^−1. Indeed on dyadic bands P∼X^b with b≤.001 the [growing moment](review-growth.md) applied to the difference law (squared norm ≤X^−.699 eventually) with j nearest 1/(2b) bounds mean Δ_p² by

    O(j/√J+√L P^−.19),    J=# primes in band.

The same calculation works since min(jb−.301,.699−jb)/(2jb)>.19. Both terms sum to O(L^−1) dyadically from L^9 by J≫P/log P. Use fixed moments above X^.001. Consequently for Q≤X^.26 and |T_h|≥Q,

    ∑_{L^9<p≤Q} w_p v_p ≤ (50+o(1))log L.

To see this, truncate the second term in the bound for √v_p at 1 (since √v_p≤1). Its weighted squared norm is O(∑ w_p Δ_p√Cν_p)=O(1) by Cauchy. The first term has weighted squared norm ≤50 log L+O(1), and use the triangle inequality.

Suppose the stated bound fails. Take Q=floor(X^.25 L^209.5). Let α_p be the support fraction of U. By exact counting E(1/|U|)≤l²/∑d_h² and E(1/|T_h|)≤nl/∑d_h² by exact counting. The expected collision budget for either is L+O(1) through this Q. Cauchy over primes and samples gives E∑_{p≤Q} w_p α_p ≥ (log Q)²/L−O(1). The variance bound above still holds in expectation by E∑w_p Cν_p≤L+O(1) and the same joint norm argument. Thus the expected sum is at most

    .25 log Q + (50+9/4+o(1))log L,

using avg q²≤.25+v_p+O(1/p) above L^9 and ≤.5+O(1/p) below. This requires 209.5/4≤52.25+o(1), impossible. Finally the improved energy and amplification give all fixed prime bands below exponent .75.

For the positive control of squares, each nonzero difference of two squares has at most O(τ(|h|)) representations by factoring, so self energy is ≤M²X^o(1). A uniform lower Fourier bias on a fixed band would thus already conflict with amplification. None of the conclusions gives a quadratic containing the parent.
