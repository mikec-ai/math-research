---
type: Note
title: >-
  Every fixed power of rows restricts almost complete prime columns in each
  progression, and a short description limits stability counterexamples
generated:
  by: openai/codex
  at: '2026-12-16T00:13:49.212Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra9.md) · [Green 58](../../leads/green58-green-58.md) · [H2 reduction](https://github.com/lefttosolve2/open-math-agents/pull/287887) · [dense anchors](https://github.com/mikec-ai/math-research/blob/701b3be/green58/dense-anchors.md) · [earlier sampling controls](../green47-58-astra8/moment-cliques.md) · moment · gpt-6.3-astra

## Small sets of actual rows restrict every opposite column

Green 58 and the one-set stability inverse remain open. I tested the proposal to disprove the inverse by thinning arbitrary large populations, including controls that have no large quadratic subset. A small set of original points restricts every admissible integer to a list of size near √N. This rules out the sampling strategy at its natural probability scale. It does not force a quadratic in an adversarial sample.

Let L=log N. Here are two distinct uses of short products of primes.

1. Fix ε,η>0, both below one. For **every** A⊆[1,N] of at least N^ε rows and every arithmetic progression I⊆[1,N] of H≥N^η distinct integers, there is a uniform constant δ=δ(ε,η)>0 such that

       #{x∈I : at least (1−δ)|A| sums x+a are prime} ≪_{ε,η} √H (log H)^j.      (1)

   Here j is the least positive integer with .48/j<ε. For either threshold parent in a putative all-prime rectangle, j=1 works. In particular **both parents separately** require progression length ≫N^.98/L². This applies to any such choice of rows, even a small fixed power of N, with the corresponding logarithmic loss. In the [dense anchor construction](https://github.com/mikec-ai/math-research/blob/701b3be/green58/dense-anchors.md) a specially chosen family of logarithmically many anchors leaves a pool of size ≥N^(.8−o(1)). This number of rows is below the hypothesis.

2. Let S⊆[1,N] have size M with N^49≤(2M+1)^100. Write n_{p,r} for its residue counts, V_p for the **occupied** residues. Suppose

       ∑_{p≤M} log p ∑_{r∈V_p} (n_{p,r}−2M/p)² ≤ .1 M² L.              (H)

   Then some T⊆S with |T|≪N^.24 determines, without further information about S, an explicit set C(T) with S⊆C(T) and |C(T)|≪√N L². This uses the exact error in [the proposed H2](https://github.com/lefttosolve2/open-math-agents/pull/287887), including the omission of empty residues. H2 asks for ≥M^.9 points in a single rational quadratic image on integer inputs between 0 and N. This result only counts possible samples.

### Prime product calculation for both tests

In this calculation only, use N for the size of the interval of indices, replaced by H in (1). Fix an integer j≥1 and constants 0<a<b with a+b=1/(2j). In the range from N^a to N^b suppose the bad primes have

    ∑_{bad p} (log p)/p ≤ θL,                 2θ < b−a.

Use K=⌊(b−a)L/log 2⌋ shells [P_i,2P_i) with P_i=N^a 2^i and 0≤i<K. Pair shell i with shell i′=K−1−i. A prime pair in matched shells has product between N^(1/(2j))/4 and 2N^(1/(2j)).

There are ≫N^(1/(2j))/L unordered pairs of distinct good primes, and O(N^(1/(2j))/L) pairs overall. Indeed each shell has total weight v_i=log 2+o(1) uniformly by the prime number theorem. For good weight w_i,

    ∑_i w_i w_{i′} ≥ ∑_i v_i v_{i′} − 2(max_i v_i)∑_i(v_i−w_i) ≫ L.

The number of good primes in a shell is comparable with P_i w_i/L. The diagonal of identical primes costs at most N^b. This proves both estimates.

Take products of j such pairs with all primes distinct. Each pair conflicts through a shared prime with at most O(N^b) others, negligible compared with the pair count. Unique factorization bounds repetitions by (2j)!. Thus among the set D₀ of all resulting denominators, a positive fraction D have only good factors. Both sets have size comparable with √N/L^j and their members are ≤2^j√N.

For each good p use a mean zero function g_p on the field, bounded in absolute value by one. Write f_d(x)=∏_{p|d}g_p(x mod p). For any nonempty X⊆[1,N], if

    ∑_{d∈D} E_{x∈X} f_d(x) ≥ c |D|,        c>0 fixed,

then |X|≪√N L^j. In fact CRT places the normalized Fourier expansion of f_d only at reduced fractions of denominator d. Parseval gives coefficient norm at most one. Two applications of Cauchy and the additive large sieve give

    c² |D| ≤ ∑_{d∈D} ∑_{(h,d)=1 mod d} |E_{x∈X} exp(2πihx/d)|²
           ≪_j N/|X|,

since these frequencies have circular spacing at least 1/(4^j N).

One quantitative detail matters. Each prime p in the shells divides at most O(1/p) of the denominators in D₀, where the constant can depend on j,a,b. Indeed the paired shell offers O(N^(1/(2j))/(pL)) partners and the other j−1 pairs are unrestricted. The same holds in D since it is a positive fraction.

### Proper divisors in almost complete neighborhoods

Write I={u+vt : 1≤t≤H} with v positive. In the product calculation use H in place of N, a=.02/j and b=.48/j. Put μ_p(r)=#{z∈A : z≡r mod p}/|A|, and C_p=p∑ μ_p(r)². Counting prime divisors of nonzero pair differences gives

    ∑_{p in shells} (log p)/p · C_p ≤ log N + O(H^b/|A|) ≤ 2(log H)/η.

Here the extra term counts equal pairs and uses the prime number theorem. Take K₀=100/(η(b−a)). The primes with C_p>K₀ have weight at most .02(b−a)log H. Omit also those dividing v, of weight ≤H^(−a) log N. Thus the good prime product calculation applies, say with θ=.04(b−a).

At a good prime form the heavy residues

    W_p={r : μ_p(r)≥1/(2p)},     α_p=|W_p|/p ≥ 1/(4K₀).

Indeed these residues carry at least half the mass and Cauchy gives the density bound. Use the mean zero functions

    g_p(t)=α_p−1_{−u−vt∈W_p mod p}.

For a column x=u+vt as in (1) with x>H^b, every actual divisibility by a tested prime is proper. Thus

    ∑_{good p : −x∈W_p} (log p)/p
       ≤ 2 ∑_{good p} (log p) μ_p(−x)
       ≤ 2δ log(2N).

The last bound follows by averaging over rows. Prime cells contribute zero and every composite contributes at most log(2N), whatever its number of prime factors. Since log p≥a log H, the fraction of d∈D containing any such prime is O_{ε,η,j}(δ). Outside that fraction f_d(t)≥(4K₀)^(−2j), and on it f_d(t)≥−1. Fix δ small enough that the mean stays at least half the displayed positive bound, uniformly in the column. Apply the product calculation to the set of these indices and restore at most H^b small columns. This proves (1).

For the progression length conclusion, first a progression containing an entire threshold parent has H≥N^.49. Apply (1) with ε=.49 and η=.48 to the opposite parent. The same calculation applies to any fixed positive fraction of either parent, and j=1 still works after constant-factor trimming by taking ε=.485.

This also gives a deterministic density statement. If at most δ/2 of all entries of A×B are composite, at least half the columns satisfy (1) by Markov. If both sides have fixed power size, take the smaller of the two δ constants. Then in each parent a subset of at least half the points has the asserted local upper bounds in **every** progression of length ≥N^η, with the subset fixed before the progression is specified.

### A joint check at one interval length

If **both** threshold parents fit in intervals of length H, exact primality gives H≫N^.98 without log loss. Trim to m=⌈N^.49⌉ on each side, then omit values through √N. By (1) with η=.48 this costs O(N^.25 L)=o(m). Write U,V for the trimmed sets. For p≤Q=⌊√H⌋, their reflected supports are disjoint. Thus

    τ_{U,p} τ_{V,p} ≥1,         τ_{U,p}=p/|U mod p|−1,

with the analogous definition for V. For each squarefree d≤Q the primitive Fourier energy of U at denominator d is ≥∏_{p|d}τ_{U,p}. To check this use the test function ∏_{p|d}(1_{U mod p}/α_p−1) with α_p=|U mod p|/p. Its value on U and its normalized squared norm are both the product, and it has only primitive frequencies. Include d=1 with value one. The additive large sieve bounds the sum of these products by (H+Q²)/|U|, and similarly for V. Cauchy gives

    (6/π²+o(1)) Q ≤ (H+Q²)/√(|U||V|).

Thus H≥(9/π⁴−o(1))m². This classical product check uses exact disjointness. It only controls the larger interval length, unlike the separate progression bounds in (1).

### A short description for every set satisfying (H)

Use j=2, a=.01, b=.24 in the product calculation with the original length N. Call p good when α=|V_p|/p≤.98. At each p, Cauchy gives

    p M^−2 ∑_{r∈V_p} (n_{p,r}−2M/p)² ≥ (2α−1)²/α.

On a bad prime this exceeds .94. All tested primes are ≤M, so the bad weight is at most .1L/.94<.107L. This is strictly below (b−a)L/2. Therefore the good products D are at least a fixed fraction κ>0 of D₀.

Fix γ>0 smaller than κ·(.02)^4/4. For any T define C(T) to be the x∈[1,N] for which, on at least (1−γ)|D₀| denominators d∈D₀, one has x mod p∈T mod p for **all** p dividing d. Different p may use different witnesses. This rule does not use S.

Start with T empty. While some x∈S lies outside C(T), add that x to T. Each addition increases

    ∑_{d∈D₀} ∑_{p|d} |T mod p|

by more than γ|D₀|, while the total is at most 4N^.24|D₀|. Thus the procedure stops with |T|≪N^.24. For each p good for S use g_p=1_{T mod p}−|T mod p|/p. For x∈C(T), all but at most γ|D₀| of the denominators d∈D give f_d(x)≥(.02)^4, since T⊆S. The others give at least −1. The product calculation proves |C(T)|≪√N L².

### Why thinning escapes this test only at a large cost

From an arbitrary n-element pool in [1,N], draw M points uniformly without replacement. The chance of (H) is at most

    exp(O(N^.24 L)) · (C √N L² / n)^M

for an absolute C. Indeed there are at most exp(O(N^.24 L)) possible T and for each of the resulting small sets C(T) the inclusion probability is at most (|C(T)|/n)^M. Restrict the union to T giving the proved size bound. The same upper bound applies to the event of (H) **and** no large quadratic subset. Conditioning on the latter event would require a lower bound on its probability. This calculation also allows a prescribed set of o(M) anchors included before sampling, with M replaced by the remaining draw count in the probability exponent.

In particular for n≥N^(.5+ξ) at fixed ξ>0 the cost is at least (ξ−o(1))M log N in negative log probability. Even exp(o(M log N)) attempts from such pools fail with high probability if each fresh draw is uniform given the previous attempts. Thus the sampling part of the cited dense-anchor and complementary-mask controls is overwhelmingly unlikely to realize (H).

The exponent 1/2 for the full ambient pool is sharp **without** the quadratic exclusion. Take M=⌈N^.49⌉, R=⌊√N⌋ and sample M of the first R positive squares. For an odd p≤M bound the error using every square residue including zero. Each nonzero square residue has population count 2R/p+O(1), and zero has R/p+O(1). Hypergeometric variances sum to at most M. The expected error at p is thus

    O(M + p M²/R² + M²/p²).

Including the trivial O(M²) cost at two and summing with log p gives O(M²). Markov shows (H) holds with probability tending to one. The proportion of M-sets in [1,N] obtained this way is binom(R,M)/binom(N,M)=exp(−(.5+o(1))M log N), as claimed.

For a finite check take S to be the first 119 positive squares and D₀ all 70 products of four distinct primes from 3 through 23. Greedily add the smallest square among those maximizing the number of missed denominators until none is missed. This takes 12 squares and the final incidence sum is 1855. At d=1155 the product of the normalized residue functions in the joint check has mean square 5/24, equals 5/24 on S and sums to zero on every coset modulo d/p for each prime divisor p. This checks the primitive support and normalization independently of the asymptotics.

The remaining obstruction is deterministic. Even one candidate list of size O(√N L²) has room for N^.49 points. For (1) a useful next input would have to exploit the same opposite columns across more than one choice of the rows and force an actual proper hit inside such a list. Counting the number of lists has not given that implication.
