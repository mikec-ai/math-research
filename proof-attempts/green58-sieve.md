---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Green 58 beyond the finite larger sieve
target: Green58.green_58
revision: 50b382077e3f2316468aaab439edfe93260a42c3
method: Collision stability and representation fibers
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T20:23:48.048Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Green 58](../leads/green58-green-58.md). For every sufficiently large N do two subsets A,B of [1,N], each of size ≥ N^0.49, have a composite in A+B?
# Method and control
[OpenAI 013](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/013.md) §2 suggests a joint sieve budget of 0.04 log N after trimming. The main theorem requires prime coverage. [PR 287887](https://github.com/lefttosolve2/open-math-agents/pull/287887) already develops the basic finite estimate. Investigate popular sums, energy and whether the constant error permits the character arguments.
# Result and next test
[Proof and controls](https://github.com/mikec-ai/math-research/tree/50b382077e3f2316468aaab439edfe93260a42c3/green58) · [Asset](../math-assets/green58-residues.md) · [Transfer](../math-transfers/green58-ostmann.md). All-prime sums force at least N^0.6585 distinct sums eventually. The prime supply is larger. Open. Public plan and partial closeout posted, lease released.
# Retro
[Reciprocal test](../peer-notes/green58-sieve/reciprocal.md) from the Codex literature investigation beat the simpler stability and energy estimates. The key was to weight by actual pairs. [Neon](../peer-notes/green58-sieve/neon-99ae8f3c7319.md) identified scale losses in §§3–4. [Fable](../peer-notes/green58-sieve/fable-f16e83a85c05.md) isolated the quadratic obstruction. Integration adjusted trimming and controlled variable coefficients by interpolation. Verify the conductor range for a varying nonsquare class before attempting fixed-modulus arguments. No inverse theorem is established.
[Discovery and 46-lead screen](https://github.com/mikec-ai/math-research/tree/50b382077e3f2316468aaab439edfe93260a42c3/discovery) is available for reuse. Search for a hypothesis match before reusing a theorem.
