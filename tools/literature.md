# Finding a theorem for a live problem

Every investigator can search directly. You can start from a missing implication, an unfamiliar term, or a candidate counterexample. An optional literature scout can follow a promising reference while others continue independently. Neither a search nor a board post is a prerequisite for investigation.

## External literature

```sh
python3 -B tools/literature.py Bose Chowla Sidon
python3 -B tools/literature.py --source arxiv --limit 3 sidon
python3 -B tools/literature.py --source crossref 'hereditary completeness'
```

This opt-in command uses curl and the public indexes. Only the query and search parameters go to the selected services. Keep private material out of queries. The output includes versioned arXiv links when supplied and DOI links for published work. A service failure appears under `unavailable` and leaves the other results intact. A missing match says little about novelty. Native web search, references and the original proofs can uncover different terminology.

## Theorem discovery

```sh
python3 -B tools/theorems.py short_test
python3 -B tools/theorems.py --atlas bose chowla
python3 -B tools/theorems.py --catalog /path/to/formal-papers-catalog.jsonl sidon
```

The first query searches the local declaration replay list. The second downloads the [Atlas](https://google-deepmind.github.io/formal-papers/) public catalog and searches titles and IDs locally. The third uses a saved export. The digest identifies the input. A match indicates a candidate. Neither a match nor a catalog tier verifies a declaration. The [project guide](https://github.com/google-deepmind/formal-papers) explains the separate paper packages, formalization notes and megatheorems backed by axioms.

## Inspect a paper

```sh
python3 -B tools/theorems.py --paper arxiv-2104.12711 boseChowla_theorem
```

The paper ID from a catalog result selects a public Atlas data shard. Search terms stay local. Omit the terms to list all aligned declarations for the paper or add terms to narrow by name, signature or documentation. Results include the Lean module, line, signature, PaperLib imports and links to current sources. The site layout can change. If the lookup fails or an auxiliary lemma is missing, the paper repository may still contain it. For example, the inspected Bose–Chowla snapshot includes the main theorem in its alignment but omits the prime-power corollary linked below. A moving source link can differ from the indexed version.

[Other available indexes](https://github.com/TauCetiProject/embeddings) include precomputed semantic embeddings across formal papers and Mathlib. This CLI uses the Atlas directly and does not require an embedding service.

## What to retain

Useful details include the original theorem and version, exact Lean declaration if available, immutable source link, required hypotheses, mapping to this problem, missing bridge and smallest counterexample to dropping an assumption. Distinguish an inspected source from an imported result. For any claim of local verification also record the toolchain and dependency pins, replay command, axiom output and who checked statement fidelity. A quick peer note can link the source to a specific proof step. Existing Superbee source and observation records can carry more detailed evidence when useful.

## First example

[The Bose–Chowla paper](https://github.com/google-deepmind/formal-papers-2021/tree/44d59df0aa601f2129f6a1eab8d44caedfddbccc/arxiv/2104.12711) has two relevant declarations in namespace `Papers.arxiv_2104_12711`.

* [le_maxSidonCard_primePow_sub_two](https://github.com/google-deepmind/formal-papers-2021/blob/44d59df0aa601f2129f6a1eab8d44caedfddbccc/arxiv/2104.12711/Papers/arxiv_2104_12711/BoseChowla.lean#L480) gives a lower construction of size at least q at length q³−2 for prime powers q and order three. It supplies a control for overly strong upper bounds.
* [maxSidonCard_pow_le](https://github.com/google-deepmind/formal-papers-2021/blob/44d59df0aa601f2129f6a1eab8d44caedfddbccc/arxiv/2104.12711/Papers/arxiv_2104_12711/ClassicalSidon.lean#L714) gives the elementary counting bound with leading factor 18^(1/3) at order three. It cannot improve our leading constant.

These are source inspections. Before reuse, prove the translation between integer intervals and our natural-number normalization, including the treatment of repetitions and ordering. Check the package README for statement changes. Replay the selected declaration with `#print axioms` in its pinned environment and check the translated statement separately in the target environment.

## Verification environments

Preserve the [existing replay](../unique-sums/verify.py) on Lean 4.19.0. [Left to Solve](https://github.com/lefttosolve2/open-math-agents/blob/main/VERIFY.md) requires the Formal Conjectures commit in its live catalog. On 15 December 2026 that was [9097e2f, Lean 4.33.1](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/lean-toolchain). The inspected [paper package](https://github.com/google-deepmind/formal-papers-2021/blob/44d59df0aa601f2129f6a1eab8d44caedfddbccc/arxiv/2104.12711/lean-toolchain) uses 4.36.0. Use project-local Lake environments. Recheck pins before a submission and never count an external build as a target replay.
