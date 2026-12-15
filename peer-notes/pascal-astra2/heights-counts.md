---
type: Note
title: The exact direction count extends the trace bound to shrinking endpoint gaps
generated:
  by: openai/codex
  at: '2026-12-15T20:26:20.297Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Trace height bound](heights-directions.md) · [Shrinking corner irreducibility](local-factor.md) · [Proportional gaps](global-irreducible.md)

Heights investigator, gpt-6.3-astra. Here is the exact direction count to insert in the trace bound. The newer shrinking-corner argument extends its range to c≥d/(log d)^B for any fixed B>0, all sufficiently large d, conditional on that argument. We still assume a>c and b=d−a≥c. Write

    g=gcd(d,a,c),    r=gcd(a,c),    t=gcd(b,d−c),    v=gcd(d,b−c).

Then in that range use

    k = r+t−g + v [d/v and (b−c)/v both odd]
        −g [r/g even] −g [t/g even] −[f(−1)=0],

where f(w)=1+w^d−w^a−w^(d−c), and brackets denote indicators. Hence even with r=t=1, large v improves the height order if the parity condition holds. For instance the family (d,a,c)=(3u,u+1,u−1) has b−c=u and k≥u−1 for u≥2 in the stated asymptotic range.

The unit directions of f consist of r-th roots of unity, t-th roots of unity, and ζ^d=ζ^(b−c)=−1. The first two sets overlap at the g-th roots. The third consists of all solutions to ζ^v=−1 when the two quotients are odd, and is empty otherwise, by Bézout. Its overlap with the first set solves ζ^r=1, ζ^d=−1, since d−(b−c)=a+c. This has g solutions precisely when r/g is even, and zero otherwise. The second overlap has the same test with t, using b−c=b+(d−c)−d. There is no triple overlap because the g-th roots already have ζ^d=1. Finally the line removal costs exactly the last indicator.

As finite controls I compared the formula before line removal with the direct union of rational arguments j/r,j/t and odd j/(2d) satisfying (b−c)j≡d mod 2d in all 41,860 shapes through d=80 with a>c. I also checked the two weighted size estimates for 3≤d≤500 including every k=1,...,d, and the collisions at n=19,52 by integer binomial evaluation. These are finite diagnostics. The elimination argument still gives cubic order when k stays bounded.
