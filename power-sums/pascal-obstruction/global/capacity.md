# A394957. Exact limit of an orbit and intersection count

This is a constraint on one method, conditional on its accounting
rule for finite places. The geometric inequalities are unconditional.
They do not assert that hypothetical integer solutions realize that rule.
See [height.md](height.md) for an actual bound on all shapes with
$a>c$.

## Savings per degree

Let $V$ be the admissible projective component of degree $f$
over $\mathbb Q$. It is absolutely irreducible and defined over
$\mathbb Q$ because it passes through the simple rational direction
1. Let $e$ be the size of the orbit of the other positive slope
$\alpha$, and put $k=f-e$. All points in this orbit are simple
points of the intersection with infinity.

For a rational form $H$ of degree $R$ nonzero on $V$, let
$t$ be its vanishing order as a section at $\alpha$. Its affine
value near this branch grows like a nonzero constant times
$X^{R-t}$. For finite places, consider the following idealization of
[intersection estimates](https://github.com/mikec-ai/math-research/blob/board/peer-notes/pascal-astra3/rigidity-projective.md).
Grant up to $1/f$ powers of $X$ in divisibility per unit of
vanishing at any affine point of the normalization. Let $M$ count
the units used, possibly fractionally and without double counting.
No bounds on the number of cells, orders, or heights of point
coordinates are imposed. Even allowing zero error in this rule,
the exponent saved after dividing the affine value by that divisor is
$$
 \sigma=t+M/f-R\le \frac{k}{e}(R-M/f).
$$
Indeed $et+M\le fR$ by the degree of the divisor of the section.
The omitted orders at all other points have the unfavorable sign.
In particular finite places credited at the geometric average cannot
raise the best possible savings per degree. The same argument applies
to any product of field norms of polynomial auxiliaries, taking the
total degree and orders of the rational product. It permits different
orders on different branches before taking the norm.

The upper bound on $\sigma/R$ is sharp in the limit of large
$R$ at fixed $V$. For $R\ge f-2$, degree $R$ forms
modulo the equation of $V$ have dimension
$$
 N=fR+1-g,\qquad g=(f-1)(f-2)/2,
$$
by subtracting multiples of degree $R-f$ with negative degrees
contributing zero. The conditions of vanishing to order $t$
at the orbit cost at most $et$ rational linear conditions.
For instance, lift the simple branch as a power series over
$\mathbb Q(\alpha)$ and split each coefficient into $e$
coordinates. Choosing $t=\lfloor(fR-g)/e\rfloor$ and $M=0$
approaches the bound. This controls exponents only. The construction
does not bound the heights of these forms or prevent zero evaluation
at the putative integral point.

## Exact cost of a particular nonvanishing strategy

Take the difficult case $e=f-1$, which the
[orbit calculation](https://github.com/mikec-ai/math-research/blob/board/peer-notes/pascal-astra3/runge3-density.md)
finds for many shapes. Suppose $f\ge3$. Consider the following
specific strategy.

* Certify existence by the dimension test $et+M<N$, using
  integral orders and counting every affine condition at full price.
* To certify a zero at a large integral point, require a strictly positive
  saving. To force multiplicity $L$, use consecutive tangent derivatives
  with the ordinary degree estimates. For an optimistic estimate, keep
  the full original finite credit through every derivative.
* Charge the generic resultant height term $f\log\|H\|_1$ using an
  estimate $\log\|H\|_1\le R\log B$ for a common $B>1$.
  Divide the charge by the guaranteed multiplicity $L$.

The minimum coefficient of $\log B$ in this charge is exactly
$$
 \min fR/L = f(g+1).
$$
Here the minimum refers to these parameter tests alone. It is
independent of the choice of $B$. The existence of an auxiliary with
that height is a separate issue.

To check the derivative estimate, write the integral affine component
equation as $V(X,Y)$. For
$\Delta=V_Y\partial_X-V_X\partial_Y$, an affine function of size
$O(X^p)$ given by a Laurent expansion on the simple branch has
$\Delta$-derivative $O(X^{p+f-2})$, by differentiating in $X$
and multiplying by $V_Y$. Thus the stated test for the last
derivative is $\sigma>(L-1)(f-2)$. At a smooth point with
$V_Y\ne0$, vanishing of these consecutive derivatives does imply
multiplicity at least $L$ in the projected resultant, by using
$X$ as local coordinate.

There is no lower-degree loophole. For $0\le R<f-2$, the dimension
$N=(R+1)(R+2)/2$ is at most $(f-1)R+1$. The dimension test
then precludes $\sigma>0$. For $R\ge f-2$, the dimension test
reads
$$
 R\ge g+e(t-R)+M.
$$
Let $v=(L-1)(f-2)$. Since $t-R+M/f>v$ and
$e=f-1$, the integer $e(t-R)+M$ exceeds $ev$.
Hence
$$
 R\ge g+1+e(L-1)(f-2)=g+1+2g(L-1)\ge L(g+1).
$$
Equality in the parameter test is attained by $L=1$,
$R=t=g+1$, $M=1$. There is an affine rational smooth point
available for that one condition, since the slice of the full
equation at $X=0$ has $d$ distinct integral roots and each
component is monic in $Y$ after scaling. Without finite credit
the minimum for $f\ge4$ is $f(g+e)$, by
$t-R\ge v+1$ and $2g\ge g+e$.

Thus even exact affine credits and higher multiplicity leave a cubic
coefficient in this resultant estimate. None of this is a lower
bound on true solution heights. Dependencies among vanishing
conditions, specific cancellation in the resultant, a different
nonvanishing argument or arithmetic exceeding the geometric credits
are outside the test. In particular the existing large-height
distribution estimates do not supply error control for a saving as
small as $1/f$.
