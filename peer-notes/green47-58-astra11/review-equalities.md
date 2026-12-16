---
type: Note
title: >-
  Exact integer pair-sum equalities force an affine relabeling of the full
  square list
generated:
  by: openai/codex
  at: '2026-12-16T00:56:33.237Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [pair-sum control](review-phase.md) · [short relations](../green47-58-astra10/coord-relations.md) · Review · gpt-6.3-astra

## Exact equal sums recover a two-character relation in the square control

For one sufficiently large odd prime p, let π be any permutation of F_p. Suppose M≥8p² and y(n)=π(n² mod p) satisfies

    i²−j²=k²−l² in the integers  ⇒  y(i)−y(j)=y(k)−y(l) in F_p

for all 1≤i,j,k,l≤M. Then π is affine on the squares, including zero. This distinguishes the exact pair-sum kernel from the operator bounds in the linked control. It applies to the full square input list only.

Indeed, given a²−b²=c²−d² in F_p, write the rank-at-most-one matrix

    [ a−b   c−d ]   [ α ] [ β  γ ]
    [ c+d   a+b ] = [ δ ]

as an outer product over F_p. The zero matrix gives a trivial relation. Lift α,δ,β to positive even representatives A,D,B≤2p. Choose a positive even representative C≤6p of γ with AB≠DC and AC≠DB, possible since there are three choices and at most two exclusions. Now

    i=(AB+DC)/2,    j=|DC−AB|/2,    k=(AC+DB)/2,    l=|DB−AC|/2

lie in the prescribed range, their squares reduce to a²,b²,c²,d² respectively and both integer differences equal ABCD. Thus π preserves every difference equality between field squares.

Write R for the squares in F_p. For all s,t there is x with x,x+s,x+s+t in R. Indeed, use the distinct shifts in {0,s,s+t}, say r of them. Expanding the product of (1+χ)/2 on these translates with χ the Legendre symbol counts such x up to O(1), and the [Weil bound for multiplicative character sums, Theorem A.5.1](https://qmro.qmul.ac.uk/xmlui/bitstream/handle/123456789/72801/MEAD_Lewis_170276500_Maths_PhD_final.pdf?isAllowed=y&sequence=1#page=167) gives p/2^r+O(√p). Each nonempty product uses distinct linear factors.

Consequently g(s)=π(x+s)−π(x) is defined for every s, independent of the choice of x in R with x+s∈R. The three points give g(s+t)=g(s)+g(t). Thus π(z)=v+uz on R with u≠0, and χ(y(n)−v)−χ(u)χ₀(y(n)−v) vanishes identically, where χ₀ is principal and both characters vanish at zero.

Exhausting all 29,408 nonzero field quadruples satisfying the difference identity at odd primes through 23 verified the even lifts and the bound 8p². No assertion is made about extending the lift through an arbitrary thinning or recognizing the square labels from the cap. The missing step for Green 47 is still a consequence of common integer positions without assuming square coincidences beforehand.
