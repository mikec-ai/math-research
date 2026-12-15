# The spectrum forces real zeros

15 December 2026 · Conditional argument for [Erdős 241](README.md) · Unrefereed

Assume the full stationary equality law of the [December preprint](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L134-L145). Use its centered frequency interval $I=[-1/2,1/2]$. Write $U=|X|^2$, $R=(U-2)X=R_++R_-$ for the two exterior bands, $J=R_+\bar X=R_-^*X$, and $X^*(z)=\overline{X(\bar z)}$. The band projection on the line is $P$ and $\mathcal H=PL^2$. Let $\nu$ denote the averaged spectral measure of the compression of multiplication by $U$, as in [the atom argument](packing-r4.md). Its mass $p$ at 2 is unrelated to the prime parameter.

The [earlier identity](poles.md) counts the poles of $R_+/X$ without distinguishing their locations. Write $r$ for the expected count of real zeros of $X$ per horizontal unit and $s$ for the expected count of poles of $R_+/X$ in the open upper half-plane per horizontal unit. Counts include multiplicities. We claim

$$
\boxed{\nu((2,4])=s,\quad \nu([0,2))=s+r,\quad r=1+p-2\nu([2,4])>0.4792.}
$$

Every real zero must be simple and a pole. In particular a solution at saturation would need many exact zeros on the line. This is an expectation under the equality law. It does not prove that the law is impossible.

## The sign at a real zero

Use inner products linear in the first argument. Write $A=PM_UP$ on $\mathcal H$ and $B=A-2$. For a real zero $x$ the [preprint projection identity](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L440-L447) implies

$$
2J'(x)=\tfrac12 J'(x)-(P_+U)'(x).
$$

Indeed both terms on the left of the preprint identity equal $J'(x)$ at the zero. Here $P_+$ denotes projection to positive frequencies, distinct from $P$. Only its derivative is used. With $e(t)=\exp(2\pi i t)$,

$$
 2\pi i (P_+U)'(x)=\int_{\mathbb R}\frac{U(t)}{(t-x)^2}\,dt>0.
$$

For clarity, at height $y>0$ the integral with $(t-x-iy)^2$ in the denominator is the multiplier $-4\pi^2\xi\,1_{\xi>0}e^{-2\pi y\xi}$ by contour integration. Thus it equals the Poisson extension of $2\pi i(P_+U)'$. The derivative is bounded and continuous by the projection identity. Taking the limit at a zero is justified by the quadratic vanishing of $U$ and boundedness at infinity. These sample identities hold simultaneously at all zeros, by taking a countable dense set of $(x,y)$ and using continuity first. Consequently

$$
2\pi i J'(x)=-\tfrac23\|X(t)/(t-x)\|_2^2. \tag{1}
$$

Since $J=R_+X^*$ this implies $X'(x)\ne0$ and $R_+(x)\ne0$.

## Dividing at all the zeros

At a zero $a$ of $X$ of order $m_a$, let $Y_{a,j}=X(t)/(t-a)^j$, $1\le j\le m_a$. These belong to $\mathcal H$ by Paley–Wiener. Let $k_{\bar a}(t)=\sin(\pi(t-a))/(\pi(t-a))$, so $\langle f,k_{\bar a}\rangle=f(\bar a)$. The exact formula is

$$
 B Y_{a,j}=\frac1{(j-1)!}\partial_a^{j-1}
 \big[2\pi i R_+(a)k_{\bar a}(t)\big]. \tag{2}
$$

To prove it, subtract $R_\pm(a)e(\pm(t-a)/2)$ from $R_\pm(t)$ before dividing by $t-a$. Each resulting divided difference and its divided derivatives in $a$ have the same exterior band as the original function. Indeed the singularity is removable, the tail is square integrable and the exponential type after centering that band is at most $\pi$. The remaining numerator is
$$
 2\pi i R_+(a)(t-a)k_{\bar a}(t)+R(a)e(-(t-a)/2).
$$
After dividing and taking the indicated derivative the last term vanishes, since $R=(XX^*-2)X$ has a zero of order at least $m_a$. This proves (2). In (2) the derivative acts on the entire expression in brackets, with no assumption that nearby points are zeros.

The form $\langle BY_{a,j},Y_{b,k}\rangle$ is zero unless $b=\bar a$. Indeed it involves derivatives at $\bar a$ of orders at most $j-1$ of $Y_{b,k}$, which vanishes to order $\operatorname{ord}_{\bar a}X$ there if $b\ne\bar a$. For unequal multiplicities one needs the following refinement. Write $c_a=\min(m_a,\operatorname{ord}_a R_+)$ and $\ell_a=m_a-c_a$. The split identity $R_+X^*=R_-^*X$ implies $\ell_{\bar a}=\ell_a$ because $R_-/X$ and $R_+/X$ sum to an entire function. Interpret missing roots as having zero multiplicity. The derivative orders actually used in (2) are at most $j-1-c_a\le\ell_a-1<m_{\bar a}$ for $j>c_a$, and the form vanishes for $j\le c_a$.

At a nonreal pair of poles, the block between $j=c_a+1,\ldots,m_a$ and $k=c_{\bar a}+1,\ldots,m_{\bar a}$ is invertible. Its row $j=c_a+i$ reaches order $i-1$ with nonzero coefficient, and $Y_{\bar a,k}$ has exact order $m_{\bar a}-k$. Reversing the columns makes the matrix triangular with nonzero diagonal. Both diagonal blocks vanish. The Hermitian form therefore has $\ell_a$ positive and $\ell_a$ negative directions. At a real zero (1) and (2) give just one direction and it is strictly negative. All remaining $c_a$ directions at each zero are eigenvectors at 2.

## Passing to spectral masses

We detail the infinite-dimensional step because a count of linearly independent vectors without localization would not control the trace. Fix a height $H$ and retain the roots $|\Im a|\le H$ in integer unit columns with at most $M$ root multiplicities in that strip. This retains both members of each conjugate pole pair. Unpaired roots give only cancelled directions. The synthesis map from square-summable coordinates to the divided vectors in $\mathcal H$ is bounded for the retained system.

Indeed on the real line, within distance two of the column, all divided vectors are uniformly bounded in terms of $H,M$ by Taylor's formula and the band limit with $\|X\|_\infty\le2$. Outside that region those for $j\ge2$ decay as the inverse square of the distance. For $j=1$ subtract $X(t)/(t-l-i)$ where $l$ is the left endpoint of the column. The remainder has the same inverse-square bound outside, and a uniform bound inside. All such remainders have bounded synthesis by convolution with the summable sequence of column bounds. The subtracted terms have bounded synthesis too. Integer translates of $1/(t-i)$ have this property by Plancherel since the sum of integer translates of the squared Fourier modulus of this one-sided exponential is bounded. Multiplication by $X$ is bounded and there are at most $M$ terms per column.

Choose orthonormal coordinate bases for the strictly positive and strictly negative parts of each finite block, using spectral projections and Gram–Schmidt in the fixed root ordering. The synthesis of a nonzero square-summable vector on the positive coordinates has strictly positive form. Indeed the form is a convergent sum of nonnegative block contributions with at least one strictly positive term. The analogous fact holds for the negative coordinates. Projection of each synthesis map into the corresponding sign subspace of $B$ is thus injective. In the polar decomposition of each projected map the partial isometry is an isometry on its coordinate space, even if there is no uniform lower bound. The choices are measurable and covariant for integer translation as in [the interpolation argument](poles.md).

Apply the column mass transport of that argument. Each isometric basis vector sends its unit squared norm to the columns it occupies. Stationarity and Bessel's inequality bound expected dimension per column by the expected projection diagonal at $k_0$. Conjugating the direct integral as in (2) of [the earlier proof](poles.md) gives $\nu((2,4])$ for the positive subspace and $\nu([0,2))$ for the negative subspace. In the latter case take the projection **inside** $\mathcal H$. Remove the occupancy bound first and the height bound second. We get

$$
 s\le \nu((2,4]),\qquad r+s\le\nu([0,2)).
$$

Their sum is $r+2s=1-p$ by the earlier pole identity, so both are equalities.

## Quantitative consequence

The [rational certificate](packing-r4.md) gives $p>0.1008$. Its upper estimate actually bounds the entire mass on $[2,4]$. The majorant $t(1-b(2-t))^2/2$ is at least one throughout that interval since the optimizing parameter $b=D/a$ in that proof is positive. The same computation gives $\nu([2,4])<0.3108$. Substituting proves the stated strict lower bound. In particular $s<0.21$. The moment hypotheses enter through these estimates and the projection identity.

## Controls

For the three-tone example of [the earlier proof](poles.md) there is one real zero every two units, an unmatched nonreal zero and no nonreal pole. The spectral blocks have eigenvalues $6/5,2$, giving $r=1/2$, $s=0$ and $p=1/2$. This checks the sign and count. The different moment law prevents using the numerical bounds there. For the narrower two-tone example the full-band hypothesis fails, so trace need not be exhausted by the root blocks.

To exercise the nonreal blocks, rescale the [four-tone control](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L534-L542) to frequencies $(j-3/2)/3$. Take $t$ the root of $t^3+3t^2-3t-3$ in $(-3.61,-3.60)$, $b=6+3t+3t^2$, $z=e(x/3)$ and $X=\sqrt{2/b}\,e(-x/2)W(z)$ for $W=(1+z)(1+(t-1)z+z^2)$. Randomize by uniform translation modulo 6. The in-band residual vanishes and the positive component after demodulation is proportional to $z^4(z^2+3tz+3t+3t^2)$. This does not vanish at $-1$. At the other two roots, a positive reciprocal pair, cancellation would have to occur at both by conjugation symmetry of $R_+/X$. The quadratics differ, excluding this. Thus $r=s=1/3$ and $p=0$ is predicted.

In Fourier coordinates the intensity shifts frequencies by multiples of $1/3$. Almost every fiber in $I$ has three coordinates. There $bB/2$ is symmetric Toeplitz with first row $(\alpha,t^2+2t,2t)$ for $\alpha=-4-3t-t^2$. The antisymmetric eigenvalue $-(t+1)(t+4)$ is positive. The symmetric block has negative trace and positive determinant $\alpha(\alpha+2t)-2(t^2+2t)^2$. So the positive and negative masses are $1/3$ and $2/3$, as predicted. [Rational checks](tests/inertia_r6.py) cover the cubic identities and the sign estimates. This control lacks the prescribed moment law.
