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

Use `git config --local astra.trustedAgents false` to disable trust. With `--review`, without an attempt, or without trust, Fable gets Read, Grep and Glob, and Hydrogen gets its terminal sandbox. A review request alone does not enforce a read-only filesystem.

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
