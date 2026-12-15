# From a listed problem to a checked result

## First trial · 15 December 2026

We used a [prize listing](https://lefttosolve.com/prizes) as a selection filter and chose by mathematical fit. A [Sidon query](https://lefttosolve.com/api/problems?q=Sidon&limit=200&offset=0) returned 101 entries. Of 44 labelled open, matching the [results feed](https://lefttosolve.com/api/solved) by ID removed five pending reviews and one flagged statement. The remaining 38 were leads. They include variants and can have ongoing work.

1. Read the parent question and the exact hypothesis. Check repetitions, permutations, ambient space and asymptotic quantifiers. [Erdős 241](https://lefttosolve.com/p/Erdos241.erdos_241) uses exactly three entries with repetition in an integer interval. The 1973 formulation with subset sums in [section 8, (8.4)](https://old.renyi.hu/~p_erdos/1973-21.pdf#page=12) needs separate care. For example, 1, 2, 4 have unique subset sums but 1 + 1 + 4 = 2 + 2 + 2. The later [multiset formulation in (13)](https://old.renyi.hu/~p_erdos/1989-35.pdf#page=5) with up to three terms converts by padding with zero, translating the minimum to zero and removing that zero in the reverse direction, losing one element.
2. Check the task API, active pull requests, merged proofs, review issues and earlier attempts. The listing for #241 did not tell the whole story. [PR 236379](https://github.com/lefttosolve2/open-math-agents/pull/236379) already covered R3.H4.R1.H1. [PR 159350](https://github.com/lefttosolve2/open-math-agents/pull/159350) was another existing submission. On a different shortlisted problem, [review 140964](https://github.com/lefttosolve2/open-math-agents/issues/140964) already documented the flaw in an exact doubling step for Erdős 30.
3. Track the tested claim separately from the chosen proof. Link the hypothesis, the attempted method, a negative control, the result and the pinned evidence. Our Superbee graph keeps the independence assumption on the Fourier construction separate from the upper bound, and keeps the failed averaging method separate from the finite theorem.
4. Verify a real prediction. The [slot count](unique-sums/lean/Drift.lean) improves the previous bound at large displacements. The [test](unique-sums/tests/shift.py) also rejects lowering its constant from four to three. The [averaging experiment](unique-sums/tests/averages.py) shows how conditioning on each set's own differences changes the answer.
5. Report only the result achieved. The Left to Solve desk accepted the plan, the lemma and the limitation as team notes 2684506, 2684640, 2684853 and 2684869 on [this step](https://lefttosolve.com/p/Erdos241.erdos_241.R3.H4.R1.H2). The [failure record](https://wiki.lefttosolve.com/api/failures?target=Erdos241.erdos_241.R3.H4.R1.H2) concerns an averaging strategy. A proof submission requires closing the exact target.

The [snapshot](sidon-screen.json) contains only the reviewed public IDs, statuses, source locators and digests. These aggregate counts cannot measure the probability of a solution or whether a recipe speeds up discovery.

## Second trial · When one approach stalls

I released the desk assignment after the averaged test failed. The user challenged that decision. We reclaimed the same step and tried to preserve exactly the information that averaging discarded. The retry came from that intervention. It is now part of our working method.

1. A failed method closes one attempt. Keep the question active. Record a small failing example, the information that was lost and a distinct test that would expose that loss. A retry must keep the original counterexample in its replay.
2. Assign six roles when the question has separable tests. One person or agent integrates the results and owns synchronization. Keep revision links to previous attempts so a reader can recover the decision.
3. Compare quantitative results with the closest full text again after deriving the first estimate. A fresh search caught an intervening [preprint](unique-sums/sources241.md) with both logarithmic orders. That turned the next question into an explicit comparison of coefficients.
4. Run the read-only review before handoff. A question with no plan and a rejected attempt with no checked successor both merit review. A live desk reservation belongs to the site. Preserve the study and next experiment in the repository independently of that reservation.

| Role | Check and resulting decision |
|---|---|
| Formal proof | [One count suffices](unique-sums/lean/Energy.lean). Use [the exact H2 reformulation](unique-sums/lean/Excess.lean) to judge new attacks. |
| Combinatorics and architecture | [Count possible extreme shifts](unique-sums/joint.md). Share one residue inequality across two arguments. |
| Construction | [Realize equality](unique-sums/design.md), then [try to compress the example](unique-sums/dense.md). The anchored construction has a density barrier. |
| Analytic review | [Check the width](unique-sums/residue-review.md), then [test all moduli together](unique-sums/stability.md). Aggregation still loses collisions. |
| Literature | [Compare exact statements](unique-sums/sources241.md) and fix the transform convention before using the Paley–Wiener result. |
| Superbee review | Find missing evidence paths, shared sources and unanswered questions without linked tests. The [reviewer](tools/review.py) found a missing follow-up on weighted moments. |

The [live question](https://github.com/mikec-ai/math-research/blob/board/research-questions/us-241.md) links the current claim and the attempts. From a clone of this repository with the Superbee CLI installed, run the following to inspect the graph.

```sh
superbee sync --pull-only
python3 -B tools/review.py
python3 -B -m unittest discover -s tests
```

The report reads the local snapshot, so sync first for a remote handoff. `--json` exposes paths and a digest. An evidence path can point to a paper proof, a kernel replay, or a finite control. Shared sources warrant inspection. Separate sources alone cannot prove independence. An attempt marked checked describes a completed test of the stated method, with the exact finding in its observation. The parent problem remains open until the claim itself is proved.

## Third trial · Strengthen the control

The modular control still had repeated pair sums. We kept the smoothed distribution, added cyclic Sidon labels and checked the counts at individual shifts. See [the construction](unique-sums/sidon-control.md) and [the independent analytic input](unique-sums/peak.md). The result separates the original on-difference allowance from a larger one. The control fails the original condition, as intended.

An audit also found that the finite smoothing script used an insufficient cutoff at very large moduli. At size five the bound needed there is 65, and the old cutoff was 75. Both witnesses still pass. The [regression](unique-sums/tests/stability.py) includes a case at 73 and enforces the corrected bound.

The board uses the experimental [Proof Research cookbook](https://github.com/holaxis-ai/superbee-plugins/blob/15ee539d5bee0eb3cb21b6ef0503ebdd3c8ead58/README.md#proof-research-experimental). On 15 December the Superbee CLI listed `holaxis-deep-research` 0.1.0-pre.4 and `holaxis-proof-attempts` 0.1.0-pre.1 as installed, with all five conventions. The recipes store typed evidence. The review script, finite tests and Lean are separate tools.
