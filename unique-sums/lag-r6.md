# A finite test for the periodic examples

15 December 2026 · [Erdős 241](README.md) · Conditional paper argument · [Exact arithmetic](tests/lag_r6.py)

The [seven-signal mixture](periodic-r6.md) passes several averaged tests and fails at a common period of 168. We can detect every short period mixture, even with incommensurable periods, using only lags from $1/2$ through 13.

Let $C(t)$ be the covariance of $U=|X|^2$ at separation $t$. Under the [equality moment law](spectrum-r5.md) it is $C(t)=|\widehat\mu(t)|^2$ where $\mu$ is the minimizing probability. If a real stationary process of variance one has covariance $C_0$ with spectral support in $\{0\}\cup\{1/8\le|\xi|\le1\}$ then

$$
\boxed{\max_{1\le j\le26}|C_0(j/2)-C(j/2)|>1/100.}
$$

In particular this applies when the intensity has band limit one and each sample has some period at most eight. Conditional on a signal, a uniform translate has covariance supported on its frequency lattice. Mixing can add an atom at zero from varying means. More generally the support conclusion follows by time averaging products along each periodic path and taking expectation, with uniform integrability by stationarity and finite second moment. There is no restriction on the number of components. The result only excludes models with this gap.

## The certificate

Put $q=\mu*\tilde\mu$, supported on $[-1,1]$, and $c_j=C(j/2)$. These are nonnegative and $c_0=1$. Parseval for the interval of length two and the [trial energy](packing-r4.md) give

$$
 \sum_{j\ge1}c_j^2=\int q^2-1/2=\kappa-1/2<0.075 .
$$

Take $x=\cos(\pi\xi)$ and let $P(x)=\sum_{k=0}^{12}p_k\cos(k\pi\xi)$ with
$$
 p=(509,1000,945,859,749,625,496,371,258,164,91,41,12).
$$
Define $a_j$ by
$$
 g(\xi)=(x-231/250)(1-x)P(x)^2=\sum_{j=0}^{26}a_j\cos(j\pi\xi).
$$

On the proposed support, $g\le0$ since $\cos(\pi/8)<231/250$ and $g(0)=0$. Thus $\sum a_j C_0(j/2)\le0$. On the required law, nonnegativity followed by Cauchy–Schwarz gives
$$
 \sum a_j c_j\ \ge a_0-\sqrt{(3/40)\sum_{j\ge1,\ a_j<0}a_j^2}
 > \tfrac1{100}\sum_{j\ge1}|a_j|.
$$
The last inequality is the [rational cosine product check](tests/lag_r6.py). Subtract the two estimates and use $C_0(0)=1$ to finish. The coefficients came from optimizing this margin and rounding. Checking them uses only fractions.

For the next search the full covariance profile is unnecessary to apply this test. Reject any proposed model with $\sum a_j C_0(j/2)\le0$ even if it matches every aggregate in the table of the periodic construction. Passing this test alone leaves other requirements unchecked.
