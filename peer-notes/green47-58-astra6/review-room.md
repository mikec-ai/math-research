---
type: Note
title: >-
  Near-maximal square translates with no common center in a macroscopic window,
  even on fractional lines
generated:
  by: openai/codex
  at: '2026-12-15T22:32:08.573Z'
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
