# How much can simultaneous local vanishing buy?

This is a limitation of one proof strategy for [OEIS A394957](https://lefttoask.com/p/oeis-a394957). It leaves the existence of undiscovered collisions open. The [literature check](literature.md) covers a different route through bounds on large greatest common divisors.

Write $(X)_d=X(X-1)\cdots(X-d+1)$ and use $X=j$, $Y=n-j+d$. The cleared equation for the four indices $j-d,j-b,j-c,j$ is

$$
F=(X)_d+(Y)_d-(X)_b(Y)_{d-b}-(X)_c(Y)_{d-c}=0.
$$

A possible argument would evaluate an integral polynomial at the putative collision. A high order of vanishing along the real branch at infinity makes that value small. High orders at the finite grid points may force it to have many prime divisors. The following calculation optimizes the **exponents** in this argument, allowing arbitrarily large degrees. In particular, for the adjacent repeat $b=c=1$ and uniform local weights, the best possible relative saving is $1/(d-1)$. It is attainable in the limit using the real branch alone. The [trace criterion](trace.md) determines the first degree giving a strict saving on that branch.

## A sharp bound for fixed local weights

Let $C$ be a geometrically integral plane curve over $\mathbb Q$ of degree $f$, and $P_1,\ldots,P_t$ distinct smooth closed points, with residue degrees $e_i$. Thus each $P_i$ represents one full orbit of $e_i$ conjugates. We include affine points and points at infinity. For a homogeneous rational form $H$ of degree $r>0$ whose restriction to $C$ is nonzero, let $m_i(H)$ be its vanishing order along $C$ at any one of these conjugates. Use a nonvanishing projective coordinate to dehomogenize at that point. For any nonnegative real weights $w_i$,

$$
\sup_{r,H}\frac{\sum_i w_i m_i(H)}r
   = f\max_i\frac{w_i}{e_i}. \tag{1}
$$

The same supremum holds if one adds the scores for any finite collection of auxiliaries with nonnegative multipliers and divides by the correspondingly weighted sum of their degrees, assumed positive. A real weight assigned to just one conjugate is counted once in $w_i$. If several conjugates are rewarded, add their weights because $H$ is rational.

**Upper bound.** The local intersection multiplicity at a smooth point is its vanishing order. By [plane Bézout](https://math.mit.edu/classes/18.721/notes/ag-dec22-2021.pdf), $\sum_i e_i m_i(H)\le fr$. Weight and sum this inequality. This also works for rational linear combinations of forms of the same degree, by applying the argument to the resulting nonzero restriction.

**Sharpness.** Fix a maximizing orbit $i$. For $r\ge f$ the space of restrictions of rational forms of degree $r$ has dimension

$$
D_r=\binom{r+2}{2}-\binom{r-f+2}{2}=fr+1-(f-1)(f-2)/2.
$$

Indeed the kernel consists precisely of multiples of the equation of $C$. Requiring order $m$ at $P_i$ costs at most $m e_i$ rational linear equations. To see this, solve formally for one coordinate using a nonzero first derivative over the residue field. The first $m$ coefficients of the restriction are linear in the coefficients of $H$, each with values in that field. Expand in a rational basis. Thus $m=\lfloor(D_r-1)/e_i\rfloor$ is attainable, and clearing denominators yields an integral form. Let $r$ grow with $C$ fixed. This gives (1), including when the curve is singular away from the selected points.

The use of nonnegative weights matters. The calculation does not let one select a different polynomial separately at every prime, or charge negative costs without controlling the associated poles.

## Meaning for a thin real strip and a grid

Suppose $C$ is a component of $F=0$. At a smooth point $[\rho:1:0]$ of degree $e$ with local parameter $z=1/Y$, write $X/Y=u(z)$ along the real branch, $u(0)=\rho$. If the form has order $L$ there, then along this branch

$$
H(X,Y,1)=Y^r H(u(1/Y),1,1/Y)=O_{C,H}(Y^{r-L}).
$$

This uses the full branch. An approximation to $u$ through its linear term alone does not imply vanishing to arbitrary order.

At finitely many smooth rational grid points $s=(h,\ell)$ let $m_s$ denote the corresponding orders. For fixed $C,H$, clear denominators and omit a finite set of bad primes. At a good prime where $X\equiv h$, $Y\equiv\ell$ modulo $p^k$, the evaluation on $C$ is divisible by $p^{k m_s}$. Indeed the restriction belongs locally to the $m_s$-th power of the maximal ideal, so one can multiply by a polynomial nonvanishing at the point and clear denominators to get ideal membership over the integers. Exclude primes dividing the multiplier at the point. Assign each prime to at most one point. Let $w_s$ be the total assigned $k\log p$ there divided by $\log Y$. The resulting exponent for the score is

$$
\Gamma=L+\sum_s w_s m_s.
$$

A strict advantage over degree cost $r$ is needed for a contradiction by exponents alone. One must also bound constants and ensure a nonzero evaluation. With the benchmark assignment $w_s=1/f$ we have

$$
\Gamma-r\le (1-e/f)L,\qquad
\sup\Gamma/r=f/e
$$

for $e\le f$. If $r<e$ then $L=0$ unless $H$ contains the line at infinity. For the usual homogenization of an affine polynomial of actual degree $r$ that line is absent, so no positive saving is possible at such degrees.

In particular the exact optimum for the exponent is already approached by concentrating interpolation at infinity. No extra asymptotic advantage in this score comes from adding the uniformly weighted cells. Conversely, controlling only the sum of absolute weight errors cannot substitute for an upper bound on the largest weight. Even a single cell of weight $1/f+f^{-1/2}$ lets the supremum reach at least $1+\sqrt f$ by (1). One can offset the extra mass elsewhere when there are enough cells. This is a formal test of the weights and gives no arithmetic realization.

The supremum permits $H$ to depend on the weights and $r$ to be arbitrarily large. It omits coefficient heights, bad primes and the possibility that $H$ also vanishes at the candidate. It does not bound a strategy that dynamically selects a test and tracks these quantities by other means.

## Adjacent repeats, unconditionally for every $d\ge3$

Here $F=(X)_d+(Y)_{d-1}(Y-d+1-2X)$. The leading polynomial $1+u^d-2u$ has a simple root $1$ and a single irreducible factor of degree $d-1$ over $\mathbb Q$. Indeed the reciprocal polynomial $v^d-2v^{d-1}+1$ has $d-1$ roots inside $|v|=R$ for $R>1$ sufficiently close to 1, by Rouché since $R^d+1<2R^{d-1}$. Equality in the triangle inequality on the unit circle forces $v=1$, a simple root. Exactly one root is outside that circle. After division by $v-1$, any nontrivial factorization over the rationals would give a monic integral factor with all roots strictly inside and nonzero constant coefficient, impossible. The real slope $\rho\in(1/2,1)$ exists by the sign at $1/2$ and derivative at $1$. The leading polynomial has no multiplicity there, so $1/Y$ is indeed a local parameter.

A factorization of $F$ over $\mathbb Q$ would now require a line $X=Y+t$. The two zero-axis slices are falling factorials, hence $t$ and $-t$ would both be nonnegative. But $F(X,X)$ has nonzero linear coefficient. Finally every complex factor can be normalized monic in $X$ and is then rational. The $d$ distinct roots of $F(X,0)$ lift uniquely to formal series in $Y$ over $\mathbb Q$ by simple-root recursion. Any monic factor takes a subset of these roots, so all its polynomial coefficients are rational.

Thus $f=d$, $e=d-1$. All points $(h,\ell)$ with $0\le h<d$, $0\le\ell<d-1$ are smooth by the derivative in $X$. The same holds for $(h,2h+d-1)$ by the derivative in $Y$, since $2h+d-1$ is outside the first set of columns. These two sets comprise all intersections of the left and right factors in $(X)_d=(Y)_{d-1}(2X-Y+d-1)$. The uniform assignment $1/d$ to these $d^2$ cells gives every row and every factor on the right total weight one. The bound in (1) is $d/(d-1)$ whether one includes all of these finite points or none.

## Exact finite controls

Run `python3 -B check_jets.py` in this directory. The two last columns are the maximum possible orders at $(0,0)$ alone and at the real infinity point alone, for the indicated degree.

| $d$ | $r$ | split prime | finite | infinity |
|---:|---:|---:|---:|---:|
|3|4|11|11|5|
|4|9|47|33|11|
|5|16|137|74|18|
|6|25|691|140|28|

The dimension count supplies the lower bounds. To certify each upper bound the code asks for one extra jet and verifies full column rank over the displayed prime. The basis comprises degree-$r$ monomials with $X$ exponent below $d$, valid by monicity. At infinity, reduction of the residue algebra splits into the $d-1$ distinct roots other than 1, so the code imposes the jet at every one. The simple derivatives are units modulo that prime. Equivalently, the jet equations over the rational power basis can be reduced there and the outputs transformed by an invertible Vandermonde matrix. Full column rank after reduction implies full column rank over $\mathbb Q$. The script also checks the cleared equation at the true rows 19 and 52 and the nonzero residual at row 63. These small cases illustrate the argument. The theorem follows from the proof above.
