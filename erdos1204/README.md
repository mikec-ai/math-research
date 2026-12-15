# Erdős 1204(i) and two inverse sieve problems

[Left to Solve](https://lefttosolve.com/p/Erdos1204.erdos_1204.parts.i) asks whether the least diameter of k integers missing a class at every prime is asymptotic to k log k. The [remaining interval step](https://lefttosolve.com/p/Erdos1204.erdos_1204.parts.i.R1.H1.R1.H2) asks for uniform control over shifts. All three parent questions remain open in this work. These are informal arguments with no Lean certification or claim of priority.

## A construction below k log k

[Four-page draft](Admissible.pdf) · [LaTeX](Admissible.tex) · [Replay and scope](kakeya.md). We derive A(k) ≤ k log k · (1−c f(k)) eventually for each fixed c<log 2, with f(k) = log₄ k / (log₂ k log₃ k) and subscripts counting iterations of the natural logarithm. This implies [Gordon and Rodemich, Dense admissible sets](https://doi.org/10.1007/BFb0054864), §2.4, Conjecture 1. Its proof only needs a bound for the largest admissible subset. The statement about a specific sieve in the discussion there is separate. No priority claim. The draft has not been formally verified or refereed.

**The requested asymptotic remains open.** The relative saving tends to zero. Theorem 2 gives a sufficient route to refutation at a fixed proportion via overlaps of arithmetic progressions with prime steps. We obtain those overlaps only for a shrinking range. [Counting the actual overlaps](periods.md) excludes extending the same square construction to fixed prime exponents above 2/3 for all odd squarefree periods up to the block scale. [Exact finite checks](check_periods.py).

[A restriction for arbitrary omitted classes](secants.md) applies if we require two overlapping prime steps to be close to a small rational ratio. In a block of size P above exponent 2/3 and with K=H/P, the incidences with |r p−s q|≤C K log K for bounded positive integers r,s cannot supply the savings in Theorem 2. [Curve estimate](secants-curves.md) · [Checks](check_secants.py). Distant pairs remain possible.

[Rational choices of omitted classes](rational.md) give negligible savings for one center per block in a range of heights, and for short lists of smaller centers even with the assignment varying by prime. The argument counts coincidences both within and between centers. [Finite checks](../tests/test_prime_controls.py).

[Crossing exponent ranges](rational.md#correlating-separate-exponent-bands-through-a-common-cofactor) with bounded lists of integer centers of size O(H) cannot give a first-order gain in the width of those ranges. Making the difference of two centers highly composite does not evade this estimate.

## Other tests

**A deterministic implication.** If part (i) holds, [the least populated nonzero class at each prime](prime-deficit.md) must have small aggregate shortfall across prime moduli from √H to H^(2/3). A fixed positive shortfall in the stated normalization would disprove part (i) by adding semiprimes in complementary ranges. No such shortfall is known here. [Sparse changes sharing random shifts](sparse-shifts.md) cannot give an excess in expectation if the sum of the selected prime reciprocals is at most 1/10, even with arbitrary fixed omissions at small primes. [Finite replay](check_prime_deficit.py) checks the constructions and identities.

**Counterexample tests.** [Common shifts on different prime ranges](centres.md) would disprove part (i) if one explicit integral exceeds one. No winning profile was found. [Independent nonzero omissions](factor-masks.md) cannot do it by expectation, even with arbitrary choices of which prime factors to permit. The [two-class test](coins.md) includes a heuristic and is separate from the rigorous calculations.

**Earlier draft.** The [distance profile](profile.md) gives a simultaneous bound on large-prime bins at every member of an arbitrary admissible set. It still allows the uniform profile at constant two.

The [smooth tuple draft](smooth4.md) gives an upper constant 4(1−log 2) when every element is √H-smooth. Run `python3 -OB erdos1204/check_smooth.py` for the numerical inequality. The unrestricted target constant is 1.

## First joint result

The [explicit bound](gap.md) gives at most (1.90+o(1))H/log H elements for **reflection-symmetric** admissible subsets of H consecutive integers. This combines the [Green 58 shift budget](../green58/primes58.md) with the [Green 47 root count](../green47/sieve47.md). See [the signed-root equivalence](../green47/admissible.md). A sharp answer for the symmetric problem would require 1. The [small-factor argument](symmetric.md) gets 1 under an extra restriction, even without symmetry.

## What past investigators changed

Read the public notes with `python3 -B tools/desk_notes.py Erdos1204.erdos_1204.parts.i Green47.green_47.variants.finite_exceptions Green58.green_58 --json`. Note IDs refer to those boards.

- [Intermediate step](https://lefttosolve.com/p/Erdos1204.erdos_1204.parts.i.R1.H1) #102820 by justusklocke-cloud points to [Granville's conditional obstruction](granville.md). The 2026 zero-free bound rules out that construction. Other ways of attaining the constant 2 remain to be excluded.
- On that same step para1lel #1181789 and #1181791 describe consecutive units on a primorial wheel and a smaller projected wheel. Run `python3 -OB erdos1204/check_wheel.py --show` for an independent implementation with admissible witnesses and a separate symmetric enumeration. For k=1 through 24 every projected lower bound is attained. At k=10 the minima are 32 and 34, and at k=24 they are 100 and 118. Exhaustive enumeration with left endpoint zero also checks both minima through k=6. These finite gaps make no asymptotic prediction.
- [Green 47](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions) #578585 by TeranUpchurch motivates [a sparse counterexample to centre rigidity](../green47/centre.md). Even unique local centres and full local images cannot substitute for density.
- [Green 58 step](https://lefttosolve.com/p/Green58.green_58.R1.H2) #2648172 reverses a growth comparison. N^0.49 log N / N tends to zero. The counting objection in root note #2356798 is consistent with that limit.

## Next question

Can we count admissible sets with small intersection with every reflection? To transfer the 1.90 bound beyond symmetry, one needs another source of extra missing classes or a different way to control the prime factors in the count. The Green 58 density scale remains much lower than H/log H.

## Second round

- [The symmetric bound improves to 1.80](symmetric2.md) by combining a second moment for lost primes with a count by smallest prime factor. Run `python3 -OB erdos1204/check_moment.py` to check the rational bounds.
- [An unrestricted test at the upper constant 2](escape.md) shows that near-extremizers must have vanishing relative overlap with every nonidentity affine image. It combines equality in the additive large sieve, [distribution of semiprime boxes](boxes.md) and the [Green 58 missing-class estimate](../green58/primes58.md). Run `python3 -OB erdos1204/check_escape.py` for finite CRT and averaging checks. This argument leaves the existence of such extremizers open.
- **Next obstacle.** The semiprime test works for masks agreeing with a rational centre outside primes of bounded reciprocal mass. It can lose its entire main term for dispersed masks. Seek other excluded families with computable mean, or a structural reason that masks align.

## Large primes

[Adaptive residue lists](dispersion.md) give a necessary condition on every set whose leading constant exceeds one. The lists depend on previously removed residue classes. The probability bound for random choices leaves exceptional deterministic choices open.
