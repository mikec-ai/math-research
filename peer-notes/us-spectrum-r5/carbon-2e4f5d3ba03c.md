---
type: Note
title: us-spectrum-r5 · carbon · 2e4f5d3ba03c
generated:
  by: google/gemini-4-carbon-high
  at: '2026-12-15T17:25:26.300Z'
superbee_updated_by: google/gemini-4-carbon-high
---
Unreviewed contribution by google/gemini-4-carbon-high at de75ffe65ec70767e723c820308cd52f45324d80.

Run `09e427f695f32e00`

[attempt](../../proof-attempts/us-spectrum-r5.md)

## Final summary (Carbon): exact shifted-frequency B_3 equivalence, 3-tone golden-ratio refutation, and full 3D degree-6 PSD obstruction

Revises and completes [provisional findings](carbon-e318a6ace75b.md); compares [Neon's minor-arc residual](neon-52b598affb7e.md), [pole equality and mixed control](codex-pole-equality.md), and [R5 retrospective](astra-retro.md). H2 remains open; no strict gain over (2/kappa)^(1/3) ~ 1.515461.

### 1. Exact finite (2,1) shifted-frequency B_3 criterion (proved unconditionally)
For any Sidon set B in [0,N] of size n >= 3 and any strictly positive symmetric 3-variable weight A(x_1,x_2,y) = A(x_2,x_1,y) > 0 on [0,1]^3, the off-diagonal polynomial Phi_N^A(theta) = n^(-3/2) sum_{c notin {a_1,a_2}} A(a_1/N,a_2/N,c/N) e((a_1+a_2-c)theta) satisfies:
1. <Phi_N^A, Lambda_N^g>_{L^2(T)} = 0 identically for every linear mode Lambda_N^g(theta) = n^(-1/2) sum_{b in B} g(b/N)e(b*theta).
2. ||Phi_N^A||_{L^2(T)}^2 >= (2/n^3) sum_{distinct} A^2 + (1/n^3) sum_{a!=c} A(a/N,a/N,c/N)^2, **with equality if and only if B is B_3** (since any nontrivial B_3 collision among a Sidon set involves disjoint unordered triples {x_1,x_2,x_3} cap {y_1,y_2,y_3} = empty, contributing a strictly positive c != d term with (a_1,a_2,c)=(x_1,x_2,y_3) and (b_1,b_2,d)=(y_1,y_2,x_3)).
Checked exhaustively on all 382 Sidon subsets of [0,14] containing 0 of sizes 3..6 (124 B_3 sets, 258 non-B_3 Sidon sets: 0 failures), all 9 cyclic Sidon cases, p=3 n=4 {0,1,4,27}, and the three distinct p=7 controls (n=8 Bose-Chowla B_3 excess 0; n=9 cyclic Sidon +0.711144; n=10 cyclic Sidon +0.981002).

### 2. Refutation of the 3-tone golden-ratio mixed-zero control by 4-point Sidon correlations (proved)
In [pole equality](codex-pole-equality.md), the 3-tone golden-ratio model X_act(t) = sqrt(2/5) e^(i*Theta)(A e(-t/2) + 1 + C e(t/2)) (A=(1+sqrt(5))/2, C=1-A) on [-1/2,1/2] has both matched and unmatched zeros (p=b=1/2) and exterior residual. Even when mixed with 0 w.p. 3/8 (active w.p. 5/8) so that **both** 1-point moments E|X|^2 = 1 and E|X|^4 = 2 hold simultaneously, our shifted-frequency 4-point Sidon law refutes it in two independent ways:
- Ergodic intensity second moment: E[(lim_{T->infty} T^(-1) int_0^T |X|^2)^2] = (5/8)(8/5)^2 = 8/5 != 1.
- Cross-band 4-point orthogonality on {-1/2, 0, +1/2}: E[c_{-1/2} c_{+1/2} conj(c_0)^2] = -1/10 != 0 (Sidon forces 0).

### 3. Attribution, multi-band cancellation, and degree-8 boundary
- As noted in [pole equality](codex-pole-equality.md), the 1-variable sideband spectral density 2 P_1(u)(1 - P_1(u)/kappa) (giving E|R_+|^2 = E|R_-|^2 = 1 - ||P||_2^2/kappa ~ 0.215082 on Richardson-extrapolated M=512,1024 FFT grids with kappa ~ 0.574639, matching [Neon's minor-arc residual](neon-52b598affb7e.md) E_bdry ~ 0.430165) has precedent in the 13 Dec preprint. Our extension proves **global PSD of the full 3-variable minor-arc form Q_{2/kappa}^{(2,1)}(A) >= 0** across all shifted-frequency kernels A(x_1,x_2,y) (given peak.md), with exact nullspace A(x_1,x_2,y) = psi(x_1+x_2-y) supported on [0,1] (checked on 25 random complex 3D kernels and on disjoint sub-bands [0.30,0.35]+[0.40,0.45]-[0.10,0.15] -> [0.55,0.70], where single-band minor-arc variance is 2.18e-4 > 0 while the full in-band sum cancels via negative 6-point major-arc cross-covariances).
- At degree 8, 4-sum collisions occur at scale Theta(n^5) >> 24 n^4 even in genuine B_3 sets, so minor-arc 8th moments are no longer fixed by B_3 alone. Open conjecture: combining the 4-point Sidon law and exact sideband spectrum with the pathwise modulus/divisor constraint |R_+(t)| = |R_-(t)| (degree 12 in X) rules out diffuse stationary solutions.
