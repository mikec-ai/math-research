# A periodic mixture inside the pole interval

15 December 2026 · Provisional control for [Erdős 241](README.md) · [Exact arithmetic](tests/periodic_r6.py)

Take the centered minimizing law $f$ on $I=[-1/2,1/2]$, $q=f*f$, $r=q*f$, $\kappa=\int q^2$. Use the plateau $r=\kappa$ on $I$ from the [peak analysis](peak.md). Define
$$
 D=\int |x|q(x)\,dx,\qquad v=\int x^2\,df(x),\qquad
 a=2-2\|r\|_2^2/\kappa.
$$

There exists a stationary complex process obtained by mixing **seven periodic signals**, each having exact spectral endpoints $\pm1/2$, with $|X|<2$ and $(|X|^2-2)X$ supported in frequency strictly outside $I$. Write $U=|X|^2$. The expected zero and pole counts per unit horizontal length satisfy

$$
 0.820<b<0.825,\qquad 0.762<\text{real zero intensity}<0.775,\qquad
 0.175<p=u=1-b<0.180 .
$$

Here $b$ counts poles of the positive residual divided by $X$, $p$ is the averaged spectral atom at 2, and $u$ counts unmatched zeros as in [the pole identity](poles.md). This control meets all the following **exact aggregate** requirements from the [December equality law](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L413-L447) and its [operator calculation](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L492-L517).

| Test | Value |
|---|---|
| One-site moments $\mathbb E U,\mathbb E U^2,\mathbb E U^3$ | $1,2,4+a$ |
| Second spectral moments of $X,U$ | $v,2v$ |
| Absolute first spectral moment of $U$ | $D$ |
| $\int_I\|K_\lambda 1\|^2\,d\lambda$ in the preprint's notation | $D$ |
| First three moments of the averaged compression measure | $1,2-D,4-4D+a$ |

The test on individual paths fails. Every signal has time-average energy separated from one by more than $0.009$. The [shifted fourth moments](spectrum-r5.md) force this average to equal one almost surely. There is also a two-site failure at lag 168. All squared moduli have period 168, giving covariance 1 there, whereas the profile requires $|\widehat f(168)|^2<1$ by atomlessness. This leaves the existence of an equality process and H2 open. It shows how much a method using only these aggregate tests can miss.

## Why the two cubic tests coincide

The [spectral certificate](packing-r4.md) uses $2-2D-2L/\kappa$ where $L$ is the trace of the cube of the operator with kernel $q(x-y)$ on $I$. In fact
$$
 L=\|r\|_2^2-\kappa D .
$$
This follows directly from the plateau. Put $h=q*q$. Three points having cyclic differences $x,y,-x-y$ fit in $I$ for a translation length $1-(|x|+|y|+|x+y|)/2$ on the support of the integrand. Hence $L=\|r\|_2^2-\tfrac32\int |x|q(x)h(x)\,dx$. Here $\int q h=(q*q*q)(0)=\|r\|_2^2$ by symmetry. We prove the weighted integral equals $2\kappa D/3$.

Write $F(t)=\int e(tx)\,df(x)$, $S(t)=\int_I e(tx)\,dx$, $e(t)=\exp(2\pi i t)$, $W=F^2$ and $P$ for positive frequencies. The spectrum of $H=F^3-\kappa S$ is exterior by the plateau. Thus $J=(PH)F=P(W^2-\kappa SF)$ and $(PH)F'=P((W^2)'/4-\kappa SF')$. The products have no atom at zero. These projections and integrations by parts are valid in $L^2$ since $W,S,H$ have square-integrable compact spectra, $F,F'$ are bounded and the product spectra follow by convolution with finite measures. Integrating
$$
 W'J=\tfrac12 W(PW^2)'-2\kappa W P(SF')
$$
by parts gives
$$
 \tfrac32\int W(PW^2)'=\kappa\int W P(S'F+3SF').
$$
Divide by $2\pi i$. The left side becomes $\tfrac32\int_{x>0} x q(x)h(x)\,dx$. The right side becomes
$$
 \kappa\int_{x>0}q(x)\int_{x-c\in I}(x+2c)\,df(c)\,dx .
$$
Dropping the inner restriction leaves this integral unchanged. Indeed $x-c<-1/2$ is impossible. For $x-c>1/2$ write $x=b_1+b_2$, $c=-b_3$ with independent $f$ samples. The condition $\sum b_i>1/2$ already implies $x>0$, and the integral of $b_1+b_2-2b_3$ vanishes there by permutation symmetry. The unrestricted right side is $\kappa D/2$, as required.

The uniform law gives a negative control for the plateau argument. It has $q(x)=1-x$ and $h(x)=2/3-x^2+x^3/2$ on $[0,1]$ by convolution. Thus $\int |x|qh=7/45$ whereas $2\kappa D/3=4/27$ for its own energy and distance. The script also checks the exact spline integrals against this law on three grids.

For the periodic processes below, averaging the cut in the compression yields moments
$$
 \mathbb E U,\quad \mathbb E U^2-\mathbb E U\Lambda U,\quad
 \mathbb E U^3-\tfrac32\mathbb E U\Lambda(U^2),
$$
where $\Lambda$ multiplies a frequency by its absolute value. Expand the finite Fourier series, using the same translation length for each triple of frequencies summing to zero. By [the global projection calculation](process-r4.md#a-global-check-on-the-error), $\mathbb E U\Lambda(U^2)=\tfrac83\mathbb E U\Lambda U$. That calculation needs only the gap here. Indeed $J=P(U^2-2U)=R_+\bar X=\bar R_-X$ for the residual split by sign. Projecting $R\bar X'+\bar R X'=(U^2/2-2U)'$ gives $U'J=U(J'/2-(PU)')$, and integration by parts over a period gives the identity. Also $\mathbb E U^2=2\mathbb E U$ by orthogonality. Thus the compression test follows from the first three rows, with exactly the profile's $a$.

## Constructing the signals

Take $n\in\{4,6,7,8\}$, $z=e(t/n)$, $G$ real palindromic of degree $n-1$ with endpoints 1, $B=b_0+b_1z$ real, $A=GB$ and $X=e(-t/2)A(z)$. Use an independent uniform translate modulo $2n$, uniform phase and a fair choice between the signal and its conjugate. This also gives a symmetric spectrum for $X$. Put $U(z)=A(z)A(1/z)$ on the circle. Require
$$
 [(U-2)G]_j=0\qquad(-1\le j\le n),
$$
where the subscript extracts a Laurent coefficient. Reflection reduces these to $-1\le j\le\lfloor(n-1)/2\rfloor$. Multiplication by $B$ gives the required gap through both endpoints.

Write $T=(U_{i-j})_{0\le i,j<n}$. The averaged compression law is the normalized eigenvalue count of $T$ averaged over signals. Indeed on the uniform translation variable the constant mode couples only to frequencies spaced by $1/n$, and varying the cut uniformly puts it at each of the $n$ positions equally often. Extra random parameters can be kept fixed because the shift acts by translation. On this larger probability space the closed subspace of path observables reduces shifts and multiplication by $U$, so the same calculation applies on path space. For $K_\lambda$ the corresponding matrix entries are
$$
 \sum_{j=0}^{\min(i,l)}
 (A_{i-j}A_{l-j}-A_{n-i+j}A_{n-l+j})
 =(b_0^2-b_1^2)G_iG_l .
$$
Indeed the positive cut after the first multiplication retains precisely the intermediate indices $j\ge0$ when the lowest shifted band frequency is $-1/2+\epsilon$, $0<\epsilon<1/n$. The sum telescopes by reflection of $G$. Conjugating the signal reverses $A$ and changes the sign. Thus the fourth row of the table uses $(b_0^2-b_1^2)^2\|G\|_2^4/n$ with the coefficient norm.

The gap gives $(T-2)G=0$. The leading principal minor of size $n-1$ of $T-2$ is nonsingular for every chosen solution, so $G$ spans the full kernel of $T-2$. In particular the atom is $1/n$. Split $(U-2)G$ into its high and low Laurent parts. The high part cannot vanish at a root $w$ of $G$. Otherwise the low part vanishes there too, and division of both by $z-w$ preserves the high starting exponent and lowers the low ending exponent by one ($w\ne0$). This would give another kernel vector $G/(z-w)$. Consequently the poles correspond exactly to the roots of $G$ with multiplicity. Reflection matches the roots of $G$ under $z\mapsto1/\bar z$ while $B$ adds one unmatched root since $b_0b_1\ne0$ and $|b_0|\ne|b_1|$. Each root occurs once per horizontal length $n$.

## Exact verification

Run `python3 -B unique-sums/tests/periodic_r6.py`. The [script](tests/periodic_r6.py) specifies the seven solutions by rational seeds, two rational Newton corrections rounded to 40 decimal places and a certified radius $\rho=10^{-23}$ in maximum norm. Here are details of the bounds used.

* For the gap equations $E$, use the map $x\mapsto x-JE(x)$ with $J$ the inverse Jacobian at the corrected center. The center moves less than $\rho/2$. In the box the coefficient $\ell^1$ norms of $G,B$ and of their derivatives in any unit direction are bounded by $32,2$ respectively. The Hessian norm of $E$ is at most $20\cdot32^3\cdot2^2$ by differentiating the five factors, since the lower term is linear. The map contracts by a factor below $1/2$, giving an exact root.
* The coefficient error in $U$ is at most $4\cdot64^2\rho$ in $\ell^1$. Multiplication by the inverse minor has norm times this error below one. For the amplitude bound, view $U$ as a cosine polynomial in $x=\cos(2\pi t/n)$. The center values at $j/128$ on $[-1,1]$ are below 3 and the derivative bound is 100 by $|T_k'(x)|\le k^2$ for Chebyshev polynomials. The mesh error and coefficient error leave $U<4$.
* For the real zeros, set $d=n-1$ and expand $(1-it)^dG((1+it)/(1-it))$ as a real polynomial in $t^2$. Its degree is $\lfloor d/2\rfloor$, leaving $d\bmod 2$ roots at $-1$ on the circle. The coefficient signs and signs at the script's nonnegative probes are stable by the binomial expansion. Descartes' upper bound equals the number of probe sign changes. Each positive root contributes two real zeros per length $n$. The counts in seed order are $5,7,6,3,2,5,7$.
* Use columns consisting of 1, mean energy, absolute first spectral moment of $U$, mean of $U^3-4U$, the $K$ statistic and the two second spectral moments. Each entry has error below $10^{-11}$ by the product rule, bounded by $(6\cdot64^6+16\cdot64^2)\rho$. The center matrix has inverse of maximum row sum below 400. The script solves for mixture weights with right side $(1,1,D,a,D,v,2v)$ at all eight corners of
$$
 [.4032,.4048]\times[.427,.433]\times[.12379,.1245]
$$
in $(D,a,v)$. Each center weight exceeds $.037$ and the weights sum to one. The perturbation after applying the inverse has norm below $10^{-7}$, giving weight errors below $2\cdot10^{-7}$ by the geometric series. This preserves the claimed count intervals. Affinity covers the box.

### Enclosing the profile

Use the [R4 first variation and external lower bound](packing-r4.md) with the symmetrized step witness $f_0$ on $N=65536$ cells. Set $q_0=f_0*f_0$, $h_0=q_0*q_0$. The script checks $\|q_0\|_2^2<.57463960+\eta^2$, $\eta=.00163$, giving $\|q-q_0\|_2<\eta$. The $D,v$ errors are at most $\eta/\sqrt6,\eta\sqrt{2/45}$ by subtracting the means of $|x|,x^2/2$ on $[-1,1]$. For $a$, expand the triple convolution at zero. Its error is bounded by
$$
 3\eta\|h_0-.42\|_{L^2[-1,1]}+3\eta^2+2\eta^3
$$
by Cauchy–Schwarz and Young, using $\|q-q_0\|_1\le\sqrt2\eta$.

For the exact integrations let $c$ denote the discrete autocorrelation of the probability cell masses and $C=c*c$, indexed about zero. Then $q_0=N\sum c_j B_1(Nx-j)$ and $h_0=N\sum C_j B_3(Nx-j)$ with $B_k$ the $(k+1)$-fold convolution of the unit centered interval indicator. The hats give the first two weighted moments directly. At zero the triple convolution uses $B_5$ with knot values $(1,26,66,26,1)/120$ by repeated integration. Integer translates of $B_3$ form a nonnegative partition of unity, so Jensen bounds the squared norm in the display by $N^{-1}\sum_{|j|\le N+1}(NC_j-.42)^2<.14^2$. These bounds put the actual profile inside the certified box. The analytic identities are written arguments and the script verifies the finite inequalities.

## A sharper profile check

The same script gives the narrower enclosures
$$
 .40369<D<.40439,\qquad .4287<a<.4317,\qquad
 (1-2\gamma D+\gamma^2a)/2<.31055\quad(\gamma=.94).
$$
The last bound applies to the entire averaged mass on $[2,4]$ by the [cubic majorant](packing-r4.md). It is a test using the aggregate moments only.

To see the extra accuracy put $\Delta=q-q_0$, $e_0=\int q_0^2$, $d_0=\int |x|q_0$. By the first variation $\langle q,q_0\rangle\ge\kappa$ and by Cauchy–Schwarz $\langle q,q_0\rangle\le e_0$, hence $|\langle\Delta,q_0\rangle|\le e_0-\kappa<\eta^2$. With $t=9/7$, test $\Delta$ against $|x|-1/2+t(q_0-1/2)$ on $[-1,1]$. This gives
$$
 |D-d_0|\le t\eta^2+\eta\sqrt{1/6+2t(d_0-1/2)+t^2(e_0-1/2)}<.000344.
$$

For the cubic term use $l(x)=.585-.33|x|$. The Jensen check above with $.42$ replaced by $l(j/N)$ gives error in norm below $.0119$ relative to the spline approximation $\sum_j l(j/N)B_3(Nx-j)$. Its difference from $l$ is at most $.66/N$ pointwise by the support of $B_3$ and the Lipschitz bound. Thus $\|h_0-l\|_{L^2[-1,1]}<.012$. Writing $u=D-d_0$, the expansion yields
$$
 \left|\|r\|_2^2-(q_0*q_0*q_0)(0)+3\cdot.33u\right|
 \le 3\eta\cdot.012+3\eta^2+2\eta^3 .
$$
Use the lower and upper endpoints for $\kappa$ and keep the same $u$ throughout. The resulting affine bounds need checking only at $u=\pm.000344$.
