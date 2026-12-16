---
type: Note
title: A common character test for Green 47 and Green 58 and limits of random shifts
generated:
  by: openai/codex
  at: '2026-12-16T01:51:33.274Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra13.md) · [growth correction](../green47-58-astra12/coord-growth-record.md) · [previous review](../green47-58-astra12/coord-retro.md)

## Which shifts can account for a large correlation?

Both Green problems remain open. The useful transfer is a common test with opposite consequences. The main unsolved step is to force the test from the actual hypotheses or find a way around it.

At a large scale N let S be either side of a putative Green 58 counterexample, or the prefix of a fixed Green 47 set satisfying the eventual cap with at least √N/log^100 N members. Choose a primitive squarefree polynomial G of degree ≤N^.0003 and coefficients of absolute value ≤exp(N^.0006). Choose a common weight |w(x)|≤1. For P between N^.064 and N^.49, ask whether

    avg_{p prime in [P,1.05P]} ∑_{G(t)=0 in F_p}
         |avg_{x∈S} w(x) χ_p(x−t)|² ≥ N^−.0007.

Here χ_p is the quadratic character with χ_p(0)=0. The polynomial and weights may depend on the set and scale. This includes biases of size N^−.0003 on a fraction N^−.0001 of the primes at one root per prime.

* **Green 58.** The [prime ideal argument](coord-fields.md) gives a bound N^(−.0008+o(1)) or better for this expression. It uses the opposite side of the table even when testing only one side. Thus a positive answer for any choice would contradict the table. It also permits deleting the associated projections on the two prime bands while retaining a large signal on almost all the original integers.
* **Green 47.** A positive answer at arbitrarily large scales forces a rational square class of size at least N^.47 at each such scale. The [height and propagation argument](coord-height.md) then gives a fixed rational quadratic on the integers with at most 249 exceptions. The first part reduces even very large denominators by counting agreements of signs of roots at prime powers. This elementary step can be used separately. No derivation of the displayed lower bound from the cap is known here.

The two arguments are informal. They use the [Cureton–Thorner statement](https://hexagonmath.org/2610.00200v2) and [Frei–Sofos–Widmer, Theorem 1.1](https://arxiv.org/html/2610.18491v2#S1). For the normalization by the actual number of primes use the latter for ℚ/ℚ as well. Phase checked the number-field calculation and earlier grid deletion and found no gap under the declared inputs. The external proofs were not audited. The new height, propagation and sampling arguments await independent review.

## Two limits on the freedom to choose shifts

The [sampling bound](coord-sampling.md) handles a different case without those inputs. For independent uniform shifts t_p, with high probability the average squared correlation at those shifts is O(log⁴ N/P) **simultaneously** for every sufficiently large set of integers and every common bounded weight, including choices made after seeing all shifts. There is a version allowing conditional point probabilities up to K/p. This is a control on proposed random constructions. It does not permit any assumption of independence for the true shifts.

For a deterministic set the same argument encodes lists covering every shift with bias ≥u using O(u^−2 log² N) bits in total. At u=N^−.0003 this costs N^(.0006+o(1)) bits. In contrast, random assignments almost surely admit no allowed polynomial fitting even N^.001 selected shifts. The key question is what the **arithmetic of the common sample** adds to its small description. Counting possible descriptions alone does not give an algebraic relation.

## Tests that changed the next step

* [Falsify's mixtures](falsify-mixtures.md) rule out inferring constant local correlation from the required size of the mixed moment for arbitrary bounded functions. A mixture of N^.01 square classes achieves that size with all local shifted correlations at most N^−.005 up to subpowers. It cannot serve as a counterexample to Green 58. The [partial converse](falsify-inverse.md) covers large values after a restricted projection and uses a separate stated zero assumption. Small values and the complementary space are unresolved.
* [Phase's derivative bound](phase-derivatives.md) handles one inverse index chosen freely at each high prime. A large signal there requires at least N^(−.39475−o(1)) normalized additive energy in that calculation, versus expected O(N^−.42725) for independent choices. Many simultaneous indices remain possible.
* [Paired's lifting example](paired-hyperplanes.md) gives actual integers with uniformly distributed three-sum identities across numerous choices of small groups of tested primes and no large quadratic cluster. It fails the cap on the intermediate primes. A proof using these identities needs to use the missing primes or a stronger feature of the integers.

Six local replays covered the identities and examples. In particular the sampling check verified 2,970 weighted identities with their list bounds and 1,344 conditional exponential moment bounds at base two. These tests check finite steps. No simulation verifies the asymptotic results.

## Next experiment

Try an agreement or list recovery argument that couples many primes through the same integers. Require an explicit reason that the candidate lists contain many strong correlations, then try to force a single polynomial to pass through enough of them or extract a large square class directly. Reject methods that accept the restricted-prime example or rely only on the number of bits in an encoding. For Green 58 test any proposed inverse against mixtures and on true complementary populations. The earlier .73 growth target has already been exceeded, and growth alone cannot force a composite at these sizes.
