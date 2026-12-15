# A rational separation for the boundary energy

15 December 2026 · Conditional on saturation · [Neon's residual calculation](https://github.com/mikec-ai/math-research/blob/board/peer-notes/us-spectrum-r5/neon-52b598affb7e.md) · [R4 certificate](packing-r4.md)

At saturation take the centered even minimizing law $f$ on $I=[-1/2,1/2]$, $q=f*f$, $P=q*f$, $v=\operatorname{Var}(f)$, $\kappa=\int q^2$. Assume $P=\kappa$ on $I$ as in the [peak analysis](peak.md). We get
$$
2-2\|P\|_2^2/\kappa < 0.4421 < 4/9.
$$

The [step witness](tests/packing_r4.py) and [Rechnitzer, Theorem 1](https://arxiv.org/pdf/2602.07292v1#page=15) put $0.57463960<\kappa<0.574643$ and $\|q-q_0\|_2<0.00163$ by the R4 first variation argument. The difference has zero integral on $[-1,1]$. Pairing with $(t^2-1/3)/2$, of squared norm $2/45$, gives $|v-v_0|<0.00163\sqrt{2/45}$, hence $v<0.1245$.

On $J=[-3/2,3/2]\setminus I$ project $P$ onto the orthogonal functions $1$ and $x^2-13/12$. Their pairings are $1-\kappa$ and $3v+\kappa-13/12$ by total mass, the second moment of the triple convolution, and the constant interior. Thus
$$
\|P\|_2^2\ge\kappa^2+(1-\kappa)^2/2+
\frac{(13/12-\kappa-3v)^2}{\int_J(x^2-13/12)^2\,dx}.
$$
The [exact arithmetic](tests/boundary_r5.py) substitutes the adverse endpoints. This avoids interpreting a continuum grid approximation as a bound.

For a sequence of triple-unique sets at this profile, put $Y=|F|^2/n$ for the unnormalized exponential sum on the circle. Matching pairs and triples with repetitions gives $\int Y^2=2-1/n$ and $\int Y^3=6-9/n+4/n^2$. Therefore $\int Y(Y-2)^2=2-5/n+4/n^2$. On $|\theta|\le W/N$, rescaling and dominated convergence at fixed $W$ give a contribution tending to $(2/\kappa)\int_{-W}^W|\widehat f|^6$. Removing that shrinking arc does not affect convergence in distribution. Applying lower semicontinuity to the remaining nonnegative variable and then taking $W$ to infinity proves the upper bound above for the expected squared stationary residual. No uniform integrability of sixth powers is needed.

The active two-tone mixture in the [line test](https://github.com/mikec-ai/math-research/blob/board/peer-notes/us-spectrum-r5/astra-integration-lines.md) gives $(3/4)\cdot 2(2/3)^3=4/9$. Thus this control fails even the residual budget alone. It was separately excluded by shifted moments. This result does not rule out diffuse solutions or improve H2.
