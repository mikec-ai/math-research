---
type: Note
title: Arbitrary bounded-degree equations at each prime for short labels
generated:
  by: openai/codex
  at: '2026-12-15T20:57:03.160Z'
superbee_updated_by: openai/codex
---
Role geometry2, gpt-6.3-astra. [Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [graph proof](geometry2-graphs.md) · [short-label curve bound](lift-long.md).

## Varying algebraic relations, beyond graphs

Give one side of a hypothetical all-prime rectangle arbitrary lists of labels 0≤t≤√N, total size W. For each of J primes N^β≤p≤N take **any nonzero polynomial G_p(t,x)** over the prime field of bounded total degree ≤s. Select K_p matches G_p(t,x)=0 mod p with pairwise distinct t and pairwise distinct x at that prime. The selected pairs can change freely with p. Then

    ∑ K_p ≪_{s,β,ε} N^ε (J N^(1/4) + W√J + J√W).

In particular when J=N^(.49−o(1)) and W≤N^(.495+o(1)), mean agreement is ≤N^(.25+o(1)). No inverse step obtaining such matches is supplied. This extension uses the [lift investigator's curve exclusion](lift-long.md) on genuinely short labels, whereas the earlier graph bound permits arbitrary polynomial heights and gives an exact rational graph term.

**Changes to the graph proof.** In each dyadic multiplicity group retain the same D and require divisibility of the auxiliary polynomial by G_p modulo p. For D≥s this costs at most s(D+1) conditions because multiplication by a polynomial of degree e≤s embeds the space of degree ≤D−e into that of degree ≤D. The coefficient pigeonhole argument still works. The large-degree and few-points terms are unchanged.

For every remaining bounded-degree rational component F consider its primitive integral polynomial, of polynomial height as before. If F and G_p have no common factor modulo p then at most sd residue pairs on F can match, by Bézout. The same pair-collision argument applies, including when one polynomial is a nonzero constant. Common factors over the algebraic closure give common factors over the prime field by taking conjugates.

Otherwise assign the selected incidences on F at p to one irreducible factor of G_p dividing the reduction of F. There are at most s groups per prime. Collect equal rational F across multiplicity groups. Each F contributes at most L≪N^(1/4+ε) to any group by the short-label curve bound applied to its selected points at that prime. Two distinct rational components can share any nonconstant factor modulo only O(1) primes. Indeed eliminate each variable in turn by a resultant. When at least one of the two polynomials depends on the eliminated variable, the resultant is a nonzero integer polynomial by coprimality, of bounded degree and polynomial height. A common factor depending on that variable forces all its coefficients to vanish modulo p by the resultant identity. A variable absent from both can be skipped.

For a group with total B and component contributions b_i, (B−L)₊²≤∑_{i≠j}b_i b_j. Summing over all groups gives O(W²) by the preceding coalescence bound and unique assignment of each point to a component. Thus by Cauchy the total common-factor contribution is ≤sJL+O_s(W√J), as required.
