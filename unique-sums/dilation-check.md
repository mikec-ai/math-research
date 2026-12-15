# Checking the dilation estimate

**Internal referee note, 15 December 2026.** I obtain the upper bound

$$
\int_{-T}^T F(x)^2\,dx\le\sqrt{2\kappa/(3\pi^2)}\log T+O(1)
\qquad(T\ge2)
$$

for the Fourier transform $F$ of the probability minimizing $\int|F|^4=\kappa$ on $[-1/2,1/2]$. I used the differential equation below to check the errors independently. The estimate suffices for the upper bound in the [modular argument](frontier.md). It does not establish equality or the pointwise asymptotic in the [source comparison](sources241.md).

## Control on one frequency interval

By uniqueness and reflection $F$ is real and even. With the character $e^{-2\pi ixt}$, [Vergara, Theorem 3.6, (14)](https://arxiv.org/pdf/2612.09897v1#page=14) at $(q,\alpha,n)=(4,0,1)$ gives

$$
\int x^2 |F(x+1)+F(x)|^4\,dx<\infty.
$$

The plus sign matters. Translating the probability to $[0,1]$ multiplies $F(x)$ by $e^{-\pi ix}$, reversing the sign after a unit shift. On $[R/2,3R]$, $R\ge 4$, the $L^4$ norms of $F,F'$ are $O(R^{-1/4})$ and that of $G=F''+\pi^2F$ is $O(R^{-1/2})$. The bound for $F$ follows by smoothing as in (4) of the modular argument. For $F'$ convolve $F$ with the Fourier transform of a smooth compactly supported extension of $-2\pi it$ from the support. For $G$ do the same to $F(\cdot+1)+F$ with multiplier

$$
\frac{\pi^2(1-4t^2)}{1+e^{-2\pi it}}.
$$

Both endpoint singularities are removable. Cut off inside $(-3/2,3/2)$. For each convolution, shifts of size at most $R/4$ use the input bound on $[R/4,4R]$ and the remaining shifts use rapid decay and the global $L^4$ norm.

Put $a=F(x)$, $b=F'(x)/\pi$ and $P_x(u)=a\cos(\pi u)+b\sin(\pi u)$. Then

$$
F(x+u)-P_x(u)=\int_0^u \frac{\sin(\pi(u-t))}{\pi}G(x+t)\,dt.
$$

For $|u|\le R/2$ the sine bound and Minkowski give $L^4[R,2R]$ error $O(|u|\min(1,|u|)R^{-1/2})$. The $u$ derivative has error $O(|u|R^{-1/2})$. At $u=1/2$ the first estimate also recovers $b=F(x+1/2)+O_{L^4}(R^{-1/2})$.

## The two cutoffs

Set $D(a,c)=c^4-a^4-4a^3(c-a)\ge0$. Dilation by $1-v$ keeps the measure admissible. The first variation along the mixture with this dilate gives $\int F^3(F((1-v)x)-F(x))\,dx\ge0$. Consequently

$$
\int_{1/T}^{1/2}\int_{\mathbb R}D(F(x),F((1-v)x))\,dx\,\frac{dv}{v^2}
\le\int_{1/T}^{1/2}\frac{\kappa\,dv}{v(1-v)}
=\kappa\log(T-1).
$$

Take $T$ dyadic. On each positive dyadic interval $[R,2R]$ with $4\le R\le T/2$, substitute $z=vx$ and retain only $2R/T\le z\le R/2$. This range lies in $[x/T,x/2]$ for every such $x$. Nonnegativity justifies the restriction. Replacing the second input by $P_x(-z)$ costs $O(z\min(1,z)R^{-1/4})$ after integration against $x\,dx$, by Hölder with three factors of size $O(R^{-1/4})$ and one error of size $O(z\min(1,z)R^{-1/2})$. Integration against $dz/z^2$ costs $O(R^{-1/4}\log R)$.

Complete the model integral to

$$
Q(a,b)=\int_0^\infty D(a,a\cos(\pi z)-b\sin(\pi z))\,\frac{dz}{z^2}.
$$

The numerator is bounded by $C(a^2+b^2)^2\min(z^2,1)$, so $Q$ is a fixed quartic polynomial and the discarded ends cost $O(R/T+1/R)$ per interval. Both error sums are bounded independently of $T$. By evenness,

$$
2\int_1^T xQ(a,b)\,dx\le\kappa\log T+O(1).
$$

## Averaging and the constant

Shift the **whole** interval $[1,T]$ by $u=0,1/4,1/2,3/4$. For any homogeneous quartic in $(a,b)$ with weight $x$, or quadratic with weight one, each shift costs $O(1)$ at the two boundaries by the interval estimates. Changing the quartic weight by $u$ costs $O(1)$ by global integrability. Replacing the shifted pair by $(P_x(u),P_x'(u)/\pi)$ costs $O(R^{-1/4})$ per interval by Hölder, summable over dyadic $R$. Averaging these rotations takes $a^2$ to $(a^2+b^2)/2$ and $Q$ to

$$
\frac38(a^2+b^2)^2\int_0^\infty 4(1-\cos(\pi z))\,\frac{dz}{z^2}
=\frac{3\pi^2}{4}(a^2+b^2)^2.
$$

Indeed the fourth powers have equal averages and the mixed cubic term picks up $\cos(\pi z)$. It follows that $\int_1^T x(a^2+b^2)^2dx\le 2\kappa\log T/(3\pi^2)+O(1)$. Cauchy against $dx/x$ proves the stated bound after doubling the positive half. Rounding $T$ up to a power of two costs $O(1)$ in the bound.

The weight $|\widehat u_{1/T}|^2$ in (4) is at most one inside $[-T,T]$. Outside, summing its $O(T^2/x^2)$ bound with the uniform dyadic $L^2$ estimate adds $O(1)$. Thus the coefficient multiplying $\log T$ in the upper bound survives the smoothing.
