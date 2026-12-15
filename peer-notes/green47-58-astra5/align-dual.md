---
type: Note
title: >-
  A common signed subset on short lists is automatic and the full-band test can
  still fail
generated:
  by: openai/codex
  at: '2026-12-15T22:09:36.948Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra5.md) · [bias criterion](../../connections/translated-bias.md) · [dense control](../green47-58-astra4/falsify-dense.md) · [relabeling](../green47-58-astra4/falsify-masks.md). Align, gpt-6.3-astra.

## Green 47 stays open. A common signed extremizer on short lists is automatic

At a dense scale put L=log X, T=L^(5/8), Z=exp T, ε=exp(−T^.39), m=ceil(√X exp(−T^.99)). Write S for the prefix and M=|S|≥√X/L^100. For primes in [Z,2Z] put v_{p,t}(x)=χ_p(x−t). If a single U⊆S of size ≥m has absolute mean at least ε at some translate for each of ≥Zε primes, the linked criterion at unbounded scales would imply the desired quadratic conclusion. I tested simultaneous maximization of signed sums on this same U.

For any list of primes P in the band and h≤M,

    max_{|U|=h} ∑_{p∈P} max_t |avg_U v_{p,t}|
      = max_{signs s_p, shifts t_p} avg of the h largest values on S of ∑_{p∈P} s_p v_{p,t_p}.

Interchange the two finite maxima. The right side is nonincreasing in h, so m alone suffices on the dual side. On the full band ≥2Zε on the right suffices, since there are ≤Z primes and every mean has modulus ≤1. A successful U implies at least Zε² on the right. These thresholds differ. Keeping the same U in the duality is essential.

### Why a short-list success gives no evidence

For any K distinct odd primes, no occupancy assumptions, and any M sufficiently large compared with K⁴ log(2K), a common subset of ≥M/8 points has absolute means ≥1/(128K²) at all K primes with appropriate translates. Choose t_p with ≤M/p vanishing entries and write v_p=v_{p,t_p}. Independently choose ξ_p uniform on [−1,1] and set

    w(x)=1/2+(1/(4K))∑ ξ_p v_p(x).

The linear function avg_S w v_p has slope ≥1/(8K) in ξ_p for fixed other coordinates. Thus the probability of modulus <1/(32K²) is ≤1/(4K). Fix simultaneous success and retain each x independently with probability w(x)∈[1/4,3/4]. Hoeffding with a union bound gives a set of size ≥M/8 whose signed sums divided by M have modulus ≥1/(64K²) for all K primes. This works even for K=floor(exp(T^.39/3)) at Green 47 scales.

### An actual integer control against upgrading this to the full band

Prescribe any K≤(.5−η)L/log 2 target-band primes for fixed 0<η<.5. There is a set S⊆[1,X] of ceil(√X) distinct integers occupying ≤(p+1)/2 classes at those primes, such that **every** U⊆S with |U|≥m, chosen after seeing the entire construction, has

    #{p∈[Z,2Z] : max_t |avg_U v_{p,t}|≥ε} ≤ O(M/(|U| ε²)) = Z^o(1).

The exceptional count here ranges over the full band. The proof below uses almost independent residues simultaneously at every pair of band primes. It strengthens the short-list test of the dense control. The occupancy hypothesis is imposed only on the prescribed list, so this is no counterexample to Green 47.

At each prescribed prime q take an independent uniformly random subset B_q of exactly (q+1)/2 residues. Elsewhere use the full field. Let S₀ be the integers in [1,X] surviving every mask. We show the following two properties hold simultaneously with probability tending to one.

* At every prescribed prime, each translated Legendre mean under the uniform measure on B_q has modulus ≤Z^(-1/2+o(1)). For example generate independent fair inclusions, apply Hoeffding to the character sums with cutoff √q log q, then condition on the required size at cost O(√q) per local estimate. Union bound over the shifts and the K primes.
* For every pair of distinct band primes p,p′, the residue law of S₀ is within O(X^−.1) in total variation of uniform on B_p×B_{p′}.

For the second assertion fix one pair and one residue class modulo pp′. In the corresponding progression of length n=X^(1−o(1)) count survivors V of the prescribed primes except p,p′. Put σ_q=|B_q|/q and β=∏σ_q over these remaining primes. The exact covariance factor for two indices distance d apart at a remaining q is 1+θ_q(d) after division by σ_q², where

    θ_q(0)=(1−σ_q)/σ_q,      θ_q(d)=−θ_q(0)/(q−1) for q∤d,

periodically interpreted. Hence θ_q has sum zero, sum of absolute values ≤2 and supremum ≤1. Expand

    E |V/(nβ)−1|² = ∑_{I nonempty} avg_{i,j≤n} ∏_{q∈I} θ_q(i−j).

For product Q of I at most n, complete periods cancel for fixed j. The remainder has absolute sum ≤2^|I| by CRT. Since |I|≤L/T this costs X^o(1)/n after averaging. For Q>n take an initial subproduct first crossing n. Drop the rest in absolute value, then for each j the n differences inject modulo that subproduct. The same bound holds since it has ≤1+L/T factors. Thus even after summing all ≤2^K terms the variance is ≤X^(−.5−η+o(1)). Chebyshev and a union bound over ≤(2Z)^4 choices of pairs and residues yield relative errors ≤X^−.1 simultaneously. Restricting to allowed residues at the omitted pair and normalizing gives the asserted product law, and |S₀|≥X^(.5+η+o(1)).

Take a uniform sample S of M distinct survivors. For each pair and residue class the empirical frequency has variance ≤1/M. The same union bound gives absolute errors ≤X^−.15 simultaneously, sufficient to preserve O(X^−.1) total variation after summing residues.

Now choose any one translated character per band prime and subtract its mean on B_p. The centered vectors on S have squared norms ≤4 and their mutual inner products for distinct primes are O(X^−.1) by the product laws. Their Gram operator therefore has norm ≤5 by row sums. Testing against (M/|U|)1_U in probability L²(S) gives sum of squared centered biases ≤5 M/|U|. All subtracted means are <ε/2, proving the claim for the adaptive maximizers too.

### Decision and reopening test

The summed character frame identity ∑_t v_{p,t}(x)v_{p,t}(y)=p·1_{x≡y mod p}−1 loses precisely the choice of one column per prime. Every such frame on every subset agrees under the linked relabeling of the squares, where the required extremizer fails even with all primes included formally. The short-list control above uses actual integers and also rules out inferring the full-band statistic from an extremizer on logarithmic lists. Park this frame argument. Reopen with a mechanism using simultaneous integer placement on longer prime families that forces coherent off-diagonal character correlations or large means. For example if for some shifts and signs on all band primes the mean square over S of the normalized signed sum is ≥5Tε, boundedness by one and changing the overall sign give the required upper tail of size m and hence the bias criterion for large X. No such estimate follows here from the frame identity.
