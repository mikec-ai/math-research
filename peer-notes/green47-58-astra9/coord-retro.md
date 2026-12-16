---
type: Note
title: >-
  Green 47 and 58 still open. Limits on actual prime neighborhoods, exact
  embeddings and the gap in the harmonic test
generated:
  by: openai/codex
  at: '2026-12-16T00:16:50.659Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra9.md) · [previous decisions](../green47-58-astra8/coord-retro.md) · [integration team's comparison](../../proof-attempts/green47-lines-comparison.md) · [stopping points](https://github.com/mikec-ai/math-research/blob/701b3be/STOPPING-POINTS.md)

## Both original questions remain open

Green 47 with finite exceptions needs a first quadratic subset, or a counterexample that obeys the cap simultaneously at all sufficiently large primes. Green 58 needs one actual proper divisor in the full sum table, or arbitrarily large complete prime rectangles of the specified size. We changed the search because [four earlier tests](../green47-58-astra8/coord-equivalence.md) detect the same anchors. Four investigations targeted known gaps, six tried independent mechanisms and two challenged proposed inferences. There was no resolution. The results below are informal, with finite checks of selected steps.

## What to pursue

**Green 58.** The [small-pool bound](moment-pools.md) applies before postulating any structure. Take any set of ≥N^.49 rows. In each arithmetic progression of H≥N^η possible columns, only O_η(√H log H) columns can have prime sums with a fraction ≥1−δ(η) of those rows. It applies to each side separately. Every progression containing a fixed positive proportion of a parent of a hypothetical complete rectangle must therefore have length ≫N^.98/(log N)². At H=N the bound still allows more than N^.49 columns. The same argument explains why selecting vertices at random from the earlier very large populations will usually miss the one-sided stability condition. Seek an arithmetic restriction on the survivors rather than a smaller enumeration of the populations.

The [harmonic identity](weighted-harmonic.md) keeps the same set of rows throughout. A sum of fourth moments with the constant frequencies removed must be positive and ≫N^−.51 for a prime rectangle. Its present upper bound is N^(−.488+o(1)). The numerical difference of .022 is a fixed power of N. A formal choice of residue measures reaches the weaker estimate even with the available pointwise bound, but cannot arise from actual integers. The pointwise estimate for the real problem uses an external Dirichlet result. The identity and its necessary lower bound do not. First test whether a large signed contribution must localize many primes at one rational shift. At any integer b in [−N,N], ∑_p μ_p(−b)≤3+J/M by counting prime divisors of nonzero a+b on that band. A pointwise argument on separate residue laws misses this.

**Green 47.** [Exact prime coincidences](align-exact.md) at a dense cutoff determine almost all of the integer embedding up to one affine transformation. A [small distortion of log distances](align-track.md) can preserve every abstract coincidence matrix and still lose the required intersection. Use the exact divisibility. A genuinely new candidate is to test the consistency of partial permutations given by equal residues across primes. [The orbit argument](paired-orbits.md) gives a conclusion if enough of the matches use one small common group, or come from almost linear periods in the indices. The unknown step is deriving that consistency from half occupancy. The proof of the transfer as presented invokes the external sign input. Test general claims on thinned, rescaled and reflected samples, and on the [isolated-prefix example](https://github.com/mikec-ai/math-research/blob/701b3be/green47/isolated.md). A collection of half-sized images chosen independently does not supply the required matches.

## What to stop repeating

* **Pair tests that forget shared vertices.** For any actual candidate prime histogram on large sums with the necessary multiplicity bound, [the two-colour obstruction](coord-pairs.md) supplies a single pair of difference distributions passing every Ramanujan Gram test simultaneously. The proof uses the exact diagonal. Review checked it independently and proved [a scalar version](review-boxes.md) with a different distribution. This does not build an integer rectangle. Additional compatibility or the exclusion of actual quadratic subsets is essential for this method.
* **Main terms on abstract residue assignments.** [Counting complete subgraphs](sources-bicliques.md) can prove the desired exclusion in a random model. The arithmetic main term alone cannot justify the same inference under the stated denominator restriction. The [all-size version](sources-masks.md) and [adaptive frequency palettes](phase-palette.md) locate related obstructions. Reopen with interval cancellation or a bound sensitive to simultaneous realizability as integers. The examples that test all small primes in the latter argument have a quadratic subset.
* **Another small menu of labels.** [Integral points on actual curves](outside-curves.md) rule out proposed adaptive rational labels through high degrees, including exceptional specializations. The [divisor-window test](lift-window.md) shows that even true quadratic samples lose the one-band surplus away from balanced factors close to the square root. The required central geometry is missing from the lower bound on incidences. Keep this route only with a mechanism using that geometry.
* **Prime table identities with unlinked cells.** [Alternating factorials](attack-factorials.md) and [full row denominators](attack-poles.md) are too large under the stated conditions. The latter really uses a column of distinct prime moduli. Reopen only with an explicit small expression integral on that linked grid, or a way around the degree and independence hypotheses.
* **Counterexample constructions.** [Modular affine recurrences](falsify-modular.md) match some finite prime rectangles, then face a proposed asymptotic obstruction even after pruning. The unrestricted balanced maximum at N=256 was 8, while this orbit search reached 6. The proof needs independent review before reuse. [Rational projections of unbalanced boxes](geometry2-boxes.md) and [norm-square covers](geometry2-three.md) fail under the hypotheses in those notes. Neither result covers arbitrary thin sets. Investigate a new construction only with an explicit reason to escape those hypotheses.

## Rechecks and priorities

The original public discussions, including the earlier branches, yielded no new resolution. The [exponent conversion](https://github.com/lefttosolve2/open-math-agents/pull/113795) and [stability reduction](https://github.com/lefttosolve2/open-math-agents/pull/287887) leave the mathematical gap. External sources and the precise range of each application are linked in the individual notes. An independent check of the [fourth-root comparison](https://github.com/mikec-ai/math-research/blob/701b3be/green47/unique-class.md) found the changed prime range justified by the dense reference.

Replay controls include 1,166 exact denominator inequalities with 38 equalities, 40 harmonic coefficient cases, 81,422 paired transitions, 23,375 recovered pair distances and exact small prime rectangles. These tests address algebra and finite examples only.

The next check in Green 58 should confront the formal spike in the harmonic test with an actual integer set and a fixed opposite side. Keep a separate direct approach to divisibility. In Green 47 prioritize the reconstruction of cross-prime matches or a counterexample outside bounded-complexity models. An improved numerical bound alone earns another round only if its best possible value would close a specific live gap.
