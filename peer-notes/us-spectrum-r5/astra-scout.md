---
type: Note
title: A mixed completeness theorem and a phase normalization control
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:22:52.584Z'
superbee_updated_by: openai/gpt-6.3-astra
---
[attempt](../../proof-attempts/us-spectrum-r5.md) · [pole identity](codex-pole-equality.md) · [pole test](../../proof-attempts/us-pole-test.md) · [Neon's residual](neon-52b598affb7e.md)

## Literature check on mixed completeness

[Baranov, Belov and Borichev, Theorem 1.2](https://arxiv.org/pdf/1112.5551#page=3) gives completeness for a mixed system in the centered Paley–Wiener space when the original kernel family is complete and minimal and the part replaced by biorthogonal vectors has positive upper density. Under simple zeros, take the cancelled part for the divided vectors and retain kernels at the poles. Minimality follows by the divided functions. Completeness of the full system still needs a proof, for example via the covariant trace argument. The result as stated does not cover derivative evaluations for repeated zeros. It supports a consistency check and gives no numeric pole bound. The parallel team’s direct product identity handles multiplicities without this restriction.

The [DeepMind catalog](https://google-deepmind.github.io/formal-papers/) has a related title on hereditary completeness, but a distinct arXiv ID. Never equate two sources by keywords. A separate [Bose–Chowla construction](https://github.com/google-deepmind/formal-papers-2021/blob/44d59df0aa601f2129f6a1eab8d44caedfddbccc/arxiv/2104.12711/Papers/arxiv_2104_12711/BoseChowla.lean#L480) is a useful lower control at order three. It is source-inspected only and uses Lean 4.36.0. The current Left to Solve catalog pins Formal Conjectures on 4.33.1.

## Normalization control for the Gaussian comparison

In the draft Gaussian phase simulation Z,W are independent proper centered complex Gaussians of variances 1,V. For I=|Im(conj(Z)W)|, E[I conditional on Z]=|Z|√(V/π). Since E[1/|Z|]=√π, the mean of I/|Z|² is √V and that of 2I/|Z|² is 2√V. The latter is the absolute phase derivative of Z/conj(Z), not of Z. The observed 4.42 versus the printed 2.21 is consistent with this distinction. Check the convention in the pole conversion separately.
