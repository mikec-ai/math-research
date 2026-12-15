# Modular energy · Independent check at arbitrary widths

**Scope.** This check covers the first error estimate and arbitrary widths. A [subsequent comparison](sources241.md) found a closer precedent than Yu and motivated the sharper coefficient in [the paper](Secondary.pdf).

**Written result.** The [smoothing argument](frontier.md) works with $L=\sqrt{qnN}$ exactly. The zero shift needs separate treatment if $L/q$ is not an integer. The following calculation gives an explicit finite bound. It uses [H1](lean/Target241.lean) for a nonempty $B_3$ set $B$ in $[0,N]$, of size $n$, with $N>0$ and integer modulus $q\ge1$. It leaves H2 open.

Let $n_j$ count the elements in residue $j$, $v_d=\sum_j n_j n_{j+d}$ and $E_q=\sum_d v_d^2$ over residues modulo $q$. Define

$$
r=\sqrt{qn/N},\qquad x=\sqrt{\frac{qE_q}{Nn}},\qquad
A=2+\sqrt{\frac{2\kappa}{1-\pi^{-4}}}
\left(\left\lceil\log_2\frac{1+r}{r}\right\rceil+\frac4{3\pi^2}\right).
$$

Then

$$
\kappa x^2\le (1+r)(2+2r/3)+2rAx.
$$

Here $\kappa$ is the minimum of $\int|\widehat\mu|^4$ over probabilities on $[0,1]$, using phase $-2\pi i\xi t$. The minimum exists by weak compactness and Fatou. It is between $1/2$ and $2/3$ by Cauchy on the difference interval and the uniform example. Write $H=\mu*\widetilde\mu$ for the minimizing difference density.

## The analytic input

If $X$ has law $\mu$ and $U$ is independent uniform on $[0,1]$, compare with $(X+lU)/(1+l)$. These laws have bounded densities for every $l>0$ and energies tending to $\kappa$ as $l\downarrow0$ by dominated convergence after changing frequency scale. Thus the same infimum holds over densities. With $\operatorname{sinc}(z)=\sin(\pi z)/(\pi z)$, minimality gives

$$
\int |\widehat\mu(\xi)|^4(1-\operatorname{sinc}^4(l\xi))\,d\xi
\le\kappa l/(1+l).
$$

Taking $l=1/R$ bounds the fourth-power tail beyond $R$ by $\kappa/((R+1)(1-\pi^{-4}))$. Cauchy on $R\le|\xi|<2R$ bounds the squared-transform integral by $\sqrt{2\kappa/(1-\pi^{-4})}$. Put $M=N+L$, $H_M(t)=H(t/M)/M$, $u_L=\mathbf1_{[0,L]}/L$ and $\rho=u_L*\widetilde u_L$. Plancherel gives

$$
M\langle H_M,\rho\rangle=\int |\widehat\mu(\xi)|^2\operatorname{sinc}^2(L\xi/M)\,d\xi\le A .
$$

The unit ball costs two. Count dyadic shells from one to $2^{\lceil\log_2(M/L)\rceil}$, then sum the geometric weights $4^{-j}/\pi^2$ from $j=0$ onward.

For any bounded probability density $g$ on $[0,1]$, differentiate along $(1-t)\mu+t g$ at zero from the right. Both transforms belong to $L^4$, so the quartic expansion is integrable. It gives $\kappa\le\operatorname{Re}\int|\widehat\mu|^2\overline{\widehat\mu}\widehat g$. Cauchy bounds the last expression by $\sqrt{\kappa\langle H,g*\widetilde g\rangle}$. Bounded densities suffice below.

## Residue identities

Set $f_j=\sum_{a\in B,\ a\equiv j}u_L(\cdot-a)$ and $V_d=\sum_j f_j*\widetilde f_{j+d}$. For $g_s=\sum_j n_{j+s}f_j$ the mass is $v_s$. Summing its autocorrelation over $s$ gives $\sum_d v_d V_d$ by expanding the coefficient of each ordered residue pair. Apply the preceding variation after rescaling to $[0,M]$ and normalizing each nonzero mixture. Since $\|H_M\|_2^2=\kappa/M$, expansion of squares gives

$$
\sum_d\|V_d\|_2^2\ge \kappa E_q/M+\sum_d\|V_d-v_d H_M\|_2^2.
$$

Let $Q(t)$ count ordered quadruples of difference $a+b-c-d=t$, $m(t)$ ordered pairs of difference $t$, and $K=\rho*\rho$. H1 gives
$Q(t)\le 2n(\mathbf1_{t\ne0}+m(t))$, including $t=0$ since $Q(0)=2n^2-n$. The kernel $K$ integrates to one, is even, and decreases on the positive half-line until vanishing. This follows by writing each triangle as a positive mixture of centered interval indicators. Right rectangles therefore give $\sum_{k\ne0}K(kq)\le1/q$. Consequently

$$
\sum_d\|V_d\|_2^2=\sum_{q\mid t}K(t)Q(t)
\le 2n/q+2n\langle V_0,\rho\rangle .
$$

Complete the square in $V_0-v_0H_M$. The cost is $n^2\|\rho\|_2^2=2n^2/(3L)$. Using $v_0\le\sqrt{E_q}$ and multiplying by $Mq/(Nn)$ gives the stated finite bound.

As $r\to0$ the positive root stays bounded, so $x^2\le 2/\kappa+O(r\log(2/r))$. This improves the error order stated in [Yu’s abstract](https://doi.org/10.5281/zenodo.24732467), since $r\log(2/r)=o(r^{1/2})$. This comparison concerns the abstract’s estimate. It makes no claim about the strongest result obtainable from the underlying proof or publication priority.

## Testing the zero shift

For $L=3q/2$, the full sum gives $q\sum_{k\in\mathbb Z}K(kq)=244/243$. Dropping the zero shift in the background term is essential for the rectangle estimate. At integer multiples of $q$ the full sum does equal $1/q$.

I tested all 236 nonempty $B_3$ subsets of $\{0,\ldots,11\}$ having at most five elements. To reproduce, keep sets with no repeated sums among unordered triples with repetition. For each $q=1,\ldots,7$ and $j=2L\in\{3q,4q,7q\}$, count all ordered pairs and quadruples directly. Use the integer formula

$$
3j^4 K(t)=(2j-2|t|)_+^3-4(j-2|t|)_+^3.
$$

The nonzero rectangle bound and the resulting upper estimate passed all 4,956 trials. The full-sum bound failed in all 3,304 trials with $L/q$ nonintegral. These finite checks concern the discrete upper estimate only.
