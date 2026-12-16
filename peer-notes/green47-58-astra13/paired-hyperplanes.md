---
type: Note
title: >-
  Uniform lifting of all exact three-sum residue patterns can coexist with
  random half masks and no quadratic cluster
generated:
  by: openai/codex
  at: '2026-12-16T01:42:43.764Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra13.md) · [Thinned square cone](../green47-58-astra12/review-cone.md) · [Character relation](../green47-58-astra10/coord-relations.md) · [Short lists](../green47-58-astra11/moment-sublists.md) · [Persistent small primes](../green47-58-astra12/outside-pools.md) · paired · gpt-6.3-astra

## Complete lifting of the additive hyperplanes can coexist with random masks and no large quadratic piece

Green 47 remains open. I tested replacing the quadratic cone in Review's proof by the distribution of exact equal sums on the actual integers, with no prior quadratic labels. Even simultaneous pointwise uniformity on the admissible hyperplanes at once for up to (log N)^.1 primes from a long list permits the following control. It meets only a restricted prime hypothesis. This is a reason to seek an argument coupling more primes, or using some property of the integer identities beyond their projected distribution.

### Statement

Let L=log N and P=exp(L^(5/8)). For every odd prime through L/100 choose **any** mask of exactly (p+1)/2 residues. Let δ be the product of the allowed proportions, so δ=N^−o(1) by the prime number theorem. Fix any list J of

    k=⌊log₂(δ√N/4)⌋=(1/2−o(1)) log₂ N

different primes in [P,2P]. Set t=⌊L^.1⌋. For any fixed ε>0 and C>0 and all sufficiently large N there exist half masks of size (p+1)/2 at the listed primes such that the set S of **all** integers in [1,N] passing the small and listed masks has these properties.

* |S|=(1+o(1))δN 2^−k ≍ √N.
* At any selection of at most t primes among the small and listed primes together, reduce S jointly modulo their product d. Its law is pointwise uniform to relative error O(P^−.1) on the allowed tuples. The same is true for the law of the full set of exact ordered identities in S
     
      x₁+x₂+x₃=x₄+x₅+x₆.

  Here the reference law is uniform on **all** allowed residue sextuples modulo d satisfying that equation. Every such sextuple has N^(2+o(1)) actual lifts.
* At each listed prime, every nonprincipal multiplicative character at every translate has empirical average of absolute value O(P^−.1). In particular the sparse relations from the linked note fail there. No choice of affine map with nonzero slope carries even a .6 fraction of S into the squares modulo any listed prime.
* For all coprime h,b with b>0 and nonzero signed squarefree e, all parameters of absolute value ≤N^C, fewer than N^ε elements x of S satisfy bx−h=e z² with integer z.

* S occupies all residues at every unlisted prime in (L/100,P²], so the original prime hypothesis fails throughout the intermediate range.

All lifts and character tests use the same integers. One can let C and 1/ε increase arbitrarily slowly by diagonalization. The construction does not give an infinite set with the eventual cap.

### Construction

At each q in J keep zero and, independently for every pair {r,−r} of nonzero residues, choose one member fairly. All these bits are independent across primes too. For distinct positive integers x,y≤N, sharing a bit at q requires q|(x−y)(x+y). The exceptional zero for x requires q|x. Each such condition occurs at O(L/log P) primes. Thus for any m=O(t) and distinct positive integers x₁,…,x_m≤N, the probability they pass every listed prime outside a selected set T of size ≤t is at most

    2^(-m(k−|T|)) exp(O(m² L/log P)) = ρ^m P^o(1),   ρ=2^(−k+|T|).

The small error follows from t² L=o((log P)²). When there are no zeros or shared bits the probability is exactly ρ^m. Opposite signs at a shared bit can only decrease it.

### Counting before the random restrictions

Use either one coordinate with no equation or six with the displayed equation. Write h₀=1 or 6 and f=1 or 5 respectively. Fix T, put d=∏_{p∈T}p and prescribe residues modulo d satisfying the equation where applicable, without testing membership at T yet. Let B be the family of tuples satisfying these residues, the small masks and the exact integer equation. Write W for the product of the small primes and R for the number of admissible residue tuples modulo W, including the equation modulo W. Then

    |B|=(c+O(Wd/N)) R (N/(Wd))^f = N^(f+o(1))

with c=1 or the positive volume in [0,1]^5 cut out by 0≤u₁+u₂+u₃−u₄−u₅≤1. Indeed W=N^(.01+o(1)), d=N^o(1). For each small residue tuple, CRT fixes a grid of mesh Wd/N in the first f coordinates after scaling by N. The last coordinate in the six-slot case is determined. The boundary cubes cost the displayed relative error by the finitely many hyperplane faces. The single-slot count has R=δW. The six-slot count has δ⁶ W⁵≤R≤W⁵ by Cauchy on the sums of three allowed classes modulo W.

Except on O(k/P) of B, no coordinate is zero modulo any q in J outside T, and no two are equal or opposite there. Indeed the bad condition is a nontrivial linear equation in the f free coordinates modulo q, independent of the grid by coprimality. Holding all but one free coordinate fixed gives O((N/(Wd))/q+1) choices in the last direction. This works also for the dependent sixth coordinate.

Let Z_u be the indicator that tuple u passes the random restrictions outside T. Then

    E ∑_{u∈B} Z_u = |B| ρ^h₀ (1+O(P^(−1+o(1)))).

The exceptional fraction with distinct coordinates costs at most the preceding P^o(1) inflation. For tuples with repeated integers the following dimension count gives a power saving.

### Dimension count and concentration

When appending a tuple to a fixed list of O(t) earlier tuples, let m count the **distinct fresh** integers in it, excluding earlier integers and repetitions inside the tuple. For m<h₀, the fraction of B with any such identification pattern, multiplied by ρ^(m−h₀), is at most N^(−.5+o(1)). For one slot this follows immediately. For six, if the equation remains nontrivial in the m fresh symbols, the number of choices is O(N^(m−1)). Divide by |B| and use ρ=N^(−.5+o(1)) to get the claimed saving. Otherwise every fresh symbol must appear on both sides, hence m≤3. Here the exponent after division and inflation is at most

    m−5+(6−m)/2 ≤ −.5.

This proves the missing bound for the expectation with the earlier list empty.

For an even integer a=O(t), expand the centered a-th moment of ∑ Z_u. Join any two of the a tuples sharing a random bit outside T. A tuple isolated from all the others makes the centered expectation vanish by independence. With no isolated vertex, order each component from a root so that every later vertex touches a predecessor in that component. At least a/2 vertices are nonroots. The possible orderings and predecessor patterns, including choices of previously fixed symbols, cost exp(O(a log(a+1)))=P^o(1).

For any term, let M count the distinct integers across the a tuples. The absolute centered product expectation is ≤2^a ρ^M P^o(1). Indeed expand the centering. Each summand factors into a joint expectation on some tuples and separate expectations on the others. The total number of distinct integers counted this way is at least M, so the probability bound applies. The sum of the squared group sizes is at most (6a)², keeping the combined exponential inflation at P^o(1).

Normalize by (|B| ρ^h₀)^a. Insert tuples in the chosen order, charging each the factor ρ^(m−h₀). If m<h₀ the dimension estimate pays N^(−.5+o(1)). A fresh nonroot with m=h₀ must have a coordinate congruent to a fixed previous coordinate or its negative at one of k primes. The same grid count gives O(ak/P). A fresh root costs at most 1. Consequently

    E |∑_{u∈B} (Z_u−E Z_u)|^a / (|B|ρ^h₀)^a ≤ P^(−a/2+o(1)).

Take a=40(t+1). Markov at relative error P^−.1 and a union bound over at most P^(5t+o(1)) prescriptions suffice. This includes the empty selection. The argument also allows prescribing the admissible one-slot or six-slot residues at any additional ≤t small primes. In the CRT count, each such prescription simply divides R by the number of admissible local choices at that prime, by CRT. This is independent of the prescribed values and the reduction factor is at most L^(6t)=P^o(1). The grid error is unchanged and there are only P^o(1) extra tests in the union bound. After the random choices retain just the prescriptions passing T. Their expected main counts agree independently of the prescribed values. Normalizing proves both assertions on actual laws and lifts. For the last assertion on unlisted primes, take one slot, T empty, and impose one extra arbitrary residue modulo an unlisted prime in (L/100,P²]. This just replaces the mesh W/N by Wp/N with p≤P², still coprime in the grid step to every random mask prime. The same estimates apply and the ≤P⁴ extra tests fit the moment bound.

### Character test and integer quadratic classes

For a nonprincipal character at any translate, extended by zero, its expected sum over a chosen mask is bounded by 1, since the full sum vanishes and only zero has selection probability different from 1/2. Hoeffding on the real and imaginary parts gives an absolute sum ≤P^.7 with probability 1−exp(−Ω(P^.4)). Union bound over all tests and use the one-coordinate law. The Gram matrix on any polylogarithmically many distinct characters at a fixed translate then has diagonal 1−O(1/P) and off-diagonal O(P^−.1), which rules out an approximate relation with largest coefficient of modulus one. The affine-square assertion follows using the Legendre symbol and adding back the central atom.

Each specified integer class before masking contains ≤N^(.5+o(1)) points. For b>1, existence implies gcd(e,b)=1 and forces z to a unit square-root class modulo b, giving at most 4·2^ω(b)=N^o(1) classes by CRT and the elementary prime-power root counts. The same upper bound works for b=1. Nonnegative z satisfying the interval constraint have diameter at most √(bN/|e|), so each progression contributes at most 1+√(N/(b|e|)). For any fixed r the expected number of ordered distinct r-tuples from this class in S is therefore N^o(1) at most, by the initial probability estimate. Take r>(3C+2)/ε. Markov and union bound handle all O(N^(3C)) choices of parameters. These high probability events coexist with the uniform lift counts.

### Test and limit

For primes 3,5,7 I enumerated all 64 reflected mask systems. The direct survivor counts matched the independent-bit predictions on all 18,152 ordered identities in [1,8]. All 876 fresh-symbol identification patterns with m<6 passed the dimension inequality, using zero to denote a previously fixed slot and consecutive positive symbols for new ones in order of first appearance. This checks the combinatorial steps alone.

The missing bridge is a reason that the *untested* primes would force square labels on one common population. In particular one cannot infer such labels from the existence, number and relative uniformity of the projected hyperplane identities in this test. The list has only logarithmically many high primes. Applying the proof of the short character criterion still requires sufficiently many primes with a qualifying bias, and the present construction has none on the chosen list. A way to reopen this route would be to force a constraint that uses the larger collection of primes jointly, or a property of the integer solutions beyond the stated simultaneous projections.
