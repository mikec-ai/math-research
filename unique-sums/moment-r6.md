# How high must the equality process climb?

15 December 2026 · Conditional on the [December preprint's moment law](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L130-L143) · Provisional

Write $U=|X(0)|^2$. The one-site moments admit a law supported in $[0,9/4]$. **Two sites at distance $1/10000$ already preclude a squared cap of $2.26$.** Using a derivative and the preprint’s actual bound $|X|\le 2$ gives

$$
\boxed{\Pr(U>9/4)>0.00062,\qquad \Pr(U>2.26)>0.000018.}
$$

There is also a barrier to this method. Even if we replace the preprint's cap 4 on squared modulus by $8/3$, the full moment functional passes **all degree-six sums of squares with products of these caps** on any number of sites at any spacing. This includes derivative observations inside the squares. Thus the method cannot contradict saturation with the available cap. We do not prove existence of a process, nor rule out a separator outside this cone.

The [preprint's final sections](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L548-L562) give actual realizability at widely separated sites and exploratory nearby-pair fits. Here the positivity statement concerns a specified algebraic class, including arbitrarily close sites. The derivative witness gives an obstruction at a smaller hypothetical cap.

## 1. What the sixth moment subtracts

Let $\mu$ be the centered minimizing law on $I=[-1/2,1/2]$, $\phi=\widehat\mu$, $q=\mu*\mu$, $r=q*\mu$, $h=q*q$, $\beta=\int q^2$ and $v=\int x^2\,d\mu(x)$. Use $r\le\beta$ from the preprint. Give the process a uniform independent global phase, so all unbalanced moments vanish. For a frequency mask $f$ write $Z_f$ for the corresponding linear observation, with $X(t)=Z_{e(t\cdot)}$, $e(s)=\exp(2\pi i s)$. Use $\|f\|=\|f\|_{L^2(\mu)}$.

Write $\mathcal L$ for the prescribed moments. Through total degree six, start with the circular complex Gaussian moments of covariance $\langle f,g\rangle$. At degree six subtract $2/\beta$ times the integral over $y$ of the degree-six part evaluated at

$$
Z_f\longmapsto \int e(yx)f(x)\,d\mu(x)
$$

for balanced terms only. This prescription on finite combinations of translates extends to $L^2(\mu)$ masks. Indeed the cubic substitution is the Fourier transform of a pushforward of $F\,d\mu^3$ under a signed sum $S$ of three coordinates. Conjugates use negative signs. By conditional Cauchy and Plancherel its squared norm is

$$
\int r(s)^2 |\mathbb E[F\mid S=s]|^2\,ds \le \beta\|F\|^2.
$$

Here every sign pattern gives density $r$ by symmetry. This bound and polarization give continuity. Exponentials span a dense subspace by Fourier uniqueness. In particular derivative masks can be reached by difference quotients. For any realizing process the corresponding linear observations converge in $L^6$ by the Gaussian upper bound on single sixth moments.

## 2. A derivative witness

Take $W=|Z_{x/\sqrt v}|^2=|X'(0)|^2/(4\pi^2v)$. The Gaussian observations for $U,W$ are independent standard complex normals before squaring. Set $g=\phi'/(2\pi\sqrt v)$ and define

$$
(A,B,C)=\frac1\beta\int_{\mathbb R} (\phi^6,\phi^4g^2,\phi^2g^4).
$$

For $P=a+(U-1)-t(W-1)$ the substitution above gives

$$
\mathcal L(P^2)=a^2+1+t^2,\qquad
\mathcal L(UP^2)=a^2+2a+3-2A+4t B+t^2(1-2C).
$$

The [rational check](tests/moment_r6.py) gives
$0.781<A<0.78881$, $B>0.14695$, $C<0.34017$.
With $a=4/5$ and $t=3/20$ it follows that
$\mathcal L((U-2.26)P^2)>0$. In contrast $\mathcal L(U^3)=6-2A\in(4,4.45)$. On $[0,9/4]$ the two laws

$$
\tfrac12(\delta_0+\delta_2),\qquad
\tfrac{25}{41}\delta_{1/5}+\tfrac{16}{41}\delta_{9/4}
$$

have first two moments $1,2$ and third moments $4,4.45$. A mixture with uniform phase realizes the full one-site law through degree six.

**Explicit nearby sites.** Take $0<\delta\le1/10000$, project $(e(\delta x)-1)/(2\pi i\delta)$ off the constant mask, and normalize it to a unit mask $w$. This only uses sites $0,\delta$. Taylor's bound before projection gives pointwise error at most $\pi\delta x^2\le(\pi\delta/2)|x|$ relative to the target function $x$. Projection is contractive and normalization costs at most twice the relative norm error. Hence $\epsilon=\|w-x/\sqrt v\|\le\pi\delta$. With $W=|Z_w|^2$ the Gaussian calculation stays unchanged. The new $B,C$ are squared norms of cubic substitutions divided by $\beta$, using respectively one or two slots of $w$ and constant masks in the other slots. By Section 1 all such normalized norms are at most one, so the change in $B$ is at most $2\epsilon$, and in $C$ at most $4\epsilon$ by telescoping. The witness retains positive margin even after subtracting $(8t+8t^2)\epsilon$. Thus the two-site obstruction applies throughout this range of separations.

**Tail size under the actual cap.** To use $U\le4$ at every site, expand on $I$
$$
x=\frac4{\pi^2}\sum_{j\ge0}\frac{(-1)^j\sin((2j+1)\pi x)}{(2j+1)^2}.
$$
This is the absolutely convergent Fourier series of the odd triangular wave obtained by even reflection at $1/2$ and period two, by direct integration. Its coefficient magnitudes sum to $1/2$ by evaluation at $1/2$. Each sine observation is a difference of two translates divided by $2i$, bounded by 2. Hence $|Z_x|\le1$ and $W\le1/v$. On $U>m$ for $m=9/4$ or $2.26$ we get $0<P=U-1/20-3W/20\le3.95$. Consequently
$$
\Pr(U>m)\ge\frac{\mathcal L((U-m)P^2)}{(4-m)\,3.95^2}.
$$
This proves the displayed bounds. The same lower bounds hold for the liminf of the relative circle measure where the finite normalized squared sum exceeds $m$ along any saturating sequence in the preprint. Indeed take a subsequence realizing the liminf, then a convergent subsequence as in the [stationary reduction](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L413-L417) and use the open-set inequality.

### Certifying the integrals

By Plancherel and $|g|\le1$,
$$
A=\beta^{-1}\int qh,\quad
B=(8v\beta)^{-1}\int x^2 q(x)h(x)\,dx,\quad
C\le (4v\beta)^{-1}\int x^2 q(x)^2\,dx.
$$
For $B$, pair the derivatives of $\phi^2$ and $\phi^4$ and divide by $(2\pi)^2$. For $C$ use $\phi^2g^2$ in place of $\phi^2g^4$.

Use the [R4 certificate](packing-r4.md) with the same step witness and external lower endpoint. Its autocorrelation $q_0$ is piecewise linear and $\|q-q_0\|_2<\rho=0.00163$, $0.57463960<\beta<0.574643=H$, $\|q_0\|_2^2<H$. Pair the difference against $(x^2-1/3)/2$ on $[-1,1]$ as in the [boundary calculation](boundary-r5.md) to get $0.1237<v<0.1245$. Bounding $x^2$ by its maximum on each fine interval in the integral of $x^2 q_0^2$ gives $\|x q_0\|_2+\rho<0.311$.

Average $q_0$ on cells of width $1/k$, $k=4096$, to obtain $q_1$. Bound $\|q_0-q_1\|_1$ by $\eta$ using trapezoids on the absolute difference on each fine interval. Replacing all three factors of $q$ by $q_1$ in either numerator $\int qh$ or $\int x^2qh$ costs at most

$$
3H(0.708\rho+\eta/2).
$$

Indeed replace one factor at a time. The other two convolved, with at most one weight $x^2$ on its support, give a function in $[0,H]$ on $[-1,1]$ by Cauchy, including when the weight is on the replaced coordinate. Subtract $H/2$ as errors have zero integral. Use $\sqrt2/2<0.708$. The convolution $q_1*q_1$ is linear between knots with values $k$ times the discrete autocorrelations of the cell masses. On cell $i$ interpolate with weights $1-u,u$, $0\le u\le1$. Integrating $(i+u)^2$ times these gives $(6i^2+4i+1)/12$ and $(6i^2+8i+3)/12$. The script performs these integrations with integers and fractions.

## 3. Positivity at squared cap $8/3$

For $M=8/3$ and site masks $f_j=e(t_j\cdot)$, we claim

$$
\mathcal L\left(|P|^2\prod_{j=1}^m(M-|Z_{f_j}|^2)\right)\ge0,
\qquad \deg P+m\le3.
$$

The polynomial $P$ can use arbitrary linear observations and conjugates. In fact the cases $m=0,2,3$ allow arbitrary unit masks in the caps. The case $m=1$ below uses the value of $A$ at a site. Larger caps follow by expansion. At the original cap 4 even the single cap works for every unit mask.

Decompose $P$ by phase charge, the number of unbarred variables minus the number of barred ones. Cross terms between distinct charges vanish. Conjugation exchanges opposite charges.

**No cap.** Only cubic parts can lose mass. For three unbarred factors symmetrize their tensor $F$. The Gaussian square has expectation $6\|F\|^2$ by pairings. For two unbarred and one barred factor symmetrize the first two coordinates. After subtracting its linear Gaussian projection the cubic has squared norm $2\|F\|^2$ by the two pairings without internal matches. Any remaining linear part adds a nonnegative square. In both cases the loss is at most $2\|F\|^2$ by Section 1.

**One cap.** Translate its site to zero. Charge one is immediate from the Gaussian fourth moments. For charge zero write $P=a+W_F$ where $W_F$ is a centered Gaussian quadratic form with tensor $F$ on two coordinates (one conjugated). For charge two use a symmetric holomorphic quadratic with tensor $F$ divided by $\sqrt2$, and set $a=0$. In both cases take $\|F\|=1$ by scaling, omitting the trivial constant case. Put $c=|\langle F,1\otimes1\rangle|$, $s=\sqrt{1-c^2}$. Under the Gaussian law

$$
\mathbb E_G |P|^2=|a|^2+1,\qquad
\mathbb E_G U|P|^2\le |a|^2+2|a|c+2+c^2.
$$

Indeed pairing adds to the unit quadratic norm the squared norms of the two contractions of $F$ with the constant mask. Their sum is at most $1+c^2$ by resolving each coordinate along the constant and its orthogonal complement.

Let $T$ be the cubic substitution divided by $\sqrt\beta$ with one input fixed at that site. It is a contraction and $\|T(1\otimes1)\|^2=A$. Thus

$$
\|TF\|\ge (\sqrt A\,c-\sqrt{1-A}\,s)_+.
$$

To see this test against $T(1\otimes1)/\sqrt A$. Its adjoint image has norm at most one and constant coordinate $\sqrt A$. The loss in $\mathcal L(U|P|^2)$ is $\lambda\|TF\|^2$, with $\lambda=2,1$ for the two charges respectively. Completing the square in $a$ leaves the sufficient inequality

$$
d-\gamma c^2+\lambda(\sqrt A\,c-\sqrt{1-A}\,s)_+^2\ge0,
\qquad d=M-2=2/3,
$$

with $\gamma=1+1/(M-1)=8/5$ or $1$ respectively. Use $A\ge7/9$. If the positive part vanishes then $c^2\le1-A$. Otherwise the binary quadratic has positive $s^2$ coefficient and determinant $d(d-\gamma)+\lambda(d-\gamma+\gamma A)\ge0$. At $M=4$ the Gaussian bound alone suffices for every unit mask.

**Two caps.** For a linear observation of unit mask $w$ take unit cap masks $u,v$ phased to have inner product $z\in[0,1]$. Put $y=M-1$. In the Gaussian expectation the constant term is $y^2+z^2$ and the remaining term is the negative of the quadratic form on $(\langle w,u\rangle,\langle w,v\rangle)$ with diagonal $y$ and off-diagonal $-z$, by the six pairings. Its magnitude is at most
$\max((y-z)(1+z),(y+z)(1-z))=(y-z)(1+z)$
by diagonalizing in the sum and difference directions. The sixth-order loss is at most $1+z^2$ by Section 1 applied to $F=(u\otimes v+v\otimes u)\otimes w/2$. This leaves

$$
y^2-1-(y-z)(1+z)=(z-1/3)^2.
$$

A constant test just gives $y^2+z^2$.

**Three caps.** The correction now adds a nonnegative term. With cyclic inner products $x,y,z$ the Gaussian answer is
$(M-1)^3+(M-1)(|x|^2+|y|^2+|z|^2)-2\Re(xyz)>0$
by $2|xyz|\le |x|^2+|y|^2$. This completes the claim.

Run `python3 -B unique-sums/tests/moment_r6.py` from the repository root. The replay checks the rational inequalities. The moment reductions and positivity proof are written arguments. To push this particular cap test to a contradiction one would need more than the stated degree-six cone, or an independent upper cap below the derivative witness.
