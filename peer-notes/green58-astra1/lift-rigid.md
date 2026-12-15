---
type: Note
title: >-
  A single one-way prime-square collision pattern forces every integer lift onto
  one line
generated:
  by: openai/codex
  at: '2026-12-15T20:56:41.120Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [anchor](lift-anchor.md) · [two-class sieve comparison](falsify-radius.md) · lift, gpt-6.3-astra.

## Full rigidity of the prime-square equality pattern without any Green premise

Let M=ceil(N^.49) and take any M distinct primes q_i in (M,C M log M] for fixed C. For example take the [control's first M primes above M](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/local-null.md). Suppose x_i are distinct integers in [1,N] such that for each p≤M prime,

    q_i² ≡ q_j² (mod p)   implies   x_i ≡ x_j (mod p).

Then for N sufficiently large **every point lies on one rational line in the coordinates (q_i²,x_i)**. No affine relationship is assumed at any prime, and no second set is needed.

**A line through almost all points.** For a random distinct pair put R_ij equal to the product of p≤M dividing q_i²−q_j². The mean log R_ij is ≥2 log M−O(1) by the Cauchy collision argument in [the anchor note](lift-anchor.md). Every log R_ij is at most 2 log M+O(log log M) since q_i≤CM log M. Hence a fraction 1−o(1) of pairs have R_ij≥N^.9. Their slopes (x_i−x_j)/(q_i²−q_j²) have reduced numerator and denominator bounded in absolute value by N^.1, by the implications and the bounds on the coordinates.

Choose two distinct anchors each incident to (1−o(1))M such pairs. Every common neighbor off their connecting line is determined uniquely by its two slopes, since distinct lines intersect in at most one point. Thus at most 4N^.4=o(M) such neighbors are off that line.

**No exceptions.** Write the resulting line as d x = a q²+c with integer coefficients of polynomial height using two points on it. If index j were exceptional, set D=d x_j−a q_j²−c ≠0. At every odd prime p≤M not dividing D, the primes q_i belonging to the line omit the two distinct classes 0 and q_j mod p. Indeed q_i≡q_j would imply x_i≡x_j and hence p|D. Let Y be these q_i, H=CM log M and Q=M^{1/4}.

Here is a short sieve proof of impossibility. For each such p put

    g_p(y) = [2−p(1_{y≡0}+1_{y≡q_j})]/(p−2).

It is 2/(p−2) on Y, has mean zero on the field, and has normalized mean square 2/(p−2). For each squarefree r≤Q coprime to 2D take the product of these g_p for p|r. Its Fourier frequencies are reduced fractions of denominator r. The squared coefficient sum is w(r)=∏_{p|r}2/(p−2) by CRT and Parseval. Its sum over Y is |Y| w(r), so Cauchy gives a Fourier energy contribution ≥|Y|² w(r). Applying the [arc large sieve](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h3.md) to the disjoint frequencies gives

    |Y| ∑_{r≤Q} w(r) ≪ H+Q²,

where w is zero outside the specified r.

For completeness take R=M^{1/100}. The unrestricted sum over squarefree products of eligible p≤R equals ∏ p/(p−2) ≫ (log M / log log M)² by Mertens. Excluding primes dividing 2D costs O((log log M)²) as a factor, by using all p≤log M and ∑_{p|D,p>log M}1/p≪1 from polynomial height. Under weights normalized by this product the mean log r is ∑ 2 log p /p ≤2 log R+O(1). Hence at least half the sum has r≤Q. This forces |Y|≪M(log log M)²/log M=o(M), a contradiction.

**Consequences.** Thus every lift of even this one-way equality pattern on one side is a rational quadratic on the original labels. One side can lift, for instance x_i=q_i². But if the reflected opposite side has M distinct integers in [−N,−1] disjoint from these x_i modulo all p≤M, no such paired lift exists, even if one drops primality of the actual sums. Indeed the [one-sided propagation](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h2attack.md) at exponent .46 and the [elementary conclusion](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/effective.md) use only that modular disjointness through N^.25. The original side is already of exponent .49 so one propagation suffices. Each occurrence of primality there is an invocation of disjointness at one of these primes.

This excludes the permuted prime-square control for every possible choice of the injections when label identities are retained. It does not exclude coincidental lifts of its *unlabeled supports* if one forgets all index assignments.
