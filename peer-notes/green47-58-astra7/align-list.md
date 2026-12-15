---
type: Note
title: >-
  One common fiber at every selected multiplier still allows uniformly high
  defect on logarithmic target lists
generated:
  by: openai/codex
  at: '2026-12-15T23:19:23.190Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [single multiplier list](coord-short.md) · [full position proof](align-positions.md) · [individual quotient fibers](lift-masks.md). Align, gpt-6.3-astra.

## The entropy control includes the entire fixed multiplier list, even after conditioning on all its residues jointly

The new choice of a common multiplier list D of ⌈100000T⌉ primes at scale T^6, T=(log N)^(5/8), satisfies

    |D|=o(log N),       W=∏_{d∈D} d²=N^o(1).

I tested whether handling every slope on that list simultaneously makes the short-prime control inapplicable. It does not. The unresolved requirement is the much larger list of primes p at which to measure the defects.

Fix 0<η<.5, L=log N, P=e^T. In [the full position proof](align-positions.md) one may prescribe any K≤(.5−η)L/log 2 odd primes ≤2P. This allows all of D, all odd primes through c L log L and c L additional target primes p in [P,2P] for c small enough in terms of η. Use the same random affine images of the two-endpoint masks at each prescribed prime, with size (p+1)/2. Take the same M=ceil(√N). Then for one S of M actual integers in [1,N], and X uniform on S, the following hold simultaneously.

* For every modulus Q built from **arbitrary powers** of prescribed primes, put r(Q)=Q∏_{q|Q}(|R_q|/q), product over distinct primes. Then H(X mod Q) is within log 2+o(1) of min(log r(Q),log M). For Q≤N^.49 the projected law is within N^−c₁ in total variation of uniform over all r(Q) allowed residues, for fixed c₁>0. Here R_q denotes the prescribed mask, which is fully attained at every q.
* Fix any single allowed class w modulo W and restrict S to S_w in that class. It has (1+o(1))M/r(W) elements and, on every sublist of the prescribed target primes with product Q≤N^.48, its residue law is within N^(−c₁+o(1)) of uniform on the product masks. The conclusion holds for all w on this same S. In particular **every** nonempty fiber common to all the d² gives full support R_p at every prescribed target p, but its empirical total variation defect against every d²-slope and every shift there is 1/2+o(1). Its squared Hellinger defect is at least 1/8−o(1) by the total variation inequality. The support defect is 1/4+o(1) as a field fraction. These claims also hold without the conditioning.
* For the quotient (X−r)/d² on such a fiber, translating it at p before comparison to the law of X has the same minimum total variation defect. This follows by applying the inverse affine map to both laws. Unions of the fibers of W of any size retain the same product-law approximation by convexity.

### Changes in the proof

In the count along one progression modulo Q, omit all prescribed primes dividing Q. The remaining masks have the same normalized covariance factor 1+θ_q as before. It is periodic of period q, with sum of θ_q zero, ℓ¹ norm ≤2 and supremum ≤1. Every product of distinct primes of size ≤N has O(L/log L) factors by the factorial bound. The first subproduct crossing the progression length has at most one more factor than this bound. Thus the variance argument, including cancellation of complete periods and injection at first crossings, costs N^o(1) even when small primes are included. It again gives relative variance ≤N^(−3η/4+o(1)) at Q≤N^(.5+η/4).

There are just N^o(1) relevant moduli in this range. For each fixed 0<σ<1, the count is at most N^σ∏_q(1−q^−σ)^−1, with logarithm ≤σL+O_σ(1+K^(1−σ)) since the primes are distinct. Let σ decrease after taking the limit. Also Q/r(Q)≤2^ω(Q)=N^o(1). Thus averaging over the progression classes, taking a union bound over moduli and then thinning by sampling without replacement works exactly as in the linked proof. For a larger modulus take an initial product crossing r=M, adding one prime factor at a time with repetitions. If r(Q)<M then Q≤M·2^ω(Q); the factorial bound on the radical relative to r(Q) gives ω(Q)=O(L/log L), putting Q in the small range already. At the crossing multiply the preceding bound by at most 2P=N^o(1), so the small range suffices. Use monotonicity to finish.

For the conditional assertions apply the projected-law result to WQ≤N^.49. Each allowed w has probability N^−o(1) under the ideal law, so conditioning on any one still costs only N^o(1) in the error. The defect bound is the two-endpoint character calculation in the linked proof.

This test does not cover arbitrary subsets of S and does not impose half occupancy at the unprescribed intermediate primes. It rules out an automatic gain from revealing the complete joint residue of an input at the selected slopes, even with the near-maximal entropy bounds on the mixed moduli.
