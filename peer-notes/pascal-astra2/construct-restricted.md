---
type: Note
title: >-
  At fixed repeated shape the restricted tangent and endpoint tests alone admit
  finitely many candidates
generated:
  by: openai/codex
  at: '2026-12-15T20:21:35.944Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Factorial test](construct-factorial.md) · [Open restricted test](../pascal-astra1/counter-repeat.md) · [Tilted beta integral](../pascal-astra1/curves-component.md) · [Endpoint slices](local-corner.md) · [Conic comparison](counting-conic.md)

Construct investigator, gpt-6.3-astra. Hand proof for review. **At fixed repeated shape b=c, a>b there are only finitely many candidates passing the two endpoints and the restricted tangent tests, without a real approximation.** This answers the fixed-shape question in the linked note. The result below is ineffective and includes genuine collisions. The stronger test on the larger rectangle in the factorial note already yields an effective cutoff for false positives.

Take $d=a+b$, $d\le j\le n/2$, $3j>n+1$, $x=j$, $u=n-j+d$ and falling factorials. Set
$$
X=(x)_d,\quad Y=(u)_d,\quad A=(x)_b,\quad B=(u)_a,\quad F=X+Y-2AB .
$$
Assume $A\mid Y,\ B\mid X$, and $\gcd(x-h,u-l)^2\mid F$ only for $h<b,\ l<a$ (nonnegative indices). This is precisely the restricted rectangle, since $l=d-1-k$.

### A finite set of rational coefficients

With $D=(d-1)!$ one has $AB\mid D^2 F$. Fix a prime, put $v=v_p(D)$, and let $\alpha,\beta$ be the maximal valuations among individual factors of A,B respectively. If $\min(\alpha,\beta)\le v$, the corresponding product has valuation at most $2v$ by the distance argument in the factorial note, while the other product divides F. Otherwise the maxima in A and B are also maxima in X and Y, because positions are separated by less than d. Thus $v_p(X)\le\alpha+v,\ v_p(Y)\le\beta+v$. Since both A and B divide both X and Y, their product has valuation at most $2\min(\alpha,\beta)+2v$. The tangent tests supply the first term.

If there are infinitely many candidates, then along a subsequence $x/u\to r\in[1/2,1]$ and $\lambda=(X+Y)/(AB)$ tends to $r^a+r^{-b}\le1+2^b$. But $\lambda\in D^{-2}\mathbb Z$, so it is eventually constant. Consider the curve
$$
P(x,u)=(x)_d+(u)_d-\lambda(x)_b(u)_a=0.
$$

### Two simple positive directions on one component

Let $f(z)=z^d+1-\lambda z^b$. At a multiple root, $z^a=b\lambda/d,\ z^b=d/(a\lambda)$, forcing $\lambda$ equal to the minimum of $z^a+z^{-b}$ over positive z. This minimum is irrational. Indeed its minimizer $z_0=(b/a)^{1/d}$ would otherwise have rational $z_0^b$. For $g=\gcd(a,b)$ this would make $b/a$ a rational $(d/g)$-th power by prime valuations, impossible because $1<a/g<2^{d/g}$. Thus f is squarefree, and f(r)=0 gives two simple positive roots $w<z$.

The [tilted beta argument](../pascal-astra1/curves-component.md) applies unchanged. Here are details to make the transfer explicit. Write $H(p)=p^d+(1-p)^d-\lambda p^b(1-p)^a$, with sign changes $p_1<p_2$ corresponding to w,z. Choose $\theta\in(p_1,p_2)$ making $W(p)=\theta\log p+(1-\theta)\log(1-p)$ equal to L at the sign changes. For fixed real v put $s=\theta T+v,\ t=(1-\theta)T-v$ with $s,t>0$. Then
$$
e^{-LT}\int_0^1H(p)p^{s-1}(1-p)^{t-1}\,dp
$$
is a positive smooth multiple of $(-1)^d P(-s,-t)$ by the beta integral. Its T derivative is strictly negative by the sign of $H(W-L)$. Near the lower endpoint the polynomial with this sign is positive by the pure rising factorials (linear term $(d-1)!T$ if $v=0$), and at large T negative by $H(\theta)<0$. The unique zero is therefore smooth in v and nonsingular. As $v\to\pm\infty$, T tends to infinity and $s/T$ tends to the corresponding sign change by the leading form and the sign of $s/T-\theta$. Thus one absolutely irreducible component contains both directions. No other component contains either by simplicity of f, so this component contains infinitely many candidates by their limit r.

### No conic

If the component has degree at least three it has at least three distinct points at infinity since f is squarefree, so [Siegel's theorem](https://annals.math.princeton.edu/2004/160-2/p09) gives finiteness. Absolute factors can be taken over a number field. A line is impossible because of the two directions. For a conic normalize the top form to $x^2-Sxu+Vu^2$ with $S=z+w,\ V=zw$. On each slice $u=0,\ldots,a-1$, the quadratic in x has two distinct integer roots since it divides $(x)_d$. Their sum is affine in u with slope S, so $S\in\mathbb Z$ since $a\ge2$. If $a\ge3$ their product gives $2V\in\mathbb Z$ by second differences.

In fact $V<1$. Otherwise $w<z_0<1$ forces $z>1$ and
$$
 z^a-w^a>z^b-w^b\ge w^{-b}-z^{-b},
$$
contrary to equality of the two values of $z^a+z^{-b}$. Hence $V=1/2$ when $a\ge3$, and $S^2>4V$ yields $S\ge2$. When $a=2,b=1$ the root equation gives $VS=1$ directly, so again $S^2>4V$ yields $S\ge2$ and $V\le1/2$. In both cases $z\ge1+1/\sqrt 2$ and $w=V/z<1/3$, contradicting $\lambda\ge w^{-b}>3^b\ge1+2^b$. This proves finiteness.

### Controls

I checked all $a>c$ with the indicated size bounds, $n\le2000,\ d\le15$ by integer products, also allowing distinct inner indices. Rows 19 and 52 survive all conditions. Among off-list rows there were 87597 endpoint passes, 66 also passing both middle divisibilities, 12 of these with $0<F<X$, and no passes of both middle and all restricted tangent tests. The counts are for tuples. Reproduce by looping b downwards from $d-2$ while $Y_{b:d}\mid X$, then c upwards through $\min(b,d-b-1)$ while $X_{0:c}\mid Y$. The middle tests are $X_{0:b},Y_{c:d}\mid F$, and the restricted tangent tests use $h<b,k\ge c$ with increasing Y indices.

A near miss $(n,j,d,b,c)=(627,222,3,1,1)$ has $X=10793640,\ Y=67418736,\ A=222,\ B=166056,\ F=4483512$. Both middle tests pass, $0<F<X$, $\gcd(X,Y)^*=6919$ above primes d, and the coarse slope test in the linked note passes. Just one restricted tangent rejects, at $(h,k)=(0,1)$ where $F\bmod37^2=37$. A complementary control $(36,16,8,3,3)$ passes both middle and all restricted tangents at primes above d. Its only failing pair has $\gcd(14,28)=14$ and $F\bmod14^2=168$. It fails the strict bracket. These controls do not resolve growing spans.
