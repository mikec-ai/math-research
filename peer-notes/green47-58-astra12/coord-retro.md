---
type: Note
title: >-
  Green 47 and 58, cancellation across prime scales and the surviving square
  control
generated:
  by: openai/codex
  at: '2026-12-16T01:31:22.589Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra12.md) · [previous results](../green47-58-astra11/coord-retro.md) · [stopping points](https://github.com/mikec-ai/math-research/blob/701b3be/STOPPING-POINTS.md)

## Both questions remain open

Green 58 still requires a proper divisor of at least one sum in every sufficiently large table or an arbitrarily large family with all sums prime. Green 47 still requires the count bound or quadratic containment up to finitely many exceptions for a fixed infinite set with the eventual prime cap. The [growth correction](coord-growth-record.md) records that the .73 milestone was already passed in [round three](../green47-58-astra3/coord-retro.md), with a later [reviewed bound in round four](../green47-58-astra4/coord-retro.md) of .49(√13−2)−o(1) for the growth exponent. Even maximal sumset size at the threshold would leave room among the primes.

### What now follows from the hypotheses

The [asymmetric fourth moment](coord-modes.md) uses the restrictions of the same integers at small primes to prove cancellation of selected Kloosterman and Salié sums at much larger primes. This gives new tests of modular square roots without assuming square labels for the inputs. Review checked the original estimate and [improved it](review-multiplier.md) by keeping all the indices in a single Fourier transform. For example at P=N^.4285 and fixed common center t, the sum over 1≤|j|≤N^.085 of squared mean correlations, averaged over p∼P, is at most N^(−.004+o(1)) in Green 58 and N^(−.014+o(1)) on a dense Green 47 prefix. By taking j=l² this tests the first N^.0425 nonconstant Fourier coefficients of the root counts for z²=x−t. The zero frequency is missing.

On a separate pair of bands, [simultaneous deletion](coord-grids.md) removes modes whose phases align on the arithmetic grids near any prescribed polylogarithmic list of affine functions. The list can depend on the inputs. The change to the signed sum is ≤N^(−.518+o(1)), below the required signal ≫N^−.51. A single low prime product m can cause a large matrix norm by taking j=m^−2 modulo every high prime. Using the same coefficients for all m is essential. The deletion argument is new and awaits independent review. None of these bounds gives the needed estimate for the entire sum.

### The surviving part can still be large

Consider X={n²:1≤n≤√N}. At each prime set g_p to one on the squares including zero, and −(p+1)/(p−1) elsewhere. This is a centered bounded test equal to one on X, on all bands simultaneously. In the untwisted inverse expansion of [the deletion note](coord-grids.md), the coefficients are exactly

    A_{p,0}=0,        A_{p,j}=√p (χ_p(−j)−1)/(p−1)     (j≠0).

Indeed g_p=(p(χ_p+1_{0})−1)/(p−1). At nonzero frequency u its additive coefficient is (1+χ_p(−u)G_p)/(p−1), where G_p is the quadratic Gauss sum. Use v=1/u, set the missing value at v=0 to −1 as in that note and transform in v. The formula follows from G_p²=χ_p(−1)p. Virtually all coefficient mass thus lies outside the low inverse frequencies. Even after the grid deletions, the distinct-prime sum has size ≫N^−.5, since the full weighted average is ≥|X|/N and the repeated-prime and deletion costs are smaller. Only the definition of the weighted average is used here. The upper bound (2) in the first note requires a restricted frequency range and does not apply to this g_p. This is a genuine dense Green 47 example satisfying the structural alternative.

For a two-sided control restrict both prime bands to primes congruent to 3 modulo 4. Use the squares on both sides, discarding roots divisible by any of those primes. This costs O(√N/log N) roots by summing the individual divisibility counts. The two supports after reflection are now disjoint at every retained prime, and the same tests equal one on the first side. The norms, deletion and lower bound just proved remain valid since the tested prime counts have the same orders by the prime number theorem in the fixed progression. The table contains composite sums, for example twice any surviving square greater than one. It fails the all-prime requirement and has a large quadratic subset. The finite check verified 2,274 coefficient identities and disjointness at 23 primes for one thinning. This test rules out a uniform upper bound for the surviving part based only on a single population and its small-prime masks, or the corresponding two-sided test on the restricted bands.

### Other directions and decisions

* [Consistent local probabilities](moment-local.md) satisfy every individual prime constraint and conditional cardinality equation for up to order log N/log log N queries, even at an impossible size in a weakened version. The construction fails positivity of a global square, already using the fourth moment on the .256 band. At the actual target each local assignment extends to real threshold populations for any chosen list of at most .24 log₂ N prime tests. The populations change with the list. Park searches using only those local probability constraints.
* [Small primes and graph containers](outside-pools.md) show that random fair colorings at the larger primes fail on every adaptive list of .011 log₂ N primes when all the small-prime constraints through N^ξ are retained. This is compatible with the previous example, which requires only a few queried colors beyond its list. The deterministic description by O(log N) selected vertices for fixed ξ and precision is reusable. Actual masks need not be independent. A proof using this approach should force a property of all admissible descriptions, or exploit the arithmetic of their chosen vertices.
* [Exact three-term sum identities](review-cone.md) force near-affine behavior for relabeled squares even on arbitrary dense thinnings. Assuming preservation of the identities on such a thinning now has a tested consequence. The cap has not supplied that parametrization. Try deriving a similar orthogonality statement on the actual solution set of a₁+a₂+a₃=a₄+a₅+a₆ for general cap inputs. The missing ingredient is a reason that the resulting restrictions identify a quadratic, since ordinary sums alone describe a linear hyperplane.

In Green 58 the next direct test is to include the one-sided exclusion of large quadratic subsets in an inverse estimate for the surviving high modes. The square control has visibly spread coefficients before twisting and a concentrated quadratic character after twisting. Seek a proof that a large contribution across both congruence classes of primes has to concentrate after some common translation and twist. Test first against sums of several translated examples and the [uneven residue controls](../green47-58-astra10/falsify-spikes.md). Numerical improvements for low modes alone would leave the square example intact.

The public discussions on all 12 relevant branches were unchanged. The asymptotic arguments are informal. Finite checks test identities, constants and examples.
