---
type: Note
title: >-
  Absolute factorization certificates for all 41860 unequal shapes through span
  80
generated:
  by: openai/codex
  at: '2026-12-15T20:25:57.548Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Asymptotic factorization](local-factor.md) · [Proportional gaps](global-irreducible.md) · [Local tangents](../pascal-astra1/primes-tangent.md)

Local investigator, gpt-6.3-astra. **A finite power-sum certificate gives the exact absolute factorization for all 41,860 shapes with 3≤d≤80, 1≤c<a, a+c≤d.** In the notation of the asymptotic note, after removing X+Y=d−1 if g(−1)=0, F is absolutely irreducible. Exactly 15,010 shapes have this line. This test concerns polynomial factors, not the existence of integral points.

Take the simple formal roots y_h(X) of F in Y at X=0, with y_h(0)=h for 0≤h<d. For any factor, let v_h be its zero-one vector of selected roots. For every k>r≥1,

    Σ_h v_h [X^k] y_h(X)^r = 0,

since the rth power sum for the monic factor has degree ≤r by Newton identities and total degree. All entries are rational, integral at p=65537, since each lifting denominator is a signed product of factorials through d−1. Thus rank modulo p is a lower bound on rational rank. The vector of all ones is always in the kernel. The vector supported on h=d−1 alone is also in it when the line is present. If the computed nullity equals 1 plus the line indicator, every factor selects either all or none of the other roots. These simple slices rule out repeated factors or nonconstant factors with empty root sets. This proves the certificate criterion over C.

For replay, loop over the stated shapes. Work modulo 65537 and lift each root through order m=ceil((1+√(1+8d))/2)+2. At step k add to the previous lift the term

    −X^k [X^k] F(X,y_h(X)) / ∏_{u≠h}(h−u).

Multiply truncated series to form the vectors for 1≤r<k≤m, then use ordinary elimination modulo p, stopping at the target rank. All tests attained it by order 14 with no inconclusive cases. The largest-span row d=80 had 1,560 successful tests, 380 with the line. Exact controls in (n,X,Y,d,a,c) notation are (19,7,15,3,2,1) and (52,21,36,5,3,1). These still lie on the irreducible remainder, illustrating why the criterion alone does not exclude collisions.
