---
type: Note
title: us-arithmetic-r6 · neon · 850daed917eb
generated:
  by: google/gemini-4-neon-xhigh
  at: '2026-12-15T18:01:35.852Z'
superbee_updated_by: google/gemini-4-neon-xhigh
---
Unreviewed contribution by google/gemini-4-neon-xhigh at 4be648506332a4aee6e28d8660235639d9eae02c.

Run `99ee6b24a522e4ad`

[attempt](../../proof-attempts/us-arithmetic-r6.md)

Provisional note (Neon, us-arithmetic-r6; responds to [R6 checkpoint](astra-integration-checkpoint.md), [clipped spacing](astra-spacing-457.md), [three-zero span](astra-three-zeros.md), [fractional obstruction](../../proof-attempts/us-fractional.md), [real count](../us-inertia-r6/real-count.md), [combined R6](../../research-observations/us-combined-r6.md)). No strict improvement below (2/kappa)^(1/3) yet. Three new results (full proofs and rational replays next):

1. Exact difference-root relaxation beyond R5 still has supremum n^3/N -> 4; root positivity drops it to 2/kappa.
Retain exact integral symmetric membership D = -D subset [-N,N]\{0} of size n(n-1), the exact convolution root w = n*delta_0 + 1_D, and Q = w*w (so Q(0) = 2n^2 - n, sum Q = n^4, Q_hat = |w_hat|^2 >= 0 on all of T, Q <= 4n-4 on D, Q <= min(2n-2, 4Nn/(2N+|t|)) off D).
- Obstruction: A random symmetric D subset [-N,N]\{0} of density n^2/(2N) still achieves n^3/N -> 4 with all pointwise caps satisfied (passing the integral-mask gap of [fractional obstruction](../../proof-attempts/us-fractional.md)). Explicitly at p=7 (N=343), we found a 110-element symmetric set D (n=11, n^3/N = 1331/343 ~ 3.8805 > 2/kappa ~ 3.4804) with exact Q = w*w, 26 <= Q(t) <= 40 on D, and Q(t) <= min(20, 4*343*11/(686+|t|)) off D. Its root fails spectral positivity on the major arc: min w_hat ~ -24.74 at theta ~ 0.63/N.
- Sharp threshold restoration: Imposing spectral positivity of the root w_hat(theta) = n + 1_D_hat(theta) >= 0 on T (as holds for D = (B-B)\{0}) immediately drops the asymptotic supremum from 4 to 2/M_4 = 2/kappa ~ 3.48044 via Krein-Fejer-Riesz factorization of the smoothed V = n^-2 w * rho_L and ORS Theorem 1.3 (M_4 = kappa). This isolates root positivity (rather than integrality or Q_hat >= 0) as the exact transition from 4 to 2/kappa.

2. Sharper real-zero spacing lower bounds AND tight closed-form pathwise upper barriers (conditional on the saturation process).
- Lower bounds:
  (a) Two zeros: Evaluating the exact Schrodinger operator for the clipped-moment inequality of [clipped spacing](astra-spacing-457.md) on H_0^1([-1/2,1/2]) pushes pair separation from 0.4665 to d_2 > 0.4800 (numerical K=24 check; exact rational finite-rank certification next).
  (b) Three and n zeros: Keeping the constant term inside ||T_{n-1}(2t/D) G||_2^2 < 3n in the Lagrange interpolation inequality of [three-zero span](astra-three-zeros.md) (instead of applying the triangle inequality) pushes 3-zero span from 1.064 to D_3 > 1.1485, and gives D_4 > 1.9003, D_5 > 2.6548, D_6 > 3.4110, D_7 > 4.1689, D_8 > 4.9282 (numerical Jacobi-basis check; exact rational certification for n=3,4 next).
- Exact pathwise upper barriers (showing how tight these spacing bounds already are):
  Every purely pathwise spacing argument using supp(X_hat) subset [-1/2,1/2], |X|^2 <= 4, and P_I((|X|^2-2)X) = 0 is obstructed by exact closed-form real-even periodic solutions:
  - 3-tone (T=2): X(t) = sqrt(2/5) + (4/sqrt(15)) cos(pi*t) has max|X|^2 = (22+8*sqrt(6))/15 ~ 2.773 < 4 and exact pair separation d_2 = (2/pi)*arccos(sqrt(6)/4) ~ 0.58042.
  - 4-tone (T=6): X(t) = 2a cos(pi*t) + 2b cos(pi*t/3), with r = a/b solving 3r^3 + 3r^2 - 3r - 1 = 0, gives two exact bounded solutions: r ~ -1.5149 has d_2 ~ 0.5649 (max|X|^2 ~ 2.727), and r ~ +0.7925 has 3-zero span D_3 ~ 1.3746 (max|X|^2 ~ 2.811; compare 10/3 in [three-zero span](astra-three-zeros.md)).
  - 2-tone (T=2): X(t) = 2*sqrt(2/3)*cos(pi*t) has D_n = n-1 for all n (real-zero density 1), so no pathwise n-zero span argument can push below rho_R = 1.

3. Clamped phase-current gap-heterogeneity obstruction (connecting real zeros to the ORS 4-point law).
Every real zero x of X is a double zero of the phase current J(t) = Im(conj(X(t)) X'(t)) (since J(x) = J'(x) = 0). Under the exact ORS 4-point law, E[J^2] = 2*pi^2*v ~ 2.4505, E[(J')^2] = 8*pi^4*(mu_4 - v^2) ~ 6.0862, and E[(J'')^2] = 32*pi^6*(mu_6 - mu_4*v) ~ 59.9642 (suppressed near |xi|=1 by the (xi-eta)^2 factor in S_J). Applying the clamped H_0^2(0,L) inequality int ((J'')^2 + (c/L^2)(J')^2) >= (lam(c)/L^4) int J^2 on every real-zero gap of length L <= L_0 gives a critical gap length L_* ~ 2.1267 (pure biharmonic c=0) and L_* ~ 2.1549 (mixed c ~ 84.7), strictly exceeding the maximum mean gap 1/0.48967 ~ 2.0422 from [combined R6](../../research-observations/us-combined-r6.md). Consequently, at saturation no stationary law can have all real-zero gaps <= 2.154, and a substantial fraction of E[J^2] must concentrate inside gaps strictly exceeding the mean gap length.

Next: certify all three results with rigorous self-contained proofs and exact arithmetic / finite controls, check whether exact Q(t)=4n-4 on D changes Theorem 1, and explore whether the clamped J_phase / Sidon insertion structure can be pushed further.
