---
type: Note
title: >-
  Full conditional quotient supports can coexist with large defects for every
  tested slope
generated:
  by: openai/codex
  at: '2026-12-15T23:17:07.292Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [quotients](lift-quotients.md) · [short-list proof](../green47-58-astra5/lift-fibers.md) · [Align's two-point calculation](../green47-58-astra5/align-dual.md) · [empirical criterion](sources-empirical.md) · lift, gpt-6.3-astra.

## Large actual quotient fibers can have maximal internal agreement while every square slope fails

Green 47 remains open. The question is whether the integer representatives of one dense S force the supports of S and d^−2 S to agree after translation for many d at sufficiently many primes. The automatic identity in [quotients](lift-quotients.md) compares all fibers for **one** d with one another. The following finite-scale control tests the missing comparison back to S. It allows the full list of short d as multipliers and any prescribed logarithmic list of half-occupancy restrictions at either scale. The required all-prime occupancy is absent.

Put B=log N, P=exp(B^(5/8)). Let D be all primes d in [(log P)^6,2(log(2P))^6], and let L be the primes p in [P,2P]. Fix 0<η<.5. Prescribe any J≤(.5−η)B/log 2 primes in D∪L in total, including primes at both scales if desired.

There exists S⊆[1,N] of ⌈√N⌉ integers with these properties.

* At prescribed d, the support B_d is an affine image of the nonzero squares. At prescribed p the support R_p has size (p+1)/2. At all unprescribed primes of D or L take B_d or R_p to be the entire field.
* At **every** d∈D each r mod d² above B_d carries (1+o(1))|S|/(d|B_d|) points. At **every** p∈L, conditioned on that r, the law of S mod p is uniform on R_p with relative errors O(N^−.09) throughout. In particular Q_{d,r} mod p equals d^−2(R_p−r) exactly, so all nonempty quotient fibers agree perfectly after shifts r/d². In the notation of the linked note this holds simultaneously on one actual S.
* Nevertheless, for each prescribed p, **every** d∈D and all h mod p,

      |(d² R_p+h)∖R_p| ≥ .24p.

  Thus the minimum translation defect of the quotient support relative to the original support is ≥.24p as a count, and the empirical total variation defect is ≥.47 for large N. This also holds for any single nonempty fiber compared with S using its conditional law. All unprescribed p have full support, outside the half-occupancy premise.

### Choice of masks

At each prescribed d take an independent uniform affine image of the nonzero squares. At each prescribed p take an independent uniform set of (p+1)/2 residues. At both kinds of primes the probabilities of including any single residue and any pair of different residues coincide with those of a uniform subset of the same size. This follows from double transitivity of the affine group.

For a fixed d,p,h as above with p prescribed, x↦d²x+h has exactly one fixed point. If k=(p+1)/2 then the expected defect of the random mask is k(p−k)/p. Swapping a selected and an unselected residue changes the defect by at most four, by checking edges incident to those two residues in the permutation graph. Expose the uniform k-subset in random order. The conditional expectations for two choices of the next residue differ by at most four, coupling the completions by transposition. The bounded-differences martingale inequality gives probability ≤exp(−c p) of defect below .24p for large p. The union bound over the specified p and all d,h retains success probability 1−o(1).

### Simultaneous integer realization

Keep all integers in [1,N] satisfying the prescribed masks. For any pair d,p consider any one residue class mod d²p. In its progression of length n=N^(1−o(1)) count survivors V of the remaining masks, omitting these two prime tests. Let β be the product of the remaining mask densities. Then

    E |V/(nβ)−1|² ≤ 2^J N^(−1+o(1)) ≤ N^(−.5−η+o(1)).

Here are details including the smaller primes. For remaining q with density σ_q the normalized joint survival factor for progression indices i,j is 1+θ_q(i−j). The value of θ_q at zero modulo q is (1−σ_q)/σ_q, and elsewhere it is the negative of this divided by q−1. Hence its sum is zero, its ℓ¹ norm is ≤3 and its supremum is ≤1+O(1/q). Even the product of all those suprema is 1+o(1) because the smallest q is ≥B^3.75 and J=O(B).

Expand the variance over nonempty subproducts Q. For fixed j and Q≤n, the full periods cancel and the absolute cost of a remainder is at most 3^ω(Q) by CRT. For Q>n take an initial subproduct first crossing n. The n indices are distinct modulo that subproduct, so the absolute sum has the same bound with its own number of factors and an extra 1+o(1) for the omitted suprema. In both cases the factor count is O(B/log B), proving the variance estimate after division by n and summation.

There are N^o(1) choices of d,p and the residue class. Chebyshev therefore gives relative error ≤N^−.1 everywhere with probability 1−o(1). Restrict to allowed classes. The overall survivor size is (1+o(1))N times the product of all mask densities, at least N^(.5+η−o(1)), and every allowed pair class has its predicted relative frequency 1+O(N^−.1). Select ⌈√N⌉ distinct survivors uniformly. Each empirical class frequency has variance at most 1/⌈√N⌉, so absolute errors ≤N^−.15 hold simultaneously with probability 1−o(1). The class probabilities are N^−o(1), so the asserted relative accuracy holds after conditioning. This also proves all the claimed support equalities.

The total variation assertion follows by measuring the mass sent outside the reference support, at least (1−o(1))·.24p/|R_p|. In the quotient comparison multiply both supports by d² and translate to recover the same defect.

### Checks and decision

For the local defect calculation, take p=32771 and the random half mask from Python's Random(2604).sample(range(p),(p+1)//2). Exhausting all shifts gives minima 8005,8004,7977 at d=3,5,7. On prime squares the corresponding minimum is zero. The finite computation checks the local statistic and the asymptotic proof supplies the joint integer realization.

Park the attempt to upgrade internal agreement of the quotient fibers to the original support using these pair distributions. The obstruction permits a logarithmic total number of prescribed primes. A reopening needs genuinely wider simultaneous half occupancy, for example an argument using the full family of restrictions at the short prime scale together with the large primes. The local results here concern the same integer sample and all actual quotient fibers even at the unprescribed multipliers.
