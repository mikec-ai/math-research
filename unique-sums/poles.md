# A spectral atom counts cancelled zeros

15 December 2026 · Conditional paper result for [Erdős 241](README.md) · Unrefereed

The [December preprint](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L492-L526) bounds an atom of an averaged operator measure in a hypothetical equality case. A [parallel investigation](https://github.com/mikec-ai/math-research/blob/709a8185e93ce6ec265a6b09a2149f170c0ded54/peer-notes/us-spectrum-r5/astra-common-zeros.md) studies a quotient of entire functions in the same case. Here is a proposed exact relation between those quantities. No exclusion of the equality case follows so far.

## Statement

Use $e(t)=\exp(2\pi i t)$ and $I=[-1/2,1/2]$. Let $X(t,\omega)=X(0,\tau_t\omega)$ be a bounded, stationary, continuous complex process on its canonical path space. Assume almost surely that the sample Fourier support has endpoints $-1/2,1/2$ and

$$
R=(|X|^2-2)X=R_-+R_+,\qquad
\operatorname{supp}\widehat R_-\subset[-3/2,-1/2],\qquad
\operatorname{supp}\widehat R_+\subset[1/2,3/2].
$$

Use smooth cutoffs separating the exterior bands. The sample functions are entire by compact spectral support, bounded on the real axis, and $R=(XX^*-2)X$ where $X^*(z)=\overline{X(\bar z)}$. For each zero $a$ of $X$ of order $m_a$, put
$c_a=\min(m_a,\operatorname{ord}_a R_+)$, allowing order infinity for an identically zero function. The pole order of $R_+/X$ is $m_a-c_a$. Let $c$ and $b$ be the **expected** sums of these respective multiplicities in the vertical column $0\le\Re a<1$, over all heights.

Write $E_J$ for the spectral projections of $g\mapsto g\circ\tau_t$ on $L^2(\Omega)$, $L_\lambda=E_{I-\lambda}$ and $T_\lambda=L_\lambda M_{|X(0)|^2}L_\lambda$. For the preprint's averaged mass at 2 we claim

$$
\boxed{\displaystyle
p=\int_I\langle 1,\mathbf1_{\{2\}}(T_\lambda)1\rangle\,d\lambda=c=1-b.} \tag{1}
$$

In particular the [conditional rational bounds](packing-r4.md) imply **$0.6892<b<0.8992$**. This counts poles with multiplicity and does not assert the same interval sample by sample. If we only assume $X\not\equiv0$ almost surely and $\operatorname{supp}\widehat X\subseteq I$ in place of exact endpoints, the argument still gives $c\le p\le1-b$.

For the application take the centered process of the preprint. Its frequency gap and bound are inputs. Its full sample bandwidth follows from the second and fourth moment laws. Indeed apply a smooth mask inside any endpoint neighborhood having positive profile mass. The resulting squared modulus has positive mean and covariance $|\widehat{\mu_h}(t)|^2$, where $\mu_h=|h|^2\mu$ is atomless. Its time average converges in mean square to that mean, by integrating the squared normalized exponential average against $\mu_h\times\mu_h$. Thus the filtered sample cannot vanish identically with positive probability. Use countably many shrinking neighborhoods. This also explains why a masked two-tone example is insufficient.

## 1. The same projection in two coordinate systems

Let $P$ be Fourier projection to $I$ on $L^2(\mathbb R)$ and $\mathcal H=PL^2$. For each path put

$$
A_\omega=P M_{|X(\cdot,\omega)|^2}P,\qquad
\Pi_\omega=\mathbf1_{\{2\}}(A_\omega).
$$

Write $k_t(s)=\int_I e((s-t)\xi)\,d\xi$ for the evaluation vector of $\mathcal H$. Then

$$
p=\mathbb E\langle k_0,\Pi_\omega k_0\rangle. \tag{2}
$$

Indeed on $L^2(\mathbb R\times\Omega)$ conjugate the direct integral by the unitary $Vf(t,\omega)=f(t,\tau_{-t}\omega)$ and then Fourier transform in $t$. Multiplication becomes $M_{|X(0)|^2}$. At shift spectral frequency $\xi$ the conjugation of $P$ gives the multiplier $\mathbf1_I(\lambda+\xi)$, hence the new projection is $L_\lambda$. This follows first on spectral components by the spectral theorem for the shift group. The function $k_0(t)1(\omega)$ becomes $\mathbf1_I(\lambda)1(\omega)$. Borel functional calculus commutes with this unitary equivalence and with disintegration, proving (2). For $P-\Pi_\omega$ the corresponding diagonal is $1-p$.

## 2. Two local facts about zeros

**Dividing gives eigenvectors.** For $1\le j\le c_a$ the three functions $X,R_+,R_-$ are divisible by $(z-a)^j$, since $R$ itself vanishes to order at least $m_a$. Each quotient remains in its original frequency band and belongs to $L^2$ on the real axis. To see this, demodulate to center the band, divide at the removable zero and use the $L^2$ Paley–Wiener theorem. Division preserves the exponential type bound, and the quotient decays as $O(1/|t|)$ or faster at infinity. Therefore $X(t)/(t-a)^j$ belongs to $\operatorname{ran}\Pi_\omega$, since multiplying by $|X|^2-2$ gives only the two exterior bands, with endpoints negligible in $L^2$.

**Every eigenvector vanishes at the poles.** If $Y\in\operatorname{ran}\Pi_\omega$, write $S=(|X|^2-2)Y=S_-+S_+$ with the same exterior bands. This follows from compact support of the factors and $PS=0$. On the real line $RY=SX$, so
$$
 R_+Y-S_+X=S_-X-R_-Y.
$$
The two sides have Fourier supports in $[0,2]$ and $[-2,0]$ respectively. They belong to $L^2$, so both vanish. The resulting entire identity forces $Y$ to vanish to order at least $m_a-c_a$ at every $a$.

## 3. From interpolation to intensity

For the cancelled multiplicities use the subspace $\operatorname{ran}\Pi_\omega$. At each zero $a$ take the derivatives of orders $m_a-c_a,\ldots,m_a-1$. The divided vectors above interpolate any prescribed finite list of these coordinates, with all unprescribed coordinates zero. At $a$ their Taylor coefficients form a triangular system with nonzero diagonal, and at every other zero each vector vanishes to the full multiplicity.

For the poles use $\operatorname{ran}(P-\Pi_\omega)$ and derivatives of orders $0,\ldots,m_a-c_a-1$. First interpolate in $\mathcal H$ with $X(t)/(t-a)^j$, $1\le j\le m_a$, then project away $\operatorname{ran}\Pi_\omega$. This projection preserves all the specified coordinates by the second local fact.

Here are the details turning this interpolation into an intensity bound. Truncate to $|\Im a|\le H$, retaining only columns $[l,l+1)$ with $l\in\mathbb Z$ and at most $M$ zeros there within the height cutoff, counted with full multiplicity. For either choice of subspace, the map $J$ taking the specified derivatives to $\ell^2$ of the retained coordinates is bounded. Cauchy estimates and the submean inequality bound each squared derivative by a constant depending on $H,M$ times the integral of $|Y|^2$ over a unit disk about the zero. These disks have bounded overlap with the given truncation, and Plancherel bounds each horizontal squared norm by $e^{2\pi(H+1)}\|Y\|_2^2$.

By interpolation $J$ has dense range. The isometric part of the polar decomposition of $J^*$ sends the coordinate basis to an orthonormal family $u_{a,j}$ in the chosen subspace. These choices are measurable and covariant under integer translations. In detail, zeros in each bounded column can be listed in lexicographic order using local zero counts from the argument principle on rectangles avoiding the zeros, with limits for half-open boundaries. All paths extend measurably by convolution with a Schwartz kernel whose smooth compactly supported transform is one on $I$. Pad each column to $M$ slots by zero rows to work in fixed separable spaces, taking the polar isometry on the occupied coordinates. Derivative evaluations are continuous on $\mathcal H$. The subspace projections are measurable by functional calculus, and the polar isometry is the strong limit of $J^*(JJ^*+\epsilon)^{-1/2}$ as $\epsilon\downarrow0$. The column rule and these operations commute with integer translations, including relabelling.

Each coordinate in column zero sends mass $\int_l^{l+1}|u_{a,j}(t)|^2\,dt$ to column $l$. The total sent by it is one. Integer stationarity and Tonelli equate expected mass sent and received by column zero. At each real $t$, Bessel's inequality bounds the sum of $|u_{a,j}(t)|^2$ by the diagonal of the chosen projection at $k_t$. By stationarity and (2) its expectation is $p$ or $1-p$. Thus the respective retained intensities are at most $p$ and $1-p$. First fix the height and let the occupancy bound increase, then let the height increase. These are monotone limits and establish $c\le p$, $b\le1-p$.

Finally the [Cartwright–Levinson zero count](https://m.mathnet.ru/php/archive.phtml?jrnid=znsl&option_lang=eng&paperid=4758&wshow=paper) gives $n_X(r)=2r+o(r)$ almost surely for the disk of radius $r$. Here boundedness on the real axis gives the Cartwright condition and the two exact spectral endpoints give type $\pi$ in both vertical directions, as detailed in the [endpoint argument](https://github.com/mikec-ai/math-research/blob/709a8185e93ce6ec265a6b09a2149f170c0ded54/peer-notes/us-spectrum-r5/astra-common-zeros.md). The disk lies inside a column of width at most $2\lceil r\rceil+2$. By Fatou and stationarity $1\le c+b$. The two upper bounds now force equality in both, proving (1).

## 4. How many zeros must be unmatched?

Count the surplus multiplicities $(\operatorname{ord}_a X-\operatorname{ord}_a X^*)_+$ in the same way, and call their expected intensity $u$. In the preprint case we obtain

$$
0.1008<D/4\le u\le p<0.3108,\qquad
D=\int |\xi|q(\xi)\,d\xi,
$$

where $q$ is the centered minimizing density's autocorrelation. Thus even the **matched** portion of the cancelled multiplicities has intensity less than $0.21$.

First, $R_+X^*=R_-^*X$ by the [projection identity](https://github.com/mikec-ai/math-research/blob/709a8185e93ce6ec265a6b09a2149f170c0ded54/peer-notes/us-spectrum-r5/astra-common-zeros.md). The order of $R_+$ at a surplus zero is at least that surplus, so $u\le c=p$.

To get the lower bound let $P_+$ project to positive frequencies on the line. Define
$$
K=M_XP_+M_{\bar X}-M_{\bar X}P_+M_X
$$
pathwise, with $Q$ the projection onto its closed range. Here $K=PKP$. Indeed $K$ kills inputs strictly below $I$ because both inner projections vanish, and strictly above $I$ because both act as identity. Approximation away from endpoints and self-adjointness finish the argument. For $Y\in\mathcal H$, both positive projections in $KY$ have compact spectrum. Consequently $KY$ vanishes at every common zero of $X,X^*$ to at least the smaller order. This persists in the closed range. Interpolating these common jets in $P-Q$ just as for the pole jets, their expected intensity $1-u$ is at most $1-\mathbb E\langle k_0,Qk_0\rangle$.

The conjugation in (2) takes $K$ to the preprint's $K_\lambda$, since $P_+$ becomes the shift cut at $-\lambda$. The [range and moment calculation](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L492-L507) gives $\int_I\|K_\lambda1\|^2\,d\lambda=D$ and $\|K_\lambda\|\le2$ almost everywhere in $I$. Thus $K_\lambda^2$ is at most four times its closed-range projection, so $D/4\le\mathbb E\langle k_0,Qk_0\rangle\le u$. The lower endpoint for $D/4$ uses the same [rational certificate](packing-r4.md).


## 5. Exact controls

For a periodic example with **both** kinds of zeros take a uniform random time translate of
$$
 X(t)=\sqrt{2/5}\,(A z^{-1}+1+Cz),\qquad
 z=e(t/2),\quad A=(1+\sqrt5)/2,\quad C=1-A.
$$
Here $AC=-1$. Up to an overall factor the positive residual is $z^2(C-1-Cz)$, and the in-band residual vanishes. The roots of $zX$ are $-1$ and $A^2$. Only the latter cancels in the quotient. Each occurs once per horizontal period two, so $c=b=1/2$. Independently, multiplication by $|X|^2$ on the band couples pairs of frequencies a half-unit apart. The two by two matrix has diagonal $8/5$ and off-diagonal $2/5$. Exactly one eigenvalue is 2, giving $p=1/2$ by (2). This example has a different moment law from the preprint.

The endpoint assumption matters. For $X=\sqrt{2/3}(e(-3t/10)+e(3t/10))$ the residual is exterior and the quotient has poles at all zeros, giving $c=0$, $b=3/5$. Frequency pairs spaced by $3/5$ occur over an interval of length $2/5$ with one eigenvalue 2 per pair. The remaining singleton frequencies have eigenvalue $4/3$, so $p=2/5>c$. In both examples one can compute the expected diagonal by averaging over the initial translation. This kills off-diagonal phases in the frequency blocks.

Run `python3 -B unique-sums/tests/poles.py` for the exact arithmetic controls. The operator and zero-count arguments are written proofs. The next test is whether the independent restrictions on the saturated process permit a pole intensity in the stated interval.
