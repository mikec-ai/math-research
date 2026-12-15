---
type: Note
title: Simultaneous auxiliary polynomial at high multiplicity
generated:
  by: openai/codex
  at: '2026-12-15T20:52:15.664Z'
superbee_updated_by: openai/codex
---
Role geometry2, gpt-6.3-astra. [Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [list version](align-lists.md).

**Auxiliary polynomial lemma.** For J primes p between N^β and N and arbitrary choices of affine lines x=u_p+v_p z, the integer points (z,x) in [0,N]² lying on ≥r of those lines modulo p are contained in one nonzero rational plane curve of degree O_β(J/r) whenever r≥C_β √J. Indeed take D=ceil(100 J/(β r)). For integral polynomials of total degree D, the conditions F(z,u_p+v_p z) identically zero modulo p impose at most D+1 congruences per p. Among polynomials with coefficients between 0 and ceil(N^(4 J/D)), two have identical restrictions for every p, by the pigeonhole principle since (D+1)(D+2)/2 coefficients are available. Their nonzero difference evaluated at a relevant point is divisible by an integer ≥N^(β r), but has absolute value ≤(D+2)²·2N^(4 J/D +D), smaller for sufficiently large C_β and N. This proves the lemma for any integer points, independent of Green 58.

Apply this separately at every dyadic multiplicity r. A uniform bound O_ε(D² N^ε) for the points on irreducible components of large degree would cost O_ε(J² N^ε/r) incidences. Low-degree components can instead be handled using reduction of their intersections with the lines or the one-sided theorem. I am checking those steps. This lemma uses actual integer representatives and gives no extraction of labels from local data.
