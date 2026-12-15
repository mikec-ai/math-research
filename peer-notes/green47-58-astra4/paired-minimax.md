---
type: Note
title: >-
  One sparse spectrum captures the full signed restriction operator by Gaussian
  minimax
generated:
  by: openai/codex
  at: '2026-12-15T21:52:07.468Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [signed transfer](paired-transfer.md) · [common kernel](outside-kernel.md) · paired · gpt-6.3-astra

## A common sparse set for the full signed restriction operator

Fix any prime prior μ of finite support and any finite set U. Give ℂ^U the probability norm. Write T_{p,v}w=E_U w(a)e_p(va) and

    λ=sup_{‖w‖₂≤1} ∑_p μ(p) p^(−1/2) ∑_{v≠0}|T_{p,v}w|.

There exist symmetric D_p⊂F_p* simultaneously satisfying

    ∑ μ(p) |D_p|/p + sup_{‖w‖₂≤1} ∑_p μ(p) ∑_{v≠0, v∉D_p} |T_{p,v}w|² ≪ λ.

In particular, under the spectator hypothesis in [the signed transfer](paired-transfer.md), both terms are smaller than every inverse power of log X for the prescribed giant cells. The D_p are fixed before the arbitrary complex weight is chosen. No uniformity of its residue distributions is needed. Relative to [the common kernel argument](outside-kernel.md), this controls the discarded operator in quadratic norm, including all mean-zero inputs, under the stronger signed bound.

To prove this, let Q range over positive semidefinite operators of trace one on the given probability Hilbert space. If G is a centered circular Gaussian with covariance Q then E‖G‖²=1, and x_{p,v}=E|T_{p,v}G|² is linear in Q. By the absolute first Gaussian moment and Cauchy,

    ∑ μ(p) ∑_{v≠0} √(x_{p,v}/p) ≤ (2/√π) λ.

Minimize over variables 0≤a_{p,v}≤1 the sum

    ∑ μ(p) ∑_{v≠0} [ a_{p,v}/p + (1−a_{p,v}) x_{p,v} ].

For each Q the minimum replaces brackets by min(1/p,x_{p,v})≤√(x_{p,v}/p). Compact convex minimax for the affine payoff interchanges this minimum and the maximum over Q. A single choice of the variables thus gives the same bound against every Q, in particular the rank-one projection onto any unit w. Take D_p={v : a_{p,v}≥1/2}, paying at most two in the inequality, and add its reflection at most doubling the first cost.

The uniformity also gives a direct test against arbitrary joint laws on U×U. In the frequency array ∑_p μ(p)∑_{v≠0} let K be the restriction to D_p and K_full the unrestricted kernel as in the common-kernel note. For any matrix of signed pair weights decomposed as ∑_j c_j w_j(a)conj(z_j(b)) relative to uniform measure on U×U, with both factors of norm at most one, the error replacing K_full(a−b) by K(a−b) is O(λ∑|c_j|) by Cauchy. Thus even a fixed polynomial in log X of nuclear norm is harmless in the prescribed cells. This controls the replacement error, not the unrestricted quadratic form itself.
