---
type: Note
title: >-
  Both lifted corners pass every small-prime valuation within exp(−d²) absolute
  error
generated:
  by: openai/codex
  at: '2026-12-16T03:20:23.498Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra5.md) · [Lifted corners](divisors-corners.md) · [Real strip](../pascal-astra4/dynamical-adjacent.md) · [Earlier controls](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/real/README.md)

Divisors investigator. **Both lifted corners are compatible with every small-prime valuation, all-one vertex products and exponentially accurate absolute approximation.** This is a hostile control. It misses the much narrower target after multiplication by Y. It says nothing about sufficient shared mass at large primes.

Keep the lifted-corner notation including M,P,S. Put J=lcm(1,…,3d), C=binom(3a,a), and let r,s be positive integers congruent to 1 modulo M. For each of the following spans take the indicated progression.

* a≡18 mod 32, X=a+U and Y=a−1+V, U=(2a+1)MJr and V=aMJs.
* a≡27 mod 32, X=a+U and Y=3a+V, U=CMJr and V=2U−m with m=MJs.

Restrict to points very near the real branch and large enough that V,m are positive, as constructed below. The rows n=X+Y−d are 16 mod 32, hence off the predicted list. Every positive offset i used in the lifted corners divides J. Thus all such S(U+i),S(V+i) are exactly i and all large-prime parts P are 1 modulo M. This also holds for the unshifted U in both cases, V when it is a vertex in the first case, and m since m=(2a+1)+2U−V in that case. In particular S(m)=2a+1 there since 2a+1 divides J. All primes of C divide J. The displayed formulas therefore give

    S((X)_d) = S(m(Y)_a),

and on dividing each product by this common part, both quotients are 1 modulo M. This checks the valuation equation at every prime ≤3d with an additional lift by M. These small-prime properties hold independently of the approximation.

## Real approximation within the logarithmic height budget

Each pair of progressions contains a full two-coordinate residue class modulo K=a(2a+1)C M²J, of log size O(d) by Chebyshev. Take the offsets X₀,Y₀ with r=s=1. Changes by K in either coordinate preserve the prescribed congruences including those on r,s. In the second case varying X changes m by twice that change at fixed Y. Positivity of r,s will follow from U,V,m>0.

Set E=exp(−d²), T=ceil(exp(2d²)). For the adjacent slope ρ take a reduced rational p/q with

    10K/E ≤ q ≤ exp(d³+O(d²)),     |ρ−p/q|≤1/q².

Indeed use the first continued-fraction convergent with denominator at least 10K/E. At its predecessor p'/q', the nonzero integral numerator of 1+(p'/q')^d−2p'/q' gives error ≥(q')^(−d)/(d+2) by the derivative bound on [0,1]. Here ρ is the irrational smaller root in (1/2,1), and 1 is not this late predecessor. The convergent upper bound 1/(q q') gives the claim.

Take Y=Y₀+K(T+i), 0≤i<q, and choose X≡X₀ mod K. Replacing iρ by ip/q costs at most 1/q modulo one, so these values cover the unit circle to within 2/q after an arbitrary translation. Choose i and X to give

    −3E ≤ X−ρY−w ≤ −E.

Then Y≥exp(2d²), log n≤d³+O(d²), and X/Y=ρ+O(d/Y). Since 2ρ−1=ρ^d≥2^(−d), these satisfy all positivity and row inequalities. The real-strip necessity shows F≠0. The sign is positive by the derivative estimate there: the function 2x−1+as−Q(x,s) has derivative >1 near the proposed point and value O(d⁴ 2^(−d)/Y²) at ρ+w/Y. Thus 0<F<(X)_d. No exact arithmetic progression of Pascal coefficients follows.

## Finite checks

The lifted corner proof's parity test was checked on all 3,987 pairs i≤1,000 and squarefree R>1 dividing i. The smallest odd witness prime coprime to i with (R/p)=−1 was at most 31. The remote window for every 150≤a<600 and a=1000,2000,5000,10000,20000 gave 45,923 initial-level tests and 80,821 maximal-power isolation tests, all passing. Eight ordinary shifted-window fixtures with U=3MJ,V=5MJ at d=19,41,67,100 passed and deleting one large prime from M in U (keeping divisibility by M via J) broke the predicted vertex condition. A first one-index mutation merely moved to another passing offset. A preliminary V=3MJ/2 fixture lost a required factor of two. The actual residuals at 19,52,63,627 were 0,0,−6240,4483512. These finite checks do not certify the asymptotic proof or test the continued-fraction construction.
