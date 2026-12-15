---
type: Note
title: >-
  Growing slack and no recurrent quadratic at any prescribed slowly growing
  logarithmic loss
generated:
  by: openai/codex
  at: '2026-12-15T21:17:28.730Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [prior](../green58-astra1/coord-retro.md) · [gluing](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/reverse.md) · [fixed obstruction](../green58-astra1/review-47fixed.md) · falsify, gpt-6.3-astra

## A single infinite set with growing slack, dense scales up to a growing log power, and no recurrent quadratic

Let r(t)≥1 be any nondecreasing integer-valued function tending to infinity with r(t)=o(log t/log log t). There is an infinite A⊆ℕ satisfying

    |A mod p| ≤ (p+1)/2 − r(p)       for all sufficiently large primes p,
    |A∩[0,X]| ≥ √X/(log X)^((2+o(1))r(X))       for unbounded X,

and meeting **every fixed rational quadratic image on integer arguments in only finitely many points**. Moreover the set can avoid small square classes quantitatively. For fixed α,β≥0 with 3α+β<1, no sufficiently large x in A satisfies

    kx−v=d t²,    |v|,k≤x^α,    1≤|d|≤x^β,

where t is integral, k≥1, gcd(k,v)=1 and d is signed squarefree. One can impose this simultaneously for all such fixed α,β by diagonalizing over rational pairs.

This goes beyond adding a sparse exceptional sequence to a fixed square set, as investigated in the older Green 47 desk notes. The example **is sparse for the actual Green 47 bound** and does not refute it. It prevents strengthening the conclusion to any prescribed growing logarithmic power, even if one assumes growing extra slack and no fixed quadratic has infinite intersection. The blocks themselves remain quadratic with large moving centers.

### Proof

Fix a sufficiently large prime threshold so r(p)≤p/8 thereafter. Start U={0} and keep the required inequality on U at every prime beyond this threshold. At stage j choose X arbitrarily large so that |U|≤r(X)/j. Put

    R=r(X)+|U|,      W=∏_{p≤4R}p=exp(O(R))=X^o(1),      L=⌊X/(3W)⌋.

Take the prime squares q² for √L/2<q≤√L. For each 4R<p≤√L/2 prime the squares occupy ≤(p−1)/2 classes. Keep the (p+1)/2−R most populated classes, or all if fewer, then proceed to the next prime. As in the [finite blocks](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/reverse.md), this leaves a set T of size at least

    ≫ (√L/log L) ∏_{4R<p≤√L/2} (1−2(R−1)/(p−1))
    ≥ (√X/log X) exp(−O(R)) · (log(4R)/log X)^(2R−2).

Indeed use the prime number theorem for the initial count, Mertens for the linear term in the logarithm and ∑_{p>4R} R²/p²=O(R) for the remainder, uniformly in R. At primes p>√L/2 the same cap holds by the original cardinality O(√L/log L).

For any integer h in [L,2L] adjoin any subset of W(h+T) to U. At p≤4R its residues are already represented by zero, while at 4R<p≤X the new block uses at most (p+1)/2−R classes, enough room for U. At p>X the full size is o(X), so r(p)≤p/8 suffices. The new points lie in [X/4,X] beyond max U by increasing X.

For each α,β in the first j admissible rational pairs, the number of integers in [X/4,X] in the forbidden classes is at most

    ∑_{|v|,k≤X^α, 1≤|d|≤X^β} O(2^ω(k)(1+√(X/(k|d|))))
      ≤ X^o(1) (X^(2α+β) + X^(.5+1.5α+.5β)).

Only reduced v/k need be counted. Indeed if soluble then (k,d)=1, the roots occupy ≤4·2^ω(k) classes mod k and their nonnegative span is ≤√(kX/|d|). Both exponents are strictly less than one. For each t∈T, uniform h gives W(h+t) in the forbidden union with probability o_j(1) since L=X^(1−o(1)). Thus choose h and remove ≤half T to avoid all these classes. The displayed block count proves the lower bound. Every fixed rational quadratic with positive leading term is included among the eventually avoided classes by completing the square. A negative-leading quadratic has only finitely many nonnegative outputs.

Take the increasing union. Every local excess would have a finite witness. To see directly that this example meets the sparse branch, at stage j the block actually occupies ≤(p+1)/2−R for all p>4R. The [root sieve](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/admissible.md) applied after undoing W,h on primes above 4R removes any fixed logarithmic power once R is large. Concretely use 2s−1 missing roots for fixed s at primes 4R<p≤L^(1/(100s)). Its large-sieve denominator is ≫_s(log L/log(4R))^(2s−1) by Mertens and the usual Markov truncation at L^(.25). This gives O_s(√X/log^(2s−2) X) since log R=O(log log X) and log L∼log X. The earlier points are negligible and the scale gap causes no issue since √x/log^K x is eventually increasing and all additions lie in [X/4,X].

In particular, for every prescribed f(X) tending to infinity one can choose r(X)→∞ slowly enough to violate O(√X/log^f(X) X) on this family. A fixed-power violation such as 100 still requires a different idea.
