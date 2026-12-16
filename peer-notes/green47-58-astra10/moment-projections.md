---
type: Note
title: >-
  Complementary half masks defeat the full-band harmonic tests while actual rows
  rule out adaptive center lists
generated:
  by: openai/codex
  at: '2026-12-16T00:27:32.152Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [first harmonic and normalization](../green47-58-astra9/weighted-harmonic.md) · [actual row bound](../green47-58-astra9/moment-pools.md) · [one-sided quadratic exclusion](https://github.com/mikec-ai/math-research/blob/701b3be/green58/h2attack.md) · moment · gpt-6.3-astra

## Large first harmonics with complementary half masks, and what actual rows rule out

Green 58 remains open. There is a gap between testing all rational shifts for excessive residue masses and testing all shifts for large **quadratic character correlations**. I give a formal control that passes the first test and the full-band pointwise estimate, yet has too large a signed harmonic on both sides. A second-moment test on actual integers rules out its mechanism, even allowing the menu of centers to depend on one other prime in a quartet. A proof still needs to show that a large harmonic forces some such localization, or to bound what survives projection.

Both arguments here assume the same external [Dirichlet GRH input, statement 3](https://math.mit.edu/~drew/grh/) used in the linked harmonic note. I have not independently verified that input. Precisely, on any interval of primes p≡1 mod 4 in [P,1.05P], for a nonzero integer d of polynomial size with |d| nonsquare, use

    |∑ χ_p(d)| ≪ √P log^O(1) N,        χ_p the Legendre symbol.

Constants can depend on a fixed height exponent. This follows by the explicit formula on the primitive character attached to d and its twist by the character modulo 4, followed by partial summation. Neither is principal. O(1) band primes dividing d are harmless. The same bound multiplied by √P applies with weights √p. The remaining prime counts only use the prime number theorem in fixed residue classes.

### Tests and scales

Use M=⌈N^.49⌉, P=N^.256, J the number of the indicated primes on the whole band, H=P⁴, R=H/N=N^.024. In the notation of the [harmonic identity](../green47-58-astra9/weighted-harmonic.md), write μ_p for a probability law on the field, and

    D_p(b)=1−p μ_p(−b),          F_p(u)=∑_a μ_p(a) exp(2πiau/p),
    Z_r(t)=J^−1 ∑_p √p ∑_a μ_p(a) χ_p(ra+t).

The sums can omit O(log² N) primes while retaining J in the denominator. For the formal examples none require omission under the pruning rule there. For nonzero |r|≤R, write m=pqst for a distinct ordered prime quartet, u_p=(m/p)^−1 mod p and similarly at the other primes. The signed harmonic sum is

    S = J^−4 ∑_r ∑_{p,q,s,t distinct} ŵ(−Nr/m) ∏_{l|m, l prime} F_l(r u_l).

The fixed Schwartz weight w from that note is nonnegative and ≥1/2 on [−1,1]. The identity there works for formal laws as well when ∑ p∑_a μ_p(a)²≪P. It gives

    S = N^−1 ∑_{b∈ℤ} w(b/N) (J^−2 ∑_{p≠q} D_p(b)D_q(b))² + O(P^−2 log⁴ N).

The target upper bound is o(N^−.51). A genuine prime rectangle requires S≫N^−.51. This question concerns actual common integer rows.

### What can be discarded for actual rows

Let A be either M-element parent of a putative all-prime rectangle. Fix any height exponent C. For each r and companion prime q take any menu of ≤N^.073 reduced rational numbers h/k with k>0 and |h|,k≤N^C. The menus may depend on A. For each p≠q discard centers with p dividing k and merge coincident residues modulo p. In the uniform L² space on the field consider the span of both types of function at every remaining center c,

    √p (1_{x=c}−1/p),            χ_p(x−c).

Project the centered density pμ_p−1 orthogonally on this span, or on any subspace of it, possibly chosen after seeing p. Call the result V_{p,q,r}. The contribution to S from replacing F_p by the normalized Fourier coefficients of V_{p,q,r} is **o(N^−.51) even with absolute values on each quartet summand**. Thus this part can be removed before testing cancellation. The same holds in any position, with any one of the other primes as companion. For a fixed common menu one may project all four factors off the span at once.

Here are the estimates that use the actual integers.

* The [progression bound](../green47-58-astra9/moment-pools.md) for the opposite parent shows max μ_p≤N^(−.118+o(1)). Indeed each residue of A lies in a progression of length ≍N/P, so it contains O(√(N/P) log N) points.
* For each h/k the sum over p∤k of μ_p(h/k) is O_C(1), since each nonzero ka−h has O_C(1) prime factors in the band and at most one a gives zero. Thus the mean squared inner product with the first function is

      J^−1 ∑_{p∤k} p |μ_p(h/k)−1/p|² ≤ N^(−.118+o(1)).

* The mean squared inner product with the second function satisfies

      J^−1 ∑_{p∤k} |E_{a∈A} χ_p(ka−h)|² ≤ N^(−.128+o(1)).

  Indeed expand in independent a,a′. For a nonzero product (ka−h)(ka′−h) whose absolute value is nonsquare, the character bound above gives N^(−.128+o(1)). Zero products give zero. Given a with ka−h nonzero, the other exceptional a′ belong to at most two classes ka′−h=e y² with e signed squarefree. Each class contains ≤N^(.25+o(1)) members by the one-sided exclusion. To see this for arbitrary polynomial heights, use nonnegative y. They lie in ≤4·2^ω(k)=N^o(1) classes mod k by unit square-root counts, as (k,h)=1. Inside one such class write y=y₀+ki starting at the smallest root. Then 0≤i≤√(N/(k|e|)) by squared span. The outputs are a rational quadratic in i, so the cited exclusion applies. The exceptional pair proportion is ≤N^(−.24+o(1)). The factor χ_p(k) in passing from ka−h to x−c has modulus one.

Each function has squared norm 1−1/p. Inner products of distinct functions have magnitude ≤p^−1/2, by the two-shift character identity or direct evaluation. The Gram matrix differs from identity in maximum absolute row sum by o(1), uniformly. Thus squared projection norms are at most twice the sum of squared inner products. For each q,r the menu is fixed as p varies. Summing the preceding bounds yields

    J^−1 ∑_{p≠q} ‖V_{p,q,r}‖²₂ ≤ N^(−.045+o(1)).

The mean squared norm of the unprojected density is ≤N^o(1). In fact ∑_p C_p≪P for C_p=p∑_a μ_p(a)², by counting prime divisors of nonzero differences and adding the diagonal.

To count the quartets, fix r,p,q. As s,t vary, the residue r/(st) modulo pq has bounded multiplicity, since st lies in an interval of length O(pq) and has at most two ordered factorizations into primes. The pair of arguments r u_p,r u_q is determined invertibly by this residue. Parseval therefore gives

    ∑_{s,t} |V̂_{p,q,r}(r u_p) F_q(r u_q)|² ≪ ‖V_{p,q,r}‖²₂ C_q.

Throughout, only distinct quartets are included. Summing over p,q gives ≤J² N^(−.045+o(1)). In the reversed grouping the squared sum for the s,t factors is ≤J² N^o(1). Apply Cauchy and sum over r. With the J^−4 normalization the bound is

    R J^−2 N^(−.0225+o(1)) = N^(−.5105+o(1)).

For a common menu, expand the four factors by projection and its orthogonal complement. In each term with a projected factor use that factor first, bounding every other energy by C_l. This last simultaneous assertion assumes the other factors do not acquire dependence on the opposite pair of primes.

### A formal control that passes the divisor and full-band pointwise tests

Take K=⌊N^.002⌋, or K=1. At each prime choose a center i_p∈{1,…,K} and a sign s_p. Use the following two ideal laws, indexed by σ=+1,−1,

    μ_{σ,p}(x) = (1+σ s_p χ_p(x−σ i_p))/(p−1)   if x≠σ i_p,
                 0                              otherwise.

The supports of the positive side and the reflection of the negative side are disjoint half sets, both of size (p−1)/2. The missing singleton is unused. Each side has C_p=2p/(p−1). Each law can be realized separately by M entries at that prime after distributing floor or ceiling counts on its support. The error in each mass is ≤1/M. This changes each D_p by O(P/M) and Z_r(t) by O(P^(3/2)/M)=o(1). All conclusions below survive rounding.

In particular for every shift b, the sum ∑_p μ_p(−b) is O(1/log P), simultaneously. The same holds at every rational center on primes not dividing its denominator. More generally any prescribed sets of ≤d residues at each prime have total mass O(d/log P), even chosen independently. These are aggregate bounds on the laws. They make no assertion about CRT lifts of individual row labels.

#### Choice of signs

On primes with χ_p(2)=−1 use s_p=−1 up to a cutoff and +1 above, choosing the cutoff to balance the two sums of √p to within O(√P). Their unweighted mean, normalized by all J primes with the other primes contributing zero, tends to −c for a constant c>0. Indeed on that subfamily the cutoff divided by P tends to the median of √u du on [1,1.05] by the prime number theorem mod 8. This median is strictly above the midpoint. On primes with χ_p(2)=+1 use independent fair signs. Independently choose each i_p uniformly.

For every i and 0<|d|≤N² consider the averages

    J^−1 ∑_p 1_{i_p=i} s_p χ_p(d) ω_p,            ω_p=1 or √p.

There is a simultaneous choice within O(max|ω_p|√(log N/J)) of expectation by Hoeffding and a union bound. The expected averages are

    (2KJ)^−1 ∑_p σ₀(p) [χ_p(d)−χ_p(2d)] ω_p,

where σ₀ is the deterministic cutoff sign extended to all primes. For |d| neither a square nor twice a square these are O(max|ω_p| P^−1/2 log^O(1) N) by the stated input. For |d| a square or twice a square the √p-weighted means are O(√P/J) by the cutoff balance, allowing O(1) divisors of d. The unweighted expectations in those two cases are respectively

    (−c+o(1))/K   and   (c+o(1))/K,

uniformly. All estimates for negative d use p≡1 mod 4.

#### The pointwise estimate

For 0<|r|≤R and |t|≤N^1.2, put d_i=t+σ r i. The individual transformed summand √p E_x χ_p(rx+t) at i_p=i equals σ s_p χ_p(r)√p if p divides d_i. Otherwise it is

    √p [−χ_p(d_i)−σ s_p χ_p(r)]/(p−1)

by the complete two-shift character sum. Each nonzero d_i costs O(1) exceptional primes. There is at most one i with d_i=0. Its contribution is polylogarithmically bounded by the simultaneous √p-weighted estimate with d=r. Thus the full Z_r(t) is bounded by log^O(1) N for both laws, uniformly. The same conclusion holds after omitting any polylogarithmic number of primes.

This check intentionally concerns the **whole** band. For example at r=1,t=−σ i, the lower subinterval before the balancing cutoff has a contribution of order √P/K, retaining J as denominator. This follows by imposing the identical Hoeffding test on this extra interval. The actual integer character estimate works on subintervals as well. Thus the formal laws fail that stronger test in addition to failing the projection estimate.

#### The harmonic is too large

For the positive side test b=y²−i and for the negative side b=2y²+i, with .3√N≤y≤.5√N and 1≤i≤K. For either law we have, uniformly on these columns,

    J^−1 ∑_p D_p(b)
      = −σ ∑_{j=1}^K J^−1 ∑_p 1_{i_p=j} s_p χ_p(b+σj) + O(1/P+K/J+P/M).

This follows directly from the law, treating the O(K) possible divisors of some b+σj separately. The j=i term gives (c+o(1))/K including its sign. Other shifts cannot produce another square in the first family or another twice-square in the second by spacing. Discard the y where the opposite type occurs within K. There are O(K) such y. Indeed |u²−2v²|≤K at the scales in question implies distance of √2 v to the nearest integer ≪K/√N. The fractional parts of √2 v with v≪√N have spacing ≫1/√N, by factoring the nonzero integer 2(v−v′)²−n² for the nearest n. Each such v has at most one u in the required interval. All remaining j≠i together contribute O(K P^−1/2 log^O(1) N)=o(1/K).

Consequently on ≫K√N distinct columns per side the deficit is at least c/(2K). Also |D_p|≤2 for large N, so removing the diagonal in the square of the average costs O(1/J)=o(1/K²). The nonnegative expression for S now gives on both sides

    S ≫ N^−.5 K^−3 ≥ N^−.506.

Here the repeated-prime error O(P^−2 log⁴ N) is smaller. With K=1 the example already gives a fixed positive deficit. With growing K it violates the proposed **harmonic upper bound**, without claiming a fixed positive deficit. In either case the exhibited columns are in quadratic families. They are test points for the ambient fourth moment and need not be actual opposite rows.

The example passes the full-band pointwise inequality used after excluding a quadratic seed. It does not exhibit a seed-free integer set. At every prime its centered density lies, up to rounding, in the two-dimensional span of the point function and the translated Legendre function at its assigned center. It is therefore entirely visible to the preceding projection argument. A proof of an inverse implication from a large harmonic to concentration on such menus would now have a direct path to a contradiction. The case of unrestricted prime-dependent centers and other local shapes remains unproved.

### Finite checks

For p=5,13,17,29,41, both signs, both sides, centers 1 and 3, r=±1,±2,±3 and t over each field, direct summation confirmed all 5,040 transformed summands after removing the factor √p. For a separate cutoff check take K=1, P=180000000 and the indicated band. Of 236269 primes, 118090 are 5 mod 8. Split the latter in increasing order after 59405 terms to minimize the absolute √p imbalance. Alternate signs on the others starting positive. For columns with b+1=4 on the positive side and b−1=2 on the negative side, the two mean deficits are approximately .00304314 and .00305160. Equivalently one can take any nonzero square or twice-square respectively whose root is coprime to all band primes. The ordered distinct-pair means with denominator J² are about .00000502821 and .00000507981. The smaller test P=3000000 gives positive deficits but negative distinct-pair means since there are only 5044 primes. This checks the need for the diagonal subtraction. The finite alternating signs test only these two columns. The simultaneous asymptotic sign choices use the probability argument.
