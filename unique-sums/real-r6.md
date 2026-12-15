# Upper bounds and spacing for real poles

15 December 2026 · Conditional paper argument for [Erdős 241](README.md) · Unrefereed

Assume the stationary equality law of the [December preprint](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L134-L145). Use the [inertia argument](inertia-r6.md) with $r$ the expected count of real zeros per horizontal unit, $s$ the analogous upper half-plane pole count, and $p$ the spectral mass at 2. The sign counts there give $r+2s+p=1$. We obtain

$$
\boxed{0.4792<r<0.894,\qquad s=0\ \Longrightarrow\ r<0.85\ \text{ and }\ p>0.15.}
$$

The lower bound comes from the inertia argument. In addition, two real zeros are always more than $1/\sqrt5$ apart. A real zero and any nonreal zero are more than $\sqrt3-\sqrt2$ apart. A nonreal conjugate pair of zeros must lie at height at least $1/\sqrt{28}$ in absolute value, and at least $1/2$ if either zero is multiple or the pair produces no poles. These conclusions leave the hypothetical equality law open.

## A reciprocal constraint on the positive spectrum

On $\mathcal H$ with frequency band $[-1/2,1/2]$ write $C=2-PM_UP$, $U=|X|^2$, with $P$ the band projection. Thus $C$ has the opposite sign to $B$ in the inertia argument. Let $\rho$ be the image of the averaged law $\nu$ there under $u\mapsto 2-u$. Its masses on $[-2,0),\{0\},(0,2]$ are $s,p,r+s$. For each real zero $x$ write $Y_x=X(t)/(t-x)$, $w_x=Y_x/\|Y_x\|_2$. The [divided-vector formulas](inertia-r6.md) give

$$
\langle Cw_x,w_z\rangle=\tfrac23\mathbf1_{x=z}
\qquad(x,z\text{ real zeros}).
$$

These formulas follow from the spectral split and $J'(x)=-\tfrac23(P_+U)'(x)$, with $J=R_+ X^*$ as in that proof. A sign count alone uses only positivity of the diagonal. Its exact value bounds a reciprocal integral.

Specifically there exists a positive measure $\eta\le\rho|_{(0,2]}$ with
$$
\eta((0,2])=r,\qquad \int \frac{d\eta(t)}t\le\tfrac32r. \tag{1}
$$

Here are details of the passage to the integral. Retain real zeros in integer unit columns with at most $M$ real zeros and impose $\|Y_x\|_2\ge1/M$. Write $W$ for synthesis from the coordinate space of retained roots to $\mathcal H$ using the $w_x$. It is bounded uniformly at fixed $M$ by the synthesis estimate in the inertia proof. We have $W^*CW=\tfrac23 I$. Put $C_+=\max(C,0)$ and
$$
G=W^* C_+ W\ge\tfrac23 I,\qquad V=C_+^{1/2}W G^{-1/2}.
$$
Then $V$ is an isometry into the positive spectral space. Define $\eta_M$ by summing the spectral measures of $C$ at $V e_x$ over retained zeros $x\in[0,1)$ and taking expectation. Its mass is the retained intensity $r_M$. For every Borel set $D\subset(0,2]$ the column mass transport of [the pole proof](poles.md) applied to $\mathbf1_D(C)V e_x$ bounds $\eta_M(D)$ by $\rho(D)$, since $\mathbf1_D(C) VV^*\mathbf1_D(C)\le\mathbf1_D(C)$.

By spectral calculus,
$$
\int t^{-1}\,d\eta_M(t)
=\mathbb E\sum_{x\in[0,1)}\|\mathbf1_{(0,2]}(C)W G^{-1/2}e_x\|^2
\le\tfrac32 r_M .
$$
Indeed, drop the projection and transfer the squared norms from the coordinate columns to the real line columns. The expected sum on the receiving unit interval is bounded by $3/2$ times that for $W$ since $WG^{-1}W^*\le\tfrac32 WW^*$. The latter sum for $W$ has expectation $r_M$ by the same transfer and the unit norms. All choices commute with integer translations and are measurable by the root enumeration and functional calculus used in the pole proof. Let $M\to\infty$ along a weakly convergent subsequence on $[0,2]$. Domination by the fixed positive restriction of $\rho$ persists by continuous nonnegative tests. The mass tends to $r$ and the reciprocal bound passes by truncating the reciprocal, proving (1).

## Numerical consequence

The first three moments of $C$ under $\rho$ are
$$
1,\qquad 1+y>1.59529,\qquad 2+2L/\kappa<2.773,
$$
using the [preprint's compression moments](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L509-L518) and the enclosure below. Write $a=3.2$, $b=1.47$ and
$$
F(t)=2(a-bt)-t(a-bt)^2.
$$
For $t>0$, $F(t)\le1/t$ by completing the square, and $F(t)\le 2a$. On $[-2,0)$ we have $F(t)\le F(-2)=2a+2e$ where $e=2b+(a+2b)^2$. The unused positive mass is exactly $s$, so (1) gives
$$
2a-c<\int F\,d\rho\le \tfrac32 r+2a(1-r)+2es,\qquad
c=2b+a^2-2ab(1.59529)+b^2(2.773).
$$
Hence $(2a-1.5)r<c+2es$. If $s=0$ this yields $r<0.85$. In general $2s=1-p-r<0.8992-r$ by the [atom estimate](packing-r4.md), giving $r<0.894$.

### The upper enclosure for the third moment

Use the [same rational witness and notation](packing-r4.md), writing $H$ for the 64-cell projection and $V_0=H R_0 H$. The radius $\|R-R_0\|_{\rm HS}<0.00163$ gives $|y-y_0|<0.000666$ and $0.595957<y_0<0.595958$. Put $E=R_0-V_0$. Exact integration yields
$$
\|R_0\|_{\rm HS}<0.635,\qquad
\|E\|_{\rm HS}^2=\|R_0\|_{\rm HS}^2-\|V_0\|_{\rm HS}^2<0.00123,
\qquad \operatorname{Tr}V_0^3<0.218847.
$$
For the first norm integrate $2(1-t)q_0(t)^2$ over $[0,1]$. On the $j$th cell bounded by adjacent autocorrelation coefficients $u,v$, the contribution is
$[4(n-j)(u^2+uv+v^2)-(u^2+2uv+3v^2)]/(6W^4)$ with $W$ the sum of integer weights. The entries of $V_0$ are the triangular tests from the atom estimate.

Since $HEH=0$, the term linear in $E$ in the trace of the cube vanishes and $\|EH\|_{\rm HS}^2\le\|E\|_{\rm HS}^2/2$ by symmetry of the off-diagonal blocks. Thus $3\operatorname{Tr}(V_0 E^2)\le1.5(0.635)(0.00123)$. Bound $|\operatorname{Tr} E^3|$ by $0.036(0.00123)$. Telescoping the cubes for $R,R_0$ costs at most $3(0.00163)(0.637)^2$ in trace by Hilbert–Schmidt Cauchy. Adding these errors to $0.218847$ and using $\kappa>0.57463960$ as in the atom estimate gives the required strict upper bound.

## Retaining the phase at the zeros

A further loss in (1) can be measured. Put $v_x=\overline{X'(x)}w_x/|X'(x)|$ and let
$$
d=\mathbb E\sum_{x\in[0,1)}\|\Im v_x\|_2^2
$$
over real zeros. Then (1) holds with $\tfrac32(r-d)$ on the right and $(2a-1.5)r+1.5d<c+2es$ follows. Indeed $Cv_x$ is a real multiple of the real evaluation kernel $k_x$ by the divided-vector formulas, since $v_x(x)>0$ and $\langle Cv_x,v_x\rangle=2/3$. Thus $C\Im v_x=0$ by invariance under conjugation. Use synthesis with $\Re v_x$ in place of $w_x$ throughout. This preserves $W^* C W$. Synthesis remains bounded since the new system is the average of a phase rotation of the old one and its complex conjugate. The column sum of squared norms now tends to $r-d$.

Under the full law we obtain $d>0.000004$ as follows. Bernstein's derivative inequality gives $|X'|\le2\pi$, so splitting at distance $1/\pi$ gives $\|Y_x\|_2^2\le16\pi<51$. Put $R=400$ and let $A,B$ be the time averages on $[-R,R]$ of $U,X^2$ respectively. By the [fourth moment law](spectrum-r5.md) their means are $1,0$ and their variances are $\sigma^2,2\sigma^2$, where
$$
\sigma^2=\int q(\xi)\operatorname{sinc}^2(2R\xi)\,d\xi
\le\sqrt{\kappa/(3R)},\qquad \sigma<0.15.
$$
Here $\operatorname{sinc}(v)=\sin(\pi v)/(\pi v)$ and Plancherel on the triangular function gives $\int\operatorname{sinc}^4=2/3$. Let $E$ be the event of a real zero $x$ within $1/5$ of the origin. The spacing below gives uniqueness, so $m=\Pr(E)=2r/5>0.19$ by stationarity. On $E$ the squared norm of $\Im v_x$ is at least
$$
\frac{R}{51(R+1)^2}(A-|B|),
$$
by restricting the integral to $[-R,R]$ and using $2(\Im z)^2=|z|^2-\Re(z^2)$. Cauchy gives
$$
\mathbb E[A-|B|\mid E]\ge1-\sigma\left(\sqrt{(1-m)/m}+\sqrt{2/m}\right)>0.19.
$$
Stationarity gives $d/r=\mathbb E[\|\Im v_x\|_2^2\mid E]$, proving the stated estimate.

In the [three-tone control](poles.md), $r=1/2$, and $C$ has equal spectral masses at $0,4/5$. Here $\Re v_x$ lies in the $4/5$ eigenspace. To see this at the zero $x=1$, write $u=t-1$. Up to sign and a real scale $\Re v_x$ is $\sin(\pi u)/u$ since $X'(1)$ is pure imaginary. This is proportional to $k_1$, which has frequency components of opposite signs across a shift of $1/2$. Thus $\|\Re v_x\|_2^2=(2/3)/(4/5)=5/6$. Translation gives $d=1/12$ and the strengthened (1) is exact. This example tests the reciprocal inequality before using the profile-specific moments.

## Geometric restrictions

For real zeros $a<b$, positivity of $U$ gives
$$
|\langle w_a,w_b\rangle|\le 2/3.
$$
Indeed the $U$-weighted Gram matrix has diagonal $4/3$ and off-diagonal $2\langle w_a,w_b\rangle$ by the divided-vector formulas. Put $f=X/((t-a)(t-b))$, $m=(a+b)/2$, $h=(b-a)/2$. Let $D$ be the mean of $(t-m)^2$ under $|f|^2/\|f\|_2^2$. Then
$$
D-h^2\le\tfrac23(D+h^2)
$$
by expanding $\langle Y_a,Y_b\rangle$ and bounding the product of norms by the arithmetic mean of the squared norms. The inequality is strict because the two functions are independent even with weight $U$. Also $D\ge1/4$ by Plancherel and the interval Dirichlet Poincaré inequality. Indeed $(t-m)f\in L^2$ and $f$ has the original band, so the Fourier transform of $f(t+m)$ lies in $H^1_0(I)$. This proves $b-a>1/\sqrt5$.

For a real zero $a$ and a nonreal zero $b$, again take $f=X/((t-a)(t-b))$. Define $w_b$ by normalization as above. Now $\langle C w_b,w_b\rangle=0$ and the $U$-weighted Gram bound gives $|\langle w_a,w_b\rangle|^2<2/3$. Under the normalized $|f|^2$ density write $u$ for the mean of $t$ and $V$ for its variance. The same Poincaré argument gives $V\ge1/4$. Expanding the two-by-two determinant, with $l=|a-b|$, gives
$$
l^2 V>\tfrac13(V+|u-a|^2)(V+|u-b|^2).
$$
We may suppose $l<1$. The product is at least $(V+l^2/4)^2$. Indeed write $w=u-(a+b)/2$ and expand the product as $(V+|w|^2+l^2/4)^2-(\Re(w\overline{(a-b)}))^2$, using $2V\ge l^2/2$. Thus $3l^2>(V+l^2/4)^2/V\ge(1+l^2)^2/4$ by monotonicity in $V$, giving $l>\sqrt3-\sqrt2$.

For a conjugate pair $a=m+ih$, $\bar a=m-ih$, $h>0$, take $f=X/((t-a)(t-\bar a))$ and define $D$ as above. Write $\mathbb E_f$ for integration against this normalized density. The diagonal form at $Y_a$ vanishes, hence
$$
\mathbb E_f[(2-U)((t-m)^2+h^2)]=0.
$$
Let $k\ge2$ be the order of $XX^*$ at $a$. The entire projection identity
$J U'/U=J'/2-(P_+U)'$ gives $(k-1/2)J'(a)=-(P_+U)'(a)$ since $J(a)=0$. If $k\ge3$, the two products defining $J$ force a zero of order at least two there. This also holds if the quotient $R_+/X$ is regular there, since $J=U(R_+/X)$. In either case $(P_+U)'(a)=0$. The contour kernel from the [inertia proof](inertia-r6.md) yields $\int U(t)/(t-a)^2\,dt=0$, giving $D=h^2$ by real parts and hence $h\ge1/2$. For the remaining case $k=2$, use the same kernel for $J=P_+(U^2-2U)$ and for $P_+U$ to obtain
$$
\mathbb E_f[(2-U)((t-m)^2-h^2)]=\tfrac23(D-h^2).
$$
Subtracting gives $\mathbb E_f U=5/3+D/(3h^2)$. Since $U\le4$, $D\le7h^2$. In either case $D\ge1/4$ as before gives $h\ge1/\sqrt{28}$.

## A scalar control that survives

Even with the exact second and third moments $m_2,m_3$ of $C$, (1) and its phase refinement alone still allow $r=0.8$, $s=0$, $p=0.2$, $d=0.01$. Indeed $1.595<m_2<1.597$ and $2.75<m_3<2.773$ by the enclosures above and the [lower estimate on $L$](packing-r4.md). Put
$$
u=0.8,\qquad A=(m_3-m_2/u)/(m_2-1/u),\qquad B=(A-m_2)/u.
$$
Then $2.17<A<2.26$. The polynomial $t^2-At+B$ is positive at zero and two, negative at $1/u$. On its two roots place positive masses with sum $u$ and mean after normalization $1/u$, and add mass $1-u$ at zero. By the quadratic recurrence the moments of orders one through three are $1,m_2,m_3$. The positive part has reciprocal integral $(Au-1)/B<1.5(0.8-0.01)$. This checks only these scalar constraints and supplies no process.

Run `python3 -B unique-sums/tests/real_r6.py` from the repository root. The checks include the periodic reciprocal identity, the uniform law, the rational enclosure and two thresholds this enclosure misses. The operator and spacing arguments are on paper.
