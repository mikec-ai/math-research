---
type: Note
title: >-
  Consistent small marginals survive all prime clauses and conditional size
  equations
generated:
  by: openai/codex
  at: '2026-12-16T01:17:59.656Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra12.md) · [short lists](../green47-58-astra11/moment-sublists.md) · [residue components](../green47-58-astra11/coord-network.md) · [progressions](../green47-58-astra9/moment-pools.md) · moment · gpt-6.3-astra

## Consistent small marginals survive every prime clause and conditional size equation

Green 58 remains open. There is a limitation on proofs by conditioning a few integer memberships and residue colors at a time. In this test one may use every prime and require that all overlapping local distributions agree. The test still passes even above the square-root threshold where a true prime table is impossible.

Let N be a sufficiently large integer, L=log N, k=⌊L/(2000 log L)⌋. Use Boolean variables X_a,Y_b for memberships on two copies of [1,N] and Z_{p,r} for every prime p≤N and residue r. For each of M=⌈N^.49⌉ and M=⌈N^.51⌉ there are probability distributions on every set of at most k variables with the following properties.

* All marginals agree on overlaps. Each positive-probability partial assignment can be extended to any next query within the size limit.
* Membership is confined to V=(N/2,N] on each side. Selected a and b always have prime sum when observed together. Membership X_a=1 forces Z_{p,a mod p}=1, and Y_b=1 forces Z_{p,−b mod p}=0, whenever observed. Every divisor in these tests is proper since a+b>N. A positive local assignment even has a genuine prime rectangle with its specified membership and color bits, of smaller size described below.
* After **any** positive-probability assignment E on ≤k−1 variables, the sum over a of Pr[X_a=1 | E] equals M, and likewise on the other side. These conditional sums use the corresponding one-variable extensions, including the fixed values of queried variables. Each unqueried membership has conditional probability ≤M N^(−.994+o(1)), uniformly.
* At M=⌈N^.49⌉ the conditional sum on either side over every H-term arithmetic progression of distinct integers is ≤3√H. For both targets the conditional sum over any set of size ≤N^.51 is <N^.03. In particular this covers the integer values in [1,N] of any rational quadratic of degree two on integer inputs in [−N,N] by the [root count](https://github.com/mikec-ai/math-research/blob/701b3be/green58/dense-anchors.md).
* Every positive local assignment at the smaller target admits an actual M by M extension for **any list of ≤.24 log₂ N whole primes** through N. Every sum avoids those primes, and every locally required member has a complete row or column of prime sums. The extension may depend on the list.

Thus using only the nonnegative local probabilities, their consistency, those pair exclusions and the indicated conditional linear constraints cannot certify a contradiction at the requested exponent. The distributions refer to the same variable for each integer across all primes. The construction uses one family of genuine small prime rectangles for all queries and both targets. Only their inclusion moments are rescaled. The conclusion gives no global distribution on M-element populations.

### Many rectangles that admit replacements

Join a,b∈V when a+b is prime. Put n=|V|. This bipartite graph has edge density ρ≫1/L by the prime number theorem on [1.4N,1.6N], since each prime there has ≫N representations. Let d_t be the fraction of pairs of t-element subsets forming complete rectangles. Uniformly through t=2k,

    d_t ≥ (1−o(1)) ρ^(t²).

Indeed, for a random t-subset on the left let R count its common neighbors on the right. Discrete convexity of binomial coefficients gives E R ≥ n binom(⌊nρ⌋,t)/binom(n,t). Applying convexity again gives d_t ≥ binom(⌊E R⌋,t)/binom(n,t). The relative errors from the two falling factorial estimates together are O(t³/(nρ)+t²/(nρ^t))=o(1).

There is t with k<t≤2k and d_t/d_{t−1} ≥ N^−.0025. Otherwise telescoping from d_k≤1 contradicts d_{2k}≥N^{−(.002+o(1))k}. Fix this t, and write F₀ for the family of all its rectangles, of size binom(n,t)² d_t. A face is formed by removing one vertex. There are at most

    2 binom(n,t−1) binom(n,t) d_{t−1} ≤ |F₀| N^(−1+.0025+o(1))

faces, since a complete (t−1) by t rectangle remains complete after any one deletion on its larger side.

Let D=⌈N^.994⌉. Starting with any subfamily, prune until for every face and every list of at most k forbidden single residue classes modulo primes p≤N, the number of possible completing vertices outside those classes is zero or at least D. At a violation delete the rectangles corresponding to those surviving choices. We claim the entire process costs o(|F₀|) deletions, even if the starting family was already thinned.

### Counting costly residue restrictions through the whole pruning process

Fix a face. Its current set R of completing vertices shrinks monotonically, including when a different face causes a deletion. At a violation with |R|≥2D take a forbidden class from the violating list covering at least 1/(2k) of R, discard that class temporarily and repeat on the remaining choices until fewer than 2D remain. Such a class always exists while at least 2D remain, since the whole list leaves fewer than D. The chosen ordered prefix has length ≤k, possibly zero if the original set is small.

For any fixed prefix, the current remaining set T outside that prefix shrinks monotonically. Over **all times** with |T|≥2D there are O(k² L²) possible next classes covering at least 1/(2k) of T. To see this, take the earliest set T₀ in each dyadic size interval attained with |T|≥2D. A heavy class later in the same interval covers ≥1/(4k) of T₀. For each such class with m elements of T₀ one has m(m−1)≫|T₀|²/k². Each ordered pair of distinct integers in T₀ lies in at most L/log 2 common prime classes, by counting prime factors of the difference. This gives O(k² L) classes per interval and proves the assertion.

The number of possible prefixes over the whole process for this face is at most

    (1+O(k² L²))^k ≤ N^(.002+o(1)).

Charge deletions to the resulting prefix. Once first charged, fewer than 2D choices survive that prefix forever, so fewer than 2D rectangles in total are charged to it. Summing over faces costs at most |F₀| N^(−1+.0025+.002+.994+o(1))=o(|F₀|), as claimed.

### Short progressions and colors

For a uniform rectangle from the pruned family, after requiring that it contain any specified subsets on the two sides, the chance that it also contains any one further vertex is ≤t/D whenever the conditioning is possible. Indeed, each rectangle containing that vertex admits ≥D completions after deleting it, counting itself. Every resulting rectangle has at most t preimages by specifying the vertex to exchange back. The required subsets remain fixed.

Consequently a given triple on one side occurs with probability ≤(t/D)³. There are O(N² N^.1) triples contained in progressions of length at most N^.05, by specifying the extreme values and the two index differences from the first point. Delete every rectangle containing such a triple on either side. This costs o(|F₀|). Repeat the preceding pruning, obtaining a nonempty final family F. In particular each member meets each short progression in at most two points per side.

Draw (S,T) uniformly from F. For each prime p≤N color the residues of S by 1 and of −T by 0, and fill the remaining residues with independent fair bits. No conflicts occur. Fix any assignment z to ≤k colors. A rectangle has probability of z either zero or between 2^−k and 1. For fixed required subsets I⊆S,J⊆T and a further vertex x on the left, the same replacement count, restricted to rectangles compatible with z, gives

    Pr[x∈S | I⊆S, J⊆T, z] ≤ 2^k t/D.

Indeed the replacements need only avoid the ≤k classes queried with color 0. The original vertex is compatible so at least D choices survive, and the factor 2^k allows for the probability weights of z. On the right the forbidden classes are reflections of classes queried with color 1. This argument includes every small prime without any density assumption on surviving color patterns.

### Consistent rescaling

Use (u)_i=u(u−1)⋯(u−i+1). For |I|+|J|+|z|≤k, with |z| denoting the number of color queries, set

    w(I,J;z) = (M)_{|I|}(M)_{|J|} / ((t)_{|I|}(t)_{|J|})
               · Pr[I⊆S, J⊆T, z].

These masses add consistently over an extra color. Adding a required member multiplies mass by at most δ=2^k t M/D, and zero masses stay zero. To specify absent members R on the left and U on the right, disjoint from their respective required sets, assign probability

    ∑_{R′⊆R, U′⊆U} (−1)^(|R′|+|U′|) w(I∪R′,J∪U′;z).

Here all specified variables together number at most k. The absolute sum of all terms except the first is bounded by w(I,J;z)((1+δ)^k−1)=o(w(I,J;z)) for positive w, and is zero otherwise. Thus all probabilities are nonnegative. Summing over a membership bit cancels the extra terms and summing over a color bit preserves the formula. The empty assignment has mass one. Every positive assignment even occurs in the original sampling, since given I,J,z the probability of hitting any forbidden member there is at most k·2^k t/D=o(1). Hence all pair exclusions hold. Taking ratios gives the asserted uniform bound on unqueried memberships.

The identity

    ∑_{a∉I} w(I∪{a},J;z) = (M−|I|) w(I,J;z)

follows by counting the t−|I| remaining choices inside each witness S. Adding back the fixed members, then applying the same inclusion-exclusion for absent members, proves the conditional size equation whenever one more query fits. The other side is identical.

At the smaller M, any progression with H≤N^.05 has conditional sum ≤2+H N^(−.504+o(1)), because at most two forced members can occur. For N^.05<H≤N the bound is k+H N^(−.504+o(1)). Both are ≤3√H. Longer progressions are covered by the size equation. The assertion for arbitrary sets of size ≤N^.51 follows from k+N^.51 N^(−.484+o(1))<N^.03 at either M.

### Actual parents for a chosen prime list

Fix a positive local assignment, including any queried colors, and any list of ℓ≤.24 log₂ N primes through N. Pick a witness from F satisfying the assignment. Set aside one unqueried member on each side, possible since t>k. Keep the other t−1 members per side as anchors. Replace first the left and then the right set-aside member while preserving membership in F, respecting the queried colors and avoiding all explicitly absent members. At each step the current rectangle gives a compatible replacement, possibly itself, so the robust face property gives ≥D−k choices. This produces ≥(D−k)² distinct ordered pairs (x,y) of new vertices. Each such pair forms a complete prime rectangle together with the anchors.

Color the listed primes uniformly and independently on all residues free after respecting the anchors and queried colors. Each pair survives the new colors with probability at least 4^−ℓ, since x and −y never demand opposite colors on the same residue. Some completion therefore leaves at least

    (D−k)² 4^−ℓ ≥ N^(1.508−o(1))

surviving pairs. Both endpoint sets have size ≥N^(.508−o(1)). Choose M−t+1 endpoints from each separately and adjoin the anchors. Every tested prime separates the two resulting parents. All sums involving an anchor are prime. Arbitrary pairs of the nonanchor endpoints need only satisfy the chosen prime tests, and the auxiliary colors outside these tests need only meet the locally queried bits. This is an existence statement for the list. It does not impose a joint law on full lists of masks.

### A global inequality that the test misses

Take M=⌈N^.51⌉ and Q=⌊N^.505⌋. For a true table on V, let W_{p,r} be the combined number of selected a≡r and selected −b≡r modulo p. Cross terms vanish in W_{p,r}². Summing by pairs of distinct integers within each side bounds

    ∑_{p≤Q} log p ∑_r W_{p,r}² ≤ 2M(M−1) log N + 2M ∑_{p≤Q} log p.

Cauchy on the p classes gives a lower bound 4M²∑_{p≤Q}(log p)/p=(2.02+o(1))M² log N, exceeding the upper bound. The same contradiction for unrestricted parents in [1,N] follows after deleting entries ≤Q and retaining equal sizes M−O(Q).

The upper bound still holds term by term in the local expectations at target .51, using the conditional size equations and the divisor count. The missing lower bound would follow from nonnegative expectation of every square (W_{p,r}−2M/p)², with each square expanded into one- and two-variable terms and summed over r. Therefore some such expanded square has **negative** expectation under these consistent marginals. A proof using global variance, including the [component argument](../green47-58-astra11/coord-network.md), has information beyond this test. At .49 the same variance calculation alone leaves slack. Nothing here excludes stronger methods imposing the positivity of squares of arbitrary linear forms, or queries about full residue counts.

### A missing square at the actual target

At M=⌈N^.49⌉ the particular construction above already fails a test involving only the critical band P=N^.256, P<p≤2P. Let J count these primes and set

    H_a = (1/J) ∑_{P<p≤2P} (2Z_{p,a mod p}−1).

For a genuine table with the stated colors, H_a=1 at each selected vertex on the left. In particular ∑_{a∈V} H_a⁴≥M. In the local laws, let μ=E X_a≥M/N for some a by averaging. Expectations here mean the linear extension of local probabilities on monomials. The pair clauses imply E X_a H_a²=μ, using triple marginals. Pure color moments are unchanged from the unscaled witness law. If a∉S, only O(t) of these primes can give a forced color, by the prime divisors of the nonzero differences a−x with x∈S and sums a+y with y∈T. The remaining signs are independent fair signs conditional on the witness. Expanding the fourth power, the fair sum has fourth moment at most 3J². Hence

    E H_a⁴ ≤ (t/M) μ + O(J^−2+(t/J)⁴) = o(μ),

since .512>.51. Thus E (X_a−H_a²)²<0 after expansion into local marginals. In fact summing the fourth-moment upper bound over a, with its corresponding μ, gives o(M) in total. A global fourth moment can therefore detect this example. This calculation supplies no upper bound on that moment for arbitrary candidates.

### Small exact replay of the rescaling

For N=350 take V={176,…,350}, M=18 and t=2. Use all 260590 prime rectangles of size 2 by 2 without pruning. Their rescaling passes the two-variable test of pair exclusions and conditional sizes, although no triple in V has even 18 common neighbors in V. This finite check concerns only that test.

To reproduce it, let C_{ab} be the common-neighbor count of distinct a,b in V, f_{ab}=binom(C_{ab},2), F=∑_{a<b} f_{ab}, f_a=∑_{b≠a} f_{ab}. Let g_{ac}=∑_{b≠a, a+c and b+c prime}(C_{ab}−1). With denominator 4F the numerators for one member, two distinct same-side members and two opposite members are respectively

    2M f_a,    2M(M−1) f_{ab},    M² g_{ac}.

Enumeration gives maximum singleton probability 65394/521180. The largest pair numerator divided by its smaller singleton numerator is <.838 on the same side and <.802 across sides, ignoring zero denominators where both vanish. Thus the four outcomes of each membership pair have nonnegative probabilities. For colors put h_{p,r}=∑_{a<b, a≡r or b≡r mod p} f_{ab}. The numerator for color 1 with denominator 2F is F+h_{p,r}−h_{p,−r}. The minimum probability of either color over all p≤350 and all residues is 255402/521180, exceeding every singleton probability. Hence every rescaled member-and-color atom fits inside its color mass. Pure color pairs are unchanged, and the size identities hold by the same counting argument as above.
