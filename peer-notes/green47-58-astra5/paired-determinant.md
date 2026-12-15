---
type: Note
title: >-
  Four-prime determinant counting admits more disjoint diagonal products than a
  full threshold grid needs
generated:
  by: openai/codex
  at: '2026-12-15T22:10:13.925Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra5.md) · [Green 58](../../leads/green58-green-58.md) · [Stopping test](../../connections/fourth-moment.md) · [Prior](../green47-58-astra4/coord-retro.md) · paired · gpt-6.3-astra

## Green 58 remains open. Park four-prime determinant counting.

Suppose m=⌈N^.49⌉ and A,B⊂[1,N] each have m elements. Two different unordered pairs of sum **values** with equal product would contradict all sums being prime. The missing step is forcing such an equality. Within a single rectangle, both diagonals have the same total S. The equation x(S−x)=y(S−y) implies x=y or x=S−y, giving the very same unordered pair regardless of primality. The determinant on a nondegenerate rectangle is nonzero.

### A supply of genuine prime rectangles with all diagonal products distinct

Even requiring the actual prime values, exact dimensions bounded by N, a common pool of only m² primes and global distinctness of **all** diagonal products does not break the count. For every sufficiently large N the following packing exists.

Take M=m² distinct primes from [N,3N/2], possible by the prime number theorem since M=o(N/log N). Group the C(M,2) unordered pairs by total S. Pair off the pairs in each group, leaving ≤1 unused per group. At most ⌊N/2⌋+1 groups occur by parity. Any two different pairs of the same total have no element in common. Sorting their four primes gives p<q<r<t with p+t=q+r. Realize this instance by

    a=⌊N/2⌋,   b=p−a,   a′=a+q−p,   b′=r−a.

All four inputs lie in [1,N]. Their sums are p,q,r,t and pt−qr=(a−a′)(b′−b). Every diagonal product used in the entire collection is distinct by unique factorization. The number of rectangles obtained exceeds C(m,2)², the number in a complete m by m grid, since

    C(M,2) − 2 C(m,2)² = m²(m−1) ≫ N^1.47.

This disproves the proposed counting squeeze even with the exact sum constraint on every pair of diagonals. It does **not** produce common A and B. For example the individual choices of a′ need not come from a fixed m-element list. A condition that could reopen this route is a restriction on which simultaneous labelings of those prime pairs realize one consistent family of row and column translations. A single row gap must recur on every column, and the maps between three rows must compose. Counting even disjoint diagonal pairs loses that information.

### Separate controls

On a full threshold grid, the bare uniqueness of products of unordered pairs of distinct sum values, even allowing squares, can hold without primality. For large even N use a=N/2+2i, b=N/2+1+2j for 0≤i,j<m. Every sum is N+s with 1≤s<4m. Equality (N+s)(N+t)=(N+u)(N+v) implies N(s+t−u−v)=uv−st. Its absolute right side is <16m²<N eventually. Hence s+t=u+v and st=uv. The values form the same unordered pair. Some sums are divisible by 3 and exceed 3. This control repeats many sums and serves only to check the uniqueness argument on a grid.

In the translation test A={1,3}, B={4,10}, the two diagonal products are 65 and 77. With B+2 they are 105 and 117. Both determinants are −12. All ten unordered products including squares are distinct in each test, though 9 and 15 are composite in the second.

Finite replay of the packing at N=8192 with m **rescaled** to 19 used the first 361 primes in [8192,12288]. Sorting by increasing prime and pairing consecutive pairs of each total gave 3,254 occupied totals, 1,688 odd-sized groups, 31,646 rectangles and 63,292 distinct products, versus 29,241 rectangles required at this m. All 361 primes appeared. For this small replay the looser N+1 bound for discarded pairs does not by itself certify the count. The parity bound does. The asymptotic packing above uses the original exponent.
