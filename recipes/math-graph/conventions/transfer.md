---
type: Convention
title: Math Transfer
governs: github.com/mikec-ai/math-research/math-graph/Math Transfer
path: math-transfers/
description: A directed connection with a bounded next test.
fields:
  required: [title, relation, assumptions, next_test, contributor]
  optional: [evidence, readiness, tractability, novelty]
  values:
    relation: [implies, generalizes, incompatible, reuses, removes_obstruction, suggests]
    readiness: [ready, partial, unknown]
    tractability: [bounded, exploratory, unknown]
    novelty: [distinct, overlapping, unknown]
---
# Math Transfer

Use a single link labelled from and a single link labelled to. Either endpoint
can be an existing board document. Describe the direction and where the
inference could break. A proposed relation does not settle either endpoint.
Optional assessments express the author's judgment about the next test.
