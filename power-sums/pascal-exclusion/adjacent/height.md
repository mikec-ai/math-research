# Why the height dominates the span

Appendix to [Adjacent repeats](adjacent.md). Every unbounded sequence of rows in that statement has $d\to\infty$ and $\log n/d\to\infty$. The proof includes the fixed-span argument to make the assertion apply to rows without an independent condition on the span. We simplify the [earlier growing-span proof](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra2/inner-superexp.md) by a Catalan specialization.

## 1. Fixed span

Recall $a=d-1\ge2$, $m=3j-n-1$, $X=j$, $Y=2j-m+a$ and
$$
 (X)_d=m(Y)_a,\qquad m/j=\prod_{i=1}^a (j-i)/(2j-m+i).
$$
Here $0<m<j$. If $m/j\ge1/2$, put $v=1-m/j\in(0,1/2]$. The product gives $(1-v)(1+v)^a<1$, contradicting $(1-v)(1+v)^2>1$. Consequently $m/j<(2/3)^a$, $j>(3/2)^a$, and $X/Y<2/3$.

At fixed $d$ the polynomial $F(x,y)=(x)_d-(2x-y+a)(y)_a$ is irreducible over $\mathbb Q$. Its leading form evaluated at $(z,1)$ is $z^d-2z+1$. It has exactly one root strictly inside the unit circle, since $2r>1+r^d$ for $r<1$ sufficiently close to 1 and Rouché applies there. The only unit-circle root is 1 by equality in the triangle inequality, and it is simple. Removing $z-1$ thus leaves an irreducible monic polynomial over $\mathbb Q$. Any nonconstant factor omitting the inside root would have constant term of modulus greater than one, impossible by Gauss's lemma. A factorization of $F$ would therefore require a line $x-y-c$ since neither coordinate divides the leading form. But $F(0,y)=(y)_d$ and $F(x,0)=(x)_d$ force $c=0$, and $F(x,x)= -2a(x)_a$.

For clarity here is a direct Runge argument. The simple root 1 yields a convergent Laurent root $r(y)=y+O(1)$ of $F$ at infinity with rational coefficients by the implicit function theorem applied in $x/y$ and $1/y$. Divide by $x-r(y)$ to get $Q(x,y)=\sum_{i=0}^{d-1}q_i(y)x^i$ with $q_{d-1}=1$. Pick a nonzero polynomial $P(y)$ over $\mathbb Q$ of degree at most $d(d-1)/2$ for which the coefficients of $y^{-1},\ldots,y^{-i}$ in each $Pq_i$ vanish. There are at most $d(d-1)/2$ linear conditions. Take the polynomial part $G$ of $P Q$ in $y$. Its $x$-degree is $d-1$. At a collision with $Y$ large, $X\ne r(Y)$, hence $Q(X,Y)=0$, and $G(X,Y)=O_d(1/Y)$ since $X=O(Y)$. Its values have a fixed common denominator, so $G$ must vanish at every sufficiently large collision. This is impossible infinitely often since $F,G$ have nonzero resultant in $x$. Thus $d\to\infty$.

## 2. Growing span and a bounded-height contradiction

Assume along a subsequence $\log n=O(d)$. In this appendix use $H=2^a$. We may take one fixed integer $k\ge0$ with
$$
 H^{k-1/2}\le m\le H^{k+1/2}.
$$
Throughout, polynomial bounds in $a$ may depend on $k$. Put $z=1/H$, $x=1/m$, $w=jz/m$ and
$$
 E(T,x)=\prod_{i=1}^a\frac{1-i x T}{1+(ix-1)T/2}.
$$
The equality becomes $1=wE(z/w,x)$. In particular $w\to1$, since $z/w=m/j<(2/3)^a$ and the product tends to one. For $|z|\le a^{-4}$, $|x|\le2$ the equation has a unique simple root near one by Rouché on $|w-1|=1/2$, since the product differs from one by $O(a^2 |z|)$. Denote this holomorphic root by $w(z,x)$ and set $W(z)=w(z,0)$, $I(z)=w_x(z,0)/z$. The coefficient of $z$ in $w$ is affine in $x$. Therefore
$$
 j=mH W(1/H)+I(1/H)+O(\mathrm{poly}(a)/(mH)).
$$
Indeed the terms of order at least two in $x$ start with $z^2 x^2$ and Cauchy's estimate on the indicated polydisk bounds the tail. All fixed-order coefficients of $W,I$ are rational polynomials in $a$ by formal recursion, using power sums for the product (equivalently expand its formal logarithm). The same disk gives fixed-order tail bounds with polynomial losses.

### A specialization for the denominators

Here $W=(1-z/(2W))^a$. Put $\mu_i=-[z^{i+2}]W$. For every fixed $h$ the determinant of $(\mu_{i+j})_{0\le i,j\le h}$ is a polynomial in $a$. It is nonzero at $a=1$ since there
$$
 W=(1+\sqrt{1-2z})/2,\qquad \mu_i=\mathrm{Catalan}_{i+1}/2^{i+2}.
$$
Indeed the moments of $\sqrt{(4-t)/t}\,dt/(2\pi)$ on $(0,4)$ are the Catalan numbers by the beta integral. Weighting by $t/4$ and rescaling $t$ to $t/2$ gives $\mu_i$, so the matrix is positive definite. We need only nonvanishing, which holds for all sufficiently large $a$ for the finitely many $h\le k$.

Let $L(T^i)=\mu_i$. Choose the monic $Q(T)$ of degree $k$ with $L(T^i Q)=0$ for $0\le i<k$ and let $P(T)$ be the polynomial part of $Q(T)T W(1/T)$. Then $Q,P$ have polynomial rational height and $P$ is monic of degree $k+1$. The expansion gives
$$
 Q(H)H W(1/H)-P(H)=-L(Q^2)H^{-k-1}+O(\mathrm{poly}(a)H^{-k-2}).
$$
The determinant for $h=k$ ensures $L(Q^2)=L(T^kQ)\ne0$, with inverse polynomial lower bound on its absolute value. A common factor of $P,Q$ could be divided out to give a denominator $Q_0$ of degree below $k$ whose remainder is still $O_a(H^{-k-1})$ as a Laurent series. Then $L(T^i Q_0)=0$ for $0\le i<k$, impossible by nonsingularity. The case $k=0$ uses $Q=1$ throughout.

### Polynomial parameters

Let $S$ be the polynomial part of $Q(T)I(1/T)$. Thus
$$
 Q(H)j-P(H)m-S(H)=
 -mH^{-k-1}(L(Q^2)+O(\mathrm{poly}(a)/H))
 + O(\mathrm{poly}(a)(1/H+H^{k-1}/m)).
$$
This is $O(\mathrm{poly}(a) H^{-1/2})$, hence zero by integrality of $H,j,m$ and polynomial denominators. It also gives $m\le\mathrm{poly}(a) H^k$, by using the lower bound on $|L(Q^2)|$ when $m\ge H^k$.

Choose polynomials $U,V$ with $QV-PU=S$ and $\deg U<k,\deg V\le k$ by inverting $P$ modulo $Q$, taking $U=0$ for $k=0$. Thus
$$
 m=U(H)+\lambda Q(H),\qquad j=V(H)+\lambda P(H).
$$
The scalar $\lambda$ has polynomial rational height. It is bounded in absolute value by the bound on $m$ since $Q(H)\sim H^k$. Its denominator is polynomially bounded by applying a polynomial Bézout relation between $P,Q$ to these two equations. All these fixed-size linear systems have polynomial rational heights by minors. Also $\lambda\ne0$ by the lower bound on $m$.

### Why substitution implies an identity

Let $M=U+\lambda Q$, $J=V+\lambda P$ of degrees $k,k+1$. The collision implies
$$
 T M(T)\prod_{i=1}^a (J(T)-M(T)/2+i/2)
 - J(T)\prod_{i=1}^a(J(T)-i)=0
$$
at $T=H$. We show that for sufficiently large $a$ it is an identity. Set $A(z)=z^{k+1}J(1/z)/\lambda$, $D(z)=z^k M(1/z)/\lambda$, both with constant term 1. Normalizing the polynomial by $\lambda^{a+1}T^{(k+1)(a+1)}$ gives
$$
 D(z)\prod_{i=1}^a(A(z)-zD(z)/2+i z^{k+1}/(2\lambda))
 - A(z)\prod_{i=1}^a(A(z)-i z^{k+1}/\lambda).
$$
Each fixed coefficient is a universal rational polynomial in $a$, $1/\lambda$ and the finitely many coefficients of $A,D$ by formal logarithms and power sums. The ideals generated by the successive coefficients stabilize by the Hilbert basis theorem. Thus unless this polynomial is identically zero its first nonzero coefficient is at a bounded order and has absolute value at least $1/\mathrm{poly}(a)$. On a disk of radius $a^{-C}$ for sufficiently large fixed $C$, each factor is $1+O(a^{-2})$ by the polynomial heights. The Cauchy tail at $1/H$ is smaller than that first term by a factor $O(\mathrm{poly}(a)/H)$, so it cannot vanish there.

An identity is impossible. For each $h=1,\ldots,a$ consider all $k+1$ roots of $J(T)=h$ with multiplicity. Exclude at most $k+1$ values of $h$ where some such root satisfies $T M(T)=0$. At every remaining root, the identity forces $M(T)\in\{2h+1,\ldots,2h+a\}$. Yet the sum of $M(T)$ over those $k+1$ roots is independent of $h$ by Newton's identities, since $\deg M=k$. For large $a$ choose permitted $h\le k+2$ and $h'\ge a-k-1$. Their two intervals are disjoint and ordered. This contradicts equality of the sums, proving $\log n/d\to\infty$.
