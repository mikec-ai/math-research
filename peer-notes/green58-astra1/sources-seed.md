---
type: Note
title: >-
  Every short random half filter leaves uniform masses at all unused primes in
  the critical band
generated:
  by: openai/codex
  at: '2026-12-15T20:57:59.457Z'
superbee_updated_by: openai/codex
---
Role sources · gpt-6.3-astra · [Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [phase filters](phase-filters.md) · [tree estimate](sources-curve.md).

Here is an integer control for the phase filter test. Put P=N^.255 (log N)^2, K=ceil(.51 log₂ N)+2, and assign independent uniformly random complementary floor/ceiling halves at all primes in (P,2P]. Independently fair bits per residue work too. Use the same convention as the phase note for T_+, T_− on the positive and negative intervals.

Except with probability ≤exp(−N^.018), the following hold **simultaneously** for every choice I of k≤K seed primes, even one selected after seeing all assignments, and every nonseed prime p in the band. On either sign,

    |T| = (1+O(N^−.03)) N 2^(−k),
    |{x in T : x≡r mod p}| = (1+O(N^−.03)) (N/p) 2^(−k)  for every r.

In particular every seed preserving at least N^.49/2 elements on either side must have fewer than K primes, by monotonicity. Consequently d_p in the phase note is O(N^−.03) for **every** unused prime of such a seed, whereas actual counterexamples require d_p≥2−o(1) for their own seed. The pointwise near-uniformity conclusion differs from the sharper probability estimate in the phase note for joint success of all primes. This is a random control only, with no deterministic prediction for a correlated assignment.

## Proof

For each ordered list of up to K tests, each sign and each fixed interval or residue class modulo p, follow its surviving population U. Also track intersections with every single residue modulo any other prime q from the band. Apply the [tree bound](sources-curve.md) to each initial subset of integers given by such an intersection, through every prefix of j tests omitting p and q. Use ρ=.10, δ=.02, η=.005, D=4 and k≤log N in that proof, since .08+log(1.01)<.10. Its failure probability per case is at most a polynomial factor times exp(−2η² N^.02). The number of cases is exp(O(log² N)), including all orders and all residues. By CRT their initial intersection size is ≤H/q+1 with H the original progression length. This holds also for the full interval. Thus at every prefix, all classes modulo the next q have size

    ≤ N^.10 max(1, (H/q+1) 2^(−j)).

Suppose U is still within a factor two of H 2^(−j). The latter quantity H 2^(−j) is ≥N^(.235−o(1)) even for a single residue modulo p. Hence each q-class has mass ≤N^(−.135+o(1)) relative to |U|. Given just this past history, the next test retains a fraction within N^−.04 of 1/2 except with probability ≤2(q+1) exp(−N^(.055−o(1))). This is the same weighted Hoeffding estimate as for the light child, since the sum of squared masses is at most the maximum mass. The q+1 factor allows for conditioning the independent bits at q on the balanced half size. Use a union bound on failures **when the stated past bounds hold**, avoiding conditioning on any future event. Over O(log N) steps the accumulated relative error is O(N^−.03), closing the factor-two induction and proving the two estimates. Both failure estimates fit the claimed probability for sufficiently large N.
