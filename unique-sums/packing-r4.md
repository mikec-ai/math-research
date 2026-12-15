# A narrower spectral test for near-perfect packing

15 December 2026 · Provisional argument for [Erdős 241 H2](https://lefttosolve.com/p/Erdos241.erdos_241.R3.H4.R1.H2)

If the leading bound $n^3/N\to 2/\kappa$ is attained along a sequence of $B_3$ sets, the [13 December preprint](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L103-L219) derives coverage of almost all interior integers twice by ordered signed sums $a+b-c$ and a stationary process $X$ satisfying its moment law. We take the process reduction and the preprint's spectral atom theorem as inputs. The averaged spectral mass $p$ at 2 defined below must satisfy

$$
\boxed{0.1008 < p < 0.3108.}
$$

The preprint proves $0.0966<p<0.324$ and [reports numerical estimates](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L555-L563) near 0.101 and 0.311. The first part below certifies a narrower interval using rational arithmetic. The second proves a strict improvement of the underlying upper inequality without quantifying that further gain. The interval remains nonempty. Neither argument excludes the process or improves the leading size bound.

## The spectral quantity

Write $I=[-1/2,1/2]$, $L_\lambda$ for the spectral projection of the stationary translation action to $I-\lambda$ and $T_\lambda=L_\lambda M_{|X|^2}L_\lambda$, with $M$ denoting multiplication. The process is bounded by 2. Thus $T_\lambda$ has spectrum in $[0,4]$. Write $\nu_\lambda$ for its spectral measure at the constant unit vector, and $p=\int_I \nu_\lambda(\{2\})\,d\lambda$. This $p$ denotes a mass throughout this note.

Let $q$ be the autocorrelation of the minimizing probability for the [fourth-power energy](frontier.md), with $\int q^2=\kappa$. Define $R$ on $L^2[0,1]$ by its kernel $q(u-v)$, and put

$$
y=\langle 1,R1\rangle=1-\int |t|q(t)\,dt,\qquad
D=1-y,\qquad L=\operatorname{Tr} R^3,\qquad a=2y-2L/\kappa .
$$

The [preprint's estimate](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L492-L526) is $a>0$ and

$$
D/4\ \le\ p\ \le\ \tfrac12(1-D^2/a). \tag{1}
$$

## Retaining the variation of the trace

Take a probability step density on $[0,1]$ with autocorrelation $q_0$, energy $e=\int q_0^2$, operator $R_0$ and scalar $y_0$ defined analogously. The [first variation in (3)](frontier.md) gives $\langle q,q_0\rangle\ge\kappa$. For $r>0$ with $r^2>e-\kappa$ it follows that

$$
\|q-q_0\|_2<r,\quad \|R-R_0\|_{\rm HS}<r,\quad |y-y_0|<r/\sqrt6.
$$

Indeed the squared Hilbert–Schmidt norm weights the square by $1-|t|$ on $[-1,1]$. In the last estimate use the test $1/2-|t|$, of squared norm $1/6$ there, since both profiles have mass one.

Let $P$ project to the functions constant on $k$ equal cells, $J$ project to the constants and $V=PR_0P$. For any $b>\|V^2-y_0^2J\|_{\rm HS}$ we claim

$$
L\ \ge\ L_0+3y_0^2(y-y_0)-3br,\qquad L_0=\operatorname{Tr}V^3. \tag{2}
$$

Both $R,V$ are positive by the autocorrelation formula. By cyclicity,

$$
\operatorname{Tr}\big[R^3-V^3-3V^2(R-V)\big]
=\operatorname{Tr}\big[(R-V)^2(R+2V)\big]\ge0 .
$$

Also $\operatorname{Tr}V^2(R-V)=\operatorname{Tr}V^2(R-R_0)$ by compression. Subtract $y_0^2J$ inside this last pairing and apply Hilbert–Schmidt Cauchy. This proves (2). Retaining the $y-y_0$ term ties the error in $L$ to the same variation as the numerator of (1).

### Exact certificate

Use [Rechnitzer's lower bound, Theorem 1](https://arxiv.org/pdf/2602.07292v1#page=15), rounded down to $\kappa>0.57463960$. This is an external input. The [script](tests/packing_r4.py) chooses integer masses $w_i$ on $n_0=65536$ equal cells and normalizes by $W=\sum w_i$. Trigonometric evaluations only choose those integers. The following checks use exact arithmetic. With $k=64$ they give

$$
e-0.57463960 < (0.00163)^2,\quad
0.595957<y_0<0.595958,\quad L_0>0.218846,\quad
\|V^2-y_0^2 J\|_{\rm HS}<0.0422.
$$

For verification, $q_0$ is linear between knots $i/n_0$ with values $n_0 c_i/W^2$, $c_i=\sum_j w_jw_{j+i}$ extended by zero. Integrate its square segment by segment. In the normalized cell basis, $V$ has entries at distance $j$ equal to the integral of $q_0$ against $(1-k|t-j/k|)_+$. Writing $h=n_0/k$ and $i=jh$, this integral equals

$$
\frac{6\sum_{|m|<h}(h-|m|)c_{i+m} + c_{i-h}-2c_i+c_{i+h}}{6hW^2}.
$$

Indeed on each grid segment the integral of the product of the two linear interpolants uses weights $1/3$ for same-end products and $1/6$ for opposite ends. The three correction terms come from the slope changes of the triangular test.

Set $r=0.00163$, $b=0.0422$. We have $|y-y_0|<0.000666$ and

$$
a\le A(y)=2y-\frac{2}{e}\big[L_0+3y_0^2(y-y_0)-3br\big].
$$

Here $L\ge0$ allows replacing $\kappa$ by $e$ before using (2). For $A(y)=c+my$ the script tests $A>0$ and $2c+m(1+y)>0$ at both endpoints. These linear inequalities imply $(1-y)^2/A(y)$ decreases throughout. Substituting the right endpoint into (1) with this denominator proves the boxed bounds. Run `python3 -B unique-sums/tests/packing_r4.py` from the repository root. A direct check by Simpson’s rule on each grid segment reproduces all four quantities $e,y_0,L_0,\|V^2-y_0^2J\|_{\rm HS}^2$ for 310 small choices of weights and resolutions. Controls include the uniform density at three resolutions and the check that replacing the lower bound by 0.101 is beyond this certificate.

## A strict improvement by keeping the cut position

This part is independent of the numerical certificate except for $\kappa<0.575$. Use $x=\lambda+1/2$ and let $f$ denote the minimizing density shifted to $[0,1]$, with cumulative distribution $F$ on the full line. For independent samples $A,B,C$ of $f$ put

$$
\begin{aligned}
s(x)&=\Pr(x+A-B\in[0,1]),\\
z(x)&=\Pr(x+A-B\in[0,1],\ x+A-C\in[0,1]),\\
l(x)&=\int_{[x-1,x]^2}q(u)q(v)q(u-v)\,du\,dv,\\
d(x)&=1-s(x),\qquad a(x)=1-s(x)+2z(x)-2l(x)/\kappa .
\end{aligned}
$$

The first three moments of $\nu_\lambda$ are
$1,\ 1+s(x),\ 1+3s(x)+2z(x)-2l(x)/\kappa$.
Indeed keep the cut fixed in the [moment calculation](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L509-L517). The three transpositions each constrain one difference. The two cycles constrain differences sharing one positive entry or one negative entry, with equal probabilities by reflection. The correction restricts the two intermediate frequencies to $[-x,1-x]$ and gives $l(x)$ by simultaneous reflection. The same smooth approximation works since the difference law is atomless and the product of the three $q$ factors is integrable by Cauchy and $\int q=1$. In particular $\int_0^1 d(x)\,dx=D$ and $\int_0^1 a(x)\,dx=a$.

Against this measure integrate $t(1-b(2-t))^2/2$ for a real $b$. The polynomial majorizes the indicator of 2 on $[0,4]$, and its integral is $(1-2bd(x)+b^2a(x))/2$. Thus $a(x)\ge d(x)^2$ almost everywhere. Also $s(x)\le\sqrt{\kappa}$ by Cauchy on the unit interval, so $d(x)>0$. Choosing $b=d(x)/a(x)$ separately for each cut and using Cauchy gives

$$
p\le\frac12\left(1-\int_0^1\frac{d(x)^2}{a(x)}\,dx\right)
<\frac12(1-D^2/a). \tag{3}
$$

To prove strictness we show $a(x)$ is not proportional to $d(x)$. The [Paley–Wiener identification and asymptotic](sources241.md) give $q(x)=c_0\log(1/x)+O(1)$ with $c_0>0$ and $q(1-x)=O(1)$ as $x\downarrow0$. Indeed the high-frequency square of the transform is a positive constant times $(1+\sin(2\pi|\xi|))/|\xi|$ plus an integrable remainder. In its even inverse transform the sine integrals are uniformly bounded, and the cosine integral gives the stated logarithm at zero. Truncation followed by $L^2$ convergence suffices for these assertions almost everywhere.

At the left edge $s(0)=1/2$ and $z(0)=1/3$. Moreover $l(0)\le\|R\|_{\rm HS}\kappa/2<\kappa/3$ by testing $R$ on the restriction of $q$ to $[0,1]$. For the strict inequality apply Cauchy to $\int q=1$ with weight $1/5+|t|$ on $[-1,1]$, giving

$$
\|R\|_{\rm HS}^2\le 6\kappa/5-1/(2\log6)<4/9.
$$

Hence $a(0)>d(0)$. On the other hand as $x\downarrow0$ the almost-everywhere derivatives obey

$$
s'(x)\sim q(x),\qquad z'(x)\sim q(x),\qquad l'(x)\sim\kappa q(x).
$$

For $s'$ subtract $q(1-x)$ from $q(x)$. For $z$ differentiate $\int_0^1 f(u)[F(u+x)-F(u+x-1)]^2\,du$. The negative term has magnitude at most $2q(1-x)$. In the positive term average the integrand with its reflection $u\mapsto1-x-u$ to obtain
$\int_0^{1-x} f(u)f(u+x)[1+F(u+x)-F(u)]\,du$, asymptotic to $q(x)$ by uniform continuity. For $l'$ the two upper faces give
$2q(x)\int_{x-1}^x q(v)q(x-v)\,dv\sim\kappa q(x)$ by $L^2$ translation continuity. The lower faces cost at most $2\kappa q(1-x)$. These differentiations hold for absolutely continuous functions by Fubini, since the integrands in the derivative formulas are absolutely integrable over the cut parameter. For the moving square one may integrate over each pair $(u,v)$ the jumps of its membership indicator.

Consequently $a'(x)/d'(x)\to1$ almost everywhere at the left edge, while $a(0)/d(0)>1$. The equality case in Cauchy is impossible, proving (3). This last gain concerns the analytic inequality alone. No numerical amount for it enters the certificate.
