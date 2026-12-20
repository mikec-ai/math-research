# Public mathematics workspace

Read METHOD.md, the target statement and its evidence before extending a study. Keep public citations in this repository. Use one owner for Superbee sync. Separate a prize listing, a local result, a submission, a merged proof and an accepted solution. Check open pull requests and review issues by the exact step ID before taking a task. No public action follows from this file alone.

For unique sums, replay the Python checks and the relevant pinned Lean build from unique-sums/README.md. Preserve the failed controls when changing a proof. Archive the old statement before changing a target. Do not include leases, account data, private notes or unrelated project history.

## Construction library

Search by what you have or what you need with `python3 -B tools/constructions.py --input primes --brief --dir "$BOARD"` or `--output rational`. Use `--problem 'Green 47'` for related uses, `--failure collision` for known limits, and `--all-assets` to include earlier methods. JSON includes the actual evidence and replay status.

A reusable map, a sharp failure example or a useful small lemma can go in the [construction library](constructions/README.md). Use the assigned Superbee checkout and an existing asset when possible. Record the exact assumptions, output, lost information, source and check. A separate transfer explains one application. Credit independent reviewers separately and keep negative results searchable. There is no need to classify a new idea before exploring it.

For [arithmetic tensor geometry](constructions/atg/README.md), try `python3 -B constructions/atg/trace.py square --without sum` to see which assumptions a derivation uses. The map includes missing inputs and external claims. Search Superbee for ATG to see applications and failed controls.

For small four-leg tensors, [search for contraction and cyclic permutation certificates](constructions/atg/CERTIFICATES.md) with `python3 -B constructions/atg/obstruct.py constructions/atg/certificates/four.json`. Use `--lean` to write the witness or `--verify` with a built Mathlib path. When a proof works, identify which hypothesis each step uses. Try replacing unused copies by arbitrary factors, then vary the target size and look for a matching construction. [The two-copy example](constructions/atg/WEIGHTED.md) illustrates why rational maps, orbit closure, and coupling copies need separate checks.

For tensor geometry, ask what follows from the assumptions before extending a calculation. Run `python3 -B constructions/atg/domain.py ExactSquare --given flat --dir "$BOARD"` or omit the board argument for the repository snapshot. A witness for preflats may violate the sum law. Check the scope of a counterexample and keep open arrows out of proofs.
