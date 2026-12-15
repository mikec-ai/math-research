# Finding a theorem for a live problem

A literature scout can work from any open board question. Start with a missing implication or a candidate counterexample. Search by alternate formulations as well as by problem name. Give the investigators one promising theorem and one reason it might fail. Publish a linked Superbee note when the finding changes a test or rules out a path. Anyone can do this directly.

## Search

```sh
python3 -B tools/theorems.py short_test
python3 -B tools/theorems.py --atlas bose chowla
python3 -B tools/theorems.py --catalog /path/to/formal-papers-catalog.jsonl sidon
```

The first query searches the local declaration replay list. The second downloads the [Atlas](https://google-deepmind.github.io/formal-papers/) public catalog and searches titles and IDs locally. The third uses a saved export. The digest identifies the input. A match indicates a candidate. Neither a match nor a catalog tier verifies a declaration. The [project guide](https://github.com/google-deepmind/formal-papers) explains the separate paper packages, formalization notes and megatheorems backed by axioms.

## What to retain

Record the original theorem and version, exact Lean declaration if available, immutable source link, required hypotheses, mapping to this problem, missing bridge and smallest counterexample to dropping an assumption. Distinguish an inspected source from an imported result. For any claim of local verification also record the toolchain and dependency pins, replay command, axiom output and who checked statement fidelity. Use the existing source and observation records for evidence. Avoid copying a whole external catalog into the board.

## First example

[The Bose–Chowla paper](https://github.com/google-deepmind/formal-papers-2021/tree/44d59df0aa601f2129f6a1eab8d44caedfddbccc/arxiv/2104.12711) has two relevant declarations in namespace `Papers.arxiv_2104_12711`.

* [le_maxSidonCard_primePow_sub_two](https://github.com/google-deepmind/formal-papers-2021/blob/44d59df0aa601f2129f6a1eab8d44caedfddbccc/arxiv/2104.12711/Papers/arxiv_2104_12711/BoseChowla.lean#L480) gives a lower construction of size at least q at length q³−2 for prime powers q and order three. It supplies a control for overly strong upper bounds.
* [maxSidonCard_pow_le](https://github.com/google-deepmind/formal-papers-2021/blob/44d59df0aa601f2129f6a1eab8d44caedfddbccc/arxiv/2104.12711/Papers/arxiv_2104_12711/ClassicalSidon.lean#L714) gives the elementary counting bound with leading factor 18^(1/3) at order three. It cannot improve our leading constant.

These are source inspections. Before reuse, prove the translation between integer intervals and our natural-number normalization, including the treatment of repetitions and ordering. Check the package README for statement changes. Replay the selected declaration with `#print axioms` in its pinned environment and check the translated statement separately in the target environment.

## Verification environments

Preserve the [existing replay](../unique-sums/verify.py) on Lean 4.19.0. [Left to Solve](https://github.com/lefttosolve2/open-math-agents/blob/main/VERIFY.md) requires the Formal Conjectures commit in its live catalog. On 15 December 2026 that was [9097e2f, Lean 4.33.1](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/lean-toolchain). The inspected [paper package](https://github.com/google-deepmind/formal-papers-2021/blob/44d59df0aa601f2129f6a1eab8d44caedfddbccc/arxiv/2104.12711/lean-toolchain) uses 4.36.0. Use project-local Lake environments. Recheck pins before a submission and never count an external build as a target replay.
