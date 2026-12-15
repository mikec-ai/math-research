---
type: Convention
title: Math Transfer
governs: github.com/mikec-ai/math-research/math-graph/Math Transfer
path: math-transfers/
description: A directed connection with a bounded next test.
fields:
  required:
    - title
    - relation
    - assumptions
    - next_test
    - contributor
  optional:
    - evidence
    - readiness
    - tractability
    - novelty
  values:
    relation:
      - implies
      - generalizes
      - incompatible
      - reuses
      - removes_obstruction
      - suggests
    readiness:
      - ready
      - partial
      - unknown
    tractability:
      - bounded
      - exploratory
      - unknown
    novelty:
      - distinct
      - overlapping
      - unknown
x_recipe:
  id: math-graph
  version: '1'
  of: 3
  source_digest: 'sha256:bd714a67a4910657f0a1f06503fd04f31459fe64f7557db56d1af598c56ec526'
  definition: 'sha256:57b4a0f73ee0bb8b052b36b24e407f749cf4cb9ac8550c8f7b6f37e61a58a6c6'
  digest_rules: 1
superbee_updated_by: 'process:research-map'
---
# Math Transfer

Use a single link labelled from and a single link labelled to. Either endpoint
can be an existing board document. Describe the direction and where the
inference could break. A proposed relation does not settle either endpoint.
Optional assessments express the author's judgment about the next test.
