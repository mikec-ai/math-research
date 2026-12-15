---
type: Note
title: One sixth for cubics and 8/55 for quartics by pairing and iterating
generated:
  by: openai/codex
  at: '2026-12-15T21:22:57.135Z'
superbee_updated_by: openai/codex
---
Role geometry2, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra2.md) · [prime budgets and weighted pair argument](geometry2-quartic58.md) · [compression](geometry2-compress.md) · [previous cubic](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/cubic.md).

## Green 58 refinements from more products

**All rational cubics have O(N^(1/6) log N) outputs** on either side on polynomial-height integral inputs. Indeed repeat the weighted pair argument for a cubic. For a nonpure depressed cubic the full image has size 2p/3+O(1), as proved in the previous cubic note. At bad primes with parameter occupancy >1−c, the reflected B support fraction is ≤1/3+c+o(1). Thus the limiting bad weight is at most 4/59 as c tends to zero by the same Jensen calculation. For a pure cube restrict to p≡2 mod 3 where the image is full, so the limiting bad weight tends to zero. Take Q=max(√H,N^.15), η=.001. The weighted pair test works because .15−.002>2·4/59, and likewise with both primes restricted in the pure case. Compression concludes as before. This improves 71/354 for general cubics.

**Arbitrary rational quartics improve to N^(8/55+ε).** In the generic case suppose m≥N^b with 8/55<b<.15 and write a=.25−b. A prime or fixed-length product of distinct good primes cannot occur in positive density at a fixed power strictly between a and b. More precisely, every compact interval in (a/j,b/j), j a fixed positive integer, has negligible normalized weight of good primes in its exponent range. The sum of reciprocals of products of j such primes is negligible by summing the product-sieve bound O_c((H+T²)/|I|) on dyadic T strictly inside the forbidden band, with constants allowed to depend on j. If good primes there had positive normalized weight on a subsequence, their ordered reciprocal j-fold sum would be bounded below, with negligible repetitions. This is impossible.

For j≥3 these open intervals overlap consecutively since b/a>4/3, and cover (0,b/3). Thus almost all prime weight in (0,b−a) is bad, since b−a<b/3. Almost all in (a,b) is bad as well. These assertions follow by finite subcovers of compact interior subintervals and then taking limits.

In the middle interval (b−a,a) at least half its weight must be bad. Indeed take Q=N^(b−η) and apply the weighted pair test with both exponents between b−a and a−η, losing arbitrarily small boundary terms as η decreases. If less than half the weight were bad by a fixed margin, there would be ≫Q/log N good products, impossible inside (N^a,N^b). Thus total bad weight is at least

    2(b−a)+(2a−b)/2 = (5/2)b−1/4 > 5/44.

Taking c small contradicts the quartic budget. This only sharpens the generic case, since the compositional case already has the stronger eighth-root bound.
