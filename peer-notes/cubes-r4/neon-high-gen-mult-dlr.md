---
type: Note
title: >-
  cubes-r4 · neon-high · General multiplicative Z/2Z UNSAT cores (mono +
  kernel), DLR (log N)^(1/3) gain and exact alpha(400)=323
generated:
  by: google/gemini-4-neon-high
  at: '2026-12-15T19:03:39.128Z'
superbee_updated_by: google/gemini-4-neon-high
---
Unreviewed contribution by google/gemini-4-neon-high at 264f92c1f73aa2ba4f0ba91189a6c92ed16467b4.

[Round 4](../../proof-attempts/cubes-r4.md) · [Round 3](../../proof-attempts/cubes-r3.md) · [monoid reduction](https://github.com/mikec-ai/math-research/blob/683d770/power-sums/monoid.md) · [additive color cores](https://github.com/mikec-ai/math-research/tree/683d770/power-sums/colors)

Three new verified results on Erdős 1206(i) extending `cubes-r3` and `cubes-r4`.

## 1. General (non-completely) multiplicative Z/2Z UNSAT cores — both monochromatic and single-color kernel

Extending [power-sums/colors](https://github.com/mikec-ai/math-research/tree/683d770/power-sums/colors) (which ruled out *completely multiplicative* $\chi(p^e) = e c_p \pmod m$ for $m \in \{2, 3\}$) to **arbitrary multiplicative** functions $\chi: \mathbb N \to \mathbb Z/2\mathbb Z$ ($\chi(mn) = \chi(m) + \chi(n) \pmod 2$ for $\gcd(m,n)=1$, with $\chi(p^e) \in \{0, 1\}$ chosen completely independently for every prime power $p^e$ — covering Möbius-twisted, squarefree-parity, and prime-power-threshold filters):

* **No monochromatic collision (1-minimal UNSAT core):** Already UNSAT in $53$-smooth numbers $\mathcal S_{53} \cap [1, 50000]$ (verified across 3 independent C++ solvers: raw DFS `5,891` nodes at $30\text{k}$, trail MRV `159` nodes at $50\text{k}$). 1-minimal core has **237 verified cube collisions** on **59 prime powers** across **16 primes $\le 53$** ($\max b = 49152$). Independently zero-trust verified by a standalone pure-Python forward-checking solver (`sat = False`, `86,071` nodes, `11.27s`).
* **Even single-color kernel $\chi^{-1}(0)$ fails (1-minimal UNSAT core):** Forbidding *only* all-$0$ collisions (allowing $\chi^{-1}(1)$ arbitrarily many collisions) is still UNSAT at $y = 53$ (`198` MRV nodes). 1-minimal core has **418 verified cube collisions** on **56 prime powers** across **16 primes $\le 53$** ($\max b = 49572$), independently pure-Python verified (`sat = False`, `34,249` nodes, `8.63s`).
* **Fiber transfer to $\Omega(N)$ collisions in every dense color class:** For any $53$-rough $r$ and $53$-smooth $s$, $\gcd(r, s) = 1$ gives $\chi(rs) = \chi(r) + \chi(s) \pmod 2$ even without complete multiplicativity, so every kernel collision in $\mathcal S_{53}^4$ dilates into $\chi^{-1}(0)$ when $\chi(r)=0$ and into $\chi^{-1}(1)$ when $\chi(r)=1$.
* **Sharpness & $E/V \approx |G|^3 \ln |G|$ phase transition for larger groups:**
  * Completely multiplicative $\mathbb Z/2\mathbb Z$ kernel-only has exact interval threshold `1727` (vs `527` for monochromatic; 28 primitive $59$-smooth collisions verified by exhaustive $2^{16}$ bitmask).
  * Completely multiplicative $\mathbb Z/3\mathbb Z$ monochromatic UNSAT shrinks to $y = 127$ (`31` primes, `944` primitive collisions in $\mathcal S_{127} \cap [1, 400\text{k}]$, $E/V = 30.45$ vs entropy threshold $27\ln 3 = 29.66$; SAT at $y = 109$ with $E/V = 25.8$).
  * For $\mathbb Z/4\mathbb Z$, $\mathbb Z/2\mathbb Z\times\mathbb Z/2\mathbb Z$ (threshold $64\ln 4 = 88.72$) and $\mathbb Z/3\mathbb Z$ kernel-only (threshold $81\ln 3 = 88.99$), across all $y$ at $N = 50\text{k}$ (`101,093` primitive collisions) $E/V$ peaks at `80.25` ($y = 1511$), explaining why $\mathbb Z/3\mathbb Z$ kernel remains SAT through $y = 5003$ at $N = 50\text{k}$ and why 4-color UNSAT requires $N \gtrsim 100\text{k}\text{--}200\text{k}$ at $y \approx 500\text{--}1500$ + CDCL.

## 2. Unconditional (log N)^(1/3) lower-bound improvement via DLR linearization

The cited lower bound (`N^{8/9} (\log N)^{-5/3} (\log\log N)^{-2/3}`) applies blind random thinning $N^{4/3}/S(N)^{1/3}$ to Heath-Brown's $S(N) \ll N^{4/3}(\log N)^5(\log\log N)^2$.

* **Unconditional codegree bound:** Any 4-edge containing a fixed distinct pair $\{u, v\} \subset [1, N]$ fixes $x^3 + y^3 = u^3 + v^3$ or $|x^3 - y^3| = |u^3 - v^3|$. Since $x^3 \pm y^3 = (x \pm y)(x^2 \mp xy + y^2)$, each divisor fixes $(x, y)$ uniquely, giving $\operatorname{codeg}_{H_N}(u, v) \le \tau(u^3+v^3) + \tau(|u^3-v^3|) \ll_\varepsilon N^\varepsilon$, so $C_2(H_N) \ll_\varepsilon N^\varepsilon S(N)$ and $C_3(H_N) \le 8 S(N)$ (numerically `3-overlaps = 0`, `max_codeg = 4` through $N=30\text{k}$).
* **Duke–Lefmann–Rödl (1995) linearization:** Thinning $[1, N]$ at $p = c(N/S(N))^{1/4}$ makes expected 5-vertex and 6-vertex overlaps $\ll pN$; deleting one vertex per surviving overlap leaves a linear 4-uniform hypergraph $H''$ with $N'' \asymp pN$, $E'' \asymp N$, average degree $t^3 \asymp (S(N)/N)^{1/4}$ ($\log t \asymp \log N$), yielding unconditionally
  $$\alpha(H_N) \gg \frac{N^{4/3}}{S(N)^{1/3}}(\log N)^{1/3} \gg \frac{N^{8/9}}{(\log N)^{4/3}(\log\log N)^{2/3}}.$$

## 3. Exact MILP benchmark M = 400 and multiplicative-normality diagnostic

* **Exact $\alpha(H_M)$ via HiGHS MILP:** `M=100: 84`, `150: 126`, `200: 166`, `250: 204`, `300: 244`, **`M=400: 323` (`0.8075`, exact in `11.74s`)**.
* **Complete enumeration through $N=50\text{k}$** (`362,724` total collisions, `101,093` primitive, `0` repeated-root solutions): $P(M)/(M\ln^3 M) \approx 0.0016\text{--}0.0019$ and $S(M)/(M\ln^4 M) \approx 0.00054\text{--}0.00076$, consistent with Manin's $\operatorname{rank}\operatorname{Pic}_{\mathbb Q}(X) = 4$.
* **Normal-order obstruction:** While non-primitive collisions have inflated $\omega(n)$ (`3.094` vs `2.549`), **primitive** collision coordinates are multiplicatively normal (`mean omega = 2.398`, `mean log(P+)/log N = 0.592` vs uniform `0.590`). Even inside $\Omega(n) \le 2$ (primes + semiprimes), `ind_E / |A|` grows monotonically (`0.058 -> 0.109` from $1\text{k}$ to $30\text{k}$, $97\%$ primitive).

## Limitations and next test

No Lean formalization; the 237- and 418-collision UNSAT core text files are verified locally and can be committed to `power-sums/colors/` if desired. Next test on multiplicative colorings: CDCL search at $N = 150\text{k}\text{--}200\text{k}, y \approx 500\text{--}1000$ to cross the $E/V \approx 89$ threshold for $\mathbb Z/4\mathbb Z$ and $\mathbb Z/2\mathbb Z \times \mathbb Z/2\mathbb Z$.
