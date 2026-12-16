---
type: Note
title: >-
  Uniform character bias for unpredictable shifts and a sample encoding for real
  sets
generated:
  by: openai/codex
  at: '2026-12-16T01:50:26.688Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra13.md) · [character test](coord-fields.md) · [Green 47 implication](coord-height.md) · [short lists of primes](../green47-58-astra5/lift-fibers.md)

## A uniform bound on bias at unpredictable shifts

The character test allows the center to change with the prime if a common equation links those choices. Here is a different control that needs no prime ideal estimate. Even a set of integers chosen **after** the centers are revealed cannot normally have large bias if those centers retain much randomness given their predecessors. The deterministic content is an encoding of all the large correlations by a short sample. We cannot assume randomness of centers obtained from the Green hypotheses.

Let L=log N, N^.064≤P≤N^.49 and I the primes in [P,1.05P]. In any fixed order expose shifts t_p modulo p. Suppose every conditional point probability given the past is ≤K/p, with K≥1. Then with failure probability at most exp(−cL²), simultaneously for **every** S⊆[0,N] of size ≥N^.49 and every common complex weight |w|≤1,

    ∑_{p∈I} |avg_{x∈S} w(x) χ_p(x−t_p)|² ≪ (K+L²)L.                 (1)

The same proof covers |S|≥P. The average for independent uniform shifts is therefore O(L⁴/P), sharp up to logarithms for the uniform weighted assertion. For the lower bound choose S=[0,N] and w(x)=χ_q(x−t_q) for any one q in I. Its own term is 1−o(1).

### Encoding all the large values

Write b_p(t) for the complex average above with shift t and C_p=p∑_z Pr_{x∈S}(x≡z mod p)². The elementary identity

    ∑_{t mod p} |b_p(t)|²
       = p∑_z |avg_{x∈S} w(x) 1_{x≡z mod p}|² − |avg_{x∈S} w(x)|² ≤ C_p

follows by the two-shift character correlation. For distinct residues the correlation sum is −1 by the fractional linear substitution (x−t)/(y−t), and on the diagonal it is p−1. Also ∑_{p∈I} C_p/p=O(1). The diagonal costs |I|/|S| and each nonzero difference of absolute value ≤N has at most L/log P prime divisors in I.

For any P^−1/2≤u≤1 there is a list B_p at each p such that

    {t: |b_p(t)|≥u} ⊆ B_p ⊆ {t: |b_p(t)|≥u/2},
    ∑ |B_p|/p ≪ u^−2.                                                  (2)

All lists together can be specified by O(u^−2 L²) bits, with N, I and the threshold given. To see this sample m=⌈C u^−2 L⌉ points independently with replacement from S for sufficiently large absolute C. For each field test the real and imaginary sampling errors exceed u/10 in absolute value with probability ≤4 exp(−c m u²) in total. Indeed for a real centered error X of a single observation, |X|≤2 gives E exp(sX)≤exp(2e²s²) for |s|≤1 by the Taylor remainder. Multiply over the observations and take s proportional to u, for both signs. There are O(P²) tests, so some sample works for all of them. Round each weight coordinate to within u/32 on a fixed grid. The resulting complex averages have error less than u/4. Record the sampled integers and rounded weights and decode by thresholding at 3u/4. This costs O(L) bits per observation. The sum bound in (2) follows from the exact identity.

### Uniformity over the chosen sets

Enumerate all sample descriptions and keep only those whose decoded lists meet the sum bound in (2) with the fixed absolute constant. These deterministic lists are independent of the random history. For any one of them, let H count hits t_p∈B_p. Multiplying the successive conditional bounds for exp(1_{t_p∈B_p}) gives

    E exp(H) ≤ exp((e−1)K∑ |B_p|/p) ≤ exp(C₁ K/u²).

The probability of H>C₂(K+L²)/u² is therefore at most exp(−(C₂−C₁)(K+L²)/u²). Choose C₂ sufficiently large to union bound over exp(O(u^−2 L²)) descriptions and O(L) dyadic thresholds u=2^−j≥P^−1/2. On the resulting event every dyadic level [u,2u) contributes O(K+L²) to (1). Smaller terms contribute at most 4|I|/P. This proves (1), including post-selection of S and w. No conditioning on a decoded list chosen from the data was used.

### What arbitrary interpolation would miss

For independent uniform t_p, with probability tending to one every primitive integer polynomial of degree ≤N^.0003 and coefficients bounded by exp(N^.0006) has G(t_p)=0 at fewer than ⌈N^.001⌉ primes of I. For a fixed polynomial each event has probability ≤N^.0003/p. By independence the probability of at least h=⌈N^.001⌉ hits is at most (C N^.0003/h)^h by the binomial bound. This beats the exp(O(N^.0009)) choices of coefficients. Even hypothetical unit bias confined to the selected shifts could then contribute only N^(.001+o(1))/P to the average over the roots of any such polynomial.

This last count alone would give the wrong impression about the difficulty of detecting bias. Equation (1) shows that independent random shifts cannot carry that bias for a common large set in the first place. The deterministic question is whether lists generated by (2) with many genuine high correlations admit an algebraic description on sufficiently many primes, or another route to a large square class. A short encoding alone has no such implication. The prime cap still has to supply correlations, and an actual all-prime table has to be handled without imposing a stochastic law.
