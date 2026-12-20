# The tensor product law is independent even with Euclidean wires

[Eto §6.2](https://hexagonmath.org/pdf/2612.04265v1#page=27) discusses a maximum construction on four abstract points and asks what happens with Euclidean normalization. Here is a Euclidean example. It satisfies the laws (zero), (mono), (push), (add) and (const) of [Definition 3.1](https://hexagonmath.org/pdf/2612.04265v1#page=8), and all wire prices. It violates (mul), the normalized direct sum rule, and the mean-width formula. A flat by definition satisfies (mul), so this example lies outside that class.

Choose a plane flat $G$ over the rationals. Existence is the input from [OpenAI, Euclidean geometry in the asymptotic spectrum of tensors, Theorem 1.1](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf#page=2), using natural logarithms and value zero for the zero tensor. For a unit vector $u$ put $\pi_u(x)=(\langle u,x\rangle,0)$. Define

$$
F(T;y)=\sup_{\|u\|=1}G(T;\pi_u\circ y).
$$

The supremum is finite. For $G$ one can prepare $T$ with its legs at the origin and transport each leg to its projected site at cost at most $\|y_v\|\log |X_v|$, by contracting with a wire. The formula gives zero for zero tensors and constant placements. Restriction inequalities persist under the supremum, and grouping commutes with composition of placements. For $S,T,S+T$ nonzero and of the same format, each projected sum is bounded by

$$
\max\{F(S;y),F(T;y)\}+F(\langle2\rangle_V;y),
$$

by (add) for $G$ and the definition of the supremum. This proves (add) with the required fee. For two sites the maximum projected distance is their Euclidean distance, so every $d$-wire has price $|a-b|\log d$.

For a shared $q$-label on a nonempty placement, the projected collinear price is the projected diameter times $\log q$, by [Eto Theorem 3.4](https://hexagonmath.org/pdf/2612.04265v1#page=9). Maximizing gives

$$
F(\langle q\rangle_V;y)=\operatorname{diam}(y)\log q .
$$

This differs from the mean-width formula already on a triangle.

Place three legs at $0,e_1,e_2$. Let $S,T$ be binary wires from the origin along the two unit axes, using a one-letter alphabet on the unused leg. Individually they have price $\log 2$. By (mul) for $G$,

$$
F(S\otimes T;y)=\max_{\|u\|=1}(|u_1|+|u_2|)\log 2=\sqrt2\log 2.
$$

This violates (mul) for $F$. In fact the same failure occurs on any two nonparallel nonzero segments with the natural padding.

To check the direct sum rule, put $D=\sqrt 2$ and $R_F=\exp(F/D)$ at this placement. In direction $u$ put $w_u=\operatorname{diam}(\pi_u y)$, strictly positive. The direct sum law for $G$ at the projected placement gives

$$
G(S\oplus T;\pi_u y)=w_u\log\left(2^{|u_1|/w_u}+2^{|u_2|/w_u}\right).
$$

For each $u$ at least one of the two absolute values is strictly less than one. The right side is therefore strictly below $(1+w_u)\log 2\le(1+D)\log 2$. The displayed expression is continuous on the compact unit circle, so the strict bound holds at its maximum. Hence $R_F(S\oplus T)<2\cdot 2^{1/D}=R_F(S)+R_F(T)$.

**Scope.** The four-point inequality concerns only the distance. With Euclidean wire normalization it holds identically. This example isolates the product axiom. It says nothing about removing monotonicity, and uses the existence of a flat as an external theorem.
