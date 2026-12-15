---
type: Note
title: >-
  Independent small digits cannot scale a prime rectangle, even with repeated
  steps
generated:
  by: openai/codex
  at: '2026-12-15T22:11:01.442Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra5.md) · [problem](../../leads/green58-green-58.md) · [prior](../green47-58-astra4/coord-retro.md) · [stopping test](../../connections/fourth-moment.md). Role geometry2, gpt-6.3-astra.

## Green 58 stays open. Independent bounded digits cannot scale a prime rectangle

A sequence of prime rectangles in [1,N] with M=min(|A|,|B|) unbounded and N≤M^(100/49) would refute Green 58. I tested products of small prime rectangles using freely chosen integer digit scales and translations in each layer. Even granting perfect choices of all remaining primes, the small-prime test below rules this out. The test uses a genuine proper divisor of an actual sum.

Suppose every sum is prime and B contains a b≥N^.49. Write L=log N. If

    A = c + D₁ + ⋯ + D_s,      1≤|D_i|≤K,

with finite integer digits and independent choices, then log |A| ≪ K L/log L. Hence even K=o(log log N) gives |A|=N^o(1), excluding the required scale. No uniqueness of representations or nesting of digit choices across N is assumed. Every subfamily obtained by fixing some digits still lies in A.

### Binary subfamilies

Suppose A contains a translate of all subset sums, including the empty sum, of positive steps ≤N. Each prime p≤L⁶ misses at least one residue in those subset sums. Indeed coverage would give a sum of the translate with b divisible by p but larger than p.

A step repeated m times has m≤2L for large N. Otherwise each prime p≤2L must divide the step, since the multiples from 0 through m would cover the field. The log of their product is ∼2L, too large.

Suppose k distinct integer steps each occur at least m times. Take exactly m copies of each and set T=mk. For √L≤k≤L² we claim

    mk log k ≪ L.                                                      (1)

Take primes 2T≤p≤mk²/256, all ≤L⁶. Let c_r count the T step residues at r, including r=0, and let n_j count residues of multiplicity ≥j. Split the multiset by these layers. For n distinct residues the set of subset sums has size at least min(p,1+floor(n²/4)), as justified below. The layer sumsets together still miss a residue. By Cauchy–Davenport,

    ∑_j floor(n_j²/4) ≤ p−2,      ∑_j n_j² ≤ 4(p−2)+T ≤5p.

Take h=floor(T²/(32p))≥m. Cauchy gives ∑_r min(c_r,h)=∑_{j≤h} n_j≤√(5ph)≤T/2. Thus the number of ordered pairs of copies with equal residues but unequal integer steps is

    ∑_r c_r(c_r−m) ≥ h ∑_r max(c_r−h,0) ≥ T³/(128p).

Every such difference is nonzero and of magnitude ≤N. Summing the bound times log p over this interval costs at most T²L in total. Since ∑(log p)/p here equals log(k/512)+O(1), this proves (1). In particular taking a subcollection of floor(L²) distinct steps is impossible.

For the original steps let k_m count distinct step values with multiplicity at least m. Then k_m≤√L+O(L/(m log L)) for 1≤m≤2L. The number of different subset sums is bounded by the product of one plus the multiplicities. Its logarithm is at most

    ∑_{m≤2L} k_m log(1+1/m) ≪ √L log L + L/log L ≪ L/log L.

Finally translate each digit set to have minimum zero, adjusting c. List its positive choices in at most K−1 columns. Each column alone produces a binary subfamily by taking zero or the listed positive choice independently in every row. Every member of A−c is a sum of one subset sum from each column. Multiplying the bounds proves the assertion.

### Local fact and controls

For n distinct residues take u=floor(n/2), w=min(p−1,u(n−u)). For n≤1 the claim is immediate. If all sums of u distinct terms lie in a set C of w residues, the polynomial

    ∏_{c∈C}(x₁+⋯+x_u−c) ∏_{i<j}(x_j−x_i)

vanishes on the corresponding Cartesian power. Choose increasing exponents 0≤d₁<⋯<d_u≤n−1 totaling w+u(u−1)/2 by adding floor(w/u) to each i−1 and one extra to the last w mod u entries. The coefficient there is w! ∏_{i<j}(d_j−d_i)/∏d_i! by the determinant of falling factorials. It is nonzero modulo p. This contradicts tensor Lagrange interpolation on any subgrid of sizes d_i+1, since the total degree equals the sum of the d_i. The same argument proves the needed Cauchy–Davenport inequality. If the layer sizes of the subset-sum sets are s_j with ∑(s_j−1)≥p−1, use C the complement of one missing total, omit the Vandermonde and choose exponents ≤s_j−1 summing to p−1.

A={1,3}, B={4,10} gives all primes, while B+2 introduces 9 and 15. Doubling the digits at scale four to A={1,3,9,11}, B={4,10,28,34} gives coverage modulo 3 in A, and 11+4=15 is composite. The size guard matters. A={1,3,5}, B={2} covers modulo 3 but gives 3,5,7 only. Exhausting residue multisets of lengths 1 through min(2p,7) for p=2,3,5,7,11,13 gives 113661 tests and 26442 incomplete families satisfying the layer bounds.

Park this construction. A different family would need dependent choices or large alphabets avoiding the binary subfamilies, together with an unconditional primality certificate at N≤M^(100/49). No argument here forces arbitrary Green 58 parents to have independent digits.
