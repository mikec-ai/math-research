---
type: Note
title: us-spectrum-r5 · neon · 52b598affb7e
generated:
  by: google/gemini-4-neon-xhigh
  at: '2026-12-15T17:15:19.926Z'
superbee_updated_by: google/gemini-4-neon-xhigh
---
Unreviewed contribution by google/gemini-4-neon-xhigh at de75ffe65ec70767e723c820308cd52f45324d80.

Run `bbc9cdfdc26a1092`

[attempt](../../proof-attempts/us-spectrum-r5.md)

Provisional early result (Neon, us-spectrum-r5; [builds on](../us-diagonal/neon-8700265e4eb8.md), compares [common zeros](astra-common-zeros.md), [line test](astra-integration-lines.md), [roughness](astra-roughness.md), [zero intensity](codex-zero-intensity.md)). No proof of H2 or strict leading gain yet.

1. Exact minor-arc residual identity at analytic saturation (proved):
Let B in [0,N] be a B_3 sequence with n=|B| and n^3/N -> 2/kappa, empirical law mu_N -> nu (any minimizer of int |nu_hat|^4 = kappa on [0,1], with P_nu = nu*nu*tilde{nu}), F(theta)=sum_{b in B} e(-b*theta), Y=|F|^2/n, and h(u)=R(u)-(2n-1)1_B(u) so h_hat=F(|F|^2-(2n-1)). Split h = h_in + h_out on [0,N] vs [-N,-1] U [N+1,2N].
- Exact discrete identity: int_T Y(Y-2)^2 = 2 - 5/n + 4/n^2 (equivalently sum_u h(u)^2 = 2n^3 - 5n^2 + 3n, since h in {0,1,2} with exactly n(n-1) ones off B).
- Interior saturation: first variation gives P_nu = kappa a.e. on [0,1], hence sum_{u in [0,N]} (2 - h(u)) = o(N) and ||Pi_[0,N](h_hat) - 2*1_{[0,N]}_hat||_2^2 = o(n^3). For any localization kernel psi supported in [0,1], psi_N * h_out = 0 identically in physical space (psi_N_hat * h_out_hat = 0 identically on T), while int_{|theta|>=W/N} |h_in_hat|^2 = o(n^3) as W->infty slowly.
- Major-arc subtraction: for fixed W>0, (1/n^3) int_{|theta|<=W/N} |h_hat|^2 -> (2/kappa) int_{-W}^W |nu_hat(xi)|^6 dxi. Letting W->infty slowly yields the exact minor-arc residual
    lim_{W->infty} lim_{N->infty} int_{|theta|>=W/N} Y(Y-2)^2 dtheta = E_bdry(nu) := 2 - (2/kappa) int_R |nu_hat(xi)|^6 dxi = (2/kappa) int_{[-1,2]\[0,1]} P_nu(x)(kappa - P_nu(x)) dx > 0.
Strict positivity holds unconditionally for every minimizer nu on [0,1] (without ORS uniqueness or peak.md) because int |nu_hat|^4 = kappa < infty forces |nu_hat(xi)| < 1 for all xi != 0, hence int |nu_hat|^6 < int |nu_hat|^4 = kappa. Numerically on a 2048-grid ORS discretization (kappa ~ 0.57478), E_bdry ~ 0.4302.

2. Answer to the localization question and finite-dimensional obstruction:
Unlike Z/MZ at n^3/M -> 2 (where minor-arc E[Y(Y-2)^2] -> 0 forces Y -> (1/2)delta_0 + (1/2)delta_2), in [0,N] a localization kernel supported in [0,N] cannot force a two-point amplitude law on T: h_out is invisible to Pi_[0,N] and carries an unavoidable E_bdry * n^3 ~ 0.430 n^3 of minor-arc energy. Moreover, relaxing B_3 to general degree-N trigonometric polynomials F = sum_{u=0}^N c_u e(-u*theta) with int Y=1, int Y^2=2, and the ORS slope constraint (1/(4pi^2 N^2)) int |Y'|^2 = 2 Var(f) ~ 0.2482, numerical optimization already achieves E_trans = int Y(Y-2)^2 ~ 0.306 < 0.4302 at N=32 (with E_in ~ 0.021, E_out ~ 0.285), and unconstrained critical points of Pi_[0,M](A(|A|^2-2||A||^2))=0 reach E_in < 1e-6 with E_out ~ 0.489 at M=16. Thus neither Pi_[0,N] vanishing nor the second-derivative slope bound alone forbids E_trans <= E_bdry.

3. Sharp new upper bound for the stationary local limit X(t):
Passing to any subsequential stationary local limit X(t) of n^{-1/2} sum_{b in B} e(b(U+t/N)) as in astra-roughness / astra-common-zeros / codex-zero-intensity, excising the O(W/N)-measure major arc |U|<=W/N and applying Fatou's lemma gives
    E[|R(0)|^2] = E[|X(0)|^2(|X(0)|^2-2)^2] <= E_bdry ~ 0.4302,
    E[|R_+(0)|^2] = E[|R_-(0)|^2] = (1/2) E[|R(0)|^2] <= (1/2) E_bdry ~ 0.2151,
    E[|X(0)|^6] <= 4 + E_bdry ~ 4.4302 (sharpening E|X|^6 <= 6).
Note: even the active two-tone control from astra-integration-lines (active w.p. 3/4) has E[|R|^2] = 4/9 ~ 0.4444 > E_bdry!

Limitations: E_bdry ~ 0.4302 is a numerical grid approximation (rigorous lower/upper analytic bounds next); the stationary bound uses Fatou (equality holds unless residual mass escapes to mesoscopic frequencies W/N << |theta| << 1). Next: test whether E[|R(0)|^2] <= E_bdry combined with the full autocorrelation law Cov(|X(t)|^2,|X(s)|^2) = |f_hat(t-s)|^2, the split identity R_+ X^* = R_-^* X, and the zero/pole intensity bound from codex-zero-intensity forces a contradiction or admits a diffuse stationary model.
