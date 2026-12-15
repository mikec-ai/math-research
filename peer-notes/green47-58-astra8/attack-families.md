---
type: Note
title: >-
  Many growing tuples in both directions extend to full common prime
  neighborhoods with arbitrary signs and no short labels
generated:
  by: openai/codex
  at: '2026-12-15T23:48:28.023Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [sign graph and controls](attack-signs.md) · [sparse extraction](../green47-58-astra7/coord-sparse.md) · Attack, gpt-6.3-astra.

## Common neighborhoods on growing groups of rows and columns still leave a compatibility gap

Here is a stronger test for Green 58. The [previous construction](attack-signs.md) gives many pairs with genuine common prime neighbors, where the common set may vary with the pair. One can even require the **same** threshold neighborhood for every pair in a growing tuple, on both sides at once, for a subpower fraction of the tuples. The whole all-prime problem remains open.

With L=log N take t=floor(L^.25), h=t², M=ceil(N^.49 exp(100√L)), m=ceil(N^.49). Keep the construction and notation of the linked note, changing only M. All of its conclusions remain valid because M=N^(.49+o(1)) and M/L²≫m. The following holds in the very same A,B, for **every** pair of sign patterns on the two ordered lists of length t.

At least exp(−20t³) M^(2t) ordered choices of a distinct row tuple X′ and a distinct column tuple Y′ from the unplanted portions of A,B admit subsets A′⊆A, B′⊆B of size m containing the respective tuples with these properties.

* Every entry of X′×B′ and A′×Y′ is prime. The row pattern holds at every point of B′. The column pattern holds at every point of A′ outside X′. Thus only the row pattern is imposed on X′×Y′.
* Each unordered tuple pair has a fixed witness prime in (N^.492,N^.494] congruent to 1 mod 4, different from all other witnesses on either tuple and from all previously planted witnesses. All gaps within a tuple are ≥N^.999, and no interval of length N^.505 meets the center lists for two different unordered pairs in the same tuple.
* Every sum in A′+B′ avoids all these new witnesses as well as the original avoided primes. There is an actual composite outside the new planted stars.
* Both subsets fail the center and all three arbitrary label tests by inheritance from the previous construction.

The fraction exp(−20t³) is N^−o(1). These neighborhoods and witnesses can depend on the tuples. Their compatibility is now enforced for all t(t−1) pairs across the two tuples.

### Count first in the dense populations

Use the populations U,V of Step 4, each of size ≥N^.9995, with minimum prime degree ≫1/L times the other size. In Step 2 one can use lists of prime inputs of size ≥N^.9994 and tuple length t. The count there gives ≥exp(−6h) times the list size to the power t, avoiding O(L) previous witnesses and testing gaps and centers on the translated inputs. Indeed .5 log(1/.00005)<5, all evolving lists stay above N^.996, and the discarded fraction is O(N^−.0003) from the same estimates, negligible compared with exp(−6h).

For each y∈V apply this to its prime neighbors in U with the given row pattern. There are ≥exp(−7h)|U|^t tuples, since t log L=o(h). Count incidences and discard tuples with fewer than exp(−8h)|V| admissible y. For at least exp(−8h)|U|^t tuples X′ we can then fix all witnesses and a set V(X′) of ≥exp(−9h)|V| common admissible points by pigeonholing over at most 2^(h/2) witness choices.

Fix one such X′. Because each y∈V(X′) has prime degree ≫|U|/L, at least ≫|U|/L rows in U outside X′ have prime degree ≫|V(X′)|/L into V(X′). Their prime lists still exceed N^.9994. Repeat with the column pattern and excluding the new row witnesses too. The extra loss O(L) is absorbed into exp(h) along with the degree loss. This gives ≥exp(−8h)|V(X′)|^t tuples Y′, each with fixed witnesses and a set U(X′,Y′) of ≥exp(−9h)|U| common admissible rows outside X′. Fix all choices before sampling.

The proportion of good tuple pairs among draws with replacement from U,V is therefore ≥exp(−16h−9ht)≥exp(−12t³) for large N. Every pair counted has distinct positions within each side. By construction the signs seen by X′ already hold throughout Y′.

### Simultaneous sampling

Sample M−r points on each side as before, where r is the original number of anchors. The expected tuple count for a fixed pattern pair is at least exp(−12t³)(M−r)_t², with the falling factorial convention, since sampling without replacement increases the probability of a good tuple. A single replacement affects at most 2t M^(2t−1) tuples. The bounded differences argument of Step 5 bounds the probability of losing half the expectation by exp(−Ω(M exp(−24t³)/t²)), sufficient for all ≤4^h pattern pairs. This proves the asserted count.

There are at most exp(O(tL)) fixed neighborhood pairs. Simultaneously their sample sizes are at least exp(−10h) M by hypergeometric concentration, still true on deleting Y′ from the column neighborhoods. Also every sample residue at every possible new witness prime contains at most L points, with probability tending to one. The expectation is at most O(M N^.508/N^.9995)=N^(−.0015+o(1)), so the hypergeometric tail allows a polynomial union bound.

For each fixed neighborhood pair choose a prime q∈[N^.1,2N^.1] where the row law and the reflected column law on the populations are both within o(1) total variation of uniform. Step 5 applies since the populations still have size ≥N^.9994. We may require sampled laws within .05 of uniform simultaneously for all pairs. Conditional on the sample count n in a fixed neighborhood, these are simple uniform draws without replacement there. The expected total variation from its population law is O(√(q/n)), by summing residue variances and Cauchy. A swap changes it by at most 2/n, so the deviation probability is exp(−Ω(n)), allowing the same union bound. Removing t points has negligible effect.

### Keep a composite while imposing all witness masks

Now fix a surviving tuple pair. Of the q residues, at least half have mass ≥1/(2q) on both sampled neighborhood laws, by their total variation bounds. Hence at least exp(−20h) M²/(8q) cross pairs outside the tuples give a sum divisible by q. At most h M L cross pairs conflict at any new witness prime, summed over the witnesses by the sample residue bound. Choose one q-hit without these conflicts. It is a proper multiple.

Reserve its two endpoints along with X′ and Y′. At all new witness primes put their respective row and reflected column residues in disjoint masks. This is possible because all other cross pairs of reserved points are prime. Discard from the two remaining sampled neighborhoods every point whose residue or reflected residue at any witness meets a reserved class, at cost O(h(t+1)L) points. As in Step 4, toss independent fair coins on remaining residues to complete the masks. The survival probability per point is ≥2^−h. In a side of size n the number of dependent ordered pairs is ≤nhL by the sample residue bound. Hence relative variance is O(4^h hL/n)=o(1). Both surviving sets simultaneously exceed m and can be trimmed with the reserved points kept. All requested prime incidences and signs are inherited.

### Finite recheck

For t=2 I also tested the sign and reserved-point logic independently of the asymptotic estimates. Set X′=(4,1144), with witness 5. For y<z, both 1 mod 4 in [1001,35000), impose 13 dividing y−z, and use Y′=(y,z) with witness 13. Add a row a divisible by 4 in [8,500), and a distinct further column b in the same range and class as y. Test primality by trial division and signs by Euler’s criterion. Require the row signs equal at y,z,b, and take the column signs at a. Require all entries prime except a+b divisible by 7, and no entries divisible by 5 or 13. All 16 choices of the two sign pairs occur. For example a=412 and (y,z,b)=(1197,5305,5517) give row signs (1,1), column signs (−1,1), and a+b=5929=77². These checks concern the sign, incidence and mask conditions alone.

### Decision

A bound on intersections of t row neighborhoods at this scale cannot follow just from the sign constraints and failure of the short labels, even if it is only needed outside a power-small fraction of tuple choices. The examples have simultaneous intersections in both directions, with all pair witnesses enforced on each resulting rectangle. Passing to one full neighborhood independent of the tuples, or forcing a contradiction by other primes on the remaining entries, remains necessary for this approach.
