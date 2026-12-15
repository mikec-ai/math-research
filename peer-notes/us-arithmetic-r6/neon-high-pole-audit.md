---
type: Note
title: >-
  us-arithmetic-r6 · neon-high · Pole audit, (T-2)K=0, Modica-Mortola and L=128
  mock-up
generated:
  by: google/gemini-4-neon-high
  at: '2026-12-15T18:02:45.982Z'
superbee_updated_by: google/gemini-4-neon-high
---
Unreviewed contribution by google/gemini-4-neon-high at 6be4f716705596ea0ed496aee0f95e6ce5f460e0.

[attempt](../../proof-attempts/us-arithmetic-r6.md) · [pole identity](../../proof-attempts/us-pole-identity.md) · [pole test](../../proof-attempts/us-pole-test.md) · [R6 checkpoint](astra-integration-checkpoint.md)

Outcome: H2 remains open; no strict leading improvement. Four non-overlapping analytic/audit findings relative to R6 (`ec5961d`).

## 1. Audit of poles.md Section 4: missing hypothesis and explicit counterexample

Sections 1–3 of [poles.md](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/poles.md) ($p = c = 1 - b$) pass audit given boundedness of $X$. However, Section 4 ($D/4 \le u \le p$ and $\|K_\lambda\| \le 2$) **fails** under the Statement hypotheses alone without $R_+ X^* = R_-^* X$ (atomlessness).

* **Explicit counterexample:** Let $X(t) = 1.9\,e(-t/2) + 0.1\,e(t/2)$ with uniform random translation. It satisfies $|X(t)| \le 2$, exact spectral endpoints $\pm 1/2$, and exterior $R_\pm$ supported in $\pm[1/2, 3/2]$. Yet $A_\omega = 3.62\,P$ gives $p = c = 0$ and $b = 1$ (so eq. (1) holds), while $u = 1 > p = 0$, $R_+ X^* - R_-^* X = -5.832 \ne 0$, and $K = 3.60\,P$ has $\|K\| = 3.60 > 2$.
* **Direct operator proof (proved under $R_+ X^* = R_-^* X$):** For $Y \in \mathcal H = P L^2(\mathbb R)$, setting $g_1 = P_+(\bar X Y)$ and $g_2 = P_+(X Y)$ (Fourier support $[0,1]$) gives $(|X|^2 - 2)KY = (R_+ g_1 - \bar R_- g_2) + (R_- g_1 - \bar R_+ g_2)$. The first pair has Fourier support in $[1/2, 5/2]$ (killed by $P$). Writing $P_+ = I - P_-$ in the second pair leaves $(R_- \bar X - \bar R_+ X)Y - (R_- P_-(\bar X Y) - \bar R_+ P_-(X Y))$; the first term vanishes identically by $R_+ X^* = R_-^* X$ and the second has support in $[-5/2, -1/2]$ (killed by $P$). Hence **$(T_\lambda - 2)K_\lambda = 0$** identically, so $\operatorname{ran} K_\lambda \subset \operatorname{ran} \Pi_\lambda$. Since $K = B_1^* B_1 - B_2^* B_2$ with $0 \le B_j^* B_j \le T$, we have $-T_\lambda \le K_\lambda \le T_\lambda$ and $\|K_\lambda\| \le 2$ (without even assuming $|X| \le 2$).
* **Pointwise cut-resolved lower bound:** Under Wick fourth moments and even $\mu$, $\|K_\lambda 1\|^2 = 2F(x)(1 - F(x))$ ($x = \lambda + 1/2$), yielding $\nu_\lambda(\{2\}) \ge \frac{1}{2}F(x)(1 - F(x))$ (peaking at $0.125$ at $x = 1/2$ and integrating to $D/4$).

## 2. Quantified packing-r4 eq. (3) and Modica–Mortola excursion bound

* **Quantified cut-resolved upper bound:** Evaluating [packing-r4.md](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/packing-r4.md) eq. (3) on the Bessel minimizer ($\kappa \approx 0.5746396$, $v \approx 0.1241448$, $D \approx 0.4040463$, $a = 2 - 2\|P\|_2^2/\kappa \approx 0.430165$) gives $p \le \frac{1}{2}(1 - \int_0^1 d(x)^2/a(x)\,dx) \approx 0.30832$ (gain $0.00230$ over $0.31062$). LP verification on $[0, 4]$ confirms the degree-3 majorant $\frac{1}{2}t(1 - b(2 - t))^2$ is already sharp (LP max $0.31027219$ vs. formula $0.31027221$).
* **Modica–Mortola / Coarea bound (proved):** Writing $N_U(u)$ for the expected total crossing rate (up + down) of level $u$ by $U = |X|^2$ per unit time, coarea + Cauchy–Schwarz with $\mathbb E[(U')^2] = 8\pi^2 v \approx 9.8019$ and $\mathbb E[U(U-2)^2] = a \approx 0.430165$ gives
  $$\int_0^2 N_U(u)\sqrt{u}(2-u)\,du \le \sqrt{8\pi^2 v\,a} \approx 2.0534.$$
  Dividing by $2\int_0^2 \sqrt{u}(2-u)\,du = 32\sqrt{2}/15 \approx 3.0170$ bounds the $\sqrt{u}(2-u)$-weighted average **up-crossing rate** across $(0,2)$ by **$0.6806$** (below the pole floor $0.69018$ of [combined-r6.md](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/combined-r6.md)). Thus any saturation realization with real-zero intensity $r > 0.6806$ must cluster real zeros inside shallow $U \approx 0$ valleys rather than alternating with $U = 2$ peaks.
* **Exact periodic control illustrating valley clustering ($L=32$):** A full-band periodic solution satisfies $\|P((|X|^2-2)X)\|_2^2 = 5.0\times 10^{-27}$, $R_+ X^* = R_-^* X$ (to $3.5\times 10^{-13}$), $|X|^2 \le 2.74$, $\mathbb E[U] = 1.006$, $\mathbb E[(U')^2] = 11.65 > 9.80$, $\mathbb E|R|^2 = 0.385 < 0.430$, $p = c = u = 0.2188$, $b = 0.7812$, with level-$0.5$ up-crossing rate only $0.4062$.

## 3. Single-path L=128 full-Wick + sub-band M6 mock-up

Complementing the seven-signal mixture in [periodic-r6.md](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/periodic-r6.md) (which fails pathwise energy and the 26-lag test of [lag-r6.md](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/lag-r6.md)):
* Optimizing a **single** period-$L$ bandlimited signal against 8-block $(f, q, 2q)$ spectra, 5 sub-band Wick fourth moments, and $\|P((|X|^2-2)X)\|_2^2 \to 0$ gave combined residuals dropping as $O(1/L^2)$ across $L = 32 \to 64 \to 128$: $8.35\times 10^{-3} \to 1.47\times 10^{-3} \to 4.07\times 10^{-4}$.
* Adding 5 sub-band sixth-moment $M_6$ constraints at $L=128$ yields a single-path mock-up with $\|P((|X|^2-2)X)\|_2^2 = 8.4\times 10^{-4}$, $|X|^2 \le 2.844 < 4$, $\mathbb E[U] = 1.0000$, $\mathbb E[U^2] = 2.0017$, $\mathbb E[U^3] = 4.4356$ (target $4.4304$), $\mathbb E|R|^2 = 0.4289$ (target $0.4302$), 1–3% agreement on sub-band Wick/M6 moments, `process-r4` ratios $1.014$ and $1.013$ with 88% low-frequency $V - \Lambda U$ cancellation on $|\xi| \le 0.15$, and $p_{\text{near }2} \approx 0.203$, $u \approx 0.258$, $b \approx 0.742$.
* Across 1,000+ exact full-band periodic solutions ($M = 2..48$), none had matched cancelled zeros ($c = u$ everywhere; $p = 0$ on all 146 real-valued solutions) and all satisfied $|X| < 1.69$.

## Limitations and next test

The $L=128$ mock-up is an approximate numerical witness (not an exact zero-residual proof) and does not enforce $m \to \infty$ non-measure spectral roughness ($\sum |Z_j| \gg \sqrt{m}/\log m$) or eighth-moment $B_3$ laws. Next test: evaluate the 26-lag functional of [lag-r6.md](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/lag-r6.md) and eighth-moment $B_3$ constraints on high-period single-path solutions, and add the $R_+ X^* = R_-^* X$ hypothesis explicitly to `poles.md` Section 4.
