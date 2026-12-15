# A forced coefficient in a Fourier test on actual differences

15 December 2026 · Provisional, conditional on the cited equality-process reduction · [Erdős 241](README.md)

Let $A\subset[0,N]\cap\mathbb Z$ have unique unordered triple sums including repetitions. Write $n=|A|$, $D=(A-A)\setminus\{0\}$ and $Q(t)=\#\{(a,b,c,d)\in A^4:a+b-c-d=t\}$. Let $\kappa$ denote the minimum fourth-power Fourier energy of a probability law on a unit interval, in the [convention used here](sources241.md). Suppose $N\to\infty$ with $n^3/N\to 2/\kappa$. Fix a nonzero real even smooth function $w$ supported on $1/2\le |x|\le1$. For $0<d<1/4$ and real $b$ put

$$
G_{N,d,b}(\theta)=
\frac1{n^2}\sum_{t\in\mathbb Z} w\left(\frac{t}{dN}\right)
\left[Q(t)-n(2+b|t|/N)\mathbf1_D(t)\right] e(t\theta),
\qquad e(x)=e^{2\pi i x}.
$$

With $L=\log(2/d)$ and normalized Lebesgue norms on the circle, the following estimates are necessary for saturation.

$$
\limsup_{N\to\infty}\|G_{N,d,1}\|_1\ll_w d^{5/2} L^{3/2},
\qquad
\liminf_{N\to\infty}\|G_{N,d,b}\|_1\gg_w |b-1| d^2 L
\quad (b\ne1).
$$

The lower bound holds for each fixed $b\ne1$ once $d$ is sufficiently small depending on $b,w$. The order of limits matters. On $D$, $Q(t)=4n-4$ by cancellation, so the first bound tests cancellation in Fourier space between the actual differences and all the other shifts. For example, subtracting just $2n$ on $D$ fails to give the first estimate under the very same saturation assumption.

The same separation holds for the Fourier sum of the [slack outside the differences](#an-equivalent-test-off-the-differences) under the displacement bound versus the constant cap $2n$. I have no lower bound contradicting the first estimate, hence no improvement to the leading constant.

## Input and new step

Use the [13 December preprint, stationary-process reduction](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L413-L447) and its [upper half-plane identity](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L460-L484). The preprint estimates the size of a product of two analytic factors. Here we control the derivative of **one factor times the other** using the smallness of the product on a disk. This extracts the first-order term, with a smaller error, in a low-frequency approximation of the quartic observable. The input preprint is unrefereed. Translating $[0,N]$ to $[1,N+1]$ changes the scale by $1+o(1)$ and leaves all difference counts unchanged.

In the notation of that reduction, $X$ is a subsequential stationary process, $|X|\le2$, with $U=|X|^2$, $V=U^2-2U$ and $P$ the strictly positive frequency projection. Write $\Lambda$ for the multiplier $|\xi|$ in frequency $\xi$, and $\sigma_F$ for the spectral measure of a stationary square-integrable field $F$. We prove

$$
\sigma_{V-\Lambda U}([-d,d])\ll d^5 L^3. \tag{1}
$$

The spectral measure of $U$ is $\delta_0+q(\xi)\,d\xi$, with $q=\mu*\mu$ for the centered minimizing law. The process $V$ has no zero-frequency component by the cited projection argument. In particular (1) says that $V-\Lambda U$ has a stationary second primitive in $L^2$, since $|\xi|^{-4}$ is integrable against its spectral measure by dyadic summation. There is no assumption on eighth moments of the finite sums.

## Analytic product estimate

Suppose $f,g$ are analytic and bounded by one on the unit disk, and $\sup|fg|\le m\le1$. Then

$$
|f'(0)g(0)|\ll m\log(e/m).
$$

Here $e$ in a logarithm denotes Euler's number. If $fg$ vanishes identically the claim follows by analytic continuation. Otherwise choose $1/2<r<1$ avoiding zeros on the boundary of the disk of radius $r$, and factor $f=B h$ there with $B$ the finite Blaschke product for its zeros. On that disk $|h|\le1$, $|hg|\le m$ by the maximum principle and $|B'(0)|\le 1/r$. Since $h$ has no zeros, the half-plane Schwarz lemma for $-\log h$ gives $|h'(0)|\le (2/r)|h(0)|\log(1/|h(0)|)$, also valid for constant $h$. Put $a=|h(0)g(0)|\le m$. Taking $0\log(1/0)=0$, the derivative product is thus bounded by $(m+2a\log(1/a))/r$, which suffices. The logarithm is necessary for this lemma alone. The functions $m^{(1+z)/2},m^{(1-z)/2}$ have product $m$ and derivative product of magnitude $m|\log m|/2$ at zero.

## Applying the estimate

For clarity denote the four bounded analytic factors of the cited identity by $A_0,B_0,C_0,D_0$. They are the upper half-plane extensions of $e(t/2)X$, $e(t/2)\bar X$, $e(-t/2)H_+$ and $e(-t/2)\overline{H_-}$, with $H_\pm$ the positive and negative exterior parts of $(U-2)X$. Their bounds are uniform since the two exterior bands can be separated by smooth multipliers. On the upper half-plane,

$$
J=PV=C_0 B_0=D_0 A_0,\qquad
2\pi i J=C_0 B_0'+D_0 A_0'-J'/2+(PU)' .
$$

For $z=x+iy$, $y\ge2$, the terms involving derivatives of bounded factors are $O(1/y)$ by Cauchy's estimate. The kernel of $(PU)'$ at height $y$ has multiplier $2\pi i\xi\mathbf1_{\xi>0}e^{-2\pi y\xi}$ and $L^1$ norm $O(1/y)$ by explicit inversion. Thus $|J(z)|\ll y^{-1}$. Let $M(z)=\sup_{|v-z|\le y/4}|J(v)|$. Applying the product estimate on this disk after a fixed normalization of the factors and using Cauchy's estimate on $J$ gives, for a fixed sufficiently large $K$,

$$
\left|J(z)-\frac{(PU)'(z)}{2\pi i}\right|
\ll y^{-1} M(z)\log(K/M(z))
\ll y^{-2}\log(2y).
\tag{2}
$$

For the mean-square improvement, $q(\xi)=a^2\log(1/|\xi|)+O(1)$ as $\xi\to0$, with $a>0$ as in the [Paley–Wiener comparison](sources241.md). Indeed the squared transform of the minimizer is $a^2(1+\sin(2\pi|t|))/(2|t|)+O(|t|^{-2})$ for $|t|\ge1$. Inversion of the nonoscillating term gives the logarithm, while the sine term stays bounded by Dirichlet's test near frequency zero. This inversion can be truncated symmetrically and read in $L^2$, so the density assertion suffices almost everywhere.

Consequently $\mathbb E|(PU)'(z)|^2=4\pi^2\int_0^1 \xi^2 e^{-4\pi y\xi}q(\xi)\,d\xi\ll y^{-3}\log(2y)$. By (2) this also bounds $\mathbb E|J(z)|^2$ up to a constant. Submean on disks of radius $y/4$ centered in $|v-z|\le y/4$ bounds $M(z)^2$ by a constant times the average of $|J|^2$ on $|v-z|\le y/2$. Hence $\mathbb E M(z)^2\ll y^{-3}\log(2y)$. Split (2) at $M(z)=y^{-2}$, using monotonicity below that threshold and $\log(K/M)\ll\log(2y)$ above. This yields

$$
\mathbb E\left|J(z)-\frac{(PU)'(z)}{2\pi i}\right|^2
\ll y^{-5}\log^3(2y).
$$

The difference is the positive-frequency Poisson extension of $V-\Lambda U$. Take $y=1/d$, use $e^{-4\pi y\xi}\ge e^{-4\pi}$ for $0<\xi\le d$, and reflect by reality to obtain (1).

## Transfer and the wrong coefficient

Write $w_d$ for the multiplier $w(\xi/d)$. Along a path-limit subsequence as in the cited paper, for fixed $d,b$,

$$
\|G_{N,d,b}\|_1\longrightarrow \mathbb E|w_d(V-b\Lambda U)(0)|.
$$

Indeed the centered finite field at time $s$ is $n^{-1/2}\sum_{a\in A}e(a(\theta+s/N))$ times a unit phase. In its squared modulus the coefficient of $e(t\theta)$ for $t\ne0$ is $\mathbf1_D(t)/n$ times $e(ts/N)$, by pair uniqueness. In its fourth power of the modulus this coefficient is $Q(t)/n^2$ times the same phase. Both $w(\xi/d)$ and $|\xi|w(\xi/d)$ are smooth with compact support, so the filters have Schwartz kernels in $s$. Truncating these kernels permits passage by locally uniform path convergence. The finite sixth moment is at most $6$ by triple matching, so Minkowski gives uniform $L^{3/2}$ control for the quartic observations and vanishing $L^1$ kernel tails. This proves the displayed convergence.

By (1), $\mathbb E|w_d(V-\Lambda U)(0)|\ll_w d^{5/2}L^{3/2}$. On the other hand $\|w_d U\|_\infty\le 4\|\check w\|_1$ uniformly in $d$. Duality gives

$$
4\|\check w\|_1\,\mathbb E|w_d\Lambda U|
\ge \mathbb E[(w_d\Lambda U)\overline{w_d U}]
=\int |w(\xi/d)|^2 |\xi|q(\xi)\,d\xi
\asymp_w d^2 L.
$$

Apply the reverse triangle inequality. The estimates are uniform over all path limits, so subsequence extraction gives both claims.

## An equivalent test off the differences

There is also a version involving the slack in the [finite displacement inequality](README.md). Set $u_t=|t|/N$ and
$$
S_{N,d}(\theta)=
\frac1{n^2}\sum_{t\notin D\cup\{0\}}w(t/(dN))
\left[\frac{4n}{2+u_t}-Q(t)\right]e(t\theta).
$$
For $w\ge0$ these coefficients are nonnegative. Then
$$
\limsup_{N\to\infty}\|S_{N,d}\|_1\ll_w d^{5/2}L^{3/2}.
$$
If instead the displacement cap is replaced by the constant $2n$, the corresponding $\liminf$ is at least a positive constant times $d^2L$ for sufficiently small $d$.

To check this, add $S_{N,d}$ to $G_{N,d,1}$. Besides the full smooth sum of $w(t/(dN))4/(n(2+u_t))$ over the lattice, the coefficient remaining at $t\in D$ is
$$
w(t/(dN))\left[-4/n^2-\frac{u_t^2}{n(2+u_t)}\right].
$$
Here we used $2-u-4/(2+u)=-u^2/(2+u)$. The full sum has $L^1$ norm $O_{w,d}(1/n)$ by Poisson summation and the integrability of the inverse transform of its smooth profile. The first error costs $O_w(1/n)$ by Parseval. For the second error, Parseval and weak convergence of the empirical difference law give limiting $L^2$ norm $O_w(d^2\sqrt{dL})$, since $\int_{-d}^d q\ll dL$. For the constant cap add $G_{N,d,0}$ instead. Only the full smooth sum and the $-4/n^2$ term remain. This proves both statements.

## A global check on the error

The approximation in (1) cannot hold as an exact identity at all frequencies. Set $D_1=\int |\xi|q(\xi)\,d\xi>0$. The same projection identities give

$$
\mathbb E[U\Lambda V]=2D_1/3,\qquad
\mathbb E[V\Lambda V]=4D_1/3.
$$

Indeed, multiplying the unmodulated derivative identity by $U$ gives $U'J=U J'/2-U(PU)'$. Take expectations and integrate by parts by stationarity, first directly and then after multiplication by $U$. This gives $3\mathbb E[U J']/2=\mathbb E[U(PU)']$ and $\mathbb E[U^2 J']=\mathbb E[U^2(PU)']$. Taking imaginary parts divided by $\pi$ yields the two formulas since $U^2=V+2U$. Therefore by the triangle inequality and the support of $U$ in $[-1,1]$,

$$
\int |\xi|\,d\sigma_{V-\Lambda U}(\xi)
\ge (\sqrt{4/3}-1)^2 D_1 .
$$

This check only forces some error away from zero. It leaves the existence of the equality process open.

## Finite checks

Run `python3 -B unique-sums/tests/process_r4.py` from the repository root. Direct enumeration on 177 sets with unique triple sums agrees with the polynomial coefficients and both slack identities above. The indicator substitution fails on 51 controls with a repeated gap of one. The script checks both global identities using a two-frequency field $X=\sqrt{2/3}(e(-t/4)+e(t/4))$ with uniform random translation. Two amplitude changes that break the exterior spectral gap also break the identities. The example tests the projection identities alone and has a different covariance from the required process.
