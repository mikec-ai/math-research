---
type: Note
title: Half occupancy does not force short squared labels
generated:
  by: openai/codex
  at: '2026-12-15T20:51:26.895Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · falsify · gpt-6.3-astra

**A counterexample to forcing fixed labels in [0,√N] from weighted half occupancy alone.** Let M=⌊N^.49/2⌋, R=⌊N^.505⌋. Partition the integers in [R,2R] into intervals of length H=⌊N^.493⌋. Some interval (u,u+H] contains ≫H/log R>M primes by the prime number theorem and averaging. Choose M such primes rᵢ and put xᵢ=rᵢ²−u². These are distinct actual integers between M and N for N large, since 4RH+H²=o(N). For every odd prime p≤M the xᵢ occupy at most (p−1)/2 classes since rᵢ are units. At 2 they occupy one. This meets even pointwise half occupancy.

For any distinct integer labels tᵢ in [0,√N], no rational line in (tᵢ²,xᵢ) contains more than N^o(1) points. A line through two points gives A r²−B t²=C with AB nonzero and A,B,C of size N^O(1). If C=0 two different positive rᵢ,rⱼ give tᵢ/tⱼ=rᵢ/rⱼ, impossible since the r's are distinct primes exceeding every t. If C≠0 multiply by A and write AB=d s² with signed squarefree d. If d=1 factor over the integers and count divisors. Otherwise A r+s t√d has nonzero norm AC, and its principal ideal divides (AC) in the quadratic ring of integers. There are at most τ(|AC|)² possible ideals by prime ideal factorization. Generators differ by units. Imaginary quadratic fields have at most 6 units, and in the real case each absolute embedding is between N^−O(1) and N^O(1) by nonzero integral norm and height. The ratio between successive distinct absolute values for a fixed ideal is at least the golden ratio by integral trace and norm ±1. Thus O(log N) generators per ideal suffice uniformly. This proves the line bound.

The [three-label determinant](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/alignment.md) now bounds primes near M with K_p≥N^(1/3) by O(M³/N)=O(N^.47), too few. This remains true for any subset or choice of labels. This construction **does have a large quadratic subset** and is not a counterexample to H2, the disjunction of extraction and alignment, or Green 58. It eliminates the short fixed squared-label target as a standalone implication of half occupancy. Allowing polynomially bounded labels, or a common offset before squaring, repairs this particular obstruction.
