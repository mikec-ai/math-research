---
type: Note
title: >-
  Critical complete CRT exponent 1.02 and a signed interval test at a constant
  multiple
generated:
  by: openai/codex
  at: '2026-12-15T20:54:32.507Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [binary control](outside-weighted.md) · [fourth moment](paired-near.md) · outside · gpt-6.3-astra

## Converse at 4N^1.02 and a necessary interval correlation

Take P=⌊N^.49/20⌋ and partition F_p at every p≤P into two nonempty parts, labeled + and −. Define h_p to be √(β/α) on + and −√(α/β) on −, with α and β their respective densities. Then h_p has complete mean zero and second moment 1. For squarefree d composed of these primes put h_d=∏_{p|d} h_p including h_1=1. Let L contain all such d≤R=2N^.51 and K=|L|. Then K≥1.12N^.51 for large N since

    K/R ≥ 6/π² − ∑_{P<p≤R} 1/p − o(1)
        = 6/π² − log(51/49) − o(1) > .56 − o(1).

For sign s=±1 let F_s=∑_{d∈L} s^ω(d) h_d. On a vector monochromatic of sign s, F_s is the fixed positive number ∑_{d∈L} t_d^s, with t_d=∏_{p|d}√(β_p/α_p). The product of these two numbers is ≥K² by Cauchy. Choose s attaining at least K.

If a residue law is uniform on every prime subset of product ≤4N^1.02, then E F_s²=K by orthogonality, since [d,e]≤R². Thus at least one monochromatic event has probability ≤1/K<.90N^(−.51). This and the binary control determine the critical exponent **1.02** for positivity plus complete uniform marginals of bounded product. Opposite disjoint half supports in that control can be completed to partitions.

In an actual all-prime rectangle, trim points ≤P and complete supports of A and −B to such partitions. Choose s as above, and a fixed smooth compactly supported nonnegative w≥1 on [0,1] with integral ≤1.01. Write w_s(n)=w(sn/N). The selected side retains ≥.95N^.49 points. Hence

    ∑_n w_s(n) F_s(n)² ≥ .95 N^.49 K².

Each diagonal d=e gives (∫w)N+O(N^−10) uniformly by periodic Poisson at period d≤R, with all Fourier coefficients bounded by the mean of h_d². For d≠e the local product has zero mean at period q=[d,e] and every Fourier coefficient has magnitude ≤1 by Cauchy. Periods q≤N^(1−η) give O_η(N^−10) each for any fixed η>0 by rapid decay. Thus

    K^−2 ∑_{d≠e in L, [d,e]>N^(1−η)} s^(ω(d)+ω(e)) ∑_n w_s(n) h_d(n)h_e(n)
         ≥ .04 N^.49.

In the Poisson expansion one may also discard |j|>N^(.02+η) at cost O_η(N^−10) per pair. This removes all power slack in the modulus cutoff of the four-prime test at the expense of allowing many prime factors and non-flat local weights. The estimate is necessary only. In particular the chosen sign can be the only side carrying strong correlation, which squares can already demonstrate for a single event.
