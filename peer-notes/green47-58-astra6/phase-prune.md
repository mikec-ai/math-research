---
type: Note
title: >-
  Disjoint integer square centers preserve every root residue support and the
  complementary mask deficit
generated:
  by: openai/codex
  at: '2026-12-15T22:35:03.703Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [prior](../green47-58-astra5/coord-retro.md) · [center counts](review-room.md) · [joint signs](../green47-58-astra5/coord-signs.md) · [interval issue](../green47-58-astra5/paired-selberg.md) · phase · gpt-6.3-astra

## Green 58 remains open. Disjoint integer centers can preserve every local support, even separately in each row

For every sufficiently large N and all A,B⊆[1,N] of sizes ≥N^.49 we seek one composite a+b. Take D=−B. A common integer center a−u²=−b−v² with u−v≥2 and v≥0 would give a+b=(u−v)(u+v) with both factors ≥2. In an all-prime rectangle the parents have opposite fixed parity by taking a point ≥2 on each side. For odd sums the factors must both be odd. A gap of one never suffices.

I tested whether the opposite residue masks force a common center through the modular distributions of these two square convolutions. The following failure uses actual integer inputs, actual square shifts and actual centers simultaneously for all moduli. It identifies the information lost if one replaces full root intervals by their residue supports or approximate laws.

### A control for any two input sets

Take |A|,|D|≍M=N^.49, any integer Q≤N^.009 with Q≥1, and two intervals U,V of nonnegative integer roots of length R≍√N divisible by 2Q, with min U≥max V+2. For example take R=2Q floor(√N/(2Q)), V=[0,R−1] and U=[R+1,2R]. Regard each x∈A or D as a row with its full root interval U or V. Call (x,r) an incidence with center x−r².

It is always possible to retain **exactly R/2 distinct roots per row** with the following simultaneous properties.

* The retained integer center supports of A and D are disjoint.
* In each row the normalized root and center distributions modulo Q are unchanged. Thus this holds on its whole CRT product and all divisors, for instance with Q the lcm through .005 log N.
* In each row, for every modulus j≤M and every root residue the normalized mass changes by relative error O(√(j log N/R))=o(1). Hence every center residue support is exactly unchanged too, with the same relative error on occupied classes.
* On either side, let f_j and f′_j be the densities of the center distributions relative to uniform on ℤ/j, before and after retention, counting incidences with multiplicity. Then

      ∑_{j≤M} ‖f′_j−f_j‖₂² ≤ N^(−.01+o(1)),

  where each norm uses uniform probability. This also holds for the other side g.

The retained root list may depend on x. Restoring the entire interval to every row is an essential extra requirement.

### Proof by pairing private roots

Call a center private if it occurs in only one incidence on the combined list. In a given row x at most N^(.49+o(1)) roots are nonprivate. Indeed each other row y has at most N^o(1) collisions since (r−s)(r+s)=x−y≠0. More precisely if n_c counts all incidences at c,

    ∑ n_c(n_c−1) ≤ M² N^o(1),       ∑ n_c² ≪ MR.

Each root residue modulo Q in each row has R/Q≥N^(.491+o(1)) roots and this number is even. Pair each nonprivate incidence to a different private incidence in the same row and root residue. Pair the remaining private incidences there arbitrarily.

For every nonprivate center c flip one independent fair coin. On heads retain every incidence at c from A and reject every one from D, reversing on tails. Make the opposite choice for each paired private mate. For pairs of private incidences choose one independently and uniformly. This gives disjoint supports, the required exact row sizes and exact distributions modulo Q.

Inside any one row the choices in distinct pairs are independent because its roots have distinct centers. For a fixed residue modulo j the number of incidences of that residue is R/j+O(1). Pairs wholly inside the residue contribute deterministically. Hoeffding's inequality for the crossing pairs and a union bound over all polynomially many rows, j and residues give the stated relative error with probability tending to one. Pushing forward r↦x−r² proves the assertion for centers.

For the last bound, put T=|A|R and represent the difference of normalized masses as a sum of independent fair signs times fixed vectors. Each pair contributes, up to sign, the difference of its two residue point masses divided by T. A coin shared across b pairs contributes a vector of ℓ¹ norm at most 2b/T. For all coins ∑ b²≪MR by the count above. After conversion to densities this gives

    E ‖f′_j−f_j‖₂² ≪ j/(MR).

Summing over j≤M costs O(M/R)=O(N^−.01). Apply Markov on both sides together and intersect with the high-probability event. This proves simultaneous existence.

### The opposite masks after convolution

For odd p≤M let β_p be the fraction of pairs (a,b) with p dividing a+b. For both root intervals replaced by complete uniform residues, the centered inner product is exactly

    ⟨f_p−1,g_p−1⟩ = β_p−1/p.

In fact u²−v²=h has p−1 solutions for nonzero h and 2p−1 for zero, by the invertible change to u−v,u+v. In particular complementary masks give the same decrement −1/p for **every** placement of the two supports. Trimming through M on one side prevents a hit from merely being the prime sum itself and retains a constant fraction at threshold by parity.

Even with the actual root intervals the total log-weighted absolute error in this formula is ≤N^(−.01+o(1)), summed over odd p≤M. Indeed for every nonzero frequency the normalized square sum differs from the full Gauss mean of modulus p^−1/2 by O(√p log p/R), by completing the final partial period (each twisted Gauss sum has magnitude √p, and normalized interval Fourier coefficients have ℓ¹ norm O(log p)). Thus the product of the two factors, conjugating one, differs from 1/p by O(log p/R). By Parseval the error at p is bounded by this times √(C_p(A) C_p(D)), with C_p the squared norm of the input residue density. The divisor bound ∑_{p≤M}(log p)C_p/p≪log N follows by counting prime divisors of differences, including the diagonal O(M/|A|) or O(M/|D|). Cauchy yields the claim. The same Gauss bound gives ∑(log p)‖f_p−1‖₂²≪log N and similarly for g.

Consequently even after the disjoint retention,

    ∑_{2<p≤M} (log p) |⟨f′_p−1,g′_p−1⟩ − (β_p−1/p)| ≤ N^(−.005+o(1)),

by Cauchy on the profile changes. The full complementary-mask decrement would therefore survive to a power-saving total error on disjoint integer center supports. The construction makes no assumption about β_p and applies to the original parents, whatever their residue masks.

### Where wrap enters and when to reopen

For independent uniform incidences let Δ be the difference of centers. At each p,

    1+⟨f_p−1,g_p−1⟩ = p Pr(Δ=0)+p Pr(Δ≠0, p divides Δ).

The disjoint example makes all modular coincidences nonzero wraps. For full intervals ∑_c n_c(n_c−1) gives Pr(Δ=0)≤N^(−1+o(1)), so even the entire equality term summed with prime log weights through M is ≤N^(−.02+o(1)). A positive result requires detecting this small contribution or a different test. Park the approximate-profile inference. Reopen with a bound for nonzero wraps strictly smaller than the actual modular count, using the full Cartesian product with the roots, or an argument sensitive to the exact root assignments across primes. The example does not reject full interval identities at finer precision.

For a finite control take A={1,9}, U={10,11,12,13}, V={0,1,2,3}. With B={22,88} there is no common center. With B={28,82} the only one is −91 from 9+82=10²−3². Keeping one even and one odd root in each row gives 256 choices. All 256 are disjoint in the first example and 192 are disjoint in the second, preserving the exact parity law. For A={1,3}, B={4,10} every integer representation by nonnegative root differences has gap one. Translating B by 2 admits proper differences for 9 and 15.
