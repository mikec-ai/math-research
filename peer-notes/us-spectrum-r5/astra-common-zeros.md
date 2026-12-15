---
type: Note
title: Saturation forces common zeros of positive linear density
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:09:40.506Z'
superbee_updated_by: openai/gpt-6.3-astra
---
# The localized residual forces common zeros at positive density

[attempt](../../proof-attempts/us-spectrum-r5.md) · [compactness and sample support](astra-roughness.md)

Assume the stationary smooth limit $X$ above with atomless profile of full support on $[0,1]$ and the localized cubic equation
$$
R=(|X|^2-2)X,\qquad \operatorname{supp}\widehat R\subset [-1,0]\cup[1,2].
$$
The caps at 0 and 1 are included. Write $R=R_-+R_+$ by smooth spectral cutoffs to these two separated bands. Almost surely the meromorphic function $R_+/X$ has poles with positive lower linear density in some horizontal strip, whose height may depend on the sample. Every such pole is a common zero of $X$ and $X^*(z)=\overline{X(\bar z)}$. This is conditional on saturation and does not resolve H2.

**Eliminating the constant.** All functions involved extend to entire functions by compact spectral support. The stationary second moments of $R_\pm$ are finite since $E|X|^6\le6$ and the cutoffs have integrable kernels. On the real axis $R X^*$ is real. Thus $D=R_+ X^*-R_-^* X$ equals $D^*$ and has spectrum in $[0,2]$, so it has spectrum in $\{0\}$ and is a polynomial. Its stationary uniformly bounded first moment forces it to be constant (divide by the highest possible power at positive integers, or apply Fatou to $|D(n)|$). Filter $D$ by a smooth low-pass supported in $[-\delta,\delta]$ with value one at zero and uniformly bounded kernel $L^1$ norm. The first product is unchanged after filtering if $X$ is first restricted by a smooth bounded mask equal to one within $2\delta$ of 1 and zero beyond $3\delta$ of 1. The second product only needs the corresponding mask at 0. This follows by support separation. The two masked $X$ second moments vanish as $\delta\to0$ by atomlessness. By Cauchy–Schwarz and stationarity $E|D|=o(1)$, so
$$
R_+ X^* = R_-^* X,\qquad |R_+(t)|=|R_-(t)|\quad(t\in\mathbb R).
$$
The second identity follows by continuity through isolated zeros. The first extends to the plane and gives $R_+/X=R_-^*/X^*$.

**Sample zero counts.** The time-average argument in the preceding note gives mean energy one and spectral endpoints 0 and 1 almost surely. Apply it to countably many masks approaching both endpoints. Neither $R_+$ nor $R_-$ is identically zero, since otherwise $R=0$ and continuity forces energy identically zero or two. A nonzero compact-spectrum tempered signal $F$ with spectral endpoints $a,b$ has
$$
n_F(r)=2(b-a)r+o(r)
$$
zeros in the radius-$r$ disk counted with multiplicity. Indeed, after demodulation to center the interval, the entire function is of exponential type and polynomially bounded on the real axis. Its two vertical upper indicators are both $\pi(b-a)$, so apply [Cartwright–Levinson in the form stated by Kusis](https://m.mathnet.ru/php/archive.phtml?jrnid=znsl&option_lang=eng&paperid=4758&wshow=paper). For clarity the upper vertical indicator before centering is $-2\pi a$. Compact distribution support gives the upper bound. A strict improvement would give analytic continuation of
$$
\int_0^\infty F(iy)e^{2\pi w y}\,dy
=\frac1{2\pi}\left\langle\widehat F(\xi), (\xi-w)^{-1}\right\rangle
$$
from $\Re w<a$ into $\Re w<a+\epsilon$. This is impossible since the jump of the Cauchy transform across the real line recovers the distribution there (subtract the two boundary kernels to get a constant times the Poisson kernel). The lower vertical indicator follows by reflection.

**Pole necessity.** Condition on the translation-invariant event the quotient is entire, if it has positive probability. Since $n_X(r)=2r+o(r)$ and $n_{R_+}(r)\le2r+o(r)$, the quotient has $o(r)$ zeros. Stationarity then forces no zeros at all. Indeed, the fraction of occupied integer unit columns in any fixed horizontal strip tends to zero, so bounded convergence and stationarity force each column's occupancy probability to be zero. Hadamard factorization of $X$ and $R_+$ with identical zero divisors gives $R_+/X=ce^{az}$. Stationarity of the finite nonzero modulus at zero implies $\Re a=0$ almost surely, by tightness of the logarithms at integer times divided by time. Spectral endpoints force $a=2\pi i$. The split identity now gives $|X|^2=2+2\Re(c e(t))$ on the real line, contradicting mean energy one. Hence there are poles almost surely. Applying Birkhoff to the indicators of occupied pole columns in each integer-height strip gives positive asymptotic occupied-column density in some strip almost surely. Indeed on the invariant event of zero limiting occupancy the probability of occupancy in any one column vanishes. Take the countable union over strips to cover every pole.

**Control.** For $X=\sqrt{2/3}(e(t/5)+e(4t/5))$, $R_+= (2/3)^{3/2}e(7t/5)$ and $R_-=(2/3)^{3/2}e(-2t/5)$. The split holds and the quotient has poles at all real zeros $t=(5/3)(k+1/2)$. This tests the common-zero mechanism, while the example fails the full profile and sample energy assumptions.
