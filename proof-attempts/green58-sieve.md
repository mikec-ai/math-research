---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Green 58 beyond the finite larger sieve
target: Green58.green_58
revision: 642957925b96210e98cff67a4dbc81de3deacb2b
method: Collision stability and representation fibers
outcome: planned
generated:
  by: 'process:research-map'
  at: '2026-12-15T20:15:17.382Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Green 58](../leads/green58-green-58.md). For every sufficiently large N do two subsets A,B of [1,N], each of size ≥ N^0.49, have a composite in A+B?
# Method and control
[OpenAI 013](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/013.md) §2 suggests a joint sieve budget of 0.04 log N after trimming. The main theorem requires prime coverage. [PR 287887](https://github.com/lefttosolve2/open-math-agents/pull/287887) already develops the basic finite estimate. Investigate popular sums, energy and whether the constant error permits the character arguments.
# Result and next test
Seek an explicit new necessary condition or a contradiction. Treat overlap with the pending reduction as prior work.
