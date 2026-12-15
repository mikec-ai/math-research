# A frequency commutator at the forced atom

15 December 2026 · Conditional argument for [Erdős 241](README.md) · Unrefereed

Assume the bounded stationary process and the full balanced moment law of the [13 December preprint](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L133-L148). I obtain

$$
D/4\le p\le \nu([2,4])<0.30997.
$$

Here $\nu$ is the preprint's averaged spectral law and $p=\nu(\{2\})$. The new part is the upper bound on the whole tail. Together with [the proposed pole identity](poles.md) this would require expected pole intensity above $0.69003$. Combining with [the inertia formula](inertia-r6.md) and [the lower bound on unmatched zeros](bridge-r6.md) forces expected real zero intensity above $1+0.1092-2(0.30997)=0.48926$. The estimates leave a gap. They give no change in the leading size bound.

Use the notation of [the previous certificate](packing-r4.md), including the centered interval $I$, profile $\mu$, autocorrelation $q$, operator $R$, energy $\kappa$, $L=\operatorname{Tr}R^3$, $D=\int |d|q(d)\,dd$ and $a=2-2D-2L/\kappa$. Define

$$
m=\int d^2q(d)\,dd,\qquad t=\int |d|^3q(d)\,dd,\qquad
Z(x,y)=(x-y)^2q(x-y),\qquad C=\operatorname{Tr}(ZR^2).
$$

For $b=0.94$ put

$$
G=\frac{(2bD-1)m+(1-b)t+2b C/\kappa}{4},\qquad
H=\frac{m}{24}[1+2(1-3D+6m-4t)]-6(m/12)^2.
$$

The certificate below gives $G>0$. The proposed bound is

$$
2\nu([2,4])\le 1-2bD+b^2a-G^2/H. \tag{1}
$$

## 1. Two input channels

Use the line operators of [the pole calculation](poles.md). Write $P$ for projection to $I$, $T=P M_{|X|^2}P$, $A=2P-T$, $\Pi=\mathbf1_{\{2\}}(T)$, and $J$ for frequency multiplication by $x$ on the band, extended by zero. For $Y=X$ and $Y=\bar X$ use

$$
B_Y=P M_Y,\qquad E_Y=P M_{Y'/(2\pi i)}.
$$

Primes denote time derivatives. All operators have uniformly bounded norms by the smooth reproducing kernel and boundedness of $X$. Take the mean over the two channels wherever $Y$ occurs. Then $B_YB_Y^*=T$ and

$$
\operatorname{mean}_Y E_Y B_Y^*=\tfrac12[J,T].
$$

Indeed the two differentiated products add to the derivative of $|X|^2$ divided by $2\pi i$. The signed difference of these channels with a positive-frequency input projection gives the preprint's $K$. Its known inequality $K^2\le4\Pi$ and second moment give the lower bound. Here we keep the frequency variable in their sum.

Use the expected trace per unit length $\tau$ and squared norm $\|W\|_\tau^2=\tau(W^*W)$. For clarity, each operator used has input and output in a fixed finite frequency interval (for $B_Y,E_Y$ use $[-1,1]$ on input). Its kernel is obtained by pairing band evaluation vectors. Define $\tau$ by the expectation of the diagonal at zero. For products $UV$, integrate $U(0,s)V(s,0)$ over $s$, use stationarity and change $s$ to $-s$ to see cyclicity. Absolute integrability follows from Cauchy and the uniform operator bounds on the evaluation vectors. As in [the change of coordinates](poles.md#1-the-same-projection-in-two-coordinate-systems), squared norms can also be computed by integrating the squared stationary-space norm on the constant input over its frequency $r$. In this picture the absolute frequency is the shift frequency plus $r$. In particular $\tau(\Pi)=p$.

For $c\ge0$ we claim
$$
2\nu([2,4])\le \operatorname{mean}_Y\|(P-bA) B_Y-c A J E_Y\|_\tau^2.
$$
For the atom alone one simply projects the output onto $\Pi$, which kills $A$. To see the stronger claim, project onto $Q=\mathbf1_{[2,4]}(T)$ and expand around $Q B_Y$. The constant term $\tau(QT)$ suffices, the quadratic term in $(b,c)$ is a squared norm and the linear term in $b$ is nonnegative. The linear term in $c$ after averaging is
$$
c\tau((T-2P)_+J[J,T])=\tfrac c2\tau((T-2P)_+[J,[J,T]])\ge0.
$$
Indeed for any continuous increasing function $f$ on the band spectrum, the trace $\tau(f(T)[J,[J,T]])$ is nonnegative. Approximate $T$ on the band in operator norm by finite spectral sums $\sum t_i P_i$. The trace becomes $\sum_{i,j}(f(t_i)-f(t_j))(t_i-t_j)\|P_i J P_j\|_\tau^2$ by cyclicity. Pass to the limit using $\tau(P)=1$.

Now expand the original unprojected squared norm as a function of $c$ only.
The constant term is $1-2bD+b^2a$ by the [preprint's three moments](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L509-L517). We show the mean cross term is $-2c$ times a number at least $G$, and the quadratic coefficient is at most $H$. Cauchy then forces $H>0$, and $c=G/H$ gives (1).

## 2. The cross term

For $F=A-bA^2$ the relevant pairing equals
$$
\tfrac12\tau(FJ[J,T])=\tfrac14\tau(F[J,[J,T]]).
$$
The equality uses cyclicity and $FT=TF$. The double commutator weights the kernel of $T$ by the squared frequency difference. Its trace vanishes and its pairing with $T$ equals $M=m-t$ by the fourth moment (the allowed cut length for a difference $d$ is $1-|d|$). Its pairing with $T^2$ is
$$
2M+2\mathbb E[(U-V)^2(1-\operatorname{range}(U,V,W))]-2C/\kappa,
$$
where $U,V,W$ are independent with law $\mu$. Indeed of the three transpositions in the preprint's moment calculation one gives the marked edge difference zero, and the other two give $M$. Each cycle gives a marked difference and the displayed cut length. The correction integral has the weight on one of the three edges, giving $C$. Bounded frequency weights preserve the smooth approximation argument there.

The cycle expectation is $m-t/2-\mathbb E[(U-V)^2 |U-W|]$, using twice the range as the sum of the distances. The last expectation is at least $mD$. Condition on $U$, then the factors have conditional means $U^2+m/2$ and $\mathbb E_W|U-W|$ which are nondecreasing functions of $|U|$ by symmetry and convexity. Their covariance is nonnegative. Expanding $F=(2-4b)P+(4b-1)T-bT^2$ gives the stated lower bound $G$.

## 3. The squared cost

Fix input frequency $r\in[-1,1]$. Put $B_r=I\cap(I-r)$, $g_r(x)=(x+r)x\mathbf1_{B_r}(x)$, $h_r=\int g_r\,d\mu$, $m_r=\mu(B_r)$, and $s(v)=\Pr(v+U-V\in I)$. The vector $J E_Y$ on this input is the linear observation of $Y$ with mask $g_r$. In calculating the squared norm after applying $A$, we may use the complex Gaussian pairing rule as an upper bound. Indeed only the squared cubic term sees the sixth-order correction, a nonpositive multiple of the integral of the absolute square of the corresponding deterministic cubic observation of translates of $\widehat\mu$. This applies first to smooth masks. For the sharp cuts, approximate the inner linear mask in $L^2(\mu)$, using boundedness of $|Y|^2$, then the outer spectral projection by uniformly bounded smooth cutoffs converging pointwise, including endpoints. The same limits hold for the Gaussian terms by the pairings. The law for $\bar X$ follows by conjugation.

The Gaussian linear part has mask $g_r-h_r\mathbf1_{B_r}$ since the two internal contractions of the projected cubic give $g_r$ and $h_r\mathbf1_{B_r}$. Its squared norm is $\int g_r^2\,d\mu-(2-m_r)h_r^2$. The remaining cubic part is orthogonal to the linear one. Its squared norm is at most
$$
2\int g_r(x)^2 s(x+r)\,d\mu(x).
$$
Indeed the two external pairings integrate $g_r(x)^2$ and $g_r(x)g_r(y)$ against independent $x,y,z$ of law $\mu$ with the common cut $r+x+y-z\in I$. Apply $2uv\le u^2+v^2$.

Integrating in $r$ gives $m/24$ for the first square and $(m/24)(1-3D+6m-4t)$ for the same square weighted by $s$. This follows from $\int_I v^2\mathbf1_I(v+d)\,dv=(1-3|d|+6d^2-4|d|^3)/12$ on $|d|\le1$. Finally
$$
\int_{-1}^1 h_r (|r|-1/2)\,dr
=\int_I x^2(x^2/3-1/4)\,d\mu(x)\le -m/12.
$$
The test has squared norm $1/6$, so the subtracted term is at least $6(m/12)^2$. This proves the cost bound.

## 4. Arithmetic check

Run `python3 -B unique-sums/tests/trace_r6.py` from the repository root. As in [the previous certificate](packing-r4.md), use the external lower bound $0.57463960$ and the same integer step witness. Write $R_0,Z_0$ for the witness operators, $e$ for its energy and $\rho=0.00163$ for the strict $L^2$ error bound on $q_0-q$. For moments $j=1,2,3$ the error is bounded by $\rho\sqrt{2/(2j+1)-2/(j+1)^2}$ by subtracting the mean from the test. The script uses the previous lower bound on $L$ retaining variation in $1-D$, with $128$ cells.

Here are the details for the additional weighted triangle. Let $V$ be the compression of $R_0$ to these cells and $W$ the matrix of $V$ multiplied entrywise by the squared distance of the cell centers. Use Hilbert–Schmidt norms throughout. The script verifies
$$
\|R_0-V\|<h=.025,\quad \|R_0\|<v=.635,\quad
\|Z_0\|,\|W\|<w=.099,\quad \|Z_0-W\|<.001.
$$
All such norms use integration of polynomials on the witness grid. For the cross product of $Z_0,W$, integrate $d^2 q_0(d)$ against the same triangular hats used for $V$. Let $\delta=2/128$, bounding the change from squared distance to squared center distance, and $w_2=.077$ bound the norm of the matrix $V^2$ multiplied entrywise by squared center distance.

Expand $R=V+E$. In $\operatorname{Tr}(ZV^2)$ replacing $q$ by $q_0$ costs at most $\rho(w_2+\delta v^2)$. Replacing $R_0$ in the weighted kernel by $V$ costs at most $\delta h v^2$ because $R_0-V$ pairs to zero with cellwise constants. Replacing actual by center distances then gives a lower bound $\operatorname{Tr}(WV^2)$ by nonnegativity of the entries and Jensen. In the linear term $2\operatorname{Tr}(ZVE)$ use $\|Z-W\|<.001+\rho$ and pair $WV$ only with $R-R_0$. Finally $|\operatorname{Tr}(ZE^2)|\le(w+\rho)(h+\rho)^2$. Together these give
$$
C\ge\operatorname{Tr}(WV^2)-\rho(w_2+\delta v^2)-\delta h v^2
-2wv\rho-2(.001+\rho)v(h+\rho)-(w+\rho)(h+\rho)^2.
$$

The rational checks yield $G>0.00537$, cost at most $0.01971$, and (1) divided by two below $0.30997$. As a control the same certificate with $c=0$ gives an upper endpoint above $0.3106$. This checks the effect of keeping the input frequency. The analytic inequalities remain written arguments.

## 5. Why the two commuting operators alone lose information

There is a sharp control for the unweighted joint trace test of total degree at most three in $T,K$. All moments odd in $K$ vanish because conjugating the process interchanges the two terms of $K$, preserves $T$ and preserves the balanced moments through degree six. Equivalently one may first symmetrize the process by this conjugation. The even mixed moment is $\tau(TK^2)=2D$ by the range relation.

Set $z=2-a/D$, $p_0=(1-D^2/a)/2$. Take a scalar $T$ with masses $p_0$ at $2$, $D/[z(2-z)]$ at $z$ and the remaining $1/2-D/(2z)$ at zero. These are nonnegative under the hypotheses. Indeed $p_0\ge D/4$ by the earlier two bounds and $z>D$ by $a<0.44$ and $0.4<D<0.41$ from the certificate. Take $K=0$ except at $T=2$, where $K=\pm\sqrt{D/p_0}$ with equal probabilities. Then $|K|\le T$, $(T-2)K=0$ and all joint trace moments through degree three agree. For the pure moments of $T$ check the expectations of $T,T(2-T),T(2-T)^2$, which are $1,D,a$. Thus this relaxation realizes the old cubic endpoint exactly. It even has fourth moment $D^2/p_0$ for $K$. The construction supplies no stationary process. The additional test in (1) depends on the frequency operator $J$, which is absent from this scalar relaxation.
