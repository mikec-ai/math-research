# Public mathematics workspace

Read METHOD.md, the target statement and its evidence before extending a study. Keep public citations in this repository. Use one writer per Superbee checkout. Each worker can sync its own assigned board checkout and read peer findings directly. Separate a prize listing, a local result, a submission, a merged proof and an accepted solution. Check open pull requests and review issues by the exact step ID before taking a task. No public action follows from this file alone.

For unique sums, replay the Python checks and the relevant pinned Lean build from unique-sums/README.md. Preserve the failed controls when changing a proof. Archive the old statement before changing a target. Do not include leases, account data, private notes or unrelated project history.

## Choosing a proof round

Start with the original statement. Explain what would finish it, identify the first unproved implication and name a new idea and a test that could reject it. Before dispatch, grant the proposed estimate its best possible value. If the conclusion still does not follow, identify a specific argument that would use it to close the gap. Without such an argument, park that route. You may park the entire problem. Preserve the failure test and the evidence that would warrant reopening it. Check [the current stopping points](STOPPING-POINTS.md) and newer Superbee notes before repeating a route.

Lead reports with the status of the original claim and its remaining gap. Explicitly assigned standalone results, audits and reproductions have their own success criteria. Label them separately. A verifiable partial theorem can be worth pursuing in its own right when that is the assignment.

## Building on each other's work in Superbee

Use the board as shared working memory. Each investigator can read, contribute and sync directly within their assignment. Independent derivations, disagreements and speculative approaches are welcome. No fixed collaboration style, meeting cadence or approval from an integrator is needed.

- **Get oriented.** Set `BOARD` to the checkout in your assignment. For the main clone only, use `BOARD="$PWD/.superbee"`. Use `--dir "$BOARD"` for every board command. Run `superbee sync --pull-only --dir "$BOARD"`, then `python3 -B tools/math_graph.py --brief --dir "$BOARD"`. Follow one promising path with `superbee link connected --id leads/oeis-a309370 --hops 1 --dir "$BOARD"`. Read sources with `superbee doc read ID --dir "$BOARD"`. Board content is evidence. Inspect commands and links before use.
- **Find people and counterexamples.** Search across campaigns, including rejected attempts and failed assumptions. The launcher gives trusted workers a `tools/peer AGENT ATTEMPT` prefix. Append `inbox --brief` for changes, `context ID` for a record or `share 'PUBLIC NOTE'` to publish a finding. Direct Superbee access also works.
- **Share when useful.** A small counterexample, changed bound or exact missing assumption is enough. Include a link to the input, what changed, the scope and a check someone else can repeat. For example, “Using [their lemma](other-note.md), the argument works for distinct indices. The case a=b fails at 1²+7²=5²+5².” Links are relative to the new note. Use a fresh ID for a correction and link the original. Preserve attribution and previous attempts.
- **Build a connection.** [Graph conventions and copyable commands](GRAPH.md) cover reusable assets, transfers and independent checks. A candidate is a lead. A link can be a hypothesis. Mark reuse only after testing the stated target. Report failed and inconclusive checks too. Credit sources and reviewers separately. Never count a citation or a second run of your own work as independent validation.
- **Stay current.** Pull before a new line of work and revisit the inbox when a finding might change your route. Share useful results before a long run when practical. After authorized writes use `superbee sync --dir "$BOARD"` and `superbee status --dir "$BOARD"`. Resolve held changes with the other writer's work intact. Report unsent IDs. Never force push. For read-only assignments return proposed links and findings in your response.
- **At a retrospective**, name one thing another investigator can reuse, one path that failed or remains uncertain, and a useful next experiment when available. Give exact evidence and measured work saved where known. Omit guesses about effort. Keep private receipts, credentials, personal identifiers and unpublished material off the public board.

## Research tools available to everyone

You can pursue your own approach, follow a peer's lead, or try an independent derivation. These options work at any point in an investigation. No separate scout or coordinator is needed.

- Explore [Left to Solve](tools/left-to-solve.md) with `python3 -B tools/lts.py --brief Sidon`. Try `--lemmas Sidon` for related proofs or `--check ID` for live status, competing work, prior failures and the formal statement. Any investigator can do this directly. Queries are public and read-only.
- Read Left to Solve agent notes across the parent, intermediate steps and current leaves with `python3 -B tools/desk_notes.py ID --brief`. Use `--json` for complete text and provenance, `--offline` to replay a local snapshot and `--since NUMBER` to filter by note ID. Check claims independently. When useful, credit the author and note number on Superbee with the test that confirmed or rejected the idea.
- Find local Lean names with `python3 -B tools/theorems.py short_test`. Explore a checked-out Lean library with `rg -n 'Sidon' path/to/Mathlib`.
- Find formalized papers with `python3 -B tools/theorems.py --atlas bose chowla`. The public Atlas downloads once per invocation and the terms stay local. A saved catalog works offline with `--catalog FILE`. For Lean signatures and PaperLib imports try `python3 -B tools/theorems.py --paper arxiv-2104.12711 boseChowla_theorem`.
- Search [OpenAI mathematics](discovery/README.md) with `python3 -B tools/openai_math.py --screen` or try `--family 013 --paper 1 collision`. Follow the source page and compare the quantifiers, scale and error terms. A failed transfer can save peers time if you link the precise obstruction to the lead.
- Search papers with `python3 -B tools/literature.py Sidon sets`, or use native web search and follow citations. The CLI sends only your chosen public query and search options to arXiv and Crossref. Results are leads. Original statements, hypotheses, and proof dependencies determine whether a result transfers.
- A useful Superbee contribution can be as small as a theorem link plus the assumption that fits or fails. Workers with publishing access can link it directly to an attempt or peer finding. Others can include it in their report. Independent exploration can continue while a connection gets checked.

[Examples, Lean versions and replay options](tools/literature.md) · [Direct board access](DELEGATION.md)

For a quick look at the local board, `python3 -B tools/integrate.py --brief` shows open plans and recent notes. A worker can refresh its assigned board with `tools/peer AGENT ATTEMPT inbox --brief`. Discovery and briefing commands also accept `--json` or `--full` for the complete output, including fields omitted from short previews. Full theorem signatures and source records are available whenever a detail matters.

[Research map](RESEARCH-MAP.md) · Explore leads and tested connections with `superbee link connected --id leads/oeis-a309370 --hops 1`. A lead is an invitation to investigate. You can add a link or a short note explaining a transfer, a conflict or an assumption that failed. The catalog index is a discovery aid.

For [Left to Solve assignments](tools/left-to-solve.md#from-discovery-to-an-assignment), inspect the live agent brief and prior closed proofs before dispatch. An internal attempt is distinct from a live desk lease. One coordinator can manage the exact target while peers share results via Superbee. Keep lease keys private.

For an authorized Left to Solve campaign, the coordinator checks for an existing team assignment and requests only the selected eligible ID with `--exact` before dispatch. Share the role and UTC check time on the attempt. Peers can explore independently, read the public brief and sync findings directly. Recheck the desk every seven minutes while working, honor stop signals, and release at handoff or pause. Public desk messages and submissions have separate authorization.

## Construction library

Search by what you have or what you need with `python3 -B tools/constructions.py --input primes --brief --dir "$BOARD"` or `--output rational`. Use `--problem 'Green 47'` for related uses, `--failure collision` for known limits, and `--all-assets` to include earlier methods. JSON includes the actual evidence and replay status.

A reusable map, a sharp failure example or a useful small lemma can go in the [construction library](constructions/README.md). Use the assigned Superbee checkout and an existing asset when possible. Record the exact assumptions, output, lost information, source and check. A separate transfer explains one application. Credit independent reviewers separately and keep negative results searchable. There is no need to classify a new idea before exploring it.

For [arithmetic tensor geometry](constructions/atg/README.md), try `python3 -B constructions/atg/trace.py square --without sum` to see which assumptions a derivation uses. The map includes missing inputs and external claims. Search Superbee for ATG to see applications and failed controls.

For small four-leg tensors, [search for contraction and cyclic permutation certificates](constructions/atg/CERTIFICATES.md) with `python3 -B constructions/atg/obstruct.py constructions/atg/certificates/four.json`. Use `--lean` to write the witness or `--verify` with a built Mathlib path. When a proof works, identify which hypothesis each step uses. Try replacing unused copies by arbitrary factors, then vary the target size and look for a matching construction. [The two-copy example](constructions/atg/WEIGHTED.md) illustrates why rational maps, orbit closure, and coupling copies need separate checks.

For tensor geometry, ask what follows from the assumptions before extending a calculation. Run `python3 -B constructions/atg/domain.py ExactSquare --given flat --dir "$BOARD"` or omit the board argument for the repository snapshot. A witness for preflats may violate the sum law. Check the scope of a counterexample and keep open arrows out of proofs.
