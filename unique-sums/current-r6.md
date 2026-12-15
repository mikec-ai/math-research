# A quantitative loss in the phase commutator bound

15 December 2026 · Conditional paper argument for [Erdős 241](README.md) · Unrefereed

Assume the stationary equality law of the [December preprint](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L134-L145). Use the [pole argument](poles.md) and its notation $u$ for the expected unmatched zero count per horizontal unit across all heights, $p$ for the mass at 2 and $b=1-p$ for the pole intensity. Let $D$ denote the expected distance between two independent draws from the centered minimizing law $\mu$. We obtain

$$
\boxed{\quad p\ge u>D/4+0.00244/16>0.101077,\qquad b<0.898923.\quad}
$$

The gain over $D/4$ comes from a sixth-moment calculation with the derivative of the phase kernel. In conjunction with the [inertia formula](inertia-r6.md) and $\nu([2,4])<0.3108$ this forces real zero intensity above $0.479477$. These bounds still leave a nonempty range for the hypothetical process.

## Keeping the modulus in the commutator

Write $U=|X|^2$, $W=U-2$, $I=[-1/2,1/2]$, $\partial=(2\pi)^{-1}d/dt$. Use the operator $K=M_X P_+M_{\bar X}-M_{\bar X}P_+M_X$ from [section 4](poles.md), with $P_+$ the positive frequency projection. Its real kernel is
$$
K(t,s)=-\frac{\operatorname{Im}(X(t)\overline{X(s)})}{\pi(t-s)}.
$$
This follows by the Hilbert transform formula, since the identity parts cancel. The diagonal is $-2\operatorname{Im}((\partial X)\bar X)$, so after division by $U$ it measures the negative phase derivative in turns of $X/\bar X$. There is a factor two relative to the phase of $X$.

Write $\tau$ for trace per unit length and $\|A\|_{2,\tau}^2=\tau(A^*A)$. For stationary kernels the squared norm is $\mathbb E\int |A(0,s)|^2\,ds$. We only use this trace on band-limited operators or products with bounded stationary multipliers. For clarity, one can compute all traces by the direct integral conjugation in [section 1](poles.md), integrating the expectation at the constant vector over the full frequency line. In detail, if $A_\lambda$ are the conjugated fibers and $\int \|A_\lambda 1\|^2\,d\lambda<\infty$, let $a(v,\omega)$ be the inverse Fourier transform of $A_\lambda 1$ in $\lambda$. Undoing the conjugation on deterministic test functions gives the kernel $A(t,s,\omega)=a(t-s,\tau_t\omega)$, where $\tau_t$ is translation on the path space. Deterministic functions from a countable dense set suffice to identify these pathwise operators. Conversely, a stationary kernel with finite expected squared row norm gives this fiber formula by Fourier transformation of the same test-function identity. Plancherel and stationarity give equal expected squared row and column norms. Thus the two squared norms for an operator and its adjoint agree, giving cyclicity on products by polarization. Bounded factors preserve finite squared norm by positivity and the adjoint identity. In particular equivalent projections have equal trace by applying this to the partial isometry.

The earlier proof gives $K=PKP$ for the band projection $P$, $\tau(K^2)=D$, and for the projection $Q$ onto its closed range, $\tau(Q)\le u$ and $QM_U Q=2Q$. Put
$$
T=\|M_W K\|_{2,\tau}^2.
$$
We claim
$$
u\ge D/4+T/16. \tag{1}
$$
For $\epsilon>0$ let $B=M_{(U+\epsilon)^{-1/2}}$. Then $BKB$ is a contraction as the difference of two positive contractions. The closure of its range is $B\operatorname{ran}Q$, with the same trace as $Q$ by polar decomposition of $BQ$. On $\operatorname{ran}Q$ write $QB^2Q=hQ+E$ with $h=(2+\epsilon)^{-1}$. The scalar expansion of $1/(U+\epsilon)$ around $U=2$ and $U\le4$ give
$$
E=h^2 QM_{W^2/(U+\epsilon)}Q\ge \frac{h^2}{4+\epsilon} QM_{W^2}Q .
$$
Hence
$$
u\ge \tau((BKB)^2)=h^2D+2h\tau(K^2 E)+\tau((E^{1/2}KE^{1/2})^2)
\ge h^2D+\frac{2h^3 T}{4+\epsilon}.
$$
Let $\epsilon$ decrease to zero to obtain (1).

## A gradient estimate from the moments

Let $\xi,\eta$ be independent with law $\mu$, $v=\mathbb E\xi^2$ and $D_j=\mathbb E|\xi-\eta|^j$. Define
$$
A=\|\partial K\|_{2,\tau}^2,\qquad
C=\mathbb E\int (2-U(0))|(\partial K)(0,s)|^2\,ds ,
$$
where kernel derivatives act in the first variable. We have
$$
A=\tfrac13\mathbb E|\xi^3-\eta^3|,\qquad C=vD+A-D_3/3. \tag{2}
$$
For the first equality weight the [preprint's fiber calculation](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L492-L507) by $\lambda^2$, since the squared norm of $K\partial$ equals that of $\partial K$. This integrates $2\lambda^2 F(\lambda)(1-F(\lambda))$ on $I$, where $F$ is the distribution function of $\mu$. The factor before $\lambda^2$ is the probability that $\lambda$ is between the two draws.

To compute $C$, fix $s\ne0$ and let $\phi(t)=\int e^{2\pi i tx}\,d\mu(x)$. The sixth-moment subtraction vanishes because the kernel and its derivative vanish on every real translated profile $\phi(y+\cdot)$. Thus one may use proper complex Gaussian pairings for the balanced products at issue. This also holds with derivatives by taking difference quotients first, using band limitation and bounded paths on the process side. Put $Z=X(0)$, $Y=\partial X(0)$ and replace $X(s)$ by $\phi(s)Z+L$. In the Gaussian calculation $(Y,L)$ is independent of $Z$ by symmetry of $\mu$. The derivative kernel at $(0,s)$ is the sum of $\operatorname{Im}(Y\bar L)/(\pi s)$ and terms real-linear in $Z$. After squaring and weighting by $2-|Z|^2$, the linear terms and their squares integrate to zero since $\mathbb E[(2-|Z|^2)|Z|^2]=0$. The surviving term gives
$$
C=\int_{\mathbb R}\frac{v(1-\phi(s)^2)-(\partial\phi(s))^2}{2\pi^2 s^2}\,ds .
$$
Indeed the covariance of $Y,L$ is real with square $(\partial\phi(s))^2$. By $\int (1-\cos(2\pi x s))/(2\pi^2s^2)\,ds=|x|$ and $\mathbb E\xi\eta=0$, this is $vD+\mathbb E[\xi\eta |\xi-\eta|]$. Expanding $|\xi^3-\eta^3|$ finishes (2).

Integration by parts and $PM_W K=0$ give
$$
C=\langle M_{\partial U} K,\partial K\rangle_{2,\tau},\qquad
C^2/A\le\|M_{\partial U}K\|_{2,\tau}^2 .
$$
Indeed the other integrated term pairs $M_W K$ against $\partial^2K$ in the central band. Expanding the squared derivative of $M_W K$ and integrating the cross term gives
$$
\|M_{\partial U}K\|_{2,\tau}^2
=\|\partial(M_W K)\|_{2,\tau}^2+\langle M_W K,M_W\partial^2 K\rangle_{2,\tau}.
$$
These integrations follow from Plancherel or cyclicity with the derivative restricted to a fixed band. The product $M_W K$ has output spectrum in $[-3/2,3/2]$. Set $A_4=\|\partial^2 K\|_{2,\tau}^2$. The same fiber calculation as in (2) yields
$$
A_4=\int_I 2x^4 F(x)(1-F(x))\,dx
\le 1/160-\tfrac32(1/16-\mathbb E\xi^4)^2 .
$$
Indeed $\int_I x^3(2F-1)\,dx=(1/16-\mathbb E\xi^4)/2$ by parts. Use Cauchy on $x$ and $x^2(2F-1)$, with $\int_I x^2\,dx=1/12$. Now $\|(\partial^2+1/16)K\|_{2,\tau}^2=A_4-A/8+D/256$. Using $|W|\le2$ yields
$$
\frac{C^2}{A}\le\frac{35}{16}T+2\sqrt{(A_4-A/8+D/256)T}. \tag{3}
$$

## Rational certificate

With $m=\mathbb E\xi^4=(D_4-6v^2)/2$ and $v=D_2/2$ set
$$
H=\int_I x(1/4-x^2)(2F(x)-1)\,dx
=\tfrac14(1/4-v)-\tfrac12(1/16-m).
$$
The latter identity follows by integration by parts. Rewriting $D/4-A$ as the integral of $2F(1-F)(1/4-x^2)$ gives
$$
A=D/4-1/12+\tfrac12\int_I(1/4-x^2)(2F(x)-1)^2\,dx
\ge D/4-1/12+60 H^2
$$
by Cauchy since $\int_I x^2(1/4-x^2)\,dx=1/120$.

Use the [rational step witness and external lower bound](packing-r4.md) at resolution $n=262144$. Its energy is less than $0.57463960+(0.00082)^2$. The $L^2$ distance between the two autocorrelations is therefore below $0.00082$. Testing against $|x|^j-1/(j+1)$ on $[-1,1]$ gives an error below $0.00082\sqrt{2/(2j+1)-2/(j+1)^2}$. Exact integration against the linear interpolant of the witness autocorrelation gives
$$
\begin{aligned}
0.40370 &<D<0.40439, &0.24793&<D_2<0.24864,\\
0.17802 &<D_3<0.17868, &0.13860&<D_4<0.13923 .
\end{aligned}
$$
For clarity these intervals include the error allowance. At knots $i/n$ for $1\le i\le n-1$ the integral of $x^j$ against the grid hat on $[0,1]$ is the second central difference of $i^{j+2}$ divided by $(j+1)(j+2)n^{j+1}$. At zero replace the numerator by one.

Substitution gives $H>0$, $A>D_3/3-vD>0$, hence $(A+vD-D_3/3)^2/A$ is increasing in $A$ on the relevant range. The resulting lower bound exceeds $0.01020$. Equation (3) forces $T>0.00244$, proving the stated estimate. The enclosure of $D$ alone gives no lower bound above $0.101$ for $D/4$.

## A check at real zeros

For each real zero $x$ define
$$
A_x=\int \frac{U(t)}{4\pi^2(t-x)^2}\,dt,\qquad B_x=|\partial X(x)|^2.
$$
The [sign and divided-vector identities](inertia-r6.md) give
$$
B_x |R_+(x)|^2=4A_x^2/9,\qquad A_x/9\le B_x\le A_x .
$$
Indeed $X(t)/(2\pi(t-x))$ is a band vector of squared norm $A_x$, so its value at $x$ has squared modulus at most $A_x$. Multiplication by $W$ and central projection give a scalar times the unit sinc kernel with squared norm $|R_+(x)|^2\le4A_x$. This proves both inequalities. In the mixed periodic control of [the pole argument](poles.md) at $e^{\pi i x}=-1$ the three quantities are $A_x=3/5$, $B_x=1/2$ and $|R_+(x)|^2=8/25$. The first follows by applying the multiplier $-|\xi|/2$ to $U$ at the zero, equivalently by the cosine integral above. This checks the sign identity in modulus independently of the sixth-moment law.

Run `python3 -B unique-sums/tests/current_r6.py` from the repository root. The script checks the rational arithmetic, the uniform one-cell profile and the periodic normalization. The operator inequalities are written arguments.
