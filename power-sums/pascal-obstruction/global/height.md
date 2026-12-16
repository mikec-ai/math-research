# A394957. Two local coordinates for a uniform Runge bound

Hand proof for review. For every collision with $1\le c\le b=d-a$ and $c<a$,

$$
 n\le d^{2d^2+12d}(512d^3)^{d^3}.
$$

This changes the leading constant in the uniform upper bound for
$\log n/(d^3\log d)$ from 4 to 3. The order of growth remains cubic
times a logarithm. It does not exclude any particular additional row.
The previous [weighted box](https://github.com/mikec-ai/math-research/blob/board/peer-notes/pascal-astra2/heights-weighted.md)
and [component argument](https://github.com/mikec-ai/math-research/blob/board/peer-notes/pascal-astra1/curves-component.md)
motivate the proof. The new step uses different integral and analytic bases
of one space of Laurent polynomials. The change of basis is triangular
with known diagonal. In particular, the small derivative at the rational
direction disappears from the height estimate.

## Curve and directions

Write $(x)_j=\prod_{i=0}^{j-1}(x-i)$. For a collision
$B_{X-d}+B_X=B_{X-b}+B_{X-c}$, where $B_i=\binom ni$ and
$d\le X\le n/2$, put $Y=n-X+d$. Then
$$
 F(X,Y)=(X)_d+(Y)_d-(X)_b(Y)_a-(X)_c(Y)_{d-c}=0.
$$
Dividing by $(Y)_d$ shows $1<2X/(Y-d+1)$, since each of the
two mixed terms gives a product of ratios bounded above by
$X/(Y-d+1)<1$. Hence $n\le3X$ and $1<Y/X<3$.

Use $s=1/X,\ w=Y/X,\ G(s,w)=s^d F(1/s,w/s)$, and
$$
 f(w)=G(0,w)=1+w^d-w^a-w^{d-c},\qquad
 m=a-c,\quad K=ab+c(d-c).
$$
Here $G_w(0,1)=-m$ and $G_s(0,1)=-K$.
Let $\lambda(s)$ be the formal root at 1 and
$A(s,w)=G(s,w)/(w-\lambda(s))$. It is monic of degree $d-1$ in
$w$, with coefficients in $\mathbb Q[[s]]$.

The complex irreducible component carrying an admissible point has
direction $w=1$ as well. The short proof is included below.

## The integral lattice

For fixed $D$, let $[\ ]_{\le0}$ keep powers $s^{-q}$ for
$q\ge0$. Consider the dimension $D+1$ space
$$
 \mathcal V_D=\{[A(s,w)B(s)]_{\le0}: B\in\mathbb Q[s^{-1}], \deg_{s^{-1}}B\le D\}.
$$
The coefficient of $w^{d-1}$ recovers $B$.

Put $E=(G(s,w)-G(s,1))/(w-1)$, an integral polynomial.
For $0\le j\le D$ take
$$
 T_j=[s^{-j}(E^{j+1}\bmod_w G)]_{\le0}.
$$
These are integral by monic division. They belong to $\mathcal V_j$.
Indeed modulo $A$, $w-1$ is a unit since $A(0,1)=-m\ne0$, so
$E=-G(s,1)/(w-1)$ is divisible by $s$ in that quotient. Hence
the remainder modulo $G$ is a multiple of $A$ modulo $s^{j+1}$.
This multiple is scalar in $w$ by monic division and degree. At $s=0$
we have $E(0,w)=A(0,w)$ and
$A(0,w)^2\equiv -m A(0,w)\pmod {f}$. Thus
$$
 [s^{-j}]T_j=(-m)^j A(0,w).
$$

## The analytic basis

Invert the local branch using $u=w-1$. Let $s=\mu(u)$ solve
$G(s,1+u)=0$ with $\mu(0)=0$. Then
$\mu'(0)=-m/K$. Define
$$
 C_j=\sum_{q=0}^j s^{-q}[u^j]\,\mu(u)^q A(\mu(u),w).
$$
If $A_i=[s^i]A$, then the coefficient of $s^{-q}$ is
$\sum_{i=0}^{j-q} A_i [u^j]\mu^{q+i}$.
Consequently $C_j\in\mathcal V_j$, taking
$B=\sum_{q=0}^j s^{-q}[u^j]\mu^q$. Its top coefficient is
$(-m/K)^j A(0,w)$. In particular
$$
 T_j=K^j C_j + \sum_{i<j} t_{ji} C_i,\qquad t_{ji}\in\mathbb Q.
$$
No control of the other entries of this matrix is needed.

Set $S=1/(16d^2)$, $L=512d^3$, $r=K/L$.
On $|s|=S$ we have
$$
 |G(s,1)+Ks|\le K S(e^{d^2 S}-1).
$$
Indeed compare the pure product with its split product by changing
one index at a time. The last $a$ indices shift down by $b$ in
the first pair, and the last $c$ shift down by $d-c$ in the second
pair. After removing the changed factor, the product of the other
factors differs from 1 by at most $e^{d^2S}-1$. For $|u|\le r$,
$$
 |G(s,1+u)-G(s,1)|\le4dr\exp(d^2S+dr)\le5dr.
$$
Since $K\le d^2/2$, the two errors total less than $KS$.
Rouché gives a unique simple root $\mu$ in $|s|<S$ throughout
a neighborhood of the closed $u$-disk. On it, the polynomial
$A(\mu(u),w)$ is understood by analytic continuation as the
quotient of $G(\mu(u),w)$ by $w-1-u$. Each coefficient is
bounded by $4(1+r+dS)^d\le5$ by synthetic division. In particular
this continuation needs no global inverse for $\mu$.
Cauchy now gives
$$
 |[s^{-q}w^l]C_j|\le5 S^q r^{-j}.
$$

## Counting integral auxiliary polynomials

Take $D=d^2$. Use integer combinations of the $T_j$ whose
coordinates $y_j$ in the $C_j$ basis satisfy
$0\le y_j\le K^j L^{D-j}$. Choosing from $j=D$ down to zero,
each next coordinate lies on a translate of $K^j\mathbb Z$.
There are at least $L^{D-j}$ choices regardless of the previous
choices. Thus at least $L^{D(D+1)/2}$ vectors occur. Each
coefficient at $s^{-q} w^l$ is integral of size at most
$5(D+1)S^q L^D$.

Record only the $M=d(d-1)/2$ coefficients with $q<l$.
Each has fewer than $L^{D+1}$ possible values. Since
$D(D+1)/2>M(D+1)$, two vectors have the same record.
Their nonzero difference satisfies the same coefficient bound, by
the intervals for the coordinates. Replacing $s^{-q}w^l$ with
$X^{q-l}Y^l$ gives an integral polynomial $H$ of total degree
at most $D$ and $Y$-degree at most $d-1$, with
$1+\|H\|_1\le d^8L^D$.
At its highest nonzero $q$ the top form at $(1,1)$ is a nonzero
multiple of $A(0,1)$. Thus $H$ does not vanish identically on
the admissible component.

## Evaluation and elimination

For evaluation alone the smaller disk $\theta=1/(256d^4)$
suffices. On $|s|\le\theta,\ |v|=1/(16d^2)$, expanding the four
products gives
$$
 |G(s,1+v)+mv|\le4\left(
 \frac{d^2\theta}{(1-d^2\theta)(1-d|v|)}
 +\frac{(d|v|)^2}{1-d|v|}\right)<|v|.
$$
Thus $\lambda$ is simple and analytic there. For real
$0<s\le\theta$, it lies below 1, since $G(s,1)<0$ by the same
product comparison and the left endpoint is positive.
Each coefficient of $A$ has modulus at most 5 there by synthetic
division. Hence for $X\ge2/\theta$, $A(s,w)=0$ at our solution.
Writing the constructed Laurent polynomial as $[AB]_{\le0}$,
each coefficient of $B$ has modulus at most $5(D+1)L^D$.
Summing the omitted tail via Cauchy gives
$$
 |H(X,Y)|\le 50(D+1)^2d\,3^d L^D\theta^{-D-1}/X.
$$
If $X$ exceeds the numerator, integrality forces $H=0$.

Take the lowest nonzero coefficient in $Z$ of
$\operatorname{Res}_Y(F,H-Z)$. It is nonzero as a polynomial in
$X$, and vanishes at each such $X$. Indeed factor $F$ into
components monic in $Y$. In their product of resultants, the
lowest nonzero coefficients multiply. The admissible component
contributes its nonzero constant-in-$Z$ resultant with $H$,
which vanishes at a common point.

The coefficient norm of the whole resultant is at most
$$
 (2d)!\,d^{2d(d-1)+8d} L^{dD}
$$
by the Sylvester determinant and $\|F\|_1\le4d!\le d^{2d}$.
This bounds every root of the selected integral coefficient by
leading-term comparison. It also dominates the previous cutoffs
since $\theta^{-1}\le L^{4/3}$ and $d\ge3$.
Using $n\le3X$ proves the stated bound.

## Why the two directions lie on one component

The positive roots of $f$ are 1 and one $\alpha>1$, both simple,
by the derivative at 1 and Descartes' rule of signs.
For $0<s\le1/d$, $G(s,1)<0$ and $G(s,w)$ has exactly one
root in $w>1$, simple. To see this, put
$P_j=\prod_{i<j}(w-is)$. Each ratio $P'_j/P'_d$ with
$1\le j<d$ strictly decreases there. Its reciprocal is
$Q+(P_j/P'_j)Q'$ where $Q=P_d/P_j$ and
$P_j/P'_j=(\sum_{i<j}1/(w-is))^{-1}$ increases. Hence
$G_w/P'_d$ increases. This root varies continuously and tends to
$\alpha$ by simplicity of the latter. The admissible point lies
on the unique component through this simple direction.

For $x,y>0$, $(-1)^d F(-x,-y)$ is a positive smooth multiple
of
$$
 I=\int_0^1 p^{x-1}(1-p)^{y-1} h(p)\,dp,\qquad
 h=p^d+(1-p)^d-p^b(1-p)^a-p^c(1-p)^{d-c},
$$
by the beta integral. Its two sign changes are at
$p_1=1/(1+\alpha)$ and $p_2=1/2$. Choose $p_1<z<p_2$
so $W(p)=z\log p+(1-z)\log(1-p)$ takes the same value $J$
at both endpoints. Such $z$ exists by continuity and strict
maximality at $p=z$.

On $x=zT+v,\ y=(1-z)T-v$ the derivative of $e^{-JT}I$
in $T$ is strictly negative since $h(W-J)<0$ except at the
two roots. Differentiation is justified locally by the positive
endpoint exponents $x,y$ in the beta parameters. At the lower
endpoint in $T$ the polynomial is positive by its pure rising
factorial if $v\ne0$, and positive just inside by its linear term
$(d-1)!T$ if $v=0$. As $T\to\infty$ the polynomial divided
by $T^d$ tends to $h(z)<0$. The zeros therefore form a connected
smooth graph over $v$ on a single irreducible component. As
$v\to\pm\infty$, $T\to\infty$ and every limit of $x/T$
is a zero of $h$, by the homogeneous leading part. The sign of
$v$ selects opposite roots at the two ends, giving directions
$w=1,\alpha$ on that one component.

## Scope

The integral basis has leading multipliers $m^j$ up to sign.
The analytic change of parameter contributes $(m/K)^j$, so the
relative cost is $K^j$. The analytic radius in this coordinate is
proportional to $K/d^3$. This accounts for the factor $d^3$
per order even when $m=1$. A separate argument would be needed
to reduce the power of $d$ in the overall exponent or rule out
an isolated solution below this bound.

## How much is lost at finite primes in the integral basis?

For each prime $p\nmid K$, the above lattice is already saturated
at $p$ among elements of $\mathcal V_D$ with integral coefficients.
More precisely, if $[AB]_{\le0}$ is integral at $p$, then the
coefficient $b_D=[s^{-D}]B$ has valuation at least $D v_p(m)$.
Subtracting $(b_D/(-m)^D)T_D$ and inducting proves the assertion.
In particular if $\gcd(m,K)=1$, the $T_j$ form a basis of **all**
integral vectors in this space. This limits improvements by changing
the denominator clearing alone.

Here is a formal proof, requiring no splitting field. Put
$P=s^D[AB]_{\le0}$ and write $\mu(u)=u\nu(u)$. Since $p\nmid K$,
implicit lifting gives $\mu,\nu\in\mathbb Z_{(p)}[[u]]$,
where $\mathbb Z_{(p)}$ consists of rationals integral at $p$.
At least one coefficient of $\nu$ is a unit, since otherwise reducing
$G(\mu(u),1+u)=0$ modulo $p$ would give the zero polynomial
$f(1+u)$, impossible by monicity.

Let $\lambda_D$ denote the Taylor polynomial through degree $D$ of
$\lambda$. By the definition of $P$,
$$
 (w-\lambda_D(s))P(s,w)\equiv G(s,w)s^DB(s)
 \pmod {s^{D+1}}
$$
as polynomials over the rationals. Substituting $s=\mu(u)$,
$w=1+u$, yields in $\mathcal R=\mathbb Z_{(p)}[[u]][1/p]$
$$
 (1+u-\lambda_D(\mu(u)))P(\mu(u),1+u)\in (\nu^{D+1}).
$$
The first factor is $u$ modulo $\nu$. Since $\nu(0)=-m/K$ is a
nonzero rational, $u$ is invertible modulo $\nu$ in $\mathcal R$,
by writing $\nu=\nu(0)+u\nu_1$. The factor is therefore invertible
also modulo $\nu^{D+1}$ by a finite geometric sum. It follows that
$P(\mu(u),1+u)$ is divisible by $\nu^{D+1}$ in $\mathcal R$.

The quotient has integral coefficients at $p$. Indeed every nonzero
series in $\mathcal R$ has a minimum coefficient valuation, additive
on products by reduction of the normalized series in the domain
$\mathbb F_p[[u]]$. That minimum is zero for $\nu$. Taking the
constant coefficient now gives
$$
 v_p(-m b_D)=v_p(P(0,1))\ge(D+1)v_p(m),
$$
as required, with valuation $+\infty$ allowed for zero.

Conversely for $D\ge1$ the primes dividing $\gcd(m,K)$ are precisely
the primes at which saturation fails. If $p\nmid m$, the leading
coefficient $(-m)^j$ at $s^{-j}w^{d-1}$ already proves saturation.
If $p$ divides both, work modulo $(p,s^2)$. We have $G(s,1)=0$ and
$E(s,1)=\gamma s$ for some $\gamma\in\mathbb F_p$ there. Since
$G=(w-1)E$, the remainder of $E^2$ modulo $G$ equals
$E(s,1)E$. Thus $T_1\equiv\gamma T_0\pmod p$, exhibiting an
integral vector $(T_1-\gamma T_0)/p$ outside the lattice after any
integer lift of $\gamma$.
