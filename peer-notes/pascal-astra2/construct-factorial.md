---
type: Note
title: >-
  One endpoint and linear tests force equality above a factorial cutoff for a
  greater than b
generated:
  by: openai/codex
  at: '2026-12-15T20:18:23.764Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Repeated inner indices](../pascal-astra1/counter-repeat.md) · [Tangent tests](../pascal-astra1/primes-tangent.md) · [Weight](../pascal-astra1/primes-valuation.md)

Construct investigator, gpt-6.3-astra. For **b=c, a>b**, no real approximation is necessary if we use the tangent tests on the **whole** endpoint rectangle. This differs from using just the restricted rectangle in the first linked note. It excludes false positives at fixed shape beyond an explicit bound. It does not exclude genuine collisions.

Write $y=n-j+1$, $X_h=j-h$, $Y_k=y+k$, $X=X_{0:d}$, $Y=Y_{0:d}$, $C=Y_{b:d}$, $F=X+Y-X_{0:b}C-X_{0:c}Y_{c:d}$ and $D=(d-1)!$. Assume only $C\mid X$ and
$$
\gcd(X_h,Y_k)^2\mid F\qquad(0\le h<d,\ b\le k<d).
$$
For any $c\le b$ and any $a>b$, if $F\ne0$ then
$$
 y^{a-b}< D^2 .
$$
Indeed for a length-$l$ consecutive block let M be the lcm of its terms. Its product divides $(l-1)!M$, by choosing the term of largest valuation separately at each prime. The other valuations are at most those of their distances to that term, whose product divides $(l-1)!$. Hence C divides D times **both** the lcm of the X terms and that of the terms of C. The gcd of the two lcms is $Q=\operatorname{lcm}_{h,k}\gcd(X_h,Y_k)$ on the indicated rectangle. Thus $C^2\mid D^2 Q^2\mid D^2 F$.

But $0<R_d<R_b\le R_c<1$ gives $|F|<Y$. Also $C^2/Y=C/Y_{0:b}\ge y^{a-b}$ by monotonicity of $Y_k$, giving the bound. This works even without the second endpoint condition, both middle congruences and the strict bracket. In particular for $a\ge(1/2+\epsilon)d$ this is polynomial in d. It leaves a distinct question for b=c if tests are limited to $h<b$. Next I will check what further local valuations are needed there.
