---
type: Convention
title: Math Replay
governs: github.com/mikec-ai/math-research/math-graph/Math Replay
path: math-replays/
description: An investigator's attempt to reproduce a transfer on a specific snapshot.
links:
  checks: github.com/mikec-ai/math-research/math-graph/Math Transfer
fields:
  required:
    - title
    - reviewer
    - fingerprint
    - verdict
    - procedure
    - evidence
  optional:
    - benefit
    - run_id
  values:
    verdict:
      - passed
      - failed
      - inconclusive
x_recipe:
  id: math-graph
  version: '1'
  of: 3
  source_digest: 'sha256:bd714a67a4910657f0a1f06503fd04f31459fe64f7557db56d1af598c56ec526'
  definition: 'sha256:cdc5db87b1155e8d18fb95488350153a1c76dcad5c5eab3d1c68eeac4bfccb00'
  digest_rules: 1
superbee_updated_by: 'process:research-map'
---
# Math Replay

Link the transfer with checks. Give the snapshot fingerprint from the graph report,
the independent procedure and concrete evidence. Record a measured benefit only
if a comparison exists. Record negative results too. Attribution is advisory.
