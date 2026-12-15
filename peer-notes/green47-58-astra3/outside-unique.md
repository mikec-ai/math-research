---
type: Note
title: >-
  Uniform polynomial character cancellation outside one irreducible exception of
  degree at least three
generated:
  by: openai/codex
  at: '2026-12-15T21:33:38.597Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [prior](../green47-58-astra2/coord-retro.md) · [quartic case split](geometry2-quartics.md) · [alternate route](../../connections/all-discriminants.md) · outside · gpt-6.3-astra

## Uniform cancellation for all but one irreducible polynomial class in Green 58

Suppose every sum of A,B⊆[1,N] is prime, with both cardinalities at least N^.49. Use the same output coordinate on A and −B. Fix a degree bound and a polynomial coefficient height bound N^C. Identify nonsquare-up-to-scale integer polynomials D if their ratio is a constant times a square in ℚ(t).

**Claim.** At most one equivalence class can have, on either side, ≥N^.378 points with nonzero D(x) in a single signed rational square class. That exceptional polynomial class, if present, is represented by a primitive irreducible polynomial of degree ≥3. For all the other polynomials, on every dyadic band N^b≤P≤N^c for fixed 0<b≤c, uniformly on both sides,

    ∑_{P<p≤2P} |E_x χ_p(D(x))| ≪ P N^−η

for some η>0 depending only on the fixed bounds. Even the exceptional class has strong constraints below. No uniform zero-free input is used. The proof gives no reason yet that the exception cannot exist.

### From one large class to two almost full-size classes

Follow the linked quartic note's concentrated/balanced split. For any polynomial for which every signed squarefree kernel occurs fewer than N^.378 times, use the multiplicative moment [as here](../green47-58-astra2/align-rough.md). Explicitly replace χ_p(D(x)) by the primitive character of the kernel evaluated at p, except for O(1) band primes per nonzero input by polynomial height. Exact zeros occur at O(1) points. Orient the prime averages by signs, take a fixed even moment 2j with P^j exceeding the squared conductor bound, and apply the multiplicative large sieve to coefficients on products of j primes. Their squared norm is ≤j! times the j-th power of the prime count by unique factorization. Thus the normalized moment averaged over the parent is O(N^(.378−.49) (log N)^j), proving the power estimate. This works with any fixed threshold exponent below .49, changing η.

Suppose a D-kernel has ≥N^.378 points on A. Retain those points X, trim the opposite side −B to |x|>N^.4899, and call it Y. If every D-kernel on Y had size <N^(.49−ε) for some fixed ε>0, the preceding argument would give sign balance on Y outside negligible log p/p weight in N^.0001<p≤N^.3779. At divisors of the fixed kernel, the polynomial's content and its squarefree part's leading coefficient or discriminant, discard the primes at negligible cost. Every other prime has two sign cells of sizes p/2+O(√p), by the quadratic character sum bound for the nonsquare polynomial after removing square factors. Include zeros in the cell occupied by X. Zero masses on Y are negligible in weighted average by counting divisors of nonzero D(x).

The supports of X and Y are disjoint by trimming. Write u for the fraction of X's sign cell used by Y. The sum of p times their two self-collision probabilities costs asymptotically at least

    2/(1−u) + (1/2)/u + 1/2 ≥ 5,

using half of Y's mass in each cell. Equivalently Cauchy in the first cell costs (1+1/2)²/(1/2)=4.5 and in the other .5. On the remaining primes up to N^.4899 the Y collision alone costs at least 1. With weights log p/(p log N), this gives

    5(.3779−.0001)+(.4899−.3779)=2.001 > 2,

contrary to the divisor collision bounds through the two cardinalities. Thus Y has some kernel with N^(.49−o(1)) points. Reversing the argument, keeping the original Y points or retrimming as needed, gives such a kernel on A too. Reflection does not change the estimates. The same argument applies starting on −B.

### Why there cannot be two different polynomial classes

Suppose D and E are inequivalent and both have the property. For each take the two large subsets just obtained, trimming the four above absolute value N^.48. At all primes between N^.001 and N^.48 outside negligible weight, the four quadrants of D and E signs each have density 1/4+O(1/√p), by the character bounds for D,E,DE. The distinct squarefree factors and their nonzero resultants have polynomial height, so the bad reductions cost negligible weight. Zeros add O(1/p) to density bounds.

Each of our four subsets occupies only its designated sign cell up to zeros. If both parents for either polynomial have the same sign, the sum of their support fractions is at most 1/2+o(1), and the other pair's sum is at most 1+o(1). Otherwise label the two signs so the first parent uses + in each coordinate. In quadrant ++ two of the four supports may occur, likewise in −−. In each of +− and −+ only one support may count at each residue since opposite parents are disjoint. Thus in all cases the sum of the four fractions is at most 1.5+o(1), even if the two subsets chosen inside a parent are disjoint. The four collision costs sum to at least 16/1.5−o(1). Integrated over weight .479 this exceeds their total allowance 4.

Remove content and square factors. If the remaining primitive polynomial has more than one irreducible factor F, points with fixed D-kernel d have F-kernel supported on the primes dividing d, the content and the nonzero resultant of F and the complementary squarefree factor. There are N^o(1) such signed kernels by the divisor bound. Pigeonhole on an almost full-size subset gives another exceptional polynomial F, contradicting uniqueness. Degree one is excluded by [quadratic propagation](../green47-58-astra2/align-semiprime.md). For degree two, completing the square on D(x)=d r² gives a norm equation of fixed nonzero polynomial-height norm. Factoring over the integers or in a quadratic field gives N^o(1) possibilities by the ideal-divisor and unit argument in [the curve proof](https://github.com/mikec-ai/math-research/blob/abefad229e17fc39cf4b6dbe729d12a9b2ca9be8/green58/shared-divisors.md).

### Small conductor of the possible exception

For its primitive irreducible representative F take one N^(.49−o(1))-sized kernel on each side, d and e. Each prime factor of d forces x into at most deg F classes because F is primitive. CRT therefore gives a progression of step |d| containing N^(.49−o(1)) points, and likewise for e. On each of the two chosen progressions the cost through N^(.49−o(1)) is ≥2 log(N^(.49−o(1)))−o(log N) by the single-sign support. Omit step divisors, of negligible weight. Counting differences of progression indices instead bounds that cost by log(N/|d|)+o(log N), hence |d|,|e|≤N^(.02+o(1)).

At primes where de is a square unit the two signs coincide. The combined collision cost is then ≥8−o(1), compared with ≥4 otherwise. Thus the log p/p weight of such split primes through N^.49 is at most (.01+o(1)) log N. In particular de cannot be a rational square. The remaining obstruction is a real primitive character of conductor ≤N^(.04+o(1)) with very small split weight. The elementary smoothing argument that controls the *count* of split primes in the original quadratic case does not by itself contradict this *weight* bound.
