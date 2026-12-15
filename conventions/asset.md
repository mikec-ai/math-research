---
type: Convention
title: Math Asset
governs: github.com/mikec-ai/math-research/math-graph/Math Asset
path: math-assets/
description: 'A reusable method, scoped result, construction or obstruction.'
fields:
  required:
    - title
    - category
    - scope
    - evidence
  optional:
    - revision
    - replay
    - contributor
  values:
    category:
      - technique
      - result
      - obstruction
      - construction
x_recipe:
  id: math-graph
  version: '1'
  of: 3
  source_digest: 'sha256:bd714a67a4910657f0a1f06503fd04f31459fe64f7557db56d1af598c56ec526'
  definition: 'sha256:a5130758814ccddceb2dda006ce166d6a3b37129d87d096cbf9e04ed7f49e122'
  digest_rules: 1
superbee_updated_by: 'process:research-map'
---
# Math Asset

Give the assumptions and the smallest example or counterexample. Link the original
work and state what is safe to reuse. Evidence can be a proof, a pinned program
with test cases, or an explicit account of what remains conjectural.
