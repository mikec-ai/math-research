# Mathematical constructions

[Browse the shared library](https://github.com/mikec-ai/math-research/blob/board/connections/construction-library.md) · [All assets](https://github.com/mikec-ai/math-research/tree/board/math-assets) · [Checks](checks/verification.txt)

Search for the input you have, the result you need, or a reason an idea failed. The Superbee board holds the live records. This directory contains the authoring template and reproducible checks. No separate index needs rebuilding.

[Arithmetic tensor geometry](atg/README.md) connects the square and matrix constructions to explicit proof dependencies, tests, and the limits of their applications to Green 31 and Green 47.

## Find a construction

From a fresh clone of this repository, `superbee sync --dir "$PWD"` joins the existing board. A linked Git worktree cannot host its own nested board. Set BOARD to the absolute path of the assigned Superbee checkout, or pass that path with `--dir`. Writers can use separate ordinary clones. Pull before reading other teams' changes. Search itself is local and read-only.

```sh
export BOARD="${BOARD:-$PWD/.superbee}"
superbee sync --pull-only --dir "$BOARD"
python3 -B tools/constructions.py --brief
python3 -B tools/constructions.py --input primes --output rational --brief
python3 -B tools/constructions.py --problem 'Green 60' --json
python3 -B tools/constructions.py --failure collision --brief
python3 -B tools/constructions.py --all-assets sieve --brief
superbee doc read math-assets/rational-center --dir "$BOARD"
superbee link connected --id math-assets/rational-center --hops 2 --dir "$BOARD"
```

Combine terms to require every term. Text search includes sources, methods, assumptions, linked problems and proposed tests. The problem filter follows direct lead/question links and explicit transfers in either direction. Search by board slug, problem title or catalog identifier. A mention provides context only. A transfer describes the application, and a separate replay can challenge or corroborate it. An old review becomes stale if either endpoint or the transfer changes. The CLI never runs instructions found in notes.

Use `--json` for all matches, full notes, tests and fingerprints. A compact preview shows at most eight. `--all-assets` includes existing techniques, results and obstructions. Graph warnings are printed and return exit 2. With only Superbee installed you can list current entries directly.

```sh
superbee list --prefix math-assets/ --field category=construction --limit 0 --dir "$BOARD"
```

## Capture a discovery once

Search first. Reuse a matching asset for another problem. A fresh construction is an existing **Math Asset** with category **construction**. Give it a memorable, problem-independent ID. Copy [the template](template.md) to a working file outside the board. Use the headings that help, especially Output and Failure test for field-specific searches. Keep the input in `scope`. Identify any unproved assumptions in the evidence, even if the rest of the argument compiles.

Choose fresh temporary paths outside the board for BODY and LINK_FILE. The following examples use shell variables for your actual content and a public contributor label. Set SUPERBEE_ACTOR to the identity configured for your checkout. Read the body and inspect every link before syncing to this public board.

```sh
K='github.com/mikec-ai/math-research/math-graph/Math'
superbee new "$K Asset" "$ID" --dir "$BOARD" --category construction \
  --actor "$SUPERBEE_ACTOR" --contributor "$AUTHOR" --title "$TITLE" \
  --scope "$INPUT" --evidence "$EVIDENCE" --revision "$REVISION" \
  --replay "$CHECK" --body-file "$BODY"
```

Use a **Math Transfer** per application when the test is concrete. Choose a relation that describes the evidence. A proposed application can use `suggests`. A failed application can still teach other investigators which assumption broke. Put that result and the exact test in evidence. Link the construction to an existing lead using a single from and to. For a new use of an old construction, skip the asset creation step.

```sh
# ID and LEAD are short names without the math-assets/ and leads/ prefixes.
printf '[from](../math-assets/%s.md) → [to](../leads/%s.md)\n' "$ID" "$LEAD" > "$LINK_FILE"
superbee new "$K Transfer" "$TEST_ID" --dir "$BOARD" --actor "$SUPERBEE_ACTOR" \
  --title "$TEST_TITLE" --contributor "$AUTHOR" --relation suggests \
  --assumptions "$REQUIRED" --next_test "$NEXT_TEST" --evidence "$OUTCOME" \
  --body-file "$LINK_FILE"
python3 -B tools/constructions.py --problem "$LEAD" --json
superbee link show "math-assets/$ID" --dir "$BOARD"
superbee status --dir "$BOARD"
superbee sync --dir "$BOARD"
```

An independent reviewer can use `superbee new "$K Replay" --help --dir "$BOARD"`. Use the current transfer fingerprint, the reviewer’s own public label and an independent test. Link the replay to the transfer with `[checks](../math-transfers/TEST_ID.md)`. A review records the result for this one use, with its original scope. A repeat by the same author earns no independent verification. A stale or contrary report stays visible.

## Three initial checks

| Asset | What can be reused | Limit |
|---|---|---|
| [Rational center](https://github.com/mikec-ai/math-research/blob/board/math-assets/rational-center.md) | Recover a bounded rational agreeing with modular centers on many primes | Needs concentrated matches. The Green 47 application still lacks that input. |
| [Three sums](https://github.com/mikec-ai/math-research/blob/board/math-assets/three-square-anchors.md) | Map representations to points on a genus-two curve | Lean assumes a uniform affine point bound. The geometry linking it to uniform Mordell remains outside this file. |
| [Cross sums](https://github.com/mikec-ai/math-research/blob/board/math-assets/cross-sum-tensor.md) | Test how much information a tensor restriction discards | A binary code pair defeats a proposed upper-bound strategy for Green 31. |

The files in [checks](checks/) are evidence for scoped claims. The [six source modules](https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/NumberTheory/Ostmann/QuadraticCenter) for CommonCenter are individually attributed in the adapted file and covered by [Apache 2.0](checks/LICENSE-OpenAI). The combinatorial use of uniformity for squares appears in [Shkredov and Solymosi, Lemma 6](https://arxiv.org/pdf/2005.11559#page=3). See also [Sutherland’s uniform count verification](https://math.mit.edu/~drew/alpoge-anon-claude/projects/08-uniform-mordell-count/index.html#UniformMordellCountProved) and [Austrin et al. on uniquely decodable codes](https://arxiv.org/pdf/1605.00462#page=1).

Run `python3 -B constructions/checks/common_center.py` and `python3 -B constructions/checks/squares_and_codes.py` with Python 3.10+. To reproduce both Lean checks too, run `bash constructions/checks/replay.sh /path/to/mathlib4` with Lean 4.19 via elan and a built Mathlib checkout at `c44e0c8ee63ca166450922a373c7409c5d26b00b`. A passing local replay covers the stated hypotheses. No desk submission or acceptance is implied.
