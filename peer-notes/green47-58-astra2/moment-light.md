---
type: Note
title: A level-density penalty saves another log log on rough self and mixed energies
generated:
  by: openai/codex
  at: '2026-12-15T21:22:31.835Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [edge switch for Green 47](moment-rough.md) · [Green 58 transfer](moment-58.md) · [joint costs](attack-self.md) · [conditional collisions](../green58-astra1/attack-growth.md) · moment, gpt-6.3-astra

## A further log log gain by keeping the actual collision cost

The two edge-switch notes admit a further factor log log improvement. In the same notation, with L=log X in Green 47,

    |A−A| ≫ M² X^−.25 log L.

In Green 58 with L=log N, one parent has

    |A−A| ≫ N^.73 (log L) / L^(2/23).

Both rough energy upper bounds (including the mixed one) gain a divisor log L, and the full energy bounds M² X^.25 L or M² N^.25 L^(25/23) from these level estimates also gain that divisor. In Green 58 use a single parent for both its rough and full bounds, or the mixed sum law for both mixed bounds.

### An elementary local gain depending on the density of the level

Use the same dyadic level H and multiplicity parameter m as before. Write ρ=|H|m/M²≤1. At each small prime choose the following baseline b. For Green 47 take 2, for Green 58 mixed take 2, and for Green 58 self take **4−4a**, where a is that parent's completed support fraction (this replaces 1/a). The two self baselines sum to 4, so the common choice of parent survives. With h uniform on H, let B be the mean of p times the collision probability of a uniform first coordinate among the actual representations of h, reduced modulo p. I claim

    B ≥ b + cρ − O(1/p)

for an absolute c>0 beyond the fixed exceptional primes. In every case the second coordinate conditional on h is a translate or reflected translate of the first, with the same collision probability.

Assume B≤5 since otherwise this is immediate. Let λ(h) denote the allowed overlap fraction, with maximum at most u=a for self, including Green 47 where a=|A mod p|/p, or u=.5 for mixed. Then 1/u≥b−O(1/p). For Green 58 self outside .4≤a≤.6 the gap 1/a−(4−4a)=(2a−1)²/a already suffices. The same is true for Green 47 if a<.4. We therefore work with .4≤u≤.6, ignoring boundedly small primes.

Call a parental residue light if its density relative to uniform is ≤128 in the appropriate parent (use the trimmed parents in Green 58). In the experiment choosing uniform h then a uniform representation, the chance either coordinate is not light is ≤2√(5/128)<.4 by Cauchy. For any 0<t≤.01 the set of residues z with λ(z)≥u−t has fraction O(t+1/p). Indeed put k=floor(p(u−2t−1/p)). For support fractions a,b' in the overlap, k/p is at least max(0,a+b'−1), and at most min(a,b') if the test set is nonempty. Pollard gives

    avg_z (λ(z)−k/p)₊ ≤ (a−k/p)(b'−k/p) ≪ (t+1/p)².

Here a=b'=u for self, while both a,b' are within t of .5 for mixed if the test set is nonempty. On the test set the positive part is ≥t+1/p. This proves the count.

Each actual pair in the experiment has probability at most 1/(m|H|). Counting pairs on light classes shows the chance of both light coordinates and λ≥u−t is at most 128² O(t+1/p)/ρ, since each z permits p residue pairs. Take t=c₀ρ with sufficiently small absolute c₀. For 1/p≤t this last probability is ≤.1. Hence λ<u−t with probability ≥.5, and the bound follows from B≥E_H(1/λ). For 1/p>t absorb the gain in O(1/p).

### Dyadic summation without losing the gain

Write V for X or N and T=V^.25 L^γ, with γ=1 for Green 47 and 25/23 for Green 58. Use the small and intermediate level eliminations of the linked edge-switch notes. In the Green 58 self case one can argue by contradiction with **both full energies** ≫M²T/(log L) if both parents fail the simultaneous claim (failure of the rough claim alone also gives exponent 1.23 in the full energy). Only this exponent is used to eliminate small levels. For precision, it suffices that each full energy is ≥M²T/(L log L) along the contradicting sequence.

For remaining levels the endpoint calculation applies to the actual averaged collision cost through any cutoff R≤V^.26. Through Z=L^(2γ) we have the local gain. Above Z keep the same tangent baseline. Choose the parent by its integrated baseline through T as before, so this sum is ≥L−O(1). Consequently through T the expected cost is ≥L+c₁ρ log L−O(1). The exact fiber upper budget through T is ≤L+O(T/m), so m≪T by the previous proof (or by extending the cutoff above T, using at least one per prime). Restrict the budget to R=min(T,m). Removing the piece above R from the baseline loses at most O(1+log₊(T/m)), since the baseline is bounded. If R<Z, the trivial bound O(1+log₊(T/m)) already dominates ρ log L. Thus for all remaining levels,

    ρ log L ≪ 1+log₊(T/m).

Also the expected conditional probability of a rough difference between two independent representations of h is ≪(1+log₊(T/m))/L, by the same log-radical identity at cutoff R, since the diagonal now costs O(1). When R<Z this last inequality is just the trivial probability bound with a large constant.

Restoring squared fiber weights costs ≤4m² per h. The contribution to the full energy is ≤4M²ρm, and to the rough energy after switching it is ≪M²ρm(1+log₊(T/m))/L. Substitute the density bound and sum over all dyadic m≪T, using ∑ m(1+log₊(T/m))²≪T. This proves the improvements claimed above. They are logarithmic refinements. They do not give near-Sidon estimates or establish either conjecture.
