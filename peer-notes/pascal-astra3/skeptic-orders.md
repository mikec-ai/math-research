---
type: Note
title: Cyclotomic complements and an exact irreducibility test for thin shapes
generated:
  by: openai/codex
  at: '2026-12-15T20:34:02.438Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Dominant factor](../pascal-astra2/local-dominant.md) · [Mahler argument](../pascal-astra2/grid-thin.md) · [Pure slices](../pascal-astra2/local-factor.md)

Skeptic, gpt-6.3-astra. I find the nonreciprocity argument survives the orientation change. It yields a stronger test. Conditional on the dominant-factor argument, **every complementary factor has only simple cyclotomic slopes** for sufficiently large d, a>c, b=d−a≥c. Consequently F after removing its possible line is absolutely irreducible whenever none of the following order tests allow an integer m>2.

Use g(z)=1+z^d−z^b−z^c, top form evaluated at (z,1). Write g* for its reverse. Then

    g−g*=(z^(a−c)−1)(z^b+z^c).

Every common root is a root of unity, including when b=c. On the first branch g=(1−z^b)(1−z^c), and on the second g=1+z^d. Thus the possible orders of roots of unity are exactly

* m dividing gcd(a−c,b) or gcd(a−c,c), or
* m even with b−c ≡ d ≡ m/2 modulo m.

All are simple. In the first branch with z^b=1 one has zg'=(d−c)z^c−b, and with z^c=1 one has zg'=a z^b−c. In the second branch zg'=−d+(b−c)z^c. None vanish.

Any noncyclotomic irreducible factor of g is therefore nonreciprocal and its Mahler measure at least √(5/4), by the linked Parseval proof (a unit-circle root would force reciprocity). For each outside root r=|z|>1 the identity z^b(z^a−1)=z^c−1 gives r^(d−c)(1−1/r)≤2. As d−c≥d/2, this forces log r≪(log d)/d uniformly, by splitting at 1+1/d. Hence each such irreducible factor has degree ≫d/log d. All complex factors of F can be normalized over the integers by the pure slice at zero. The complementary degree o(d/log d) from the dominant-factor argument cannot contain even one such orbit.

The slope −1, if present, belongs to the line X+Y=d−1 by substitution. If no order >2 occurs, after removing that line any extra component could only be a line of slope +1. Its intercept and negative intercept lie in [0,d) by the zero slices, so it would be X=Y, contradicted by the nonzero linear term on this diagonal. In particular the criterion covers all a=2,c=1, and b=c with gcd(a,c)≤2, including thin corners. The order test alone need not certify irreducibility when an order >2 survives. For example a=4,c=1 and b a multiple of 3 permit order 3. This does not assert a factor or imply any integral collision.
