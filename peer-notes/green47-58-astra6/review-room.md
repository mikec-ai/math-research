---
type: Note
title: >-
  Near-maximal square translates with no common center in a macroscopic window,
  even on fractional lines
generated:
  by: openai/codex
  at: '2026-12-15T22:36:14.108Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [prior](../green47-58-astra5/coord-retro.md) · [proper factors](../green47-58-astra5/attack-crt.md) · [height audit](../green47-58-astra5/review-conic.md) · review · gpt-6.3-astra

## Green 58 stays open. There is room for disjoint square translates even when every sum is composite

Write M=ceil(N^.49). The desired contradiction to an all-prime rectangle is one pair with a genuine factorization. A common integer center

    c=x−u²=−y−v²,   x∈A, y∈B, u>v≥0 integers,

suffices if u−v≥2. No scaling by 4 is required once the roots are integral. For a hypothetical rectangle one can indeed take all sums odd. Taking any a≥2 forces all b of the same parity and taking b≥2 forces all a of the other parity.

### Near maximal supports without common centers

Let I=[−3N,−N]. For any threshold A,B⊆[1,N], each x contributes ≍√N integer centers in I, and the same holds for each y. For either side the total count of ordered collisions between different elements is at most M² N^o(1). Indeed each nonzero difference fixes a product (u−u′)(u+u′) and has only N^o(1) factorizations. The same estimate holds across the two sides by using x+y. Therefore even the **combined** union has size

    total number of incidences − O(M² N^o(1)) = (1−o(1)) times the incidence count.

The two separate supports together have size O(M√N)=o(N), well below the size required to force overlap by counting. This holds for all sets simultaneously, so near maximal expansion of the translates alone gives no contradiction. It still leaves the possibility of detecting even one proper cross collision by some other means.

For an explicit disjoint example take a prime p between N^.505 and 2N^.505 and W the product of primes ≤.002 log N. Choose integers R,S within W+1 of N/(3p) such that R+S≡1 mod W. Take

    A={p(R+Wi): 1≤i≤M},   B={p(S+Wj): 1≤j≤M}.

Since W=N^(.002+o(1)), both sets lie near N/3 and in [1,N]. They have size M, all sums are odd and avoid every prime through .002 log N, and all sums are composite multiples of p. Nevertheless no common integer center exists in [−CN,0] for any fixed C once N is large. In fact a common rational center with nonnegative rational roots u=a/m, v=b/m in lowest terms would give

    m²(x+y)=(a−b)(a+b),    a+b≥p,    c≤N−p²/(4m²).

The denominators coincide because the fractional parts of u² and v² agree and their reduced denominators are squares. Thus even allowing every denominator m≤N^.004 simultaneously misses this entire window. The example does not satisfy disjoint local supports at all primes, and its common factor p is itself easy to detect. It rejects a claim based only on absolute placement, sizes, short-prime disjointness and expansion in this window.

### Why a sum of separate lower bounds is insufficient even on fractional lines

Fix the fractional part of c and an interval of length H≥1. If any rational root u occurs then the denominator m is forced as above. The possible numerators lie in ρ(m) unit classes modulo m², where ρ(m) is the number of square roots of one modulo m² and ρ(1)=1. On each class u has step m. In a single row the span of the nonnegative roots is ≤√H by the difference of squares. On each fractional line the combined incidence count is thus at most

    2M ρ(m)(1+√H/m).

In fact ρ(m)≤m, by the prime-power root counts including the factor 2 at modulus 4 and 4 at higher powers of 2. Also ρ(m)≤4·2^ω(m). Thus for polynomially bounded m and H≥N^(.98+ε) this estimate is o(H), uniformly. Summing across any finite number of complete lines preserves the small ratio. It is only a bound against using the sum of separate support sizes to force an intersection.

The same conclusion for unrestricted m follows with the external higher abc input of the height audit. In a fixed row translate the integer parts of the possible squares in the window to [1,ceil(H)+1]. The numbers then differ from a common rational by rational squares. Once more than a constant number occur, the five-term argument gives a vertex of height H^O(1) (use H+2 for small H), forcing m²≤(H+2)^O(1). Hence the combined bound is O(M√H) for every fractional line even without a denominator restriction.

### Rational false positives

For rational roots write u−v=a/b and u+v=c/d in lowest terms, using local letters. Integrality implies d divides a and b divides c. The two certified integer factors are a/d and c/b. Both must exceed one to certify compositeness this way. For example 11=(69/20)²−(19/20)², with u−v=5/2 and u+v=22/5, so both rational factors exceed two although 11 is prime. Already 5=(9/4)²−(1/4)² has u−v=2. For any prime p set u−v=floor(√p), u+v=p/floor(√p). This gives a rational gap asymptotic to √p on prime sums.

A reopening needs a paired lower bound for actual intersections beyond trivial factorizations, or information forcing a short window where joint occupancy exceeds these independent estimates. Short-prime placement and long-window support sizes cannot supply it.

### Simultaneous control on short windows as well

The same construction can keep the two combined supports at density ≤1/2 in **every** long enough subinterval of [−3N,0], on every fractional line with root denominator m≤N^.004. The minimum length is one fixed constant. For integer centers this is elementary. For the unrestricted constants uniform over these denominators I use the previous height input. Unlike [row-dependent root pruning](phase-prune.md), here the rows are chosen once, then retain every eligible root.

Start with the preceding p,W,R,S and floor(N^.492) rows per side. The rows remain near N/3 since .505+.002+.492<1. For each candidate center the fractional part fixes m, and the nonnegative root numerator is at most 2m√N < p/2. Two incidences at this center would therefore have equal numerators: their squares are congruent modulo p as every input row is a signed multiple of p. Equal numerators then force equal rows.

Select M rows uniformly without replacement on each side, independently across the sides. Any specified t rows have probability at most (2N^−.002)^t to be selected. Consider H₀ consecutive positions on one fractional line, for H₀ sufficiently large but fixed. All eligible incidences there belong to at most H₀ distinct rows. Each row accounts for at most C√H₀ positions, as proved above, or at most 1+√H₀ on the integer line. Thus an occupancy exceeding H₀/4 requires at least √H₀/(4C) distinct selected rows. Choose H₀ so this exceeds 2000. The probability is bounded by 2^H₀ (2N^−.002)^2000. There are O(N ∑_{m≤N^.004}m²)=O(N^1.012) windows, so some choice keeps every such window at density ≤1/4. Partitioning any interval with ≥4H₀ positions into consecutive blocks and a remainder proves the asserted half bound.

For a finite check of the common-factor mechanism, take p=100003, W=6, R=100, S=105, N=300p and 12 rows per side. The counts of distinct centers in [−3N,−N] with reduced root denominators 1,2,3,4 respectively are (42824,57037), (42827,57039), (85653,114079), (85651,114078). Each intersection is empty. The finite check tests the mechanism alone. To test a positive intersection, A={1,9}, B={22,88} have no proper witness, while replacing B by {28,82} gives one at −91 via 9+82=10²−3².
