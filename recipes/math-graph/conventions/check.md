---
type: Convention
title: Math Replay
governs: github.com/mikec-ai/math-research/math-graph/Math Replay
path: math-replays/
description: An investigator's attempt to reproduce a transfer on a specific snapshot.
links:
  checks: github.com/mikec-ai/math-research/math-graph/Math Transfer
fields:
  required: [title, reviewer, fingerprint, verdict, procedure, evidence]
  optional: [benefit, run_id]
  values:
    verdict: [passed, failed, inconclusive]
---
# Math Replay

Link the transfer with checks. Give the snapshot fingerprint from the graph report,
the independent procedure and concrete evidence. Record a measured benefit only
if a comparison exists. Record negative results too. Attribution is advisory.
