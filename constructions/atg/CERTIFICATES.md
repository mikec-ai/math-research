# Search for tensor transformation obstructions

[Main theorem and paper](LIFTS.md) · [Examples](certificates) · [Search code](obstruct.py) · [Replay](verification.txt)

The search takes a small four-leg tensor and a proposed integral target modulo $d>1$. It tries to **exclude** the transformation by independent rational maps. A hit gives an exact Python calculation and can produce a Lean theorem. An inconclusive search has no implication for existence. In particular the binary pairing modulo two passes both tests and has an explicit lift.

## Try it

From the repository root, with Python 3.10 or later, use

```sh
cd constructions/atg
python3 -B obstruct.py certificates/edge.json --method rank
python3 -B obstruct.py certificates/edge.json --method cyclic
python3 -B obstruct.py certificates/composite.json --method rank
python3 -B obstruct.py certificates/four.json
python3 -B obstruct.py certificates/binary.json
```

For a new certificate and a kernel check, give the path to a built Mathlib checkout. Use a fresh filename. The CLI never replaces an existing certificate.

```sh
python3 -B obstruct.py certificates/four.json --lean /tmp/Four.lean --verify /path/to/mathlib4
```

The verification field explicitly distinguishes an unchecked search hit from a successful Lean replay. The emitted theorem uses exact rational entries. Review the numerical transcription, the order of the four axes and the selected target slice against the input. Python parses the data and chooses the certificate. Lean rechecks the resulting mathematics with the given numbers. Neither the JSON parser nor the equivalence of two input files is a premise of the formal theorem.

| Input | What the search finds |
|---|---|
| [edge](certificates/edge.json), rank | Keep legs 2 and 3, fix 0 and 1 to zero. Two separated terms force rank at most two. A three-by-three target minor has determinant one. |
| edge, cyclic | Two columns with a shared first factor exclude full-size identity lifts at every nontrivial modulus, including orbit closure. |
| [composite](certificates/composite.json) | A rational two-letter source cannot give the prescribed three-letter target. The determinant two is nonzero modulo four even though it is not a unit. |
| [four](certificates/four.json) | No rank witness. A search over sums of two columns of a three-replica matrix gives a four-column dependence. This rules out a binary lift modulo four. |
| [binary](certificates/binary.json) | Inconclusive. Changing the modulus from four to two permits an actual lift. |

## Input

```json
{
  "size": 2,
  "modulus": 4,
  "terms": [
    [[0,0,0,0,"1/2"], [0,1,0,1,"3/2"]]
  ],
  "target": {
    "size": 3,
    "entries": [[0,0,0,0,2], [0,0,1,1,1], [1,2,2,0,1]]
  }
}
```

Each sparse entry is `[a, aPrime, b, bPrime, coefficient]` using zero-based coordinates. The four axes have the given common size. Source and target sizes may differ. Use integers or fraction strings for rational numbers. Target entries must be integral. Omitted coordinates are zero and repeated entries add. Each inner list of `terms` is an additive summand. Keep meaningful summands separate so each can use its best cut. Without `target` the target is $X_m$, the identity in the crossing with rows $(a,b)$ and columns $(a',b')$.

## How to reuse the proofs

**Contractions.** For each of six possible pairs of retained axes, each source summand is flattened along each cut separating the retained legs. Gaussian elimination over the rationals expresses it as a sum of outer products across its best cut. Contracting the other legs against independent covectors leaves each term separated. Even when different terms use different cuts, $k$ terms therefore force rank at most $k$ after arbitrary maps. A nonzero determinant of order $k+1$ modulo the proposed modulus contradicts this. The tool scans basis contractions of the supplied target. The source side quantifies over *all* pullbacks of those covectors. The generated `coordImpossible` theorem proves the required slice obstruction in the displayed axis order. It does not assume that the rest of the proposed output is integral.

[Contraction.lean](Contraction.lean) supports arbitrary finite leg sets, different alphabet sizes, term-dependent cuts, arbitrary product covectors, rectangular maps and any modulus for a specified minor. Its rank-over-a-field version requires a prime. [Coordinates.lean](Coordinates.lean) adapts the general statement for small four-leg certificates. The minor condition is also polynomial, so each such fixed-slice obstruction extends mathematically to the closure. The rank emitter certifies the map version.

**Cyclic permutations.** [Detector.lean](Detector.lean) allows any finite list of permutations on replicas. [Closure.lean](Closure.lean) implements polynomial evaluation on orbit closures. [Limits.lean](Limits.lean) turns a singularity into the necessary divisibility of the number of summands by the proposed modulus. The search checks two columns at a fixed second input, looking for a shared first output factor. It also tries a four-column dependence for binary tensors and $d\nmid2$. This mode is for the full-size identity target. [Weighted combinations](WEIGHTED.md) have an additional determinant test outside the automatic search.

**Powers.** The simple contraction count cannot be multiplied blindly across copies. Use [FirstLetter.lean](FirstLetter.lean) for grouped maps on edge pairings. For unrelated tensors, the [modulo-four example](Single.lean) shows that going to two copies can reverse an impossibility.

**Limits.** This is a small-instance search, without a completeness guarantee. The input decomposition, the chosen family of permutations and coordinate basis all matter. Arrays, minors and proof terms can grow rapidly. Very large terms may exceed Lean's reduction limits. Check the command exit status before counting a generated file as verified.

## Replaying

With Git, Bash and elan available, `bash check-lifts.sh` fetches a disposable pinned Mathlib 4.19 checkout and checks the main result. To avoid fetching, use `bash check-lifts.sh /path/to/built/mathlib4`. For everything, including generation and verification of four fresh certificates, run `bash replay.sh /path/to/built/mathlib4`. The full replay requires all Mathlib modules imported by these files, including `Mathlib.Algebra.Field.ZMod` and `Mathlib.Analysis.SpecialFunctions.Integrals`. The verifier uses a temporary module directory and rejects unexpected axioms.
