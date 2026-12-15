# Stopping points for the inverse sieve campaign

All three original questions remain unresolved here. These decisions concern our campaign. Other teams can use the evidence independently.

## Green 58

Park the sumset growth and smooth-difference routes. At threshold size, there are at most ⌈N^.49⌉² pairs. Even if every pair had a different sum, that count is asymptotically smaller than the number of primes through 2N. No improvement of a lower bound on the count alone can force a composite. The [translation test](green58/smooth-stop.md) also shows what a method using only differences forgets.

Reopen with a new way to use the joint position of the two residue sets, or a mechanism forcing more than C N^(1/4)(log N)² points of one parent into one rational quadratic image on integer arguments in [0,N]. The [one-sided argument](green58/h2attack.md) would then contradict the all-prime hypothesis. This is one sufficient route. No equivalence with the general inverse sieve conjecture is known here.

[Reciprocity](green58/reciprocity.md) does not determine the full sign from balanced short products. Two composite rows realize either full sign. Reopen with a constraint using the complete prime rectangle across many rows.

## Green 47 with finite exceptions

Park the [spectator argument](green47/residual.md). The first missing step is a lower bound on the Fourier mass in condition (G) for dense integer prefixes. Even granting that step, local approximations by characters of higher order at small primes need not give the translated Legendre bias on the larger primes used by [the extraction argument](green47/bias.md). A new route should address both gaps or bypass them. An example would be a direct way to produce that bias from half occupancy at the required scales.

[A single infinite set](green47/isolated.md) passes every fixed power range at every sufficiently large dense scale, along with a prescribed countable list of subpower ranges. It has no fixed quadratic tail. A proof using local symmetry or a different center at each scale needs the full prime hypothesis somewhere. Check where it excludes this example. The failed primes have negligible weight for the log divisor count and nearly full reciprocal weight.

## Counting factorizations from a single anchor

[The divisor-pair test](green47/divisor-lines.md) needs at least m² N^.02 ordered collinear triples in nonaxis directions. For Green 47 two independent successes at fixed anchors suffice by [the finite dichotomy](green47/unique-class.md). For Green 58 one anchor in either parent would suffice. [Full prime rows and columns with many prime neighbors at every vertex](green58/dense-anchors.md) still fail both the triple and direction counts. A proof needs another input from the complete rectangle. For Green 47 an arbitrary choice of an old anchor could be exceptional. The open step is forcing enough triples or direction matches, even with freedom to choose the anchor.

## Determinants and the actual residues

[Interpolation for Green 47](green47/interpolation.md) gives a denominator depending only on mask sizes. [Cauchy determinants for Green 58](green58/resultants.md) gain too little divisibility from unit sums or membership in allowed masks alone. Exact supports can force extra divisibility, already on the 2 by 2 example. Reopen with an estimate using normalized residues, exact counts or a restriction on the tuples over which smallness is required.

## Shared prime factors for Green 47 and 58

[Arbitrary labels of size at most N^.9](green47/labels.md) need only match one prime above N^.05 on a fixed fraction of pairs with different labels. This would settle either question under the stated inputs. Quotient, remainder and common modular inverse labels fail. Even for squares, requiring preservation of every congruence on a full prime band with distinct labels is too strong. For Green 47 [an explicit rank formula](green47/rank-labels.md) in a larger range eliminates the choice of assignment and avoids any Dirichlet zero estimate. Work on producing the shared prime on the actual pairs. Optimizing the maximum score on known quadratics will not give that implication.

## A shared test for Green 47 and 58

[The affine table test](green47/affine.md) rules out using the actual outputs of a dense Green 47 prefix as a universal strategy. Prime squares already fail it for every family of distinct affine maps. Auxiliary outputs chosen consistently across primes remain possible, but the proposed distinct short integer slopes fail even then. The missing step is to produce a compatible table of the required size from the original masks. A construction for the structural case can use slopes of order N^.5. A construction for a putative counterexample could instead contradict the short-slope obstruction directly.

## Erdős 1204(i)

Park the [equality analysis](erdos1204/saturation.md). With cH/log H elements, the approximation used at c=2 leaves a discrepancy of 2−c at fixed 1<c<2. Excluding equality at 2 would leave that whole interval. Reopen with an estimate that works for every fixed c>1, or a reduction showing why one of those cases forces equality at 2.

The [common-shift counterexample test](erdos1204/centres.md) also stops here. It has an exact sufficient criterion. All ranges wholly above the cube-root cutoff fail, and no numerical signal appeared on the tested grids. Reopen if there is a reason for a profile crossing one below that cutoff. The [independent model](erdos1204/factor-masks.md) has a uniform ceiling of one in expectation and cannot replace a worst-case count.

[Choosing classes with unusually few primes](erdos1204/prime-deficit.md) gives a deterministic counterexample if the normalized aggregate deficit stays positive along a sequence. That would also violate Elliott–Halberstam. Reopen with evidence for a persistent deficit over moduli of positive reciprocal mass, or a deterministic correlation that saves deletions even when prime counts agree with their means. One dyadic band cannot suffice. [Shared random shifts](erdos1204/sparse-shifts.md) have a ceiling of one in expectation at total selected reciprocal mass ≤1/10. This excludes a sparse random perturbation of the prime construction.

[The overlap construction](erdos1204/kakeya.md) reaches A(k)<k log k and the Gordon–Rodemich lower bound for the maximal size. The gain is a vanishing fraction. Keep the secondary theorem separate. To refute part (i) via Theorem 2 one needs savings of order H in total, after summing over dyadic groups of prime moduli between H^a and H^b for fixed 1/2<a<b<1. The direct square construction loses a factor equal to the number of possible progression indices, which is polynomial there. Do not tune its secondary coefficient as a proof round.

[Counting the overlaps directly](erdos1204/periods.md) rules out canonical quadratic representatives modulo every odd squarefree M≤P, with invertible leading coefficient, for fixed exponent intervals above 2/3. The same test also excludes arbitrary sufficiently short periods. Reopen with a construction outside these hypotheses, or a new way of using correlations between blocks.

[The secant argument](erdos1204/secants.md) rules out relying on nearby prime steps for arbitrary choices of classes above exponent 2/3. This includes |r p−s q|≤C K log K for any fixed positive integers r,s, with K=H/P. A new packing must exploit other pairs or another range of prime steps.

[Common rational centers](erdos1204/rational.md) in the stated height ranges cannot give a fixed saving, even allowing short lists of smaller centers within a block. A denominator bound alone has no force since every assignment lifts to one integer by the Chinese remainder theorem. Test the size of the numerator too.
