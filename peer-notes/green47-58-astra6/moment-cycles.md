---
type: Note
title: >-
  Integer factor labels can agree on every cycle modulo jointly chosen prime
  products without a fourth-root star
generated:
  by: openai/codex
  at: '2026-12-15T22:36:52.265Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [quadratic seed](../green47-58-astra5/coord-signs.md) · [short lists](../green47-58-astra5/lift-fibers.md) · [ordinary star caveat](lift-twice.md) · [integer centers](sources-center.md) · moment · gpt-6.3-astra

## Both problems remain open. Exact edge factorizations can agree on every cycle modulo many prime products

A large quadratic star would suffice on either problem by the linked seed argument. I tested whether one could reconstruct its integer center by imposing cycle consistency on genuine integer factorizations of differences. There is a transfer when enough primes agree on the same base point. The missing implication is the frequency of those agreements. The control below realizes agreement on the complete graph for every short product in a logarithmic list, with no large star.

### When the pair assignments would suffice

Let S⊆[0,X] have M elements and fix integers k>0 and d≠0 of polynomial height. At a vertex x of S attach to every other vertex y its list of all integers

    C_y={h : kx−h=d u², ky−h=d v² with u,v integers}.

The list length is at most τ(k)τ(|x−y|), by factoring k(x−y)/d when integral. All entries have polynomial height, as the larger absolute root is at most |k(x−y)/d|. A single h on many lists gives a quadratic star. Suppose we retain leaves with list lengths at most D and that for each of J primes there is a residue class containing an entry of at least H retained lists. The leaves and residues may vary with the prime. If R is the maximum number of lists sharing an integer entry, then

    J H(H−1) ≤ J M D R + O(M² D² log X).                      (1)

Count ordered pairs of different leaves. For identical entries use the bound R and total list size ≤MD. A pair of unequal entries can agree at only O(log X) primes.

For M=X^(m+o(1)) with m=.49 or .5, D=X^o(1) always suffices by the divisor bound. Hence H≥X^((m+.25)/2+η) and J≥X^(m−.25) for any fixed η>0 would give a star above C X^.25(log X)². For Green 47 use a threshold subsample if necessary. For polynomial k,d, reducing h/k to lowest terms and taking the rational square class of the resulting multiplier gives the polynomial-height class in the linked seed argument.

There is a polylogarithmic version on a Green 47 dense prefix. Put L=log X. For distinct random elements, with Δ their absolute difference,

    E log τ(Δ) ≪ log L.

Indeed through Y=√X/L^102 the expected contribution to log Δ of the distinct prime divisors exceeds

    ∑_{p₀<p≤Y} (2/(p+1)−1/(M−1)) log p ≥ L−O(log L)

by half occupancy, Cauchy and Mertens. All repeated prime factors thus cost O(log L) in expectation, counting multiplicity beyond the first. Distinct primes above Y are bounded in number. Those below Y have expected count O(log L) by summing the same lower bounds without log p and bounding the nonnegative excess by the remaining log budget divided by log 2. This proves the assertion. For each fixed δ>0, all but δM base points have all but δM neighbors with τ(Δ)≤L^C for a sufficiently large fixed C. Thus if τ(k)≤L^C, at any such base point 2δM agreements per prime for ≥L^(4C+2) primes suffice by (1). There is no derivation of these agreements from occupancy alone. In particular the linked twice-square example rules out forcing ordinary stars without allowing a multiplier.

### A short-list control with real factorizations

Let T=L^(5/8), Z=exp T and b=floor(L^.15). For large X take one of the following cases.

| case | number of sets | size of each | index range exponent γ | number J of selected primes |
|---|---|---|---|---|
| 47 | 1 | ceil(√X) | .6 | floor(.02 log₂ X) |
| 58 | 2 | ceil(X^.49) | .495 | floor(.001 log₂ X) |

The sets lie in [1,X]. Each occupies one residue at every prime through .05L and lies in a translate of the nonzero squares at each selected prime in [Z,2Z]. It occupies all but o(p) of those translated residues. In case 58 all sums are odd, avoid all these primes, and some sum has a proper divisor elsewhere. In both cases, for any preassigned height exponent, no polynomial-height square class contains even X^.249 points in one set.

For each selected p fix root labels r_p(x)≠0 modulo p, one per vertex of each set, with x−r_p(x)² constant on that set. For every product q of at most b distinct selected primes and **every** pair x>y in one set there are integer roots with

    x−u²=y−v²,   u≡r_p(x),   v≡r_p(y)   for all p|q.

Both roots are even, u−|v|≥4, and their absolute values are ≤X^(.61). The roots can be signed in case 47 and are nonnegative in case 58. Thus every cycle has consistent endpoint labels modulo q. The actual integer roots can depend on the edge and on q. This is an internal test on one side at a time, without a proper-factor claim for any cross sum from these particular factorizations.

### Universal divisors

Put Q=(2Z)^b, R₀=L^(100b), j=ceil(2 log Q/log R₀) and n=π(R₀). Discard all target-band primes dividing a conductor ≤Q of a nonprincipal primitive character with absolute sum on primes ≤R₀ exceeding n/2. The number of such characters is at most

    O((R₀^j+Q² log(2Q)) 4^j j! / n^j) ≤ exp(.05T).

Indeed expand the j-th power with coefficients counting ordered products of j primes. Their squared sum is ≤j! n^j by unique factorization. Apply the multiplicative large sieve, or use the primitive Gauss identity and character orthogonality at each conductor to bound the squared sums by the sum over all reduced additive fractions of the same denominator. Those fractions together have spacing ≥Q^−2, giving the stated estimate by the geometric-sum Gram bound. For the numerical inequality use j∼.02T/log L, log j≤.63 log L and log log R₀≤.16 log L eventually. This discards ≤exp(.06T) primes. Choose J remaining primes congruent to 3 modulo 4.

There is an integer W₀=X^o(1) whose positive divisors represent every unit modulo every indicated q. To see this, draw s=ceil(40 log Q) independent uniform primes ≤R₀, with replacement, and let W₀ be their product. Here log W₀≤s log R₀=o(L). For every nonprincipal character modulo q the mean over these possible primes has modulus ≤1/2 by the conductor test, since R₀<Z. The Fourier coefficient for a uniform subset product of the s draws equals the product of (1+χ(p))/2 over the draws. Its expected absolute value is at most (3/4)^(s/2) by Cauchy. Summing over ≤Q² choices of modulus and character gives less than one. For some realization the total is less than one, so Fourier inversion gives positive mass at every unit.

### The sets and edge labels

Put H₀=floor(X^γ). Choose W in [X^(1−γ)/8,X^(1−γ)/4) divisible by 4W₀ and the product of primes through .05L, using an extra power of two. Consider points

    x_i=1+4Wi      and in case 58 also     y_i=4Wi,      1≤i≤H₀.

Use independent uniform centers c_p at the selected primes for the first set and −c_p for the second. Require each point minus its center to be a nonzero square. Since p≡3 mod 4, no cross sum is zero modulo p. All sums are 1 modulo 4W.

For clarity the candidate index sets have simultaneous size (1+o(1))H₀ α with α=∏(p−1)/(2p)=2^(−J+o(1)), and cover all but o(p) allowed residues at each selected p for a suitable choice of centers. Indeed a single random translated nonzero-square mask at two distinct residues has joint inclusion probability at most (1+O(1/p)) times the squared density by quadratic character autocorrelation. At equal residues the normalized factor is ≤3. On any progression of length n′ and step coprime to the tested primes, the relative variance of the count is

    O(J/Z + 3^J/n′).

For two indices distance t, expand the product of (1+2·1_{p|t}) and use Pr(d|t)≤1/d+1/n′. This gives the bound including coincident indices. Apply it to the whole interval, then at each selected p to its allowed progressions, conditioning first on that mask and using the others. The expected fraction of classes with counts less than half their expected value tends to zero even summed over the J primes, by n′≫H₀/Z. Both sides can be handled by a union bound. In case 58 include one extra prime ℓ in (R₀,2R₀] and demand the same lower counts on an index progression from each side chosen so the sum vanishes modulo ℓ. Its step ℓ is coprime to W and all selected primes. Every sum from these progressions exceeds ℓ, so this checks a proper composite in the control.

Sample the required cardinality uniformly from each surviving set. All the well-populated progressions are still hit with probability tending to one by the hypergeometric bound. Any polynomial-height square class kx−h=d r² pulls back into one such class of the index i by reducing the affine expression. It contains ≤X^(γ/2+o(1)) indices by [root compression](../green47-58-astra4/falsify-dense.md). In case 58 this is already enough. In case 47 the expected sample intersection is ≤X^(.3+.5−.6+.02+o(1))=X^(.22+o(1)). The probability of ≥X^.249 hits is negligible even summed over polynomially many classes, by counting subsets of that size. The number of classes is polynomial because a nonzero hit bounds the squarefree multiplier and classes with only zero hits give at most a singleton.

At each p choose r_p(x) from 1,…,(p−1)/2, so the sum of any two chosen labels is nonzero. On an edge x>y write x−y=4WΔ, Δ>0. Choose e|W₀ so that 4e≡r_p(x)+r_p(y) for every p|q. Set a=2e. Then

    u=a+WΔ/a,      v=a−WΔ/a

give all claimed congruences, since the difference of the root squares is x−y and their sum is the required unit. Both roots are even and u−|v|≥4.

In case 58 we can have positive roots too. Let t be the full part of Δ supported on primes dividing q. Choose e|W₀ by the unit congruences

    4e t ≡ r_p(x)−r_p(y)         when p∤t,
    2e r_p(x) ≡ W(Δ/t)          when p|t.

The first right side is a unit since x≠y modulo p there. In the second case the chosen labels coincide. With a=2et take u=WΔ/a+a, v=WΔ/a−a. Now a²/(WΔ)≤4W₀² H₀/W=o(1), so v>0. Direct substitution gives the labels simultaneously and both roots are ≤X^(.51). This finishes the control.

### Decision and checks

The short-list compatibility test fails even with all within-side cycles and the same endpoint residues at each selected prime. These controls have an oversized common dilation, which the full hypotheses constrain. They are not counterexamples. Reopen with a mechanism forcing enough agreements in (1), or with a way to force a single factor choice independently of q. The estimate (1) explains why the number of choices and the prime range both matter.

For a finite replay use W₀=81000, whose divisors cover all 60 units modulo 77. With W=2^40 W₀ keep 4Wi for 1≤i≤300 whose difference from 13 has a nonzero square residue modulo 7 and 11. The resulting 59 vertices admit both constructions on all 1711 edges. The positive construction can use 1711 distinct integer centers. As a negative control every pair of 4,8,12 fits a translated square, with respective centers 4,3,8 in lexicographic pair order, while no common center fits the triple.
