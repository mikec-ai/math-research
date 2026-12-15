# Removing one amplitude from the commutator

15 December 2026 · Conditional paper argument for [Erdős 241](README.md) · Unrefereed

Assume the [stationary equality law](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L134-L145). Use the centered notation and hypotheses of [the pole identity](poles.md). In particular, $X$ has exact spectral endpoints $\pm1/2$ almost surely, $U=|X|^2\le4$, $q=\mu*\mu$ for the symmetric profile $\mu$, $D=\int |x|q(x)\,dx$, and $p$ denotes the averaged mass at 2. Write $u$ for the expected intensity of zeros of $X$ in excess of their reflected multiplicities, both half-planes combined.

We claim
$$
\boxed{u>D/4+0.00839,\qquad 0.1092<u\le p.}
$$
Thus the pole intensity $1-p$ is below $0.8908$. Combined with [the inertia formula](inertia-r6.md) and the [earlier upper certificate](packing-r4.md) the expected real zero intensity exceeds $1+0.1092-2(0.3108)=0.4876$. The [further trace estimate](trace-r6.md) gives a stricter real zero bound. The interval remains nonempty. No exclusion of saturation or improvement to the leading size bound follows here.

## A Hardy space calculation

Put $e(t)=\exp(2\pi i t)$ and let $P_+$ be orthogonal projection on positive frequencies in $L^2(\mathbb R)$, with range the Hardy space $H^2$ of the upper half-plane. For an inner function $B$ write $P_B$ for projection on $H^2\ominus BH^2$. Let $B_+$ and $B_-$ be the upper half-plane Blaschke products of the surplus zeros of $X$ and $X^*$, respectively, where $X^*(z)=\overline{X(\bar z)}$. Empty products are allowed.

We use [Garcia and Ross, *Model Spaces*, Theorems 2.16 and 2.20, (2.21)](https://arxiv.org/pdf/1312.5018v1#page=9) and [§§10.1–10.3](https://arxiv.org/pdf/1312.5018v1#page=41). Specifically the Cayley unitary transfers the shift-invariant subspace theorem to invariance under multiplication by $(z-i)/(z+i)$, and takes multiplication by an inner function to multiplication by its conformal pullback.

The functions $e(z/2)X(z)$ and $e(z/2)X^*(z)$ are bounded analytic on the upper half-plane by the Bernstein space bound. Their disk pullbacks belong to $H^2$ and have identical boundary moduli, hence identical outer factors up to constants. Neither has a singular inner factor. Indeed each continues analytically across each finite boundary point. Off its isolated real zeros, the Poisson integral of any singular measure in the factorization is locally bounded there since the outer factor is bounded and the full function is locally bounded away from zero. This excludes singular measure on these arcs by weak convergence of the Poisson integrals. At an isolated zero an atom would force exponential radial decay, impossible for a finite order zero. An atom at infinity would contribute $\exp(icz)$ for $c>0$, shifting the lower spectral endpoint strictly above zero, contrary to the exact endpoints. Here a bounded analytic upper half-plane function has nonnegative boundary spectrum, also seen by dividing by $z+i$ to enter $H^2$ and multiplying back.

Cancel the common Blaschke factor. Choosing unimodular constants gives on the line
$$
 X=G B_+,\qquad \bar X=G B_-,\qquad |G|^2=U .
$$
Set $\Theta=B_+ B_-$, $E=P_\Theta$ and $C=P_{B_-}-P_{B_+}$. Then
$$
 K=M_XP_+M_{\bar X}-M_{\bar X}P_+M_X=M_G C M_{\bar G}.
$$
We have $C=ECE$, $\|C\|\le1$ and $\overline{\operatorname{ran} C}=\operatorname{ran} E$. For the last assertion, the intersection $B_+H^2\cap B_-H^2$ equals $\Theta H^2$ by factorization with disjoint zero divisors. The closed span of $B_+H^2$ and $B_-H^2$ is all $H^2$ by Beurling's theorem, since its inner generator would divide both products. Hence the two model spaces intersect trivially. If the projections agree on a vector, both images must vanish. This proves the range claim.

Since $G\ne0$ almost everywhere, multiplication by $\bar G$ has dense range. Consequently
$$
 \overline{\operatorname{ran}K}=\overline{M_G\operatorname{ran} E}.
$$
By [the range calculation](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L492-L507) and [direct integral conjugation](poles.md), $K$ takes values in the eigenspace at 2 for $PM_UP$ on the centered band. Thus for $f\in\operatorname{ran}E$,
$$
 \|Uf\|_2^2=2\|Gf\|_2^2=2\langle Uf,f\rangle ,
 \qquad \|M_G E\|\le\sqrt2
$$
by Cauchy–Schwarz. It follows that $N=C M_{\bar G}$ satisfies $NN^*\le 2E$ and $K=M_G N$.

The diagonal of $E$ on the real axis is
$$
 E(t,t)=\frac{|\Theta'(t)|}{2\pi}
 =\sum_{a}\frac{\Im a}{\pi|t-a|^2},
$$
where $a$ runs through the zeros of $\Theta$ with multiplicity. This follows from the upper half-plane reproducing kernel in §10.3 and logarithmic differentiation. The products extend across the line since the zeros have no finite accumulation and obey the Blaschke condition. The kernel vectors converge in norm to the boundary kernels by their inner product formula. Integrating the diagonal over a unit interval gives the local trace by Parseval and Tonelli. Its expectation is $u$ by stationarity since each summand integrates to one on the line. This sum and the corresponding integral for $N$ below are measurable without choosing random Blaschke phases.

Define $W_s=|\Im(X(0)\overline{X(s)})|^2$. The distribution kernel of $P_+$ is $\delta_0/2+i\operatorname{pv}(1/t)/(2\pi)$. In $K$ the delta terms cancel and the diagonal singularity is removable. The squared modulus of the kernel of $N$ is therefore
$$
 \frac{|\Im(X(t)\overline{X(s)})|^2}{\pi^2(t-s)^2 U(t)}.
$$
Indeed multiply back by $G$ on every interval avoiding real zeros, then exhaust their complement. The operator $N$ restricted in output to a unit interval is Hilbert–Schmidt by $NN^*\le2E$. Comparing these local traces and using stationarity gives
$$
 2u\ \ge\ \int_{\mathbb R}\frac{\mathbb E[W_s/U(0)]}{\pi^2 s^2}\,ds . \tag{1}
$$
Stationarity and isolated zeros ensure $U(0)>0$ almost surely.

## Which half-plane supplies each sign?

For a stationary family of projections $F$ on the line let $\tau(F)$ be its expected trace localized to $[0,1)$. Write $u_+,u_-$ for the expected upper and lower surplus intensities of $X$. We also obtain
$$
 \tau(\mathbf1_{(0,\infty)}(K))=u_-,\qquad
 \tau(\mathbf1_{(-\infty,0)}(K))=u_+,\qquad
 \min(u_-,u_+)>D/8. \tag{S}
$$

To see the trace comparison directly, a bounded injective covariant map between two projection ranges implies the trace of the first is at most that of the second, with equality for dense image. Use its polar partial isometry $V$, extended by zero off the source. For $I_j$ multiplication by the indicator of $[j,j+1)$, stationarity identifies the expectations of $\sum_j\|I_j V I_0\|_{\rm HS}^2$ and $\sum_j\|I_0 V I_j\|_{\rm HS}^2$ by relabeling $j$ as $-j$. These are the traces of the initial and final projections. The conclusion holds also for covariance up to unit scalar factors, since those cancel in the squared norms. The products used here can be normalized measurably by the canonical Blaschke factors from §10.2 using the [measurable root lists](poles.md). Under translation they change only by unimodular factors beyond translating their arguments. The same is true of $G=X/B_+$. The projections are independent of these phases, with $P_B=P_+-M_B P_+M_{\bar B}$.

Apply the comparison to $M_G$ on $\operatorname{ran}E$ with dense image in $\overline{\operatorname{ran} K}$. The sum of the two sign traces is $u$. On the positive spectral space of $K$, the map $P_{B_-} M_{\bar G}$ is injective since its squared norm on $f$ dominates $\langle Kf,f\rangle$. The positive trace is therefore at most $u_-$ by the model space diagonal. The analogous negative trace is at most $u_+$. Their sum gives both equalities.

For strictness, $K$ has no eigenvalue $2$ or $-2$. Indeed an eigenvector $Y$ for either would lie in the band with $\|XY\|^2=\|\bar X Y\|^2=2\|Y\|^2$. Equality in the difference of the two projected squared norms defining $\langle KY,Y\rangle$ would require one of $XY,\bar X Y$ to have nonnegative spectrum. This is impossible by [Ransford, Theorem 1.1](https://arxiv.org/pdf/2011.05420v1#page=1), the Titchmarsh convolution theorem. To match its integrability assumption first convolve $\widehat X$ or $\widehat{\bar X}$ with a smooth approximate identity supported on $[-\epsilon,\epsilon]$. The resulting compactly supported smooth function has lower endpoint tending to $-1/2$ by distributional convergence and support inclusion. Also $\widehat Y$ is integrable by its band limit, with lower endpoint strictly less than $1/2$ for nonzero $Y$. The convolution has lower endpoint tending to the strictly negative sum. But it is also the smoothed transform of the product, which under nonnegative support would have lower endpoint at least $-\epsilon$.

Finally $\tau(K)=0$ and $\tau(K^2)=D$ by the [preprint's calculation at the constant vector](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L492-L507), using the same direct integral transfer as for the spectral projections. Here the trace extends linearly on bounded operators compressed to the band, whose projection has trace one. Since $\|K\|\le2$, the two positive parts of $K$ and $-K$ have common trace $\tau(|K|)/2\ge D/4>0$. Each is strictly less in trace than twice its support projection by the absence of endpoint eigenvalues. This proves (S).

## The gain at larger separations

Write $\phi(s)=\int e(sx)d\mu(x)$, which is real and even. The fourth and sixth moment laws give
$$
 \mathbb E W_s=(1-\phi(s)^2)/2,\qquad
 \mathbb E[U(0)W_s]=2\mathbb E W_s.
$$
Indeed the sixth-order subtraction vanishes because replacing $X(t)$ by $\phi(y+t)$ makes the imaginary part zero. For the Gaussian pair write $X(s)=\phi(s)X(0)+\sqrt{1-\phi(s)^2}\,Z$ with independent standard proper complex $Z$. The conditional expected $W_s$ is then $(1-\phi(s)^2)U(0)/2$.

Hence $\Delta_s=\mathbb E[W_s/U(0)]-\mathbb E W_s/2\ge0$ by Cauchy–Schwarz. The second term integrates against $1/(\pi^2 s^2)$ to $D/2$ by the cosine integral. We can retain any weight $0\le\chi(s)\le 1/(\pi^2 s^2)$ on $\Delta_s$. For even integrable $\chi$ let
$$
 h=\widehat\chi,\quad H=h(0),\quad a=\int hq,\quad b=\int h^2 q .
$$
Put $Z_0=X(0)^2/U(0)$ and $Y=\int\chi(s) X(s)^2\,ds$. The fourth moment law gives $\mathbb E|Y|^2=2b$ and $\mathbb E[Y\overline{X(0)^2}]=2a$. The orthogonal component $Z_0-X(0)^2/2$ has squared norm $1/2$, so
$$
 \Re\mathbb E[\bar Z_0Y]\le a+\sqrt{b-a^2}
$$
by testing this component against $Y-a X(0)^2$. Since $W_s/U(0)=(U(s)-\Re(\bar Z_0 X(s)^2))/2$, (1) yields
$$
 u\ge D/4+\tfrac12\int\chi(s)\Delta_s\,ds
 \ge D/4+\frac{H-a-2\sqrt{b-a^2}}{8}. \tag{2}
$$

## Exact certificate

Choose $z=\cos^2(\pi s/24)$ and $\chi(s)=(1-48z^{63}+47z^{64})/(\pi^2s^2)$. The numerator is between zero and one by monotonicity on $[0,1]$, and vanishes quadratically in $s$ at zero. Expanding the cosine powers gives
$$
 c_j=192\binom{126}{63+j}-47\binom{128}{64+j},\qquad
 h(x)=\frac4{4^{64}}\sum_{j=1}^{64} c_j(j/24-|x|)_+ .
$$
Here out-of-range binomial coefficients are zero. This uses the transform of $\sin^2(\pi d s)/(\pi^2 s^2)$, the tent $(d-|x|)_+$.

Use the [earlier certificate and external lower energy bound](packing-r4.md) with the same $n=65536$ weights. Its continuous step autocorrelation $q_0$ satisfies $\|q-q_0\|_2<r=0.00163$. Let $a_0,b_0$ be expectations of $h,h^2$ for differences of two independent cell centers with those weights. For the Lipschitz constant $L$ of $h$ and $M=0.074>\|h\|_2$,
$$
 |a-a_0|\le L/n+rM,\qquad
 |b-b_0|\le 2HL/n+rHM .
$$
Indeed moving both inputs to their centers changes a difference by at most $1/n$. For the continuous error apply Cauchy–Schwarz using $|h|\le H$. Exact knot arithmetic gives $\sqrt{b-a^2}<0.06786$, the gain in (2) exceeds $0.00839$, and retaining the earlier unrounded lower bound on $D$ gives $u>0.1092$.

Run `python3 -B unique-sums/tests/bridge_r6.py` and `python3 -B unique-sums/tests/poles.py`. The first checks the rational certificate, including that dropping the gain misses the endpoint. The second retains the periodic controls. In the three-tone control $X$ has one unmatched lower half-plane zero per period and $C$ is a single model projection. Indeed the commutator on every two-frequency block is $2/\sqrt5$ times the all-ones matrix. There is one positive direction, giving trace $1/2$ for the positive spectral projection as predicted by (S). Conjugation reverses the sign and swaps the two half-planes. The script verifies these entries directly in $\mathbb Q(\sqrt5)$. Its different moments preclude using (2). For example $\mathbb E U=8/5$. The two-tone control has $X=\bar X$, $K=0$ and no unmatched zeros. The analysis of the equality process is a written argument.

## A further test without choosing a lag weight

One can retain the positivity of the whole quadratic form in place of separate $\Delta_s$. This gives a possible next calculation with a single deterministic operator. Let $\mathcal V$ be the real Hilbert space of $f\in L^2(\mu)$ with $f(-x)=\overline{f(x)}$ and $\int f\,d\mu=0$. Let $P_0$ remove the constant and put
$$
 T=P_0\big[-2|x-y|\big]P_0
$$
on this space, with the bracket denoting the integral kernel against $\mu$. For every positive trace-class $0\le A\le T$,
$$
 u\ge D/4+\big(\tfrac12\operatorname{Tr}A-\|A\|_{\rm HS}\big)/4. \tag{3}
$$

Indeed let $X_f$ be the linear observation with mask $f$, so $X_{e(s\cdot)}=X(s)$. Real combinations of these exponentials are dense in the reflection-symmetric space by Fourier uniqueness, and the moment formulas extend by the Gaussian upper bound on sixth moments of linear observations. For real combinations the subtracted major term again vanishes in $U(0)|\Im(X(0)\overline{X_f})|^2$ since each shifted $\phi$ is real. The same Cauchy argument therefore shows
$$
 \Delta(f)=\mathbb E[(1/U(0)-1/2)|\Im(X(0)\overline{X_f})|^2]
 =\tfrac12\langle (I/2-B)f,f\rangle\ge0,
 \quad \langle Bf,g\rangle=\Re\mathbb E[\bar Z_0 X_f X_g].
$$
For the equality use $\mathbb E[X_f\overline{X(0)}]=0$. In any real orthonormal basis of $\mathcal V$ the products $X_i X_j$ for $i<j$ and $X_i^2/\sqrt2$ form a complex orthonormal family by the fourth moment identity. All are orthogonal to $X(0)^2$, so Bessel applied to $Z_0-X(0)^2/2$ gives $\|B\|_{\rm HS}^2\le 2(1/2)=1$.

Now $f_s=P_0 e(s\cdot)$ has $\Delta(f_s)=\Delta_s$, and integrating $f_s\otimes f_s$ against $ds/(\pi^2s^2)$ gives $T$ by the cosine integral after subtracting the constant kernel. The integral converges in trace norm since $\|f_s\|=O(\min(|s|,1))$. Thus (1) gives the gain $\operatorname{Tr}((I/2-B)T)/4$ over $D/4$. Replacing $T$ by $A$ and applying Hilbert–Schmidt Cauchy proves (3). Spectrally clipping $T$ to $\min(T,cI)$ would give a one-parameter numerical test. No such approximation enters the certificate above.
