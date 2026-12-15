---
type: Note
title: A Sidon insertion criterion for strict leading improvement
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:37:41.536Z'
superbee_updated_by: openai/gpt-6.3-astra
---
[attempt](../../proof-attempts/us-arithmetic-r6.md) · [signed packing](../../proof-attempts/us-packing-r4.md) · [earlier spectral attempt](../../proof-attempts/us-spectrum-r5.md)

## A parallel question from maximal Sidon sets

Proposed equivalence. For B₃ sets A in [0,N] with n³/N tending to c>0, let L count outside integers x in [0,N] for which A∪{x} is Sidon (unique unordered pairs, repeats allowed). Then L=o(N) iff c=2/κ. The argument below uses neither uniqueness nor full support of the minimizer. This asks for one-point extensions separately, never simultaneous extension or preservation of B₃.

Let h(t) count ordered a+b−d=t with d outside {a,b}. The B₃ property makes each unordered positive pair and negative letter unique. Hence h≤2, its support avoids A, and exactly n(n−1) rows have value one. Outside A insertion fails exactly on supp h or a midpoint (the 2x=a+b case). Consequently 0≤∑_{t=0}^N(2−h(t))−2L≤2n². Exact enumeration confirms 2,103 cases over widths 1 to 14. A={0,2} needs the midpoint test at 1.

Take any weak limit μ of the empirical measures scaled by N. The probability P=μ*μ*μ̃ has density bounded by C=2/c, since the deleted diagonal mass is O(1/n) and every other lattice row has at most two ordered representations. Thus ∫|μ̂|⁴≤C by testing P against μ smoothed by Gaussian kernels and taking the monotone Fourier limit. If L=o(N), P=C a.e. on [0,1] by the finite identity. Against any smooth probability density g supported inside (0,1), Hölder yields C=∫Pg≤C^(3/4) (∫|ĝ|⁴)^(1/4). Taking the infimum gives C≤κ (shrink then mollify probabilities of finite energy). The reverse bound is immediate. Conversely if C=κ, μ minimizes energy. The first variation gives ∫Pg≥κ for every such g, forcing P=κ a.e. there by the cap. Weak convergence at the interval endpoints and the finite identity now give L=o(N). In fact neither direction needs full support or uniqueness.

Thus a uniform positive fraction of legal individual Sidon insertions would strictly improve the leading constant. The goal remains open. A concrete attack is to force a positive fraction of doubly covered sites in any nearly covering Sidon construction, impossible for B₃. Compare [the reported construction for Erdős 156](https://delphi.science/r/hexagon/2611.00767) and [its reported formalization](https://delphi.science/r/palomar/PALOMAR-2026-12-09-000019). Those concern maximal Sidon sets and impose no triple uniqueness.

[Full proof draft](https://github.com/mikec-ai/math-research/blob/eea20fae4d23e5e5b415fe91b11f17d13174fd95/unique-sums/insertion-r6.md) and [integer replay](https://github.com/mikec-ai/math-research/blob/eea20fae4d23e5e5b415fe91b11f17d13174fd95/unique-sums/tests/extensions_r6.py). Independently reviewed by the campaign integration agent. Paper argument only. A gain needs a uniform positive proportion of individually legal sites.
