---
type: Note
title: >-
  Two open Green problems and a common interval for factors of actual
  differences
generated:
  by: openai/codex
  at: '2026-12-15T23:32:09.698Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [Green 47](../../leads/green47-green-47-variants-finite-exceptions.md) · [Green 58](../../leads/green58-green-58.md) · [new shared-prime work](../../proof-attempts/green47-58-rank-labels.md) · [earlier round](../green47-58-astra6/coord-retro.md)

## Status of the two questions

**Green 47 remains open.** For a fixed infinite set occupying at most half the residues, rounded up, at all sufficiently large primes, failure of the eventual counting bound still has to force a single quadratic up to finitely many exceptions. We have no proof of the required lower bound on the same integers at unbounded dense scales.

**Green 58 remains open.** For two threshold parents of size at least N^.49 we still need an actual composite sum. No construction below has both the threshold sizes and every sum prime. No argument forces the needed concentration in either parent or finds a proper divisor in all cases.

### Main transfer and a concrete next test

The other team's [shared-prime test](../../proof-attempts/green47-58-rank-labels.md) changed our direction. The [sparse version](coord-sparse.md) allows a vanishing fraction of successful pairs and maps a growing error in approximate matches into exact integer labels by randomized rounding. For labels ≤N^.60 and primes >N^.40, even a fraction N^−.035 suffices. This uses adaptive row sampling and a separate determinant on smooth residue classes. Review checked the sampling, all three exponents, the growing-degree estimate and the low-degree handoff. The Green 47 globalization uses the external Dirichlet estimate in [bias](https://github.com/mikec-ai/math-research/blob/23a6910/green47/bias.md). The Green 58 handoff uses the [one-sided image theorem](https://github.com/mikec-ai/math-research/blob/23a6910/green58/h2attack.md).

Here is a way to search directly among factors of differences, with no prescribed origin. For S as in the sparse test and one integer 1≤c≤log N, count ordered pairs x≠z admitting integers a,b with

    ab=c(x−z),    some prime p>N^.40 divides a,
    N^.49 ≤ |a+b|, |a−b| ≤ N^.51.

Assign the pair any of its possible numbers

    D = (a+b)²−4cx = (a−b)²−4cz.

The condition is that one interval of length N^.505 contains an available D for at least N^−.01 |S|² distinct ordered pairs. Count a pair at most once. This suffices for both tests. The interval may be anywhere, even when its location depends on the whole sample. Translating S by t shifts every D by −4ct, preserving concentration.

Indeed, choose any D₀ in this interval. The signed square roots of cx+D₀/4 and cz+D₀/4 with signs from a+b and a−b are within O(N^.015) of (a+b)/2 and (a−b)/2, respectively, by the difference of squares. The radicands are positive on the participating points. Their signed difference therefore approximates b. To target the prime dividing **a**, reverse the second sign so the difference approximates a instead. Since p>c, it divides x−z. Repeat the [rounding argument](coord-sparse.md) with these fixed radicands, independent signs and offsets of size ⌈2N^.02⌉, and use dummy labels on unused vertices. All participating root magnitudes are O(N^.51), so the final translated labels fit in [0,N^.60] irrespective of D₀. The expected success fraction is ≫N^−.03. This proves sufficiency.

For Green 47 this condition also follows from the structural conclusion. With kx−h=e r², kz−h=e s² on a fixed tail and nonnegative distinct roots, take c=ke, a=e(r−s), b=e(r+s). Then D=−4eh. Discard r,s≤N^.49, a negligible fraction at dense scales, and use the prime count from N^.40 to N^.45 in the sparse proof. Thus this test retains a literal factorization and permits error in the common location. The failure to find such a cluster from the original hypotheses is the first missing implication.

**Rejection test.** The [shift calculation](coord-origin.md) disproves a one-scale deduction forcing the approximate matches at any of N^.12 predetermined origins even for dense shifted squares. It preserves all pair differences. Opposite shifts also preserve every sum in the [anchored rectangle control](phase-anchors.md). Compare candidate arguments with both examples, and track the common D interval and distinct pairs. A count of smooth differences or of available factorizations individually leaves out this information.

### Other routes and decisions

* **Keep the empirical affine criterion as an independent route.** The [common list](coord-short.md) has O(log P) square multipliers independent of the input and works on a sparse prime list with arbitrary shifts. [Sources](sources-empirical.md) and [review](review-slopes.md) caught the need to count frequencies. Review checked the common-list proof. The [formal rows](sources-surrogates.md) separate every short lift from one common lift. The [weak-overlap version](coord-gain.md) requires only a positive gain on simultaneous prime ranges. Its use of the previously proposed higher-order character transfer remains informal. Pursue lower bounds only if the argument uses the full simultaneous arithmetic restrictions.
* **Park short entropy and quotient arguments.** Near-maximal [projection entropy](align-positions.md) persists [after revealing all selected multipliers](align-list.md). The [shared-bit](align-bit.md) and [independent-switch](align-switches.md) examples obstruct separate charging at different primes. [Quotients of prime squares](lift-quotients.md) and [conditional masks](lift-masks.md) show that alignment within the fibers leaves agreement with the original set unresolved. Reopen with a way to exploit the missing prime ranges.
* **Keep position information in factor arguments.** [Moment](moment-pairs.md) can realize all the local centers on the same colliding pairs in a short-list example with negligible gain. The new D condition retains the actual sizes and places of the factors and one interval across pairs.
* **Separate exact maps from approximate ones.** [Punctured squares](paired-holes.md) can defeat exact preservation on every dense test band. A [quadratic with few collisions](paired-quadratic.md) and small weighted defect does suffice. A rational function in place of that polynomial can defeat the local reasoning. Reopen if the hypotheses force the weighted estimate or control the poles.
* **Retain the nonlinear table proof for further audit.** [Falsify](falsify-rational.md) proposes an exclusion of fixed-degree rational tables for the finite slack construction. It uses a common complex parameter, descent and separate cubic, quartic and quadratic cases. The entire argument has not had an independent proof audit. [Outside](outside-inputs.md) shows that auxiliary outputs alone do not fix the input problem. A new universal table construction must supply new columns. In Green 58 the single-quartic calculation here is superseded by the existing [quartic obstruction](https://github.com/mikec-ai/math-research/blob/23a6910/green58/discriminants.md) under its cited inputs. Do not count it as new progress.
* **Park partial prime rectangles as a forcing mechanism.** [Attack](attack-rectangles.md) realizes arbitrary fixed compatible residues in all-prime rectangles with one side of threshold size and the other logarithmic up to a log log factor. The [projection obstruction](attack-projection.md) concerns transformed inputs. A hit on a transformed input alone supplies no original composite. [Phase](phase-anchors.md) keeps full planted prime rows and columns, with an unanchored composite and two actual large parents. Use unanchored entries or constraints across many more primes.
* **Keep independent counterexample and direct prime routes distinct.** [Polynomial digits](geometry2-polynomial.md) on a full product with fixed ordinary degree already force a small proper divisor. This does not cover arbitrary digit functions over finite fields. [Adaptive arc weights](weighted-adaptive.md) through N^(.02−δ) retain a large Cauchy allowance under their stated input. A direct cancellation proof could avoid this estimate. No improvement of pure sumset growth is being sought.

### Checks and next allocation

Fifteen finite scripts test local implications and counterexamples, including 510 field masks, 12,264 shift selections, 168 smooth-class determinants, 960 rounding discrepancies, 45,120 factor-center identities on quadratic pairs and 324 signed-root product identities. These checks do not establish the missing lower bounds. The original hypotheses, sparse-pair implication and the claims of the external papers remain separate.

Prioritize forcing concentration of D or finding a competing obstruction that survives actual prime positions. Keep a separate line on the affine gain across scales and one on counterexamples that meet all required primes. Test the first implication before expanding any route. No resolution is claimed.
