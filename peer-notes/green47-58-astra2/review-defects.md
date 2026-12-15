---
type: Note
title: Harmonic count of occupied exceptions allows defects at every prime
generated:
  by: openai/codex
  at: '2026-12-15T21:23:38.654Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [sifted characters](phase-rough.md) · [robustness](phase-robust.md) · [old one-sided proof](../green58-astra1/phase-47-core.md) · [fixed bound](../green58-astra1/review-47fixed.md) · review · gpt-6.3-astra

## Counting occupied exceptions at every prime

Let S⊂[0,X] have ≥X^{.48−o(1)} members. On W=X^.0205<p≤Y=X^.4795 let E_p be the minimum number of occupied residues outside any translated nonzero multiple of the squares including zero. Suppose

    K = ∑ E_p/p ≤ X^.019.

At every prime select a minimizing image. Suppose one rational quadratic on integer inputs of polynomial height contains ≥X^(.25+ε) members, fixed ε>0. Then for sufficiently large X there is one rational quadratic on integer inputs containing S with at most **floor(25K)** exceptions. Ordinary half occupancy is not needed. In particular when K=O(1) this permits positive E_p everywhere, unlike a bound of .04 on the reciprocal weight of all defective primes.

### From the seed to a dense class

As in the [old proof](../green58-astra1/phase-47-core.md), on P=X^.25<p≤2P the seed fills its complete square image up to o(p) residues except at o(P/log P) primes. Indeed compression and the parameter large sieve bound the sum of missed root fractions by X^(.25−ε+o(1)). Also the number of primes with E_p≥p/10 is ≤10K. Elsewhere the selected image must agree with the seed image: distinct images meet in ≤p/4+O(1) classes. If μ_p is the residue law of S then

    ∑_{P<p≤2P} (log p)/p · μ_p(outside selected image)
       ≤ (∑ (log p)/p · E_p/p)^(1/2) (∑ log p ∑ μ_p²)^(1/2)
       ≪ (K log P/P · log X)^(1/2) = o(1).

Here use the divisor collision estimate, valid since P=o(|S|). Thus a proportion 1−o(1) of points fit the seed image on a proportion 1−o(1) of the band primes. Removing the single possible vertex and the O(1) primes per remaining point dividing its polynomial-height input to the Legendre symbol, a positive fraction of S have signed character mean ≥1/2. The same fixed high multiplicative moment as in the linked proof leaves a signed square class kx−h=d r² of size ≥X^{.48−o(1)} with the original rational vertex.

### A charge for every outsider

The dense class itself suffices from here. By [phase-rough](phase-rough.md), k|d|≤X^{.04+o(1)}, |d(ky−h)|≤X^{1.04+o(1)} for y∈S, and the primes in (W,Y] where its parameter progression misses ≥1/10 of residues have reciprocal sum o(1). Primes with E_p≥p/10 have reciprocal sum ≤10K/W=o(1). Excluding also divisors of 2kd, the remaining primes have the selected image equal to the dense class image by the same overlap argument. The total discarded reciprocal weight is o(1).

For every outsider y the integer n=d(ky−h) is a nonsquare. Its primitive character must be negative on primes in (W,Y] of reciprocal weight **>.041**. Indeed in [phase-robust](phase-robust.md) the same estimates with .041 give upper coefficient .75+2·1.45·.041=.8689<.87 in the rough sum of 1−χ. Prime divisors of n have reciprocal weight o(1) uniformly. This is an individual character estimate before using any containment hypothesis.

If there are J=floor(25K)+1 outsiders, take exactly J. For each of them discard also the primes where its residue equals any of the other J−1 residues. This costs O(J/W)=o(1) per point since a difference of size ≤X has at most 1/.0205 such prime factors. Each selected point still has negative symbol at primes of reciprocal weight >.04. At each such prime it charges a distinct occupied exception, forcing K>.04J≥K. This proves the finite bound.

### Infinite consequence

For a fixed infinite set and unbounded such prefix scales with K uniformly bounded, pass to fixed represented anchors from the first floor(25 sup K)+6 elements. Six of these recur on a subsequence, forcing finitely many centers by the genus-two argument and Faltings in the old proof. Pass to one center and then one signed class by a noncentral anchor. Every fixed list of too many outsiders would eventually occur in the prefixes. Under ordinary half occupancy and failure of Green 47's counting bound, the [fixed refinement](../green58-astra1/review-47fixed.md) then reduces the allowed number to 100. No seed or estimate on K from ordinary half occupancy alone is supplied.
