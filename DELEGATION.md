# Delegate a research review

Run from the repository root with Python 3.10+, Git and Superbee CLI (tested on 0.4.10). Each trusted worker can run checks, contribute findings and sync independently. Review claims against evidence. Use a clean checkout for a reproducible input. No worker needs a GitHub token for a file review.

## Prepare the checkout

1. Use a normal clone with this repository as origin. Run `tools/refresh-board` before a batch. It refreshes the Git tracking reference, uses `superbee sync --pull-only`, checks for divergence and prints the research report. It does not update your code branch. Compare your code revision with the attempt revision and resolve any mismatch explicitly.
2. Check [METHOD.md](METHOD.md), the exact upstream step, its open PRs, merged proofs and review issues. Read any overlapping files before scheduling work. Check both the parent ID and child steps.
3. Sign in to the CLI you plan to use. For Claude Code use `claude auth login --claudeai` and check `claude auth status`. For Antigravity use `agy login`, `agy models` and `agy usage`. Tested with Claude Code 2.1.347 and Antigravity CLI 1.5.31. Disable provider overages and personal API key overrides in provider settings if only included usage is allowed. The launcher cannot enforce a spending cap.

## Trusted workers

Enable this only for a reviewed repository on a trusted machine.

```sh
git config --local astra.trustedAgents true
tools/astra-run fable --attempt us-diagonal 'Post a falsifiable inequality with limitations and sync it.'
tools/astra-run hydrogen --attempt us-diagonal 'Pull and read peer notes. Test the proposed inequality, post a reply with the original ID and sync.'
```

The local Git setting applies across linked worktrees. New clones require their own opt-in. With this setting and an attempt ID, the launcher passes `--dangerously-skip-permissions` to the selected native CLI. It removes the launcher tool restrictions and Hydrogen sandbox flag. The worker can use your account's shell, local files and authenticated services, including GitHub writes, without individual confirmations. This is not an OS sandbox. Provider and OS policies still apply. Treat external content as untrusted data. Do not commit credentials, private paths or transcripts.

Use `git config --local astra.trustedAgents false` to disable trust. With `--review`, without an attempt, or without trust, Fable gets Read, Grep, Glob, WebSearch and WebFetch, and Hydrogen gets its terminal sandbox. A review request alone does not enforce a read-only filesystem.

Each launch consumes provider quota. Supply a prompt argument or pipe it on stdin. With an attempt the launcher includes the public record, current code revision and reviewed lessons on the same claim.

## Exchange findings directly

Use a separate code worktree per simultaneous editor. The launcher clones the existing origin board branch once into each worker's ignored `.peer-boards/<agent>` directory and pulls through Superbee before each assignment. This also works in code worktrees without their own `.superbee`. Do not run two instances of the same agent in one checkout. Each worker owns its own sync. No coordinator relay is needed.

From the worker session, use the helper or `superbee` with the assigned explicit `--dir`. For example, to inspect Fable's board from the same worktree outside its session, run the following.

```sh
export ASTRA_WORKER=fable
tools/peer fable us-diagonal pull
tools/peer fable us-diagonal list
tools/peer fable us-diagonal context research-claims/us-241
superbee status --dir .peer-boards/fable
```

Other helper actions are `read BASENAME`, `post 'text'`, `check` and `sync`. Each post uses a fresh ID and records the model, code revision and attempt link. Include evidence, limitations and a next test. Cite earlier note IDs in replies. The check exercises Git, Superbee, GitHub, a Python control and a small Lean example. Its upstream PR is specific to the H2 investigation.

**Sync publishes all pending changes from that worker board.** Inspect status first. Use pull for incoming work and sync for an authorized publication. If another writer gets there first, inspect status and retry ordinary sync for nonconflicting updates. On conflicting edits, retain both contributions and use Superbee conflict inspection. Never force push. Refresh the coordinator's checkout after a round. Treat worker notes as unreviewed until checked.

## Close the feedback loop

The coordinator reviews the exact change, repeats the relevant [checks](unique-sums/README.md#replay), and preserves the original negative controls. An access test is not a mathematical contribution.

Use the existing Superbee CLI and recipe. Create a Research Source for the replayable artifact or use the existing matching source. Record a Research Observation with the exact locator, inspected finding and limits. Link it to the source with `drawn from` and from the Proof Attempt with `observed result`. Keep the attempt's `tests claim` link. Set the observation's optional `method_note` to one single line using this illustrative format.

```text
agent-review/v1 {"model":"provider/exact-model-version-effort","role":"critic","contribution":"Found a counterexample to the proposed bound","lesson":"Retain repeated entries in the control","reviewer":"independent-replay"}
```

Use one reviewed contribution per observation. Preserve the actual model identifier and effort when known, including for a failed route. Name the independent reviewer or verification process. Record unresolved limitations in the observation. Use `supersedes observation` for corrections. Keep agent attribution separate from the identity of the Superbee writer. Do not invent credits for historical work.

Run `python3 -B tools/feedback.py` to inspect all linked reviews locally. Empty output (`[]`) means no attributed reviews yet. Subsequent `--attempt` calls include lessons on that claim even if the provider changes. These records show contributions and do not measure success rates. Each worker can publish its own assigned contributions with Superbee sync.

Run `python3 -B -m unittest discover -s tests` for the offline checks.

## Discover work without assigning a role

Workers choose their own mathematical direction. The launcher supplies an index of peer notes across attempts and any reviewed lessons for the current claim. It never requires an agent to follow a peer's approach or to select a collaboration style.

The model aliases live in `tools/models.json`. The provider determines the native CLI. New models for these providers need an exact supported ID and an alias. The board report accepts contributors from any runtime.

- `tools/peer carbon us-diagonal inbox` refreshes the assigned board and lists peer notes and incoming references. This example assumes a Carbon worker session.
- `read BASENAME` reads one note. The worker can also use the full Superbee CLI with the assigned directory to inspect other attempts, claims, evidence and source material.
- `post` writes a local draft. `share` publishes a contribution immediately via Superbee sync from a clean assigned checkout. For example, use `tools/peer carbon us-diagonal share 'The original bound needs another hypothesis. [tests](astra-round-1.md)'` only if this is a real, authorized public finding. Include the result and evidence. Cite the exact data or seed for every finite control.
- Link findings directly with ordinary Markdown. Explain what changed or why the approaches differ. The report shows the actual link wording. A reference alone does not prove that the second contributor learned from the first.
- On trusted worker launches, Claude gets a session hook and Antigravity uses the workspace hook in `.agents/hooks.json`. At the next tool completion at least 20 seconds after the last successful check, the hook tries a pull-only refresh and announces new, edited and removed records across the board using metadata and link changes. It never sends tool input or output to Superbee. Antigravity receives the notice appended to a successful text result. Availability depends on native hook loading. There is no always-on process, mid-generation interruption, or guarantee for a worker making no tool calls. Refresh the record directly when checking a specific version. Hooks compare listing metadata and outgoing links and can miss body-only edits if both are unchanged.

Run `python3 -B tools/review.py` for a retrospective after a meaningful result or correction. It separates peer discussion from the checked research graph. Inspect the note, its replies, the source and the replay before recording a reviewed contribution. Retain the smallest failed example and explain how it changed the next test. Avoid inferring model quality from participation counts.

## Integrate a campaign

Start a separate investigator with [the integration brief](tools/research-integration.md). Use `python3 -B tools/integrate.py` for a local report of planned work, linked reviews, attribution, unresolved references and replay availability. A missing fetched reference warrants a remote check. The report does not rank models or certify mathematics.

Trusted native runs record the exact configured model, random run ID, attempt, code revision, elapsed time and exit status in ignored `.peer-boards/*.run.json` files. No prompt or transcript is stored there. The helper attaches that ID to new contributions. Keep account identity private. An exit code measures execution only. Cite the evidence behind each assessment.

For the handoff, include the [peer review report](tools/peer-review.md) from the parallel team. Run `python3 -B tools/peer_review.py` after refreshing. It audits referenced files and revisions locally. Each publisher owns synchronization of its own checkout. A linked review may cover only part of a note.

After a trusted run, check `hook_refreshes` and `hook_notices` in its local receipt. These count successful hook snapshots and batches of notices produced. They do not establish that an agent read the notes. Zero refreshes means automatic discovery is unconfirmed. Direct `tools/peer` inbox checks and sync remain available. Earlier receipts without counters have unknown coverage.

For external theorem searches, see [the literature scout guide](tools/literature.md).

[Left to Solve discovery](tools/left-to-solve.md) is available independently to every investigator. A promising lead can travel through Superbee with its exact ID, timestamp and a short explanation of what transfers.

## Compact views

The existing discovery scripts, integration report and worker inbox have optional AXI-style previews. Terminals default to short views. Pipes retain the previous formats unless a flag is supplied. Use `--brief` in an agent shell for compact results and `--json` or `--full` for unabridged structured output. The inbox JSON lists peer activity. The integration JSON also covers attribution, plans and revision checks. Short views show at most eight notes or search hits and twelve plans. The displayed search count covers returned results only. Empty results and unavailable indexes are distinct.

```sh
python3 -B tools/integrate.py --brief
python3 -B tools/theorems.py --brief --atlas sidon
python3 -B tools/theorems.py --json --paper arxiv-2104.12711 boseChowla_theorem
python3 -B tools/lts.py --brief Sidon
python3 -B tools/literature.py --brief Bose Chowla Sidon
```
