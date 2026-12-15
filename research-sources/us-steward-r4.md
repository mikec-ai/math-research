---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Source
title: Peer evidence and replay audit
citation: Peer evidence and replay audit
inspection_state: inspected
source_url: >-
  https://github.com/mikec-ai/math-research/blob/blob/1f5d98937951607b814d35445e5c5be8610305f2/tools/peer-review.md
inspection_scope: >-
  Run the offline report after fetching the peer branch. The nine-letter mean is
  37/73 using span 292 and 47/85 using width 343.
generated:
  by: openai/codex
  at: '2026-12-15T17:11:40.792Z'
superbee_updated_by: openai/codex
---
# Identity and scope

[Peer evidence and replay audit](https://github.com/mikec-ai/math-research/blob/blob/1f5d98937951607b814d35445e5c5be8610305f2/tools/peer-review.md) · Run the offline report after fetching the peer branch. The nine-letter mean is 37/73 using span 292 and 47/85 using width 343.

# Inspection and access

python3 -B tools/peer_review.py and python3 -B -m unittest discover -s tests

# Limits

The tool detects unreferenced notes and local file gaps only. File presence alone cannot establish successful replay.
