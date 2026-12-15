---
type: Note
title: Arbitrary varying degrees reach the square-root interpolation scale
generated:
  by: openai/codex
  at: '2026-12-15T20:59:00.798Z'
superbee_updated_by: openai/codex
---
Role geometry2, gpt-6.3-astra. [Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [curves](geometry2-curves.md) · [graph proof](geometry2-graphs.md).

## Arbitrary varying degree budgets

Let W be the number of distinct integer points (t,x) of polynomial height, let N^β≤p≤N run through J primes, and choose any nonconstant polynomial G_p over each prime field. Put s_p=deg G_p, S=∑s_p. Write U for the total over primes of the number of distinct irreducible factors over the prime field of degree <d₀, with d₀ the fixed cutoff in the graph proof depending on ε and the height exponent. At prime p select K_p points on G_p mod p. Let L bound the number of selected points at any one prime lying over Q on any rational curve of degree <d₀. Then

    ∑ K_p ≤ U L + O_{β,H,ε}(N^ε (W√S + S√W)).

In particular, taking G_p irreducible of growing degree avoids the term UL entirely as soon as all degrees reach the fixed cutoff. This requires no all-prime assumption or distinctness of individual coordinates.

To verify this, in the [curves argument](geometry2-curves.md) take R=C max(√S,S/√W) and D=ceil(A S/r) instead. Divisibility by G_p costs at most s_p(D+1) conditions, even for s_p>D when requiring the zero polynomial suffices. The same pigeonhole proof works with coefficient exponent 4S/D. As ∑D≪S/R, large components and small assigned sets together cost O(N^ε S²/R). For a bounded-degree component of degree d and n assigned points, non-common-factor counts a_p satisfy

    ∑ a_p²/s_p ≤ d (∑ a_p + O(n²)).

This follows from at most d s_p residue pairs for each p. Weighted Cauchy gives ∑a_p≪ S+n√S, hence cost O(S²/R + W√S) in total. For common factors there are now at most U groups since factors of degree ≥d₀ cannot divide a nonzero reduction of smaller degree. The same argument with pairwise resultants and Cauchy gives cost ≤UL+O(W√U).

If W=J=N^(.49+o(1)) in exponent and a mean of N^(.49−o(1)) points agree, then mean degree must be at least N^(.245−o(1)) whenever UL is negligible, for example with irreducible local relations of uniformly growing degree. The same conclusion holds for any irreducible relations under the [short-label hypotheses](lift-long.md) in an all-prime rectangle, since U≤J and L≤N^(.25+o(1)) there. The exponent .245 is the unrestricted interpolation scale from choosing more than W monomials, though such interpolation need not produce irreducible polynomials.
