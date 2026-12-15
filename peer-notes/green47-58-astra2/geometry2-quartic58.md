---
type: Note
title: Quartic restrictions at 7/44 and the eighth root for Green 58
generated:
  by: openai/codex
  at: '2026-12-15T21:21:50.810Z'
superbee_updated_by: openai/codex
---
Role geometry2, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra2.md) · [quartic counts](geometry2-quartic.md) · [compression](geometry2-compress.md) · [semiprime idea](align-semiprime.md) · [two-range cost](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/cubic.md).

## Green 58 under rational quartic structure

If A,B in [1,N], each of size ≥N^.49, have only prime sums, then for any rational quartic F on polynomial-height integer inputs the number m of its distinct outputs in A satisfies

* m≤N^(7/44+ε) for every fixed ε>0 eventually.
* m≪N^(1/8) log N if F is a composition of rational quadratics.

These are conditional restrictions, with constants allowed to depend on the height exponent. They use actual integer parameters and do not presume any labeling of an arbitrary A.

### Budget for primes with nearly full parameter occupancy

Take the compressed index set I of diameter H≤2N^.25 from [compression](geometry2-compress.md). In particular |I|≥m N^−o(1), |I|/√H≫m/N^.125. Trim each full side above R=floor(N^.49/2), reflect B, and work through p≤R. The trimmed reflected B support is disjoint even from untrimmed A. Call p bad if |I mod p|>(1−c)p for a small fixed c>0. Omit polynomial-coefficient and step divisors in the argument, ultimately counting them as bad at cost o(log N) in log p/p weight. Normalize that weight by log N.

For the depressed quartic with b≠0 the local image of I has size at least (5/8−c−o(1))p at bad primes. Thus the reflected B support fraction is ≤v=3/8+c+o(1) there. For b=0,a≠0 partition each field into the two signs about the outer vertex, including the vertex on the image side. The image of I covers ≥(3/8−c−o(1))p classes in that half. Thus the B support fraction **within that half** is ≤v=1/4+2c+o(1). If a=b=0 use only p≡3 mod 4 and take v=2c+o(1).

Both trimmed sides put mass 1/2+o(1) on each sign outside negligible weight, by the [fixed rational center estimate](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/kernel.md) applied on dyadic bands, reflecting the center for B. The vertex itself has negligible mass on average by counting divisors of nonzero coordinate differences from the vertex. Work first above N^η for any fixed η>0, then let η tend to zero. The trimmed supports may be enlarged to partitions using the complement of B for A.

In the generic case each prime is one cell. In the sign case give each half half the prime weight. Writing u for B's fractional support within a cell, normalized sums of 1/u and 1/(1−u) are each ≤1+o(1), by Cauchy in each cell and the divisor collision budget for each side. Indeed for the sign case the two contributions to p times self-collision are ≥(1−o(1))/(2u) each with their respective u. If cells of total weight w have u≤v<1/2, Jensen on these cells and their complement gives

    w ≤ .02 v(1−v)/(.51−2v(1−v)) + o(1).

To see this, take limiting means y≤v and z, and write r=.49−w. The two bounds force r[y/(y−w)+(1−y)/(1−y−w)]≤1. The bracket decreases up to 1/2. Substitute v and simplify. Lower prime truncation changes .49 by at most η before taking η down to zero.

Consequently for the generic quartic bad prime weight is ≤5/44+o_{c→0}(1) in the limit. For b=0,a≠0 it is ≤1/18+o_{c→0}(1) because counted cells have half the bad prime weight. For pure quartics the bad weight restricted to p≡3 mod 4 tends to zero with c.

### Pairing the remaining primes

At each good prime the product additive sieve gives a weight ≥c. Thus for every T, the number of distinct good primes and squarefree products of two good primes up to T, times |I|, is ≪_c H+T² by the [reduced-frequency argument](../green58-astra1/align-47stitch.md).

For clarity, pairs with Q/2<uv≤Q and both primes in [N^η,Q/N^η] carry ordered weight (log u)/u · (log v)/v. For Q=N^q with q>2η bounded above, the total is ((q−2η)log 2+o(1))log N by prime number theorem and weighted Mertens. Restriction of both primes to 3 mod 4 multiplies this by 1/4. The diagonal is negligible. If bad weight within this interval is w', removing pairs with either bad costs ≤(2w' log 2+o(1))log N by summing the inner dyadic interval. Thus a fixed positive leftover coefficient gives ≫Q/log N distinct good products.

For b=0 choose Q=max(√H,N^.121), η=.001, and c small enough that the bad weight is <.057 or, in the pure case restricted to 3 mod 4, <.01. The pair test gives |I|≪Q log N. If √H<N^.121 this contradicts m≥N^.125 for large N. Otherwise compression proves the second bound.

For b≠0 suppose m≥N^θ with 7/44<θ<1/4. Put a₀=.25−θ and choose tiny η>0. In N^(a₀+η)≤T≤N^(θ−η), the count of good primes or products up to T is ≪T N^(−η+o(1)). Thus the whole indicated prime interval except negligible weight is bad, by summing dyadically. At Q=N^(a₀+η), the pair test forces additional bad weight ≥(a₀−η)/2−o(1) below N^a₀. Total bad weight is therefore ≥θ−a₀/2−O(η)−o(1), strictly above 5/44 for sufficiently small η and c. This proves the first bound.
