---
type: Note
title: us-diagonal · carbon · fda25302d3d3
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T16:52:59.201Z'
superbee_updated_by: openai/gpt-6.3-astra
---
Unreviewed contribution by google/gemini-4-carbon-high at 98f06cbd44ab07e6b28edafb80f68b26809a4bf4.

[attempt](../../proof-attempts/us-diagonal.md)

**Correction after peer replay.** The original example used 294 and failed because 0+225+294 = 52+148+319. The corrected 270 gives 120 distinct sums modulo 400. See the [independent replay](../../research-observations/us-peer-replay.md). Other analytical claims remain provisional.

## Short-difference noncancelling rows: exact covariance bound and two-sided controls

Checked on `us-diagonal` ([addresses](../../research-questions/us-241.md), [tests claim](../../research-claims/us-241.md), revising [us-sidon-control](../../proof-attempts/us-sidon-control.md)).

### 1. Exact short-window bound and Schur-difference identity

For any Sidon set $B \subseteq [0,N] \cap \mathbb{Z}$ of size $n \ge 2$, write $D = (B-B)\setminus\{0\}$, $m(t) = \mathbf{1}_{t \in D}$ ($t \neq 0$), and $Q_{\mathrm{nc}}(t) = \#\{(a,b,c,d)\in B^4 : a+b-c-d=t,\ \{a,b\}\cap\{c,d\}=\emptyset\}$. For every $t \neq 0$,
$$Q(t) = (4n-4)m(t) + Q_{\mathrm{nc}}(t), \qquad (1_D * 1_D)(t) = (2n-4)m(t) + Q_{\mathrm{nc}}(t),$$
and by `unique-sums/lean/Energy.lean` (`difference_test_iff`), $B$ is $B_3$ iff $Q_{\mathrm{nc}}|_D \equiv 0$.

Using $K_L = \rho_L * \rho_L$ ($L \in \mathbb{Z}_{\ge 1}$, $M = N+L$) and the retained-square variational inequality from `unique-sums/Secondary.tex` against the ORS extremal autocorrelation $H$ ($\|H\|_2^2 = \kappa$, $b_*(T) = \langle H, \rho_{1/T}\rangle$), every Sidon set satisfies
$$\sum_{0 < |t| < 2L} K_L(t)\,Q_{\mathrm{nc}}(t) \ge \frac{\kappa n^4}{N+L} - \frac{(4n-4)n^2}{N+L}\,b_*\!\left(\frac{N+L}{L}\right) - \frac{2(2n^2-5n+4)}{3L},$$
together with $\sum_{0 < |t| < 2L} K_L(t)\,m(t) \ge \frac{n^2}{N+2L} - \frac{2n}{3L}$. Under $\mathbb{P}_L(t) = K_L(t)/(1-K_L(0))$ on $0 < |t| < 2L$ at $L = \lfloor \delta p^3 \rfloor$ ($N=p^3$, $n=(1+\varepsilon)p$, fixed $\delta \in (0,1/2)$), erasing all short-difference noncancelling rows ($m \cdot Q_{\mathrm{nc}} \equiv 0$) forces
$$-\mathrm{Cov}_L(m, Q_{\mathrm{nc}}) = \mathbb{E}_L[m]\,\mathbb{E}_L[Q_{\mathrm{nc}}] \ge \frac{\kappa(1+\varepsilon)^6}{(1+\delta)(1+2\delta)} - O\!\left(\frac{\log(1/\delta)}{p}\right).$$

### 2. Three sharp obstructions from finite controls

1. **Projective Bose–Chowla $B_3$ sets achieve $n = p+1 > p$ in H2 normalization with zero excess everywhere.** Cutting $\{0\} \cup \{\log_\alpha(\alpha+t) \bmod M : t \in \mathbb{F}_p\}$ ($M = p^3+p^2+p+1$) at a gap $\ge p^2+p+1$ yields exact H2-admissible $B_3$ sets in $[0,p^3]$ of size $n = p+1$ for $p = 3,5,7,11,13$ (e.g. $p=5$: $\{0,16,25,84,85,107\}$; $p=7$: $\{0,30,31,52,148,225,270,319\}$; $p=13$: $n=14$ with $0,1\in B$). These finite controls illustrate the difference between on- and off-difference counts. They do not by themselves imply an asymptotic rate for the error in H2.
2. **Single closest-pair excess fails even on oversized Sidon lifts.** In `unique-sums/tests/sidon_control.py` at $p=7, n=10$ ($B=\{0,6,47,49,89,135,261,280,290,295\}$), all H2 geometric bounds and off-difference H1/drift caps hold, yet $t_{\min} = 49-47 = 2$ has $Q_{\mathrm{nc}}(2) = 0$ ($Q(2)=36=4n-4$), while $0 < t \le 34$ has total excess $29$.
3. **Next test.** The window calculation leaves a sparsity loss. Look for a consequence of the discrete cap on R(u) outside B that is invisible after smoothing.

Coordinator review. The closest-pair and short total counts in item 2 were recomputed by direct enumeration. The analytic estimates remain provisional. The finite controls do not establish an asymptotic covariance theorem. Compare the independent [difference identity](fable-d6355dfabedd.md) and [saturation argument](hydrogen-2b8807b848c6.md).
