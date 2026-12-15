# The peak of the minimizing triple convolution

15 December 2026 · Research draft for [the Sidon control](sidon-control.md) · Unrefereed

Let $f$ be the centered, nonnegative, even density on $I=[-1/2,1/2]$ identified in [the source comparison](sources241.md). Use the Fourier character $e^{-2\pi i tx}$. Its transform $\varphi_4$ has fourth-power integral $\kappa$, minimal among probabilities on a unit interval. We claim, for $P=f^{*3}$ and $h=f^{*4}$,

$$
P|_I=\kappa,\qquad P(1/2+t)\le\kappa\sqrt{1-t}\quad(0\le t\le 1),\qquad
(2+|x|)h(x)\le 2\kappa .
$$

The inequality outside $I$ is the key issue. The argument below uses the analytic formulas of [Ortega-Cerdà, Radchenko and Seip, v1](https://arxiv.org/pdf/2612.21879v1) (ORS). Equation numbers refer to that version. This deduction is provisional. We have no priority finding for it.

## Sign of the boundary displacement

In ORS notation set $p=4$, $\rho=\varrho_4$ and $V=\Im\Upsilon_4$. For $w=u+iv$ in the upper half-plane, put $z=e^{2\pi i w}$. The cotangent integral in Lemma 6.1, with $\sin^4(\pi x)=(3-4\cos(2\pi x)+\cos(4\pi x))/8$, gives

$$
H_4(w)=\frac{i\pi}{8}(3-4z+z^2).
$$

Indeed $\cot(\pi(x-w))=i(1+2\sum_{j\ge1}z^j e^{-2\pi i jx})$. The imaginary part of $H_4$ is positive by the integral. By (6.1)–(6.2), $\Upsilon_4'=4\ell_4/H_4$, so $V$ strictly decreases horizontally. At $u=1/4$ the real part of $H_4$ is $\pi e^{-2\pi v}/2>0$. Thus $V(1/4+iv)$ increases with $v$ to $\pi/2$ by the expansion in Lemma 6.4. For $y>0$, $\rho(iy)$ is in the upper half-plane by `8 and $V(\rho(iy))=\Im\Psi_4(iy)=\pi/2$ by (4.4). Consequently

$$
\omega(y)=\Re\rho(iy)-1/4<0.
$$

## A positive power series at the edge

Use the representation of Lemma 6.5. For clarity, the kernel can be taken from the full imaginary axis in this case. Indeed $\rho$ extends to the right half-plane by reflection, as in `8. The real part of $\rho(w)-w-1/4$ is bounded there. At zero use the estimate preceding (8.2), and at infinity use (6.5)–(6.6). Its boundary data $\omega$ are even and decay exponentially at each rate below $2\pi$ by Lemma 6.4. Poisson uniqueness for bounded harmonic functions and reality on the positive real axis give

$$
\rho(w)-w-1/4=\frac1\pi\int_{\mathbb R}\frac{\omega(t)}{w-it}\,dt,\qquad
B(\xi)=\frac2\pi\int_0^\infty\omega(t)\cos(t\xi)\,dt .
$$

Here $B$ is the Laplace kernel of the first expression, as in (6.7). Hence $D(s)=-B(is)$ has nonnegative Taylor coefficients for $0\le s<2\pi$, by expanding the hyperbolic cosine.

For the segment convolution in `7, the operation $k\mapsto i k(i\,\cdot)$ preserves products under convolution. It maps $B$ to $-iD$ and $B_1(\xi)=-\xi B(\xi)$ to $-sD(s)$. Substitution in the convergent series following (7.8) yields

$$
 i e_+(is)=\sum_{j\ge1}\frac{\pi^j}{j!}D^{*j}(s),\qquad
 i d(is)=\sum_{j\ge1}\left|\binom{-1/4}{j}\right|(sD(s))^{*j}.
$$

Thus $i a_+(is)$ also has nonnegative coefficients, since $a_+=d+e_++d*e_+$. By (7.10), $T_+(is)=1+s\int_0^1(1-t)^{-1/2} i a_+(ist)\,dt$ is positive and increasing. Equations (7.14) and (7.15) now give, throughout $0<u<1$,

$$
g(u)=f(1/2-u)=u^{-1/2}A(u),\qquad A(u)=C T_+(2\pi i u)
$$

with $C>0$ and $A$ increasing. The symmetry in (7.15) extends the formula past $1/2$.

## From the edge to the triple peak

The profile in (7.3) gives $\varphi_4^3\in L^1$, so $P$ is continuous. First variation towards any bounded probability density on $I$ gives its average of $P$ at least $\kappa$. Thus $P\ge\kappa$ on $I$. Since $\int fP=\kappa$ and $f$ is positive in the interior, equality holds throughout $I$. For $0<s<1$,

$$
P(3/2-s)=g^{*3}(s)=\sqrt s
\int_{a,b>0,\ a+b<1}
\frac{A(sa)A(sb)A(s(1-a-b))}{\sqrt{ab(1-a-b)}}\,da\,db .
$$

The integral increases to $\kappa$ as $s$ tends to one by continuity of $P$. This proves the claimed upper estimate on $P$. By symmetry and support, $P\le\kappa$ globally. Exchangeability gives $xh(x)=4\int u f(u)P(x-u)\,du$. For $x\ge0$,

$$
(1+x/2)h(x)=\int(1+2u)f(u)P(x-u)\,du\le\kappa
$$

since $1+2u\ge0$ on $I$ and $f$ is centered. Reflect for negative $x$.

In the notation of [Wu and Peng, continuum constraints](https://github.com/zxcipo753/bh-and-b3g-sets-power-convolution-bounds/blob/v1.0.0/bh_and_b3g_sets_power_convolution_bounds.tex#L395-L434), this yields $\gamma=\kappa$ and $J=\kappa/2$. Indeed the mixed triple peak bounds the fourth-power energy from above by convolving with the reflected law and testing at zero, with a Gaussian approximation to the identity for arbitrary laws. The centered minimizer attains both bounds since the pure and mixed triple convolutions agree. This conclusion concerns their continuum optimization only. The discrete question requires extra information.
