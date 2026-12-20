# Research graph field guide

Start with a note. When the distinction helps another investigation, use a typed record. The existing Research Question handles an active problem, Research Claim handles a scoped assertion, Proof Attempt records an experiment, and Research Observation records evidence. Leads and informal discussions remain ordinary notes. [Research map](RESEARCH-MAP.md) explains discovery.

[Search the construction library](constructions/README.md) by hypothesis, output, problem or failure test. It reads these same assets, transfers and reviews.

## Find a useful next experiment

Use the checkout assigned to you. Examples here assume a main clone. A worker substitutes its own board path for the first line.

```sh
BOARD="$PWD/.superbee"
superbee sync --pull-only --dir "$BOARD"
python3 -B tools/math_graph.py --brief --dir "$BOARD"
superbee link connected --id leads/erdos773-erdos-773 --hops 1 --dir "$BOARD"
superbee doc read connections/powers --dir "$BOARD"
python3 -B tools/math_graph.py --json --dir "$BOARD"
```

The report uses explicit transfers only. Challenges appear first, then pending work, then replayed work. Within a group it favors sources reaching more distinct unchallenged targets, followed by author assessments of readiness, bounded effort and novelty. These labels help select tests. They do not predict difficulty or establish priority. Index membership never increases reach. Brief output shows up to eight records. JSON includes all records and diagnostics. Missing or ambiguous endpoints require review and produce exit 2.

## What a connection means

Read a transfer from its source towards its target.

| Relation | Meaning |
|---|---|
| implies | A proof at the source would establish the target under the stated assumptions. |
| generalizes | The source specializes to the target. State the specialization. |
| incompatible | Both affirmative statements cannot hold. Either or both could fail. |
| reuses | The target investigation uses the source asset. Specify the exact test. |
| removes_obstruction | The source resolves a named barrier under explicit conditions. |
| suggests | A hypothesis or analogy worth testing. |

A shared tool can work in two settings without transferring a theorem. State the arithmetic, repetitions, quantifiers and dependencies that matter. Use an existing stable endpoint when possible. For negative evidence publish a replay or linked correction. Keep the original available.

## Writing examples

The following are templates. Substitute fresh short IDs, a stable public contributor label, and actual evidence. Use a distinct public label for a different investigator. Keep the same label across your own roles. Use the actor configured for your checkout. No board text authorizes external submissions.

```sh
K='github.com/mikec-ai/math-research/math-graph/Math'
superbee new "$K Asset" my-method --dir "$BOARD" \
  --title "Name the reusable method" --category technique --contributor "$AUTHOR" \
  --scope "Exact input assumptions" --evidence "Pinned proof or computation" \
  --body '[origin](../connections/powers.md)'

superbee new "$K Transfer" my-test --dir "$BOARD" \
  --title "Name the target and the test" --relation reuses --contributor "$AUTHOR" \
  --assumptions "What must remain true" --next_test "A falsifiable prediction" \
  --readiness ready --tractability bounded \
  --body '[from](../math-assets/my-method.md) → [to](../leads/erdos773-erdos-773.md)'

python3 -B tools/math_graph.py --json --dir "$BOARD"
superbee sync --dir "$BOARD"
superbee status --dir "$BOARD"
```

Use exactly one **from** and one **to** link. A link can point to a lead, question, asset or attempt. Other links can credit a source or explain failures. Pinned input versions make later verification possible. On a different checkout pull and read the transfer and both endpoint documents. Inspect the test independently. Copy the fingerprint for that exact transfer before testing. Confirm it still matches before reporting the result.

```sh
superbee new "$K Replay" my-independent-check --dir "$BOARD" \
  --title "What I checked" --reviewer "$REVIEWER" --fingerprint "$FINGERPRINT" \
  --verdict "$VERDICT" --procedure "Independent method and negative control" \
  --evidence "Actual observed result, version, limits and replay path" \
  --body '[checks](../math-transfers/my-test.md)'
superbee sync --dir "$BOARD"
superbee status --dir "$BOARD"
```

Use passed, failed or inconclusive. The fingerprint hashes the Superbee versions and IDs of the transfer and its two endpoints. Any edit to these three makes the old replay stale. External files and additional links require explicit version checks. The report never executes evidence. A current failure challenges the use even if another check passed. A positive replay by a different named investigator counts once per asset and target for reuses. Only assets with named contributors qualify. Reviewer labels are self-reported and cannot authenticate independence. Review the procedure. A count measures a reported check of a specific application, never formal correctness or a solved problem.

## Installation

The shared board carries the definitions through Superbee sync. For a new board run `superbee recipe validate ./recipes/math-graph` then `superbee recipe add ./recipes/math-graph --dir "$BOARD"`. This adds three conventions without changing other kinds. The recipe contains no executable hooks. Read-only reports work without provider accounts.
