# Integral lifts of two edge pairings

**Review draft · 20 December 2026**
[One-page note](ORBIT.pdf) · [Typesetting source](ORBIT.tex) · [Lean source](Orbit.lean) · [Replay script](check-orbit.sh)

The question concerns the **last paragraph** of [Tokuhiro Eto, Remark C.16, p. 62](https://hexagonmath.org/pdf/2612.04265v1#page=62). Eto gives an indirect obstruction when the alphabet has at least 11 letters. A matrix slice gives an algebraic obstruction for every size from 3 onward. The example at size 2 is already in [Remark 7.14, p. 36](https://hexagonmath.org/pdf/2612.04265v1#page=36). We used [version 1](https://hexagonmath.org/2612.04265v1) throughout.

## Questions for a reader

1. Does the order of the legs in the note agree with the two pairings in Remark 7.14 and the four independent rational basis changes in Remark C.16?
2. Does the odd principal minor argument cover all permitted denominators? The matrices acting on the legs may have even denominators. Only their integral output is reduced modulo two.
3. Is the elementary argument or the extension to sizes 3 through 10 already recorded elsewhere? References and corrections would be useful.

This is a single-copy orbit statement. The note makes no claim about the lower bound with relabelling earlier in C.16, tensor powers or the general square test in [Problem 7.13](https://hexagonmath.org/pdf/2612.04265v1#page=35).

## Verify the theorem

With Git, Bash and [elan](https://github.com/leanprover/elan) available, run this from the directory containing the note.

```sh
bash check-orbit.sh
```

By default the script clones Mathlib v4.19.0 to a temporary directory, checks the revision, prepares the cache for the five imports, runs Lean with warnings as errors and checks the printed axioms. It removes its temporary checkout on exit. The first run needs network access and may download the pinned Lean toolchain and dependencies. The toolchain and shared caches can remain on disk. No research harness or project credentials are needed.

For a built Mathlib checkout at `c44e0c8ee63ca166450922a373c7409c5d26b00b`, pass its path instead. To check the proof by hand without the script, run the final three lines below with the path adjusted.

```sh
bash check-orbit.sh /path/to/mathlib4

proof="$PWD/Orbit.lean"
cd /path/to/mathlib4
lake env lean -DwarningAsError=true "$proof"
```

A successful run prints seven axiom reports, ending with `EdgePairs.classification`. The expected axioms for each are `propext`, `Classical.choice` and `Quot.sound`. The Lean banner varies by platform.

## Match the formal statement to the paper

| Lean name in `EdgePairs` | Role |
|---|---|
| `W`, `applyLegs`, `expansion` | The two pairings, the full four-index action and the equality with its two-index expansion. Both summands contribute on the all-equal entries. |
| `paired` | The integral output reduces entrywise to the indicator of equality on the first two and on the last two legs. |
| `changeOfBasis`, `hasLift` | Each rational matrix has a two-sided inverse. Four such matrices give the required integral tensor. |
| `obstruction` | The excluded case permits arbitrary rectangular maps from an input alphabet of size `m` to an output alphabet of size `n ≥ 3`. |
| `permutations`, `sharp` | The two binary maps are involutions and the four chosen maps give an integral lift. |
| `classification` | For every natural `q ≥ 2`, `hasLift q ↔ q = 2`. |

The proof and formalization were generated with Codex agents for [mikec-ai/math-research](https://github.com/mikec-ai/math-research). Checks so far are internal and machine-assisted. No claim of priority, publication or independent human endorsement is made. The formal theorem verifies the definitions in `Orbit.lean`. Their correspondence to Eto's terminology remains a question for the reader.
