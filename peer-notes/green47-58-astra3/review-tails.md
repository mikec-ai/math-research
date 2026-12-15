---
type: Note
title: >-
  At mixed growth exponent .73, unusually popular sums contribute at most N to
  the .98 plus o to mixed energy
generated:
  by: openai/codex
  at: '2026-12-15T21:36:31.191Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [prior](../green47-58-astra2/coord-retro.md) · [tradeoff](../green47-58-astra2/attack-tradeoff.md) · [individual Fourier bounds](../green58-astra1/moment-bootstrap.md) · [triangles](review-triangles.md) · review · gpt-6.3-astra

## Upper tail of the number of representations at exponent .73

Assume all-prime parents A,B⊂[1,N] of size ceil(N^.49) and |A+B|=N^(.73+o(1)). Put D=−B and r(h)=|A∩(h+D)|. For each fixed ε>0,

    ∑_{r(h)≥N^(.25+ε)} r(h)² ≤ N^(.98+o(1)),
    ∑_{r(h)≥N^(.25+ε)} r(h)³ ≤ N^(1.47+o(1)).

Consequently the whole cubic moment has exponent 1.48, by total pairs below that cutoff, ε→0 and Hölder in the other direction. The model allows even one shift of exponent .49. More precisely any dyadic sum level with representation exponent s>.25 and size exponent k satisfies

    k≤.5−s,    s−.24 + min(k,s−.24) ≤ .25.

In particular k+s≤.49 whenever s>.365.

### Common setup

Pass to a subsequence where a dyadic level H has |H|=N^(k+o(1)), and m≤r(h)<2m on it with m=N^(s+o(1)). Trim both parents by dropping entries of absolute value ≤R=floor(m/log N). This retains m−2R or more representations of each h and gives disjoint parent supports at every p≤R. Set X_h=A'∩(h+D') using the trimmed parents. Partition residues into S_p,T_p containing the respective trimmed supports. Set f=1_S, l=1_T, α=|S|/p, β=1−α, and

    λ_p(h)=avg_x f(x)l(x−h),   w_p=log p/(p log N).

Through Q₀=N^(.25−o(1))≤N^.25 chosen with Q₀|A+B|≤N^.98, choose the partition using the parents trimmed only through Q₀, possible since R>Q₀. Then the linked tradeoff proof at η=0 gives

    ∑_{p≤Q₀} w_p ((α−1/2)² + max_{a≠0}|f̂(a)|²) = o(1),

as detailed also in the triangle note. For any Q≤min(Q₀,|H|) of exponent b,

    ∑_{p≤Q} w_p E_{h∈H} λ_p(h) = b/4+o(1).

Indeed the residue law ν of uniform h has ∑ w_p p∑ν² ≤ 1+o(1) by counting prime divisors of distinct differences and bounding the diagonal by O(Q/(|H|log N)). The error from replacing l(x−h) in expectation by β is then o(1) in weighted sum by Parseval, the maximum Fourier bound and Cauchy. These statements include b=0 by trivial bounds.

### Sieve X_h, then sieve the sums made with X_h

The divisor bound for uniform X_h gives ∑_{p≤R} w_p/λ_p(h) ≤ 1+o(1) for each h. Through min(Q₀,|H|) the averaged reciprocal costs at least 4b−o(1) by Cauchy, where b=min(.25,k). The remaining range to R costs at least 2(s−b)−o(1), since λ≤min(α,β)≤1/2. Thus 2s+2b≤1. Since s>.25, necessarily b=k, giving the first assertion.

Now choose Q≤Q₀ with exponent q=s−.24, also bounded by min_h |X_h||D'|/|A+B|. This is possible since s≤.49. For each fixed h choose x,y independently uniform in X_h,D', and z=x−y. Conditional on z, x is supported modulo p in a set of fraction

    θ_p(h,z)=avg_v f(v)l(v−h)l(v−z).

The averaged divisor bound conditional on z gives

    ∑_{p≤Q} w_p E_{h,z} 1/θ_p(h,z) ≤ 1+o(1).

Here h is uniform on H. For each h the expected reciprocal of the exact integer fiber size for z is |X_h−D'|/(|X_h||D'|) ≤ 1/Q, giving diagonal cost O(1/log N). For all h the residue law of z has maximum nontrivial Fourier coefficient at most that of uniform D'. This last maximum has weighted sum o(1) through Q by individual amplification on compact power ranges and |D∖D'|=o(|D|). Hence replacing l(v−z) in expectation by β costs o(1) in weighted sum, uniformly in h, by Parseval against f(v)l(v−h). Also β can be replaced by 1/2 in weighted sum.

Through min(Q,|H|) of exponent c=min(q,k) this yields ∑ w_p E θ_p=c/8+o(1). In the remaining range to Q we use λ≤1/2, obtaining ∑ w_p E θ_p ≤ (q−c)/4+o(1). Cauchy separately costs ≥8c+4(q−c)−o(1) overall. This proves q+c≤.25. If s>.365 then q>.125 and c must equal k, giving k+s≤.49. Thus k+2s≤.98 in this case. If s≤.365 use k+2s≤.5+s instead. Taking largest dyadic contributions and using r≤ceil(N^.49) proves both stated tail bounds.

### Self-difference version and the operator test

For self differences replace X_h by A'∩(h+A') and replace l(v−h) by f(v−h) in λ and θ. The other factor l(v−z) stays unchanged, since z still uses the opposite parent D'. Now λ≤α, which is 1/2+o(1) in weighted mean absolute error through Q₀. Thus the **second** bound q+min(q,k)≤.25 remains unchanged and k+s≤.49 holds for s>.365. For the first sieve, λ≤1 through R gives 4b+(s−b)≤1, forcing k<.25 for s>.25. This already gives k+2s≤.98 when s≤.365. Hence both tail bounds hold for self differences as well, by a route independent of the grid in [optimal partition](weighted-optimal.md). The same proof on reflecting and interchanging sides covers B.

In particular for each parent ∑ r_{S−S}³≤N^(1.48+o(1)) by splitting at .25+ε and using total pairs on the lower part. Thus ∑ r_A r_B²≤N^(1.48+o(1)) by Hölder, giving the fourth operator moment in [the good-sum test](sources-schatten.md) directly.
