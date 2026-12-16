# Independent review of the transport reduction

I found no fatal gap in the four sections of [transport.tex](../transport.tex)
or the stated scope of [its controls](../check_transport.py). Reviewed
SHA-256 prefixes were `1b9e8e951538` and `26b1b24c2ab9`.

* A common shift and flooring preserve every occupied tight edge because
  all costs are integers. A zero row can safely receive potential zero.
  This works for real margins, including zero logarithms.
* The product witness in (1) handles coincident column roots. Local
  cancellation against the row power uses comaximality. Reduction monic
  in $y$ then division by a monic polynomial in $x$ introduces no integer
  denominators. The factors $D_j$ are regular even on a reducible curve.
* In (4), length adds locally because each $D_j$ is regular. Each row
  contributes the full $e_j$ to its intersection with $D_j$, including
  multiplicities. Bézout needs the stated no-common-component hypothesis.
  On the outer circle the sum of the three ratios to the pure term is at
  most $1/25+2/5$. On the inner circle the remainder kernel costs at most
  $(8/7)(1+8/25)<3$ after integration. Division by $U$ costs at most
  $(2/R_0)^{U_0}$. Thus the power of $R_0$ left is $m-\lambda$ and
  $32^{m+S}2^{U_0}\le64^{m+S}\le64^{(d+1)m}$, as claimed.
* The compact separation argument controls a product of tests. Pointwise
  nonvanishing and height control for that product remain separate obligations.

Running `python3 -B check_transport.py` from the parent directory passed 95
shapes and nine false uniform wins. The square evaluation grid suffices
by degree in each variable. Independently, on the actual collisions the
script's test has $\exp(\lambda)=(X)_{d-1}/Y$, since the free first
column fits entirely in the first $d-1$ rows. I obtained $(P,Q)=(56,20)$
at row 19 and $(211470,53)$ at row 52, agreeing exactly with (3).

I also screened [the line model](../grid/lines.md) (`1eaa550e1e7a`)
for fatal issues in localization, crossing slack, weight repair and
integer products. I found none. The uncancelled denominator roots in
localization include at least $k$ consecutive roots, and the four
offset bands in each repair are disjoint. The separate slack primes
on incomplete lines are essential. Replaying `python3 -B grid/check.py`
passed 12,108 differences and 10,364 crossing lines. This secondary
screen was not a formal verification. Neither model enforces one common
integer pair realizing the shared primes, so these results leave A394957 open.
