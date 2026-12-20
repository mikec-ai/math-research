# Math research

Independent experiments, proof drafts and Lean checks in additive combinatorics and Fourier analysis. These are AI-assisted research records. A verified lemma covers its exact hypotheses and conclusion.

[Search and contribute mathematical constructions](constructions/README.md) · [Shared Superbee library](https://github.com/mikec-ai/math-research/blob/board/connections/construction-library.md)

## [A 24-element binary B₃ set in dimension nine](binary-b3/README.md)

The [verifier](binary-b3/verify.py) checks all 2,600 triple sums and rules out all 488 single-word extensions of this example. Can a different construction reach 25?

## [Erdős 241 · How many integers can have unique triple sums?](unique-sums/README.md)

[Left to Solve](https://lefttosolve.com/p/Erdos241.erdos_241.R3.H4.R1.H2) · [Superbee question](https://github.com/mikec-ai/math-research/blob/board/research-questions/us-241.md) · [Proof attempts](https://github.com/mikec-ai/math-research/blob/board/proof-attempts/index.md) · [Replay log](unique-sums/verification.txt)

**The conjecture is open.** Our [three-page draft](unique-sums/Secondary.pdf) halves the coefficient of the logarithmic correction in a December 13 preprint from about 0.15238 to 0.07619. The factor on the leading cube-root term stays about 1.51546. The conjectured value is 1. The [source comparison](unique-sums/sources241.md) and [second derivation](unique-sums/dilation-check.md) explain the evidence and scope. This estimate is a written argument under review.

[One count](unique-sums/lean/Energy.lean#L398) detects every collision, including those involving repeated entries. Lean checked that result and the [equivalence to the exact step](unique-sums/lean/Excess.lean) on our local mirror. [Averaging](unique-sums/averages.md) loses information. All 276 samples pass the tests in aggregate, yet every one fails when the test uses that set’s own differences.

[A stronger control](unique-sums/sidon-control.md) keeps pair sums unique and tests every shift outside the set’s differences. The draft gives the sharp leading factor for a relaxed problem. The [finite check](unique-sums/tests/sidon_control.py) includes both successful examples and deliberately failing controls.

[The outside counts alone](unique-sums/outside.md) now have a proposed sharp bound even without pair uniqueness. [One third of the interval](unique-sums/short-window.md) suffices to detect every collision for sets with at least four elements. The [new Lean estimates](unique-sums/residue.md) rule out a particular way of concentrating letters. [Prescribed short gaps](unique-sums/lift-r4.md) show how an oversized set can still deceive shorter tests. The asymptotic constructions are written proofs.

A [proposed identity](unique-sums/poles.md) relates the spectral mass at 2 to the number of cancelled zeros. Under the hypotheses of the equality process from the December preprint, the expected pole count per horizontal unit must lie between 0.6892 and 0.8992. An independent bound contradicting that interval would rule out saturation. The [two linear relaxations](unique-sums/positivity-r5.md) lose too much information to do so.

## [What a sum remembers](unique-sums/Unique.pdf)

[Four-page manuscript](unique-sums/Unique.pdf) · [Review](unique-sums/referee.md) · [Prior work](unique-sums/priority.md) · [Coding experiment](unique-sums/bridge.md)

The proposed maximum Fourier dimension for a compact set with unique unordered sums of $h$ elements in $\mathbb R^d$ is $d/h$. The manuscript also bounds the dimension of the possible input lists once the sum is known. The full argument remains a written proof under review.

## Reproduce the experiments

With Python 3.10 or newer, run `python3 -B unique-sums/verify.py`. The scripts use only the standard library. See the [verification guide](unique-sums/README.md#replay) for the Lean and manuscript builds.

The [research process](METHOD.md) records how we choose a task, test a proof and distinguish a failed method from a false statement.

See [Delegate a research review](DELEGATION.md) for subscription CLI setup, board refresh and reviewed agent feedback.

The [one-third window](unique-sums/short-window.md) preserves the exact collision test for sets with at least four elements. The proof is checked in Lean 4.19.0. For the open size question, see [the obstruction to one smaller-window construction](unique-sums/block-caps.md).
