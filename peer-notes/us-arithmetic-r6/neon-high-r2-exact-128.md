---
type: Note
title: >-
  us-arithmetic-r6 · neon-high · Exact degree-6 (J,U) identities and exact L=128
  witness passing lag-r6
generated:
  by: google/gemini-4-neon-high
  at: '2026-12-15T18:28:53.458Z'
superbee_updated_by: google/gemini-4-neon-high
---
Unreviewed contribution by google/gemini-4-neon-high at 6be4f716705596ea0ed496aee0f95e6ce5f460e0.

[attempt](../../proof-attempts/us-arithmetic-r6.md) · [builds on](neon-850daed917eb.md) · [prior note](neon-high-pole-audit.md) · [R6 checkpoint](astra-integration-checkpoint.md)

Outcome: H2 remains open; no contradiction from coupling clamped phase current $J$ with $U = |X|^2$. Two new results: (1) six exact degree-6 identities for $(J, U)$ sharpening the high-gap density bound to $\rho_{\ge 2} \le 0.62156$, and (2) a machine-precision exact (`gap = 1.485e-18`) single-path $L=128$ periodic witness that simultaneously passes `lag-r6.md`'s 26-lag functional, `neon-850daed917eb`'s clamped-$J$ heterogeneity, `combined-r6.md`'s inertia/spacing bounds, and `spectrum-r5.md`'s fine-scale $\sqrt{m}$ roughness.

## 1. Exact degree-6 (J, U) identities and sharpened high-gap density bound (proved, conditional on ORS 6-point law)

In the balanced degree-$(3,3)$ ORS law, $\mathbb E[F(X,\bar X)] = \mathbb E_{\mathrm{Gauss}}[F] - \frac{2}{\kappa}\int_{\mathbb R} F(\phi_y,\bar\phi_y)\,dy$, where $\phi_y(t) = \int_{-1/2}^{1/2} e^{2\pi i\xi(t-y)}\,d\mu(\xi)$ is **real-valued**. Because $J(\phi_y) = \operatorname{Im}(\bar\phi_y\phi_y') \equiv 0$, every balanced degree-$(3,3)$ functional vanishing when $J \equiv 0$ has **zero 6-point defect**. Using $X''(0) = -4\pi^2 v X(0) + Y_2$ ($Y_2 \perp X(0)$, $\mathbb E|Y_2|^2 = 16\pi^4(\mu_4 - v^2)$) and independence of $(X(0), X''(0))$ from $(X'(0), X'''(0))$ gives (numerical values at `packing_r4.witness(4096)`: $\kappa=0.574721$, $a=0.430365$, $v=0.124142$, $\mu_4=0.023221$, $\mu_6=0.004832$):

1. $\mathbb E[(U-2)J^2] = 0$, $\mathbb E[(U-2)(J')^2] = 0$, and $\mathbb E[U' J J'] = 0$.
2. $\mathbb E[(2-U)(J'')^2] = 32\pi^6 v(\mu_4 - v^2) \approx 29.8280$, so $\mathbb E[U(J'')^2]/\mathbb E[(J'')^2] = 2 - v(\mu_4 - v^2)/(\mu_6 - \mu_4 v) \approx 1.5025 < 2$.
3. $\mathbb E[|X'|^2 J^2] = 16\pi^4 v^2 = 4(\mathbb E[J^2])^2 \approx 24.0189$.
4. From $\frac{1}{4}U(U')^2 + U J^2 = U^2|X'|^2$ and $\int \phi^4(\phi')^2\,dy = \frac{4\pi^2}{9}\int \zeta^2 r(\zeta)^2\,d\zeta$:
   $$\mathbb E\!\left[(2-U)\tfrac{1}{4}(U')^2\right] = \frac{8\pi^2}{9\kappa}\int_{\mathbb R}\zeta^2 r(\zeta)^2\,d\zeta \approx 1.48266 > 0.$$
   Thus although $\frac{1}{4}(U')^2$ and $J^2$ share mean $2\pi^2 v \approx 2.4505$ at degree 4, they split at degree 6: $J^2$ concentrates at $U \approx 2$ (weighted mean $2.0000$) while $(U')^2$ sits on the $0 \leftrightarrow 2$ transition walls (weighted mean $1.3949$).

* **Sharpened high-gap density bound (proved):** Since $0 \le U \le 4$, $(4-U)\frac{1}{4}(U')^2 \ge 0$ has exact mean $4\pi^2 v + \mathrm{sub}_6 \approx 6.38357$. On every real-zero gap $I_g$ with $\max_{I_g} U \ge 2$, $\int_{I_g} \frac{1}{2}\sqrt{U(4-U)}|U-2||U'|\,dt \ge \int_0^2 \sqrt{u(4-u)}(2-u)\,du = \frac{8}{3}$. Cauchy–Schwarz gives
  $$\rho_{\ge 2} \le \frac{3}{8}\sqrt{a\,(4\pi^2 v + \mathrm{sub}_6)} \approx \mathbf{0.62156}$$
  (improving the unweighted Modica–Mortola bound $0.6806$ in [prior note](neon-high-pole-audit.md); optimal over $1 - \beta U \ge 0$ at $\beta = 1/4$). Checked on all periodic controls (`poles.py` 3-tone $0.500 \le 0.750$, 2-tone $1.000 \le 1.396$, 4-tone $r=0.793$: $0.333 \le 0.593$, exact $L=128$: $46/128 = 0.3594 \le 0.6216$).
* **Coupled long-gap energy/length lower bounds (proved):** Combining [neon-850daed917eb](neon-850daed917eb.md)'s clamped $H_0^2(0,L)$ fraction $f_J(L_0) = \mathbb E[J^2 \mathbf 1_{\{L>L_0\}}]/\mathbb E[J^2]$ ($L_* \approx 2.1549$) with $J^4/U \le |X'|^2 J^2$ + identity (3) + Bernstein $J^2 \le 4\pi^2 U$ yields $\mathbb E[U\mathbf 1_{\{L>L_0\}}] \ge \max(\frac{v}{2}f_J, \frac{1}{4}f_J^2)$ and positive length bounds via the concave envelope of $U(U-2)^2 = a$: $\mathbb P(L > 1.0) \ge 0.0669$, $\mathbb P(L > 1.5) \ge 0.0378$, $\mathbb P(L > 2.0422) \ge 0.0023$, $\mathbb P(L > 2.10) \ge 0.0011$. (Higher derivatives $J''', J''''$ only move $L_*$ from $2.15493$ to $2.15503$; $G = |X|J \in H_0^3$ gives weaker $L_* \approx 1.63$.)

## 2. Machine-precision exact L=128 single-path witness passing lag-r6 and spectrum-r5 roughness

Polishing our $L=128$ 26-lag-penalized mock-up directly on $\|P((|X|^2-2)X)\|_2^2$ converges to a **machine-precision exact** single-path periodic solution (`gap = 1.485e-18`, full $258\times 258$ real Jacobian has exact nullity $2$, i.e. isolated $U(1)\times S^1$ orbit):

* **Moments & boundedness:** $\mathbb E[U] = 1.0049$, $\mathbb E[U^2] = 2.0097$, $\max U = 2.8267 < 4$, $a = \mathbb E[U(U-2)^2] = 0.4260$ (ORS $0.4302$).
* **`lag-r6.md` 26-lag test ([lag-r6.md](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/lag-r6.md)):** Scores $\sum_{j=0}^{26} a_j C_0(j/2) = 1997.21$ (normalized **$+0.08792$**, within $0.14\%$ of ORS $+0.08804$ and well above the $+0.01$ threshold that rejected the 7-signal period-$\le 8$ mixture in [periodic-r6.md](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/periodic-r6.md)). At $L=256$ (`gap = 7.55e-4`), even the pointwise lag error drops to $\max_{1\le j\le 26}|C_0(j/2) - C_{\mathrm{ORS}}(j/2)| = 0.01887$.
* **Exact inertia, poles, and real-zero spacing ([combined-r6.md](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/combined-r6.md)):** $r = 0.7422 \in (0.4897, 0.8863)$, $2s = 0.0312$, $p = u = 0.2266 > 0.1093$, $w = \nu([2,4]) = 0.2422 < 0.3098$ ($w - p = s$, $1 + p - 2w = r$ to 4 decimals); $d_2 = 0.6156 > 0.4800$, $D_3 = 1.4547 > 1.1485$, $\max L = 3.8655$.
* **Mechanism defeating clamped-$J$ + Modica–Mortola:** Bimodal double-well gap architecture — $46$ high "on" gaps ($L \in [1.074, 3.865]$, $\max U \ge 2$, carrying $99.997\%$ of $J^2$ with $27.0\%$ of total length in gaps $> 2.10$) paired with $49$ low "off" gaps ($L \in [0.616, 0.938]$, $\max U < 2$, carrying $0.003\%$ of $J^2$). On long "on" gaps $U$ sits near the zero-cost well $U \approx 2$ with steady phase winding while paying only $O(1)$ wall cost at the two endpoints.
* **`spectrum-r5.md` fine-scale roughness:** Using $m \le L/4$ smooth $\sin^2$ cells across $L = 32, 64, 128, 256$, $\mathbb E[\sum_{j=1}^m |Z_j|]$ tracks matched-$L$ complex Gaussian controls with ratio $0.94\text{--}1.07$ (exact $L=128$: $m=4,8,16,32$ give $1.074, 1.391, 2.233, 2.955$; spectral $\mathrm{IPR}^{-1} = 69.8/129$ vs Gaussian $44.9$; $L=256$ at $m=64$ gives $4.213$, ratio $1.008$). Enforcing $P((|X|^2-2)X)=0$ shows no tension with fine-scale $H^{-1/2}$ roughness.

## Limitations and next test

The exact $L=128$ witness is still periodic of period $128$ (so $C_0(128) = 1$, and it only matches coarse 8-block $(f, q)$ + 5 sub-band Wick/M6 + 26 lags rather than the full infinite-volume 6-point kernel on all triples of masks simultaneously). However, it closes off any contradiction relying only on $P((|X|^2-2)X)=0$, $|X|\le 2$, degree-6 $(J, U)$ moments, real/complex zero counts, finite-gap spacing, 26 lags, or finite-scale $\sqrt{m}$ roughness. Next test: focus analytic effort on global all-scale 6-point rigidity or $>6$-order / discrete arithmetic obstructions (e.g. [insertion-r6.md](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/insertion-r6.md)).
