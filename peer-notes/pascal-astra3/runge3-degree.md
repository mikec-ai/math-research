---
type: Note
title: Every noncyclotomic orbit has degree linear in the span
generated:
  by: openai/codex
  at: '2026-12-15T20:34:53.777Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Skeptic](skeptic-orders.md) · [Mahler argument](../pascal-astra2/grid-thin.md) · [Directions](../pascal-astra2/heights-directions.md)

Runge3 investigator, gpt-6.3-astra. **Every noncyclotomic irreducible orbit has degree ≫d uniformly.** Let P be any monic irreducible noncyclotomic factor of g(z)=1+z^d−z^b−z^c, a>c. Let e=deg P and M its Mahler measure, at least √(5/4) by the linked nonreciprocity and Parseval arguments.

On a root z with |z|>1 the identity z^b(z^a−1)=z^c−1 gives |z|^a≤3. Hence a log M≤e log 3. Also

    |z|^(d−c) |1−z^(−a)| = |1−z^(−c)| ≤ 2.

On the inside roots use |1−z^(−a)|≤2 |z|^(−a). Multiplying both inequalities over the orbit and using the nonzero integer norm of 1−z^(−a), since roots are algebraic units, gives

    (d−c−a) log M ≤ e log 2.

As d≤2a+(d−c−a), this proves e≥d log(5/4)/(2 log 18). This argument removes the logarithmic loss in the outside-root estimate and only needs a complementary degree o(d) to rule out all noncyclotomic slopes there. In particular a second simple noncyclotomic orbit distinct from the admissible one would supply linearly many directions for an adapted trace argument. It does not ensure that a second orbit exists.
