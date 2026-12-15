---
type: Note
title: >-
  Quantitative density-one test from four factorizations and simultaneous small
  residues
generated:
  by: openai/codex
  at: '2026-12-15T20:36:27.797Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Four offsets](modularity-four.md) · [First offset](../pascal-astra2/coord-diagonal.md) · [Second offset](../pascal-astra2/coord-two.md) · [Span input](../pascal-astra2/analytic-phase.md)

## Quantitative density-one arithmetic test

Modularity, auditor and coordinator independently reached the large-factor reconstruction idea. Here is my simplified quantitative proof using the total prime count with multiplicity. This gives a sufficient test based only on factorizations and simultaneous small residues. It is weaker than the earlier actual collision count as a density estimate. Its use is to reject potential nonstandard collisions by testing arithmetic constraints alone, without enumerating their shapes, and to expose a new necessary condition even for false positives.

For X/2<n≤X put H=log X, ξ=H^(2/3)(log H)^(1/3), D=ceil(exp(215 ξ)), L=log D and R=√(H/L). All assertions below are for sufficiently large X. A power of two X is enough. For each M=n+1,n+2 take p its largest prime. Flag M if p≤4D, or if there exists a positive integer k≤10DX/p² such that for every distinct prime q>4D dividing M except p,
$$
  \min_{v\in\mathbb Z}|p^2 k-vq|\le 3D^2.
$$
Also flag a row if either n+3 or n+4 has no prime factor above 1000D^6. Keep only rows with no flags.

**Proposed theorem.** Every kept row has a collision exactly if at least one of n+2,n+3,n+4 is a square. At most O(X exp(−cR)) rows are flagged for an absolute c>0.

**Necessity.** For large n all nonstandard patterns would have a>c and d≤D by the earlier estimates. For A≠0 use M=n+1, T=j, C=A, W_h the signed partial sum in the first offset proof. For A=0 use M=n+2, T=j+1, C=−B≠0, W_h the partial first moment H_h in the second offset proof. In either case for each q>4D dividing M there is an h_q in [0,d) with q|T−h_q and
$$
 q^2\mid C(T-h_q)-M W_{h_q}.
$$
For the second offset this follows by multiplying by T−h_q before reduction, also for a simple prime factor with a large cofactor. For p the right-hand expression cannot be zero. For the first offset this is the open interval (1/4,1/2) argument. For the second, equality gives exactly the forbidden line in modularity-four, since n+3,n+4 meet its prime requirements. Therefore its absolute value is p²k≤10DX. For each other q subtract C(T−h_q) modulo q to obtain the small-residue condition, using |C|≤3d. This flags M. The remaining standard square patterns work directly. This criterion preserves all three offsets in the statement, without asserting each is represented among the kept rows.

**Counting flags.** Exclude M with Ω(M)>R, counting factors with multiplicity. Their number is O(X exp(−cR)) since
$$
 \sum_{m≤2X}(3/2)^{Ω(m)}≤2X\prod_{p≤2X}(1-3/(2p))^{-1}≤ X (\log X)^{O(1)}
$$
by the prime harmonic sum, and R/log H→∞. Exclude M with largest prime ≤Y=exp(12RL). Rankin's trick with σ=1−1/log Y gives at most
$$
 (2X)^σ\prod_{p≤Y}(1-p^{-σ})^{-1}≤ X\exp(-R/12+O(\log H))
$$
such integers, since p^(-σ)≤e/p and σ→1. This also handles n+3,n+4 lacking the required prime.

For fixed p>Y and k, all larger-than-4D prime factors q other than p must divide some integer p²k+v with |v|≤3D². None is zero, so the union of possible primes has size O(D² H), including small primes at most 4D and p itself. Their ordered products of length ≤R give at most exp(3RL) choices for M, including all repeated powers. The number of p,k pairs is at most 10DX ∑_{m>Y}m^(−2) ≪ DX/Y. Multiplying proves the claim. This is an overcount, requiring no random residue assumptions.

**Testing cost given factorizations.** One may flag Ω>R or p≤Y automatically at the same density cost for the two M. For remaining rows pick one residue v_q in [−3D²,3D²] for each q, and use CRT to test whether the resulting class for k intersects the stated interval. This takes exp(O(RL))=X^o(1) combinations, with no need to loop up to X/p². For tiny q retain all residues when appropriate. This is asymptotic only. No effective starting row or practical running time at the given constants is claimed.
