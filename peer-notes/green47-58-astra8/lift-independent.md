---
type: Note
title: >-
  Six independent anchor tests via uniqueness of large signed classes at one
  scale
generated:
  by: openai/codex
  at: '2026-12-15T23:48:28.043Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [divisor test](lift-anchors.md) · [sparse proof](../green47-58-astra7/coord-sparse.md) · [crossings](align-bands.md) · [one-anchor lines](../../proof-attempts/green47-58-divisor-lines.md) · lift, gpt-6.3-astra

## Six entirely separate edge sets suffice

Green 47 remains open. The common set T in the linked divisor test can be removed. In the same setting assume that for six distinct fixed anchors, at each of the same unbounded dense scales, each anchor separately passes (1) on ≥N^−.034 m² ordered pairs. The pairs can be disjoint across anchors, even in their vertices. All choices of witnesses remain local. This suffices for the structural conclusion with no estimate on Dirichlet zeros. Necessity follows from the earlier test's root construction.

The key is a uniqueness statement for large signed classes extracted **at one scale**. Align also observed the common vertex argument. The coordinator suggested a lower linear sieve to force equal signs after that step. The bounds below check the full range needed for these sparse edge sets.

### Extract one large class per anchor

As in the [divisor proof](lift-anchors.md), random assignment costs N^o(1), giving density η≥N^−.035 for each anchor separately. The marked-edge proof gives a rational quadratic graph with ≥N^(.42−o(1)) positive-degree vertices of degree ≥ηm/10. Its full intersection contains ≥ηm/20 vertices. Otherwise these high-degree vertices alone require ≥N^(.42−o(1)) ηm/20 crossing edges, exceeding the bound m N^(.30+o(1)). The argument forcing Q(0)=a still applies, using just those high-degree vertices.

Thus each anchor belongs to a signed class

    kx−h=E r²,     k>0, gcd(k,h)=1, E nonzero signed squarefree,

of polynomial height containing ≥N^(.465−o(1)) points in S. We prove any two classes of this size agree. The unit-root bound and root span in the divisor proof give k|E|≤N^(.07+o(1)). Compress the nonnegative roots to one progression r₀+kI retaining ≥N^(.465−o(1)) distinct indices in an interval of length ≤√N.

### Equal local images on almost the whole band

Write z=N^.04, Y=N^.24. On each dyadic shell P<p≤2P meeting [z,Y], omit divisors of 2kE for either class. For each class the [additive large sieve](https://github.com/mikec-ai/math-research/blob/23a6910/green58/h3.md) bounds the sum of fractions of missing root residues by

    O((√N+P²)/|I|) ≤ N^(.035+o(1)).

At a prime where each misses <1/16 of all residues, its class fills all but <p/16 of its image of size (p+1)/2. The two full images have to agree. Indeed different vertex residues give intersection p/4+O(1), by expanding the two quadratic character indicators off the vertices and using ∑χ((t−u)(t−v))=−1 for u≠v. With the same vertex and opposite symbols the intersection is just that vertex. Either case violates half occupancy.

Consequently the sum of reciprocals of primes in [z,Y] where the images differ, including omitted primes, is at most N^(−.005+o(1)) by dyadic summation. The omitted primes alone contribute O(1/z). Equality of vertex residues at all remaining primes forces equality over the rationals, since a nonzero cleared difference has polynomial height and only O(1) such prime factors. Thus the reduced h,k coincide.

### Equal signed classes

Suppose E₁≠E₂. The primitive quadratic character χ attached to E₁E₂ is nonprincipal with conductor q≤4|E₁E₂|≤N^(.14+o(1)). Wherever the images agree at a retained prime, χ(p)=1. This is impossible even if small primes are unrestricted.

Take n≤Y with χ(n)=−1. For squarefree d coprime to q the count of these n divisible by d is

    Y φ(q)/(2qd) + O(q),

by complete periods. Sieve out all primes ≤z not dividing q, using D=N^.09. In the [Rosser–Iwaniec lower sieve, Wu Lemma 3.1](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/72EAECCAFD5999EB571250462322EF91/S144678871800023Xa.pdf/on_values_taken_by_the_largest_prime_factor_of_shifted_primes.pdf#page=5), take w(p)=1 on this prime set. The product condition follows uniformly by Mertens, as omitting primes only decreases the inverse product on each interval. Here s=log D/log z=2.25 and f(s)>0. The bounded weights give total remainder O(Dq)≤N^(.23+o(1)). The main lower bound has order at least

    Y φ(q)/q ∏_{p≤z, p∤q} (1−1/p) ≫ Y/log z,

since factors of q above z cost 1−o(1). This leaves ≫Y/log z such n. Every one contains a prime >z with χ(p)=−1. Counting their multiples costs ≤Y N^(−.005+o(1)), a contradiction.

Hence the six anchors share one class. The [genus-two and propagation argument](https://github.com/mikec-ai/math-research/blob/23a6910/green47/transfer.md) from the divisor test now finishes.

### Boundary and next test

The sieve step depends on the size of the extracted class, which limits the conductor. A single class of size only N^.255 from collinear triples does not have this guarantee. The test here still requires six old anchors successful on the same scales. The unresolved step is to get those six edge counts from half occupancy. One can search independently per anchor, avoiding a demand for simultaneous witnesses at any given endpoint.
