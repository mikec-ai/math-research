# Arithmetic tensor geometry for problem solving

[Shared library](https://github.com/mikec-ai/math-research/blob/board/connections/construction-library.md) · [Square review](REVIEW.md) · [Proof dependencies](trace.py) · [Verification log](verification.txt)

[Geometry and arithmetic](DOMAIN.md) tracks sufficient assumptions, scoped counterexamples and open questions. Query it with `python3 -B constructions/atg/domain.py ExactSquare --given flat`. For a live Superbee query add `--dir "$BOARD"`.

The [candidate theorem register](RESULTS.md) distinguishes complete statements, restricted results and open questions. A lower bound on information has to be proved for the **same** object as the upper bound. A price on a tensor depends on its allowed operations and its placement. If a proof invokes a stronger rule, check whether the chosen price has it.

| Start here | What can be reused | What still needs work |
|---|---|---|
| [Search for obstructions](CERTIFICATES.md) | Split contractions or search replica permutations. Emit and verify Lean certificates. | The automated search is incomplete and works on small four-leg inputs. |
| [Lifts of grouped powers](LIFTS.md) | Use a primitive covector or a polynomial in the output. One pairing factor already restricts arbitrary auxiliary tensors. | The result concerns a specified target format. |
| [Weighted pairings](WEIGHTED.md) | Use a two-dimensional block in three replicas to get a divisibility test. | In the binary case modulo four even one-copy and two-copy existence can differ. |
| [CZ extraction](CZ.md) | At rank equality replace arbitrary maps by disjoint supports. | The [general bound](POWERS.md) leaves the asymptotic question open. |
| [Excitation tensors](EXCITATION.md) | Join a new site at a time using complementary polynomial factors and a paid copy. | The value theorem uses the entire plane. |
| [Which price rules are independent?](PROJECTION.md) | Maximize over projected placements to violate tensor-product additivity. | This does not settle monotonicity. |
| [An integral model of two edge pairings](ORBIT.md) | A three-by-three minor resolves the algebraic proof gap in Eto C.16 for every output alphabet of size at least three. | The two-letter exception is real. Its price on arbitrary flats remains open. |
| [One repeated diagonal](CONTROL.md) | Move the endpoints, copy a label and undo any invertible block. | Both diagonals may fail to repeat in Problem 7.13. A trace invariant explains the binary obstruction. |
| [An average of measurements on lines](LINES.md) | Sharp extrema on each paired square. Full adjacent ranks force full price in this class. | No such average is a flat. |
| [A sparse paired support](BARRIER.md) | Conditional copying gives an entropy lower bound. | An explicit dual weight blocks equality by rectangle covers alone. |
| [Opposite sites carry the same label](SQUARE.md) | Copy to the centre, change weights there and recover Eto's full-support square formula. | A missing corner admits different preflat values. Seven rectangles force a price below four for every preflat. The exact value for flats remains unresolved. |
| [An incidence matrix records distinct representations](GREEN31.md) | Two parallel cuts detect irregular degrees. One singleton makes this an exact collision test. | Green 31 needs a large family. A vanishing gap alone may cost a quarter of the set. |
| [Local congruences constrain one integer matrix](MATRIX.md) | The best normalized finite-prime difference is determined by its maximal minors. Vandermonde reproduces the larger sieve. | A scalar parameter cannot recover the missing structural information. A separate December 18 proof claim for Green 47 needs review. |

## Reusable objects and rules

1. **Placed tensor.** Specify a coefficient field, finite alphabets, coefficients and a point for each index. Distinguish the support from the coefficients. A local restriction acts at a point. Tensor products add prices. A shared q-valued label between two points costs their distance times log q.
2. **Access to a label.** If two endpoints already carry an identical basis label, extract a coefficient by interpolation and keep the zero level of a nonnegative weight. Tensor powers remove bounded overhead. This lets an interior site read that label without increasing the price. The [copying proof](SQUARE.md) isolates the assumption that fails when additional coefficients break the equality of the two endpoints.
3. **Combining alternatives.** In a flat, the normalized exponential is additive on a direct sum with the block visible everywhere. Ordinary sums satisfy an upper bound. A preflat alone gives no such upper bound. In the [hidden position argument](https://github.com/mikec-ai/math-research/blob/board/math-assets/distinguished-position.md) the extra work is to supply a decoder, bound the insertion jointly over positions and control errors across two different partitions.
4. **Arithmetic comparison.** [OpenAI's Theorem A.1](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf#page=6) supplies one H and distributions of local prices for a fixed totally imaginary field and positive scale. At each place use its coefficient norm and the normalized local degree. For the same nonzero tensor the local upper bound and product inequality imply

$$
g_v=H(T)+\lambda\log F_v(T)-\mathbb E[P_v(T)]\ge0,
\qquad \sum_v n_v g_v\le\lambda\sum_v n_v\log F_v(T).
$$

   The geometric rules alone do not supply this theorem. Different primes may use different bases, while the global coefficients and placement stay fixed.
5. **Application.** Build a family from the actual negation of a target. Derive two incompatible estimates for one quantity over the same parameter range after charging the auxiliary labels, heights and errors. Preserve a counterexample to each weakened test. The [Green 31 example](GREEN31.md) spells out a sufficient scale and an obstruction.

## Where the two research programmes meet

[Waterloo's account, Part I](https://math.uwaterloo.ca/~mrubinst/alpoge_41_statements/forty-one-theorems.pdf) traces the 41 Alpöge–Anonymous–Claude statements to a common space of filtrations, heights and digits. [Eto, §§3–5](https://hexagonmath.org/pdf/2612.04265v1) compares the ERH arguments. On integral tensors with a nonempty set of legs the unrestricted-growth comparison agrees with OpenAI's two-error comparison. Equality with the blocked comparison remains open in that paper. The uniform Liouville-type estimate and adelic comparison play related roles with distinct assumptions. The [library entry](https://github.com/mikec-ai/math-research/blob/board/math-assets/adelic-tensor-comparison.md) records the distinction.

The [ERH example](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf#page=11) compares extra digit information with the consequence of excess primes. [abc](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-abc-conjecture-December-11-2026/paper.pdf#page=7) and [Vojta](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf#page=7) recover an unknown position instead. These are examples of distinct application inputs. In particular the proposed Green 47 proof draws on OpenAI's additive indecomposability work. It is not evidence that ATG itself settled Green 47.

## Trace a derivation

From the repository root, using Python 3.10 or later, try

```sh
python3 -B constructions/atg/trace.py orbit --without preflat
python3 -B constructions/atg/trace.py controlled --without sum
python3 -B constructions/atg/trace.py line-range
python3 -B constructions/atg/trace.py cover-barrier
python3 -B constructions/atg/trace.py square --without sum
python3 -B constructions/atg/trace.py corner
python3 -B constructions/atg/trace.py seven --without sum
python3 -B constructions/atg/trace.py packing
python3 -B constructions/atg/trace.py square-test
python3 -B constructions/atg/trace.py green31
python3 -B constructions/atg/trace.py green47 --json
python3 -B constructions/atg/trace.py flat-bound --without sum
```

The last command deliberately exits 2 because this argument needs the sum law. A zero exit means the requested steps were found and no excluded dependency was needed. Inspect the status of each step. The map records a selected derivation, including missing hypotheses and external claims. It does not certify mathematical truth or minimality. For live graph matches run `python3 -B tools/constructions.py ATG --dir "$BOARD" --brief` in a synced checkout.

## Checks

For the [C.16 proof note](ORBIT.pdf) alone, see the [reviewer guide](ORBIT-REVIEW.md) or run `bash constructions/atg/check-orbit.sh`. The complete campaign checks follow.

```sh
python3 -B constructions/atg/trace.py --check
python3 -B constructions/atg/audit.py
python3 -B constructions/atg/rectangles.py
python3 -B constructions/atg/cover_dual.py
python3 -B constructions/atg/crossing.py
python3 -B constructions/atg/line_prices.py
python3 -B constructions/atg/matrix.py
bash constructions/atg/replay.sh /path/to/built/mathlib4
```

The replay needs Lean 4.19.0 under elan and built Mathlib at c44e0c8ee63ca166450922a373c7409c5d26b00b. Include Mathlib.Analysis.SpecialFunctions.Integrals in the build. The script runs the standard-library Python checks too. The separate [reviewer replay](REVIEW.md#independent-numerical-replay) uses NumPy. No manuscript source or private Lean library is required.

* [Copy.lean](Copy.lean) checks the square identity, zero selection, fixed-loss amplification and supported rational rescaling. [Gap.lean](Gap.lean) proves the sign of the logarithm and the scalar excess estimate.
* [Fibers.lean](Fibers.lean) proves the equality criterion, anchored injectivity and binary specialization. [Center.lean](Center.lean) proves the congruence step immediately preceding equation (49) in the new Green 47 draft.
* [audit.py](audit.py) uses exact rational interpolation, numerical angular quadrature with all offset intervals integrated separately, and finite binary tests. Its quantum calculation uses the entropy witness from the proof. The integral comparison is a numerical check. [matrix.py](matrix.py) checks the scalar inequality and prime-power counts by exact arithmetic.
* [Angular.lean](Angular.lean) integrates the mixed-cut overlap and rejects the original overcount. [Seven.lean](Seven.lean) verifies the 64 multiplicities and the strict cost comparison. [rectangles.py](rectangles.py) checks finite constructions behind all three bounds.
* [Orbit.lean](Orbit.lean) proves the orbit obstruction in coordinates and checks the binary exception. [Reach.lean](Reach.lean) proves the scalar limit in the controlled case. [crossing.py](crossing.py) evaluates two swap invariants using fractions. [line_prices.py](line_prices.py) checks the proposed endpoint values numerically. [cover_dual.py](cover_dual.py) checks the polynomial certificate with integers.
* [The power theorem](Classification.lean), [the arbitrary auxiliary obstruction](Auxiliary.lean), [the sharp three-letter case](SharpAux.lean), [the binary example](Single.lean) and [the three-copy optimum](Three.lean) have full statements checked in Lean. [The join](Join.lean) and [weighted argument](Weighted.lean) have narrower formal checks. The full replay also generates and checks four fresh certificates. Include Mathlib.Algebra.Field.ZMod in the build. See the [independent agent review](REVIEW.md) for scope and limitations.
