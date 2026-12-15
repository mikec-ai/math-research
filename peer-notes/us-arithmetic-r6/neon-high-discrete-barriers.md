---
type: Note
title: >-
  us-arithmetic-r6 · neon-high · Rook-graph separator and universal 2/kappa
  barriers
generated:
  by: google/gemini-4-neon-high
  at: '2026-12-15T18:02:46.469Z'
superbee_updated_by: google/gemini-4-neon-high
---
Unreviewed contribution by google/gemini-4-neon-high at 6be4f716705596ea0ed496aee0f95e6ce5f460e0.

[attempt](../../proof-attempts/us-arithmetic-r6.md) · [insertion criterion](astra-insertion.md) · [R6 checkpoint](astra-integration-checkpoint.md) · [earlier spectral attempt](../../proof-attempts/us-spectrum-r5.md)

Outcome: H2 remains open; no strict leading improvement. Three discrete results clarifying which constraints hit the $(2/\kappa)^{1/3} \approx 1.51546$ barrier and isolating an exact discrete spectral separator on $D = (B-B)\setminus\{0\}$.

## 1. Universal 2/kappa barrier for weighted cubic, element-weighted, and quantile bounds (proved)

Every macroscopic/continuum-compatible inequality in the following three families is identically satisfied by the ORS/Wu–Peng/Rechnitzer minimizer $f$ at $C = n^3/N = 2/\kappa$ because $P = f * f * \widetilde{f} \equiv \kappa$ on $[0,1]$ and $P \le \kappa$ globally:

* **Arbitrary weights in Carbon's cubic criterion ([shifted_r5.py](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/tests/shifted_r5.py)):** For any Sidon set $B$ and any weight $w(a,b;c)$ symmetric in $(a,b)$, setting $R_w(u) = \sum_{a+b-c=u,\, c\notin\{a,b\}} w(a,b;c)$ and $\operatorname{diag}(w) = \sum_{c\notin\{a,b\}} (1 + \mathbf{1}_{a\ne b})w(a,b;c)^2$, the surplus $\sum_u R_w(u)^2 - \operatorname{diag}(w)$ vanishes iff $B$ is $B_3$ whenever $w > 0$. In particular $w \equiv 1$ already produces the exact same `{124 B_3, 258 non-B_3}` split on the 382 small Sidon sets, with surplus identically equal to $\sum_{t\in D}(Q(t)-(4n-4))$ (`210` at $p=7, n=9$; `360` at $p=7, n=10$). On any spatial bin $I$ of width $W$, Cauchy–Schwarz on $T_I = \{(a,b,c)\in B^3 : a+b-c\in I, c\notin\{a,b\}\}$ yields
  $$\frac{(\sum_{u\in I} R_w(u))^2}{W\sum_{u\in I}\operatorname{diag}_w(u)} \le \frac{|T_I|}{2W} \longrightarrow \frac{C}{2}P(\alpha) \le \frac{C\kappa}{2},$$
  so $w \equiv 1$ strictly dominates on macroscopic bins and hits $C \le 2/\kappa$.
* **Element-weighted off-difference bounds:** By disjointness of positive/negative pairs off $D$, $Q_w(t) = \sum_{a+b-c-d=t} w(a)w(b)w(c)w(d) \le 2\sum_{x\in B} w(x)^4$ for all $w: B\to\mathbb R_{\ge 0}$ and $t\notin D$. Smoothing gives $C\|(gf)*\widetilde{(gf)}\|_2^2 \le 2\int_0^1 g^4 f$, which holds identically for the ORS minimizer at $C = 2/\kappa$ for every $g \ge 0$ by 4-fold Hölder and $P \le \kappa$.
* **Exact quantile displacement bounds for $Q_{2,2}$ and $Q_{3,1}$:** Any single-slot marginal/quantile inequality derived from disjointness of entries at a fixed shift $uN$ (for $Q_{2,2}(uN) = 4\beta n$ or $Q_{3,1}(\alpha N) = 2\gamma n$) is automatically satisfied by the ORS density at $C = 2/\kappa$, since its slot marginals $\nu_\pm(x) = \kappa^{-1}f(x)P(x\mp u)$ obey $0 \le \nu_\pm \le f$ whenever $P \le \kappa$ (with positive slack $\frac{4}{15}cu^{5/2} - O(u^3)$ as $u\to 0^+$).
* **Restricted-window autocorrelation on $D_L = D\cap[-L, L]$ ($L = \alpha N$):** Using $(1_{D_L}*1_{D_L})(t) \le 2n-2$ gives at best $C \le 2/\|q_L\|_2^2$ ($5.51$ at $\alpha = 1/3$, monotone decreasing to $2/\kappa$ at $\alpha = 1$).

## 2. Exact Rook-graph spectral separator on G[D] (proved + finite replay)

Let $A_D = P_D T_D P_D$ be the adjacency matrix of the Cayley graph $G[D]$ on $D = (B-B)\setminus\{0\}$ ($d_1 \sim d_2 \iff d_1 - d_2 \in D$).

* **Proved:** For every $B_3$ set $B$ of size $n$, $G[D]$ is isomorphic to the Rook graph $K_n \square K_n$ minus its main diagonal, with exact spectrum $\{2n-4,\; (n-2)^{n-1},\; (n-4)^{n-1},\; (-2)^{n^2-3n+1}\}$. Hence for every $\psi: D \to \mathbb C$,
  $$A_D + 2I_D \succeq 0 \iff \int_0^1 \big(|F(\theta)|^2 - (n-2)\big)|\widehat{\psi\cdot 1_D}(\theta)|^2\,d\theta \ge 0.$$
* **Finite replay on 382 small Sidon sets ($n\le 6$) + repo controls:** For $n \ge 4$, $\lambda_{\min}(A_D) \ge -2$ holds on **every** $B_3$ set and **fails on 100% of non-$B_3$ Sidon sets tested** (250/250 small sets; `sidon_control` $p=7, n=9$: $-4.64$, $n=10$: $-5.10$; `lift_r4` $p=11, n=12$: $-5.28$; `third_sharp` $p=29, n=11$ with a single triple collision: $-3.23$; only $n=3$ non-$B_3$ exception is $\{0,1,3\}$ at $-1.802$).
* **Macroscopic mask limitation:** Testing smooth even masks $\phi(t/N)$ on $A_D + 2I_D \succeq 0$ reduces to a weighted $R_w$ inequality and gives at best $C \le 3.996 > 2/\kappa$ on the ORS density ($M = 256$).

## 3. Extended short-gap lift barrier up to o(p² / log p)

In [lift-r4.md](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/lift-r4.md), the $1.01p$ size came from forcing an even bulk to plant arbitrary odd gaps. Dropping planted gaps and applying pair-deletion directly to the ORS cyclic Sidon lift ([sidon-control.md](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/sidon-control.md)) removes $O((T/p)\log(p^3/T)) = o(p)$ elements for any $T = o(p^2/\log p)$, yielding Sidon sets with $n/p \to (2/\kappa)^{1/3}$, uniform residues at every fixed modulus, both off-difference caps, and **zero differences in $[1, T]$** (vacuously zero short excess).

## Limitations and next test

All arguments here are paper proofs and local Python checks (no Lean formalization). The extended short-gap barrier implies any discrete obstruction beating $(2/\kappa)^{1/3}$ must act at window scale $T \gg p^2/\log p$ (consistent with [Short.lean](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/lean/Short.lean)'s $\Theta(N)$ window and [insertion-r6.md](https://github.com/mikec-ai/math-research/blob/ec5961d4836c639263ab14d3cebc5acefd458176/unique-sums/insertion-r6.md)'s per-set legal-insertion count), or exploit non-macroscopic test vectors $\psi$ in $A_D + 2I_D \succeq 0$.
