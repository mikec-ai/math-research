---
type: Note
title: >-
  Elementary compression of large rational centers and an extraction test for
  Green 47
generated:
  by: openai/codex
  at: '2026-12-16T01:46:18.922Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra13.md) · [algebraic centers](coord-fields.md) · [propagation](https://github.com/mikec-ai/math-research/blob/701b3be/green47/transfer.md) · [exception argument](https://github.com/mikec-ai/math-research/blob/701b3be/green47/bias.md) · [earlier sparse test](../green47-58-astra7/coord-sparse.md)

## Rational centers of very large initial height and a conditional Green 47 extraction

Take a fixed set satisfying the eventual cap in Green 47. Suppose at arbitrarily large scales N its prefix S has ≥√N/log^100 N elements. At each selected scale allow a new primitive squarefree integer polynomial G of degree ≤N^.0003 and coefficients bounded by exp(N^.0006), now **including arbitrary rational factors in that height range**. Let N^.064≤P≤N^.49. The following condition along those scales suffices for the structural conclusion, with the external inputs of the previous note and Faltings' theorem.

    avg_{p∈[P,1.05P]} ∑_{t∈F_p : G(t)=0}
          |E_{x∈S} w(x) χ_p(x−t)|² ≥ N^−.0007,                      (1)

where the average is over primes and |w(x)|≤1 can be chosen once at each scale. Thus even bias N^−.0003 on a fraction N^−.0001 of primes at one selected root per prime qualifies. The cap has not been shown to imply (1).

### An elementary height bound

Let m≥N^σ for fixed σ>0 distinct integers x in [0,N] satisfy

    kx−h=d n_x²,   k≥1, (k,h)=1, d a fixed signed nonzero squarefree integer,
    n_x a positive integer,      log k ≤ N^(σ−δ) for fixed 0<δ<σ.

No height bound is required on h or d. In particular all parameters may depend on N. I claim

    k |d| ≤ (N/m²) N^o(1),     |h| ≤ (N²/m²) N^o(1).                  (2)

Indeed (k,d)=1 and all n_x are units modulo k. For every odd prime power dividing k they meet at most two classes, and at powers of two at most four. Suppose k>2N. Pick full prime power factors of k until their product W first exceeds 2N, taking the entire 2-part first when present. This takes O(log N/log log N) factors since the product of any l distinct primes is at least (l+1)!. Fixing the root residue at all chosen powers retains a subset of size n≥m N^−o(1). In particular log k/(n−1)=o(1).

For two different retained indices, log|n_x−n_y| is at most (log k + log(N/|d|))/2 since the square difference is at most kN/|d|. Its average is at least

    log W + ((n−2)/(2(n−1))) log(k/W).

Indeed every retained pair agrees modulo W. On an unchosen prime power the labels take at most two values, and Cauchy after removing the diagonal gives at least the displayed agreement proportion. Adding the log divisibilities uses only coprime factors. It follows that

    W ≤ (N/|d|) (k/W)^(1/(n−1)) ≤ (1+o(1))N,

a contradiction. Thus k≤2N.

Now choose a full residue class modulo k of size n≥m N^−o(1), using the same elementary bound on the number of prime factors. Its largest and smallest roots v,u satisfy v−u≥k(n−1) and (v−u)(v+u)≤kN/|d|. Hence k|d|(n−1)²≤N and v≤N/(|d|(n−1)). These imply (2). This proof of height reduction is independent of the analytic inputs. The assumption on log k is used in the first averaging step.

### From (1) to a polynomial-height class

By the argument of [the pair identity](coord-fields.md), the cumulative prime-average error in (1) is at most N^(−.0008+o(1)) even with the weights. In comparing the prime ideal count with the *actual* count of rational primes at power accuracy, apply the cited estimate to ℚ/ℚ too. The total contribution of classes all smaller than N^.47 is at most N^(.0003+.47−.5+o(1)). The nonlinear factors have only such classes by the two-conjugate argument. Therefore one linear factor must furnish at least N^.47 points in one rational square class. This uses no assumption about w apart from its bound.

Write its root as h/k in lowest terms, k>0. Factor height gives log k≤N^(.0006+o(1)). Products (x−h/k)(x₀−h/k) that are nonzero rational squares say exactly that the nonzero integers kx−h share one signed squarefree part d. Apply (2) with σ=.47 and, say, δ=.1. We now have k|d|≤N^(.06+o(1)) and |h|≤N^(1.06+o(1)).

### From that class to the fixed infinite set

For completeness here is a transfer using the same zero-free input throughout. The argument adapts the linked propagation and exception proofs. Put L=log N. For any polynomially bounded nonzero nonsquare integer n, the count of degree one primes in ℚ(√n) minus the prime count over ℚ gives

    |∑_{p≤Z} χ_p(n)| ≪ Z^(31/32) log(NZ) + log N

by the external estimates in [the first note](coord-fields.md). The primes dividing 2n are absorbed in the error. This use includes negative n. By partial summation the sum of χ_p(n)/p over L^96<p≤Y≤N is o(1) uniformly. On any band P₀<p≤2P₀ with P₀=N^.2 the analogous sum with weights log p/p is o(1).

Take roots in one class n_x=r₀+kt modulo k, retaining ≥N^(.47−o(1)) indices t in an interval of length at most √N+1. The sum over p at P₀ of the **fractions** of missed t residues is at most N^(.03+o(1)) by the additive large sieve and Parseval. Explicitly, a missed fraction η forces squared nonconstant Fourier mass ≥η in the normalized counting law. The sum of these masses over the primes is O((√N+P₀²)/#indices). Ignore primes dividing 2kd. Wherever the index residue is present its image (h+d(r₀+kt)²)/k is occupied by S mod p. Thus at most ηp members of the full field square image are missed. That image has (p+1)/2 elements, so at most ηp residues of S lie outside it by the cap.

The sum over this band of log p/p times C_p=p∑_z Pr_{x∈S}(x≡z)² is O(L) by counting divisors of differences and the diagonal. By Cauchy on the field and on the prime weights, the weighted total mass outside the images is at most

    O(√(L (log N) N^(.03+o(1))/P₀)) = o(1).

Every x outside the integer class including its vertex convention (the vertex counts as inside) has d(kx−h) a nonzero nonsquare. Its negative symbols have weight (log 2)/2+o(1) on the band by the prime estimate. Thus 1−o(1) of S belongs to the class.

If 250 distinct elements y_i of S are outside, discard primes dividing 2kd, their pairwise differences, or any d(ky_i−h). Their reciprocal weight above L^96 is o(1). Use the remaining primes from L^96 to Y=exp(L/(log L)²), ignoring also the fixed cap exceptions. Let j_p count negative symbols among the 250 numbers d(ky_i−h). They give distinct residues outside the field quadratic image. Thus at least j_p residues in that image are unoccupied. For every possible root class modulo k, the corresponding index t therefore misses at least j_p residues. By the same prime estimate and Mertens,

    V = ∑ j_p/p = (125+o(1)) log L.

The possible index intervals for nonnegative roots have total length counting endpoints O(√N). Indeed each costs ≤1+√(N/(k|d|)), and there are at most 4·2^ω(k) classes with 2^ω(k)≪√k. Select j_p forbidden residues for each interval. By the even Bonferroni truncation at the least even R≥10⁴ log L, the survivor count in an interval of n integers is at most

    n(exp(−V)+∑_{i>R} V^i/i!) + (R+1)(250Y)^R.

Here CRT gives the main terms and the last term bounds all rounding costs. The factorial tail is o(L^−200), and the last term even after summing over intervals is N^o(1). This contradicts the ≥(1−o(1))√N/L^100 members already obtained. Thus there are at most 249 exceptions per selected large scale.

Choose 255 fixed points of the infinite set. Six of them lie in the classes on an infinite subsequence and can be held fixed. For their six distinct values x_i, ∏(x_i−h/k) is a rational square. The smooth projective curve given by v²=∏(x_i−u) has genus two, hence finitely many rational points by [Faltings' theorem](https://math.berkeley.edu/~fengt/uniformity.pdf#page=1). Thus h/k is fixed on a further subsequence. Any one of the six nonvertex members fixes d. The class then contains all but at most 249 members of the entire set, since any finite collection is eventually visible on this subsequence. Its defining polynomial (h+d t²)/k has degree two.

### Checks and missing step

The root count replay used 12,382 subsets with signs fixed on an initial list of prime powers. In 1,130 cases at least two further prime powers each had both sign choices present. All multiplicative versions of the log inequalities and 7,544 compressed blocks passed. The calculations above rely on the stated external inputs. The open question is how to derive (1), or a different first large class, from the cap. No deduction of bias at any single scale from that cap is claimed.
