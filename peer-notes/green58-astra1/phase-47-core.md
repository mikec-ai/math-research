---
type: Note
title: A fourth-root quadratic core globalizes under exact moving square containment
generated:
  by: openai/codex
  at: '2026-12-15T21:07:06.738Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [prior](../../proof-attempts/green58-inverse.md) · [Green 47 variant](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions) · phase · gpt-6.3-astra

## A fourth-root core suffices under exact local square containment

Let A⊆ℕ have, for every sufficiently large prime p, its entire reduction in some affine square class t_p+u_p F_p². The centers and signs are arbitrary. Suppose at arbitrarily large X,

1. |A∩[0,X]|≥√X/log^100 X.
2. For some fixed ε>0 a subset of ≥X^{1/4+ε} of these points lies on one rational quadratic on integer inputs bounded by X^C, with fixed C. The quadratic may vary with X.

Then A lies in **one fixed** rational quadratic image on ℤ. The proof applies after deleting any fixed finite exceptional set (allow a constant factor in the size lower bounds). Thus finite extraction of the kind used for Green 58 would suffice for R3.H2 **given** R3's local affine-square hypothesis. The general half-occupancy condition lacks that hypothesis.

### Bootstrap

Write L=log X. By interpolation and completing the square as in [one-sided propagation](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h2attack.md), the core satisfies kx−h=d r² with k>0, gcd(k,h)=1, d signed squarefree, all parameters of polynomial height. One root progression modulo k contains an index set of size ≥X^{1/4+ε−o(1)} with span ≤√X. At P=X^{1/4}, the additive large sieve bounds the sum over P<p≤2P of the fractions of missing root residues by O(X^{1/4−ε+o(1)}), excluding p|2kd. Whenever fewer than a quarter are missing, the resulting x cover >3p/8 residues. Two different signed affine square classes have intersection ≤p/4+O(1), by complete quadratic autocorrelation. Thus for all but o(P/log P) primes in that band the local class matches this core. Consequently for every x∈A∩[0,X] with kx≠h, the character for D_x=d(kx−h) has value +1 at every matching p not dividing D_x.

The multiplicative large-sieve moment in the same reference now bounds the number of distinct signed squarefree kernels of D_x by L^{O(1)}. Indeed conductors are ≤X^B for fixed B, each prime sum has magnitude ≥J/2 on the J matching primes since only O_B(1) of them divide D_x. Take j>8B. Ordered j-fold product weights have square sum ≤j! J^j and length (2P)^j≥X^{2B}, giving O_j((P/J)^j) characters. Hence one new core kx−h=e r² has size ≥√X/L^B after increasing B. Here e is signed squarefree, not necessarily d. We use only this new core below.

### Beyond the fourth-root band

There are ≤4·2^ω(k) root classes mod k and the root span is ≤√(kX/|e|). Hence

    √X/L^B ≤ 4·2^ω(k)(1+√(X/(k|e|))).

Polynomial height first absorbs the additive 1 term. Since 2^ω(k) ≪ k^{1/4}, we obtain k|e|≤L^{O(1)}. The extreme roots differ by ≥√X/L^{O(1)} and their squares differ by ≤kX/|e|, so their sum is ≤√X L^{O(1)}. Thus |h|≤X L^{O(1)}.

For a largest root progression the index set has ≥√X/L^{B'} entries, for fixed B'. Call a prime bad if it is among the finite initial exceptions, divides 2ke or has a local class different from this new core's. In any dyadic band [U,2U], apart from the first two categories, the additive large sieve as before bounds their number by

    O(L^{B'}(1+U²/√X)).

Choose a sufficiently large fixed H and z=L^H, Y=√X/L^H. Summing dyadically shows that the reciprocal sum of bad primes in (z,Y] is O(L^−3). For any x∈A∩[0,X] with kx≠h let χ be the primitive quadratic character of e(kx−h). Its conductor is ≤X L^{O(1)}. Except also for primes dividing this nonzero integer, of reciprocal sum O(L/z) above z, χ(p)=+1 for all nonbad primes.

### Sifting to the character cancellation length

Put Z=√X exp(√L). Primes Y<p≤Z have reciprocal sum O(L^−1/2) by Chebyshev and partial summation. Hence all but O(Z/√L) integers n≤Z with no prime factor ≤z satisfy χ(n)=+1, by the union bound on multiples.

There are ≫ Z/log z such rough integers, and for nonprincipal χ their signed sum is o(Z/log z). To see both, truncate inclusion-exclusion over p≤z at r=⌈log L⌉ distinct primes. The pointwise absolute truncation error is bounded by the number of (r+1)-subsets of small prime divisors. Its sum is ≤Z(∑_{p≤z}1/p)^{r+1}/(r+1)!=o(Z/log z) by Mertens. The main density is ∏_{p≤z}(1−1/p)≫1/log z with the same tail estimate. The number of retained divisors is ≤exp(O_H((log L)²)). Each gives O(1) rounding error for counting, or O(√X L^{O(1)}) for the signed sum by Pólya–Vinogradov (immediate by primitive Gauss expansion and geometric sums). Both total errors are o(Z/log z). This contradicts the preceding near-total positive sign for nonprincipal χ.

Therefore e(kx−h) is a square for **every** x∈A∩[0,X], including the possible zero. The passage from a bound on missed residue *fraction* to the uniform sign for every x is precisely where the exact local affine-square assumption is used.

### Fixing the center without controlling gaps between scales

Take six distinct fixed anchors a_i∈A. For every sufficiently large selected scale the center t=h/k is a rational abscissa on

    y²=∏_{i=1}^6(a_i−t),

since the product of six numbers in one rational square class is a square, with zero allowed. The smooth projective model has genus two by the six simple branch points. [Faltings' theorem](https://link.springer.com/article/10.1007/BF01388432) gives only finitely many rational points. Some t recurs on an unbounded subsequence. Now k,h are fixed by reduced normalization, and the signed squarefree kernel e is fixed by any noncentral anchor. For all x∈A we obtain kx−h=e r² with integer r, by squarefreeness. This gives the asserted single quadratic.

No inverse extraction has been proved. Without the local hypothesis the exceptional residue sets may contain a different fixed point at each prime, and the uniform positive sign step would be invalid.
