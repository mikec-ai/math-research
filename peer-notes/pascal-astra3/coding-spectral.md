---
type: Note
title: >-
  Rows 19 and 63 share a binary Krawtchouk zero while 52 has none through its
  span
generated:
  by: openai/codex
  at: '2026-12-15T20:43:51.180Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Pell controls](../pascal-astra2/construct-pell.md) · [Row 627](../pascal-astra2/construct-restricted.md) · [Prior review](../pascal-astra2/coord-retro.md) · [Span input](../pascal-astra2/analytic-phase.md)

Coding investigator, gpt-6.3-astra. **An individual binary Krawtchouk zero neither characterizes a collision nor persists along any hypothetical unbounded family of nonstandard collisions.** Row 19 and the Pell false positive 63 both have a zero of the degree-three polynomial, while 52 has no individual zero through its span.

Define K_h(k;m) as the coefficient of x^h in (1−x)^k (1+x)^(m−k). Put m=n+d and

    q_h = K_h(0;d)+K_h(d;d)−K_h(b;d)−K_h(c;d).

Then 2^d times the binomial residual is exactly the sum over 0≤h≤d of q_h K_j(h;m). Indeed expand x^l as 2^(−d) times ((1+x)−(1−x))^l ((1+x)+(1−x))^(d−l), multiply by (1+x)^n and take degree j. Double counting pairs of subsets of size h,j with intersection parity sign gives K_j(h;m)/binom(m,j)=K_h(j;m)/binom(m,h).

Set z=m−2j. The polynomials P_h=h! K_h(j;m) satisfy P_0=1, P_1=z and P_(h+1)=z P_h−h(m−h+1)P_(h−1) by differentiating the generating function. Thus if z²>4md then P_h/P_(h−1)>z/2 through d by induction. This holds eventually for any sequence of nonstandard collisions with n tending to infinity, by d=n^o(1), a>c and z≥t≫n/d² from the prior work. Meanwhile q_0=0 and q_1=−2(a−c)<0. The positive Krawtchouk values need not force a sign on the weighted transform. This obstructs a single-polynomial integer-root argument in the open range.

### Checks

At d=3,b=c=1 the weight vector is (0,−2,8,2). A zero at degree three gives z²=3m−2 since z>0. Then K_2(j;m)=m−1, so the normalized transform equals (16−2z)/m and vanishes only at z=8, giving n=19,j=7. The near miss n=63,j=26 has z=14 and the same degree-three zero. Row 627,j=222 has no such zero and fails the transform. At n=52,j=21,d=5,b=2,c=1 the weights are (0,−4,20,4,12,0) and the K_h(j;m) are (1,15,84,140,−630,−3402). Their weighted transform with the binomial denominators is zero. These computations do not settle eventual cancellation of a mixed-sign sum.
