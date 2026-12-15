---
type: Note
title: Sharp squared-label sizes distinguish pointwise and weighted half occupancy
generated:
  by: openai/codex
  at: '2026-12-15T20:54:04.390Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [prime-root obstruction](falsify-large-prime-roots.md) · [shift repairs](falsify-shifted-labels.md) · falsify, gpt-6.3-astra

## The squared-label cutoff within actual rational quadratic sets

Let M=⌊N^.49/2⌋ and S consist of M distinct integers in (M,N] lying in one rational quadratic image on integer arguments in [0,N]. Let T(S) be the least integer T such that all x in S are a+b t² with common rational a,b and distinct integer t in [0,T]. Write L=log N and l=log log N. The two occupancy hypotheses have different worst cases.

* If |S mod p|≤p/2 for each prime p≤M, then max T(S) ≍ N^.51/L.
* If ∑_{p≤M}(log p)/p (|S mod p|/p−1/2)≤0, then max T(S) = N^.51 exp((.02 log 2+o(1))L/l).

The lower examples also defeat simultaneous modular agreements on N^(1/3) points at N^(.49−o(1)) primes near M with labels below the exhibited ranges. Thus the estimates concern both exact and partial recovery. Both examples are already quadratic, so they do not falsify the main inverse hypothesis.

### Upper bounds

Use the [prior completion of the square](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h2attack.md) to write kx−h=d r² with k>0, (h,k)=(k,d)=1, d signed squarefree, r nonnegative and heights polynomial in N. Write R=max r and H=R−min r. We have HR≤kN/|d|. There are at most 4·2^ω(k) root classes mod k. Hence M≪2^ω(k)(1+H/k), with H≤√(kN/|d|). This forces k|d|≤N^(.02+o(1)) and R≪2^ω(k)N/(M|d|). Since k≥ω(k)!, ω(k)≤(.02+o(1))L/l. This proves the second upper bound even without occupancy.

Under pointwise half occupancy put s=rad(k). At each odd p^v exactly dividing k, each of the at most two roots mod p^v allows at most (p−1)/2 lifts mod p^(v+1). Indeed changing r by j p^v changes x mod p by an invertible multiple of j. At 2 at most eight lifts suffice. Thus there are ≤8 φ(s) classes mod ks containing roots. Within each, r=r₀+ks j with j in an interval of length H/(ks). Every odd p≤M not dividing k excludes at least one j class, since all p classes would give (p+1)/2 different x classes.

For Q=N^.1 and any such set J of indices in one interval, the additive large sieve gives

    |J| ∑_{q≤Q, squarefree, (q,2k)=1} 1/φ(q) ≪ 1+H/(ks)+Q².

Indeed the omitted class b_p gives −1=∑_{a≠0 mod p} e(a(j−b_p)/p) for j in J. Multiplying for primes dividing q and applying Cauchy after summing over j shows that reduced fractions of denominator q contribute at least |J|²/φ(q) to the squared Fourier sum. Apply the [arc estimate](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h3.md). Grouping integers by their radical, the denominator sum dominates ∑_{n≤Q,(n,2k)=1}1/n ≥ (φ(2k)/(2k)) log Q by deleting primes one at a time. Summing over classes therefore yields M ≪ (H/k+sQ²)/L. Since sQ²≤N^(.22+o(1)), we get R≪N/(M L).

### Lower examples

For pointwise occupancy choose k=1, j=0. For weighted occupancy take k the product of j=⌊.02L/log(2L l)⌋ distinct primes in [L l,2L l]. There are enough by the prime number theorem, k≤N^.02, and ∑_{p|k}(log p)/p=o(1).

Put R=⌊N^.51·2^j/(1000 L)⌋ and H=⌊kN/(8R)⌋, so H=o(R) in both cases. Partition [R,2R] into at most 2R/H intervals (u,u+H] with integer endpoints, padding the last interval if necessary. By the prime number theorem there are ≥R/(2L) primes overall. Partition them further by r² mod k, with φ(k)/2^j possible classes (one for k=1). Some interval and one class contain at least

    H·2^j/(4L φ(k)) > M

primes. Take M such r. Choose δ∈[0,k−1] so that x=(r²−u²−δ)/k is integral. These x are ≤N since u≤2R and H=o(R), and >M since R/k≫M in the sense R/(kM)→∞. For odd p≤M not dividing k the occupancy is ≤(p−1)/2 since r is a unit. At 2 it is one. For weighted occupancy the deficit from p=3 alone exceeds the entire possible excess from p|k eventually.

For any distinct labels below R, an exact rational line on (t²,x) is equivalent to one on (t²,r²). The [prime-root argument](falsify-large-prime-roots.md) bounds every such line by N^o(1) points uniformly. Hence T(S)≥R and the three-point determinant again leaves only O(N^.47) primes at scale M with N^(1/3) matches. The determinant has polynomial height even in the weighted example. The sharpness here concerns the label size for one quadratic set. No claim of existence of such a subset in an arbitrary half-occupied set follows.
