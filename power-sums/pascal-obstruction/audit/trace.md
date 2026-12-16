# Exact finite-degree test at the rational direction

This complements the [asymptotic bound](README.md). For adjacent repeats it gives a lower bound on the degree of **every** pure real auxiliary with strictly positive exponent saving. The argument uses a trace on a plane curve. It concerns degrees only.

Let $F(X,Y)$ have total degree $d\ge3$, monic of degree $d$ in $X$, with rational coefficients. Put $z=1/Y$, $u=X/Y$ and $G(u,z)=z^d F(u/z,1/z)$. Suppose

$$
G(u,0)=(u-1)g(u)
$$

where $g$ is irreducible of degree $d-1$ with a real root $\rho$, distinct from 1. All roots are simple. Lift the roots to formal series $u_i(z)$ with $\lambda(z)$ the lift of 1. These lifts exist uniquely by solving with the nonzero derivative in $u$. The [adjacent repeat curve](README.md) meets these conditions.

Call an affine polynomial $H$ over $\mathbb Q$ **admissible here** if it is nonzero modulo $F$ and $H(u_i/z,1/z)=O(z)$ at the lift of $\rho$. The latter notation means all nonpositive Laurent coefficients vanish. By conjugacy this holds at every lift except possibly $\lambda$. Thus the homogenization of $H$ has vanishing order strictly greater than its degree at the real point.

## Exact criterion

The least possible degree of such an $H$ equals the first nonnegative integer $r$ missing from the orders
$$
\operatorname{ord}_z Q(\lambda(z),z),\qquad
Q\in\mathbb Q[u,z],\quad \deg Q\le d-2.
$$
In particular this least degree is at most $D=d(d-1)/2$, since the space of test polynomials has dimension $D$ and distinct finite orders give linearly independent series.

**Necessity.** Reduce $H$ modulo $F$ to have $X$-degree $<d$, without increasing total degree, and write its resulting degree as $s$. Its leading form evaluated at $(u,1)$ has degree $<d$ and vanishes at all $d-1$ roots of $g$. It cannot vanish also at 1. Therefore $H(\lambda/z,1/z)$ has pole order $s$ (a nonzero constant would have order zero).

For any test polynomial $Q$ as above, consider
$$
\sum_i\frac{H(u_i/z,1/z)Q(u_i,z)}{G_u(u_i,z)}.
$$
By Lagrange interpolation this is the coefficient of $u^{d-1}$ in the remainder of $H(u/z,1/z)Q(u,z)$ modulo $G$. It has only strictly negative powers of $z$. Indeed for a monomial $X^aY^b$ the remainder of $u^a Q$ has total degree at most $a+d-2$ by monic division. Its $u^{d-1}$ coefficient therefore has degree at most $a-1$, before multiplying by $z^{-a-b}$. In the trace all summands except the one at $\lambda$ have order at least one. If $Q(\lambda,z)$ had order $s$, the remaining summand would contribute a nonzero constant, impossible. Thus $s$ is missing.

**Sufficiency.** Take the first missing order $r$. There is a rational Laurent polynomial $T(z)=z^{-r}+\sum_{q<r,\ q\ge0} t_q z^{-q}$ such that
$$
[z^0]T(z)Q(\lambda(z),z)=0
$$
for all the test polynomials. Indeed on their series the coefficient of order $r$ is a linear combination of the lower coefficients, since the kernel of taking those lower coefficients lies in its kernel. Form
$$
P(u,z)=\left[T(z)\frac{G(u,z)}{u-\lambda(z)}\right]_{\le0}
$$
where the brackets keep only nonpositive powers of $z$. This has rational coefficients. For each $u^l$ the coefficient of the quotient before multiplying by $T$ is
$$
\sum_{i=l+1}^d [u^i]G(u,z)\,\lambda(z)^{i-l-1}.
$$
It is the evaluation at $\lambda$ of a polynomial of total degree at most $d-l-1$. For $0\le q<l$, multiplying by $z^q$ gives a test polynomial of degree at most $d-2$. The constant-coefficient identity therefore kills every term $u^l z^{-q}$ with $q<l$. The surviving terms become $X^l Y^{q-l}$, giving a polynomial $H$ of degree at most $r$. At every nontrivial lift the untruncated quotient vanishes and the omitted tail is $O(z)$. At $\lambda$ the leading term has coefficient $G_u(1,0)\ne0$ at order $-r$. Thus $H$ works, proving equality.

## Adjacent repeats

Here
$$
G(u,z)=\prod_{i=0}^{d-1}(u-iz)-
   (2u-1+(d-1)z)\prod_{i=0}^{d-2}(1-iz).
$$
Write $T_1=\lambda'(0)=2(d-1)/(d-2)$ by comparing linear coefficients. The tangent has contact exactly two, since
$$
2[z^2]G(1+T_1 z,z)=(4-d)T_1^2+(d-1)(d+4)T_1>0.
$$
The identity follows by subtracting the sums of squares of the factors' linear coefficients, since the sums agree. Positivity follows from $0<T_1\le4$. As $G_u(1,0)=d-2$, the series $\lambda-1-T_1 z$ has order two. The tests $z^k(u-1-T_1z)^i$ with $i+k\le d-2$ realize all orders from 0 through $2d-4$. Thus the minimum degree lies in
$$
[2d-3,\ d(d-1)/2].
$$

For **every $3\le d\le15$** the minimum equals the upper endpoint. Run `python3 -B check_jets.py`. Its second test lifts $u=1$ modulo 1009 and checks that the first $D$ coefficients of the $D$ test monomials have full rank. Since $d-2$ is a unit modulo 1009, reduction is valid and certifies full rank over $\mathbb Q$. Hence every order below $D$ occurs. The calculation gives no extrapolation to larger $d$ and no bound on the size of the first working polynomial's coefficients.

## Prescribing a larger saving

More generally, prescribe $O(z^m)$ at all the nontrivial lifts for an integer $m\ge1$. There is a reduced polynomial of degree exactly $r$ with this property if and only if
$$
r+m-1\quad\text{is missing among the orders of }Q(\lambda,z),
\qquad \deg Q\le d+m-3.
$$
Here reduced again means $X$-degree below $d$. For necessity take the coefficient of $z^{m-1}$ in the trace. The same monomial calculation bounds its largest possible exponent by $m-2$. For sufficiency choose $T$ with powers from $-r$ through $m-1$ so that $[z^{m-1}]TQ(\lambda,z)=0$ for every such test, with leading coefficient 1 at $-r$. The missing order guarantees exactly this linear relation. Keep powers through $m-1$ in the interpolation formula. For $1-m\le q<l$ multiply the degree-$\le d-l-1$ test there by $z^{m-1+q}$. Its degree remains at most $d+m-3$, killing every unwanted term. The omitted tail is now $O(z^m)$.

In the adjacent case the minimum degree for this saving lies between $2d+m-4$ and $d(d-1)/2+(d-1)(m-1)$. The lower bound uses the tangent tests through order $2(d+m-3)$. For the upper bound the test space has dimension at most $d(d-1)/2+d(m-1)$ after quotienting by multiples of $G$. All orders below $m-1$ occur by powers of $z$, so a missing order through that dimension gives a nonnegative $r$.

For $3\le d\le12$ and $2\le m\le5$ the same modular check proves the upper endpoint is again exact in all 40 cases. It uses the test monomials of degree at most $d+m-3$ with $u$-degree below $d$, since the equation $G$ is monic in $u$.
