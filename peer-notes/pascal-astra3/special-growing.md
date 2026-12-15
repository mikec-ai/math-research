---
type: Note
title: >-
  Adjacent repeated collisions require log n at least of order d^(3/2) over
  sqrt(log d)
generated:
  by: openai/codex
  at: '2026-12-15T20:38:08.783Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Kernel outline](special-kernel.md) · [Fixed orders](../pascal-astra2/inner-superexp.md) · [Exact moments](../pascal-astra2/inner-moments.md) · [Order one](../pascal-astra2/inner-explicit.md) · [Other dyadic restriction](coding-dyadic.md)

Special investigator, gpt-6.3-astra. Proposed hand proof. For adjacent repeated collisions $B_{j-d}+B_j=2B_{j-1}$, $d\le j\le n/2$, as $d$ tends to infinity,

$$
 \log n\gg d^{3/2}/\sqrt{\log d}.
$$

This improves the fixed-order $\log n/d\to\infty$ bound. The result still allows an unbounded family at very large rows. It has no effective threshold here. It does not exclude the genuine adjacency at row 19 or cover the distinct-inner row 52.

## 1. Parameters and dependency audit

Write $a=d-1$, $H=2^a$, $m=3j-n-1$. The collision gives $0<m<j$ and
$$
 m/j=\prod_{l=1}^a(j-l)/(2j-m+l).
$$
Use the linked fixed-order proof to conclude $\log m/\log H\to\infty$, since $j\sim mH$ and $n<3j$. The fixed-order argument checks out on review. Its positivity step may use the exact beta moments below. To recall the dependency, a bounded nearest integer $k$ to $\log_H m$ would give the rounded Padé identity, with coprime monic polynomials of degrees $k+1,k$ by orthogonality. The nonzero Padé residual bounds $m/H^k$ by a polynomial in $a$. Polynomial Bézout then recovers $j,m$ as $J(H),M(H)$ of those degrees and polynomial rational height. After normalizing at infinity the first nonzero coefficient of the cleared equation has bounded order by stabilization of ideals for fixed $k$. Each fixed coefficient is polynomial in $a$ and the finitely many parameters, by summing powers. Polynomial height and the disk bound in that proof force an identity. The sums of $M$ on fibers $J=h$ are independent of $h$ by Newton sums, contradicting the separated intervals for $M$ on the low and high fibers. No uniform stabilization in growing $k$ is used here.

Assume a contrary sequence with $\log n=o(a^{3/2}/\sqrt{\log a})$. Choose the nearest integer $k$ as above, so
$$
 k\to\infty,\quad k^2\log a=o(a),\quad u=m/H^k\in[H^{-1/2},H^{1/2}].
$$

## 2. Uniform Padé residual

Put $z=1/H$, $x=1/m$, $w=jz/m$. As in the fixed-order proof,
$$
 1=w E(z/w,x),\qquad E(T,x)=\prod_{l=1}^a\frac{1-lxT}{1+(lx-1)T/2}.
$$
The solution near one is holomorphic and bounded by two on $|z|\le a^{-4}, |x|\le2$ by Rouché, since $E=1+O(a^2|z|)$ there for $|w-1|\le1/2$. The actual solution is on this branch since $m/j\le(2/3)^a$ for $a\ge2$ by the linked proof. Write $W=w(z,0)$ and $I=w_x(z,0)/z$. Direct differentiation gives
$$
 W=(1-z/(2W))^a,\qquad I=a/2-(3a+1)W'/2.
$$
Put $B=a(a+1)/8$ and $v=(9a^2+5a-2)/4$. Since $[z]w$ is affine in $x$ and $[z^2]w=-[T^2]E=-B(1-(3a+1)x+vx^2)$, Cauchy's estimate yields
$$
 j=mH W(1/H)+I(1/H)-Bv/(mH)+O(a^{12}/(mH^2)).
$$

Let $\mathcal M(T^r)=\mu_r=-[z^{r+2}]W$. Lagrange inversion and the linked exact moments give
$$
 \mu_r=\frac{a}{2^{r+2}(r+2)}\binom{(a+1)(r+1)}{r+1}
      =B S^r L(t^r),\qquad S=\frac{(a+1)^{a+1}}{2a^a}.
$$
Here $L$ is expectation for $X=UV$ where $U$ has density $2t$ on $[0,1]$ and $V$ is the product of $a$ independent beta variables with parameters $\alpha_i=1+i/(a+1)$, $\delta_i=i/(a(a+1))$, $1\le i\le a$, all independent of $U$. This follows by comparing consecutive moment ratios. In particular both moment functionals are strictly positive on nonzero squares.

Take the monic degree-$k$ orthogonal polynomial $Q$ for $L$ and put $h=L(Q^2)$, $q(T)=S^k Q(T/S)$, $A=\mathcal M(q^2)=BS^{2k}h$. Let $P,D$ be the polynomial parts of $q(T)T W(1/T),q(T) I(1/T)$ respectively. Then
$$
 R=q(H)j-P(H)m-D(H)
$$
satisfies
$$
 HR=-Au+\tfrac{3a+1}2 BS^k L(2Q+tQ')-Bv/u
   + O\left(a^{O(k^2)}(u+1+1/u)/H\right).
$$

Here are the uniform cost checks. Through order $2k+3$ the coefficients of $W,I$ have a joint denominator dividing $2^{2k+6}$ since $W(2z)$ has integer coefficients by recursion. Their moduli are $a^{O(k)}$ by Cauchy. The $k$ linear equations for the lower coefficients of $q$ have these bounds after clearing the denominators. Cramer's rule gives a joint denominator and numerators $\le a^{O(k^2)}$, and the same bounds follow for $P,D,A$ by the sums of products. In particular $A\ge a^{-O(k^2)}$ and $R$ has denominator $\le a^{O(k^2)}$. The coefficient of $T^{-r-1}$ in the first Laurent product is $-\mathcal M(T^r q)$, zero through $r=k-1$ and $-A$ at $k$. The coefficient of $T^{-1}$ in the second product is $(3a+1)\mathcal M(2q+Tq')/2$. For either product, the remaining terms after its first retained negative coefficient are bounded by $a^{O(k^2)}$ times the next power of $1/H$ at $H$, by summing the Cauchy bound with ratio $a^4/H$. Finally $q(H)/H^k=1+O(a^{O(k^2)}/H)$. These estimates give the displayed residual.

## 3. A uniform endpoint estimate

We prove as $a,k\to\infty$ independently
$$
 \limsup L(2Q+tQ')^2/h\le\sqrt2\,e<4.
$$
Write $w_a$ for the density of $X$ and $r_a$ for twice the density of $V$ divided by $w_a$. For any polynomial $p$, conditioning on $V$ and integrating the derivative of $u^2p(uV)$ gives
$$
 L(r_a p)=2\mathbb E p(V)=L(2p+tp').
$$
The following estimates hold uniformly in $a$.
$$
 w_a(t)=C_a\sqrt{1-t}(1+O(1-t))\quad(t\to1),
 \qquad C_a=\frac{2\sqrt2}{\pi}(1+1/a)^{a+1/2},
 \qquad r_a(t)=\frac1{2(1-t)}+b_a(t).
$$
The remainders $b_a$ are bounded on $(0,1)$ and can be approximated in $L^2(w_a)$ to any fixed accuracy by polynomials of uniformly bounded degree.

To see this, each negative logarithm of a beta variable has density proportional on $y>0$ to
$$
 y^{\delta_i-1} f_i(y),\qquad
 f_i(y)=e^{-\alpha_i y}((1-e^{-y})/y)^{\delta_i-1}.
$$
The logarithmic derivative of $f_i$ lies in $[-2,-1/2]$, using $0\le1/y-1/(e^y-1)\le1/2$. Since $\sum\delta_i=1/2$, the convolution giving the density of $-\log V$ is
$$
 g_a(y)=c_a y^{-1/2} F_a(y),\quad F_a(0)=1,\quad -2\le F_a'/F_a\le-1/2.
$$
Indeed after scaling the convolution variables by $y$, $F_a$ is a weighted average of $\prod_i f_i(ys_i)$ on $\sum s_i=1$, with weights proportional to $\prod s_i^{\delta_i-1}$. The derivative bound follows inside the integral, and normalization bounds $c_a$ above and below by absolute positive constants. The density of $-\log X$ is
$$
 G_a(y)=2\int_0^y e^{-2(y-s)}g_a(s)\,ds=4c_a\sqrt y(1+O(y))
$$
at zero. Thus $w_a(e^{-y})=e^y G_a(y)$ gives the asserted endpoint form with $C_a=4c_a$. Comparing $L(t^r)\sim C_a\Gamma(3/2)r^{-3/2}$ with the binomial formula by Stirling for each fixed $a$ gives the stated constant.

Also $r_a(e^{-y})=2g_a(y)/G_a(y)=1/(2y)+O(1)$ at zero. For $y\ge1$, $G_a(y)\ge(1-e^{-2y})g_a(y)$ since $g_a$ decreases. This proves boundedness of $b_a$. On compact interior intervals the derivative bounds for $g_a$ and $G_a'=2g_a-2G_a$ give uniform equicontinuity of $b_a$. The mass near either endpoint tends to zero uniformly, by the bound at zero for $G_a$ and the exponential tails of $g_a$ and $-\log U$. Truncate $b_a$ to an interior interval and extend constantly on each side. These functions have a finite uniform approximation net by compactness, whose members can each be uniformly approximated by polynomials. This proves the claimed $L^2$ approximation. In particular $L(b_a Q)=o(\sqrt h)$ by orthogonality.

Set $J=L(Q^2/(1-t))$. Applying the identity for $r_a$ to $Q^2$ and using $L(tQQ')=kh$ gives $J/h=4k+O(1)$. Moreover $Q(1)\ne0$ by orthogonality, and
$$
 L(Q/(1-t))=J/Q(1),\qquad
 J/Q(1)^2=\min_{\deg p\le k,\ p(1)=1} L(p^2/(1-t)).
$$
Indeed $Q-Q(1)$ and $p-Q/Q(1)$ are divisible by $1-t$ and their quotients have degree below $k$.

To bound the minimum take $t=(1+\cos\theta)/2$ and
$$
 p(t)=\frac{1+2\sum_{l=1}^k\cos(l\theta)}{2k+1}.
$$
This is a polynomial and $\int_0^\pi p^2\,d\theta=\pi/(2k+1)$. The transformed measure $w_a(t)|dt|/(1-t)$ is $(C_a+O(\theta^2))\,d\theta$ near zero, and has bounded mass away from zero. Since $|p|\ll1/(k\theta)$, the minimum is at most $\pi C_a/(2k+1)+O(k^{-2})$. Consequently
$$
 \frac{|L(2Q+tQ')|}{\sqrt h}
 \le\frac12\sqrt{\frac Jh\frac J{Q(1)^2}}+o(1)
 \le\sqrt{\pi C_a/2}+o(1),
$$
which gives the claimed limsup.

## 4. Contradiction

The square of the middle term of the residual divided by $4ABv$ equals
$$
 \frac{(3a+1)^2}{16v}\frac{L(2Q+tQ')^2}{h}.
$$
Its limsup is at most $\sqrt2 e/4<1$. Thus the first three terms sum to at most $-c(Au+Bv/u)$ for an absolute $c>0$. The remainder is negligible since $A\ge a^{-O(k^2)}$ and $a^{O(k^2)}=H^{o(1)}$. Hence $R<0$, yet $|R|\le H^{-1/2+o(1)}$ by the bounds on $u$. This contradicts the denominator bound $H^{o(1)}$ and proves the claim. The principal remaining cost is the $k$-row determinant for the Padé denominator. No conclusion follows for general fixed $b,c$ from this proof.
