# What a large-gcd theorem would need to control

With the variables from the [jet calculation](README.md), put

$$
G_d(X,Y)=\gcd((X)_d,(Y)_d),\qquad H=1+\max(X,Y).
$$

For adjacent repeats the exact equation forces $(Y)_{d-1}\mid (X)_d$, so $G_d\ge(Y)_{d-1}$. A general bound by $H^{2+\epsilon}$ with $0<\epsilon<1$ would be very strong at high rows. But a curve of exceptions to **that general bound** must already have degree $\gg d^4$, even for $d\le X\le Y-d$ and $1/2<X/Y<1$. This remains true if all individual factors in both windows have only small prime powers. The lines forcing this lower bound miss the thin real strip. The slope and the particular curve therefore matter.

## A necessary exceptional set, with no conjecture

Fix integers $d,k$ with $3\le k$ and $d/k$ sufficiently large. Suppose a nonzero polynomial $Q(X,Y)$ contains every exception, for sufficiently large admissible $X,Y$ as above, to
$$
G_d(X,Y)\le C_d H^{k-\eta},\qquad \eta>0.
$$
Then $\deg Q\gg d^4/k^3$ with an absolute constant. The same holds if the bound is required only when every prime power dividing an individual window factor is at most $H^\delta$, for any fixed $\delta>0$. The constant and the starting height may also depend on $k,\eta,\delta$.

Choose coprime integers $u<v$ in $[d/(2k),3d/(4k)]$. There are $\gg(d/k)^2$ choices. Indeed for an interval of length $L=d/(4k)$, the ordered pairs sharing an integer divisor $m\ge2$ are at most $\sum_{2\le m\le3L}(L/m+1)^2\le (\pi^2/6-1)L^2+O(L\log L)$, leaving a positive fraction and allowing us to impose $u<v$. Choose integers $0\le h<d-(k-1)u$, $0\le\ell<d-(k-1)v$. Each interval has length at least $d/4$. The line
$$
X=h+uq,\qquad Y=\ell+vq
$$
is admissible at all sufficiently large positive integer $q$, since $2u>v>u$. For $i=0,\ldots,k-1$, the factors at indices $h+iu,\ell+iv$ are $u(q-i)$ and $v(q-i)$. Thus $(q)_k\mid G_d$ and $G_d\gg_{d,k}H^k$. Infinite exceptions on a line force its linear equation to divide $Q$. For a fixed primitive direction, two starts on a line differ by an integral multiple of $(u,v)$, so each line has at most $2k$ starts. Distinct primitive directions give distinct lines. This proves the degree bound.

**Testing smoothness simultaneously.** On each such line we can take $q$ arbitrarily large with the stated prime-power restriction. Here is a construction adapted from [Balog and Wooley, Theorem 2 and Lemma 2.2](https://www.math.purdue.edu/~twooley/publ/1998%20consec.pdf). Their theorem concerns prime factors. We include the extra argument for powers.

Translate $q=t+q_0$ with $q_0$ a sufficiently large fixed integer so that every factor in both windows has the form $a_i t+b_i$ with positive integers $a_i,b_i$. For this finite list choose pairwise coprime odd squarefree $\gamma_i$ with $\varphi(\gamma_i)/\gamma_i<\delta/2$. Disjoint finite sets of odd primes suffice by divergence of the sum of prime reciprocals. Put $\Gamma=\prod_i\gamma_i$. Choose nonnegative integers $\lambda_i,\mu_i$ congruent to $-1,1$ respectively modulo $\gamma_i$ and both zero modulo every other $\gamma_j$. Set
$$
t=2^{N\Gamma}\prod_i a_i^{\lambda_i} b_i^{\mu_i}.
$$
Then $a_i t/b_i=Z_i^{\gamma_i}$ for an even integer $Z_i$, by the exponents in the construction. Each form equals $b_i(Z_i^{\gamma_i}+1)$.

Write $Z=Z_i$, $\gamma=\gamma_i$. For an odd prime $p\mid Z^\gamma+1$ the order $m$ of $Z$ modulo $p$ divides $2\gamma$. Lifting the exponent gives
$$
p^{v_p(Z^\gamma+1)}
 \le 2\gamma\,p^{v_p(Z^m-1)}
 \le 2\gamma |\Phi_m(Z)|
 \le 2\gamma (2Z)^{\varphi(\gamma)} .
$$
Indeed no proper divisor of $m$ gives $Z^j\equiv1\pmod p$, so the entire prime power in $Z^m-1$ occurs in the cyclotomic factor $\Phi_m$. Also $\varphi(m)\le\varphi(2\gamma)=\varphi(\gamma)$. Taking $N$ large handles the fixed coefficient $b_i$ and all constants. This proves the claimed restriction. By diagonal choice on a fixed line the largest prime power can even be $H^{o(1)}$.

**Scope.** These lines have rational limiting slopes. In the adjacent repeated case the real branch has irrational slope for each $d\ge3$, and no one of those lines can follow it indefinitely at fixed $d$. The construction challenges a uniform gcd estimate with small exceptional locus. It does not reproduce the collision equation, both endpoint divisibilities, or the grid weight of a hypothetical high collision.

Run `python3 -B check_lines.py` here. For $q=10000$ it checks the indicated divisibility on one start of every distinct line constructed, checks admissibility, and verifies the multiplicity bound on starts. The smooth subsequence follows by the argument above and is not sampled.

| $d$ | $k$ | starts | distinct lines |
|---:|---:|---:|---:|
|32|3|648|406|
|32|4|578|290|
|64|3|15268|9011|
|64|4|7047|3479|

## Where the available results stop

* [Silverman, Theorem 2](https://arxiv.org/pdf/math/0407415#page=3) is conditional on Vojta's conjecture for a blowup. In the projective coordinates $[Z:U:V]=[1:X+1:Y+1]$, the two forms $\prod_{i=1}^d(U-iZ)$ and $\prod_{i=1}^d(V-iZ)$ have a reduced transverse grid of common zeros, disjoint from the coordinate lines. Applying the blowup argument at the disjoint points gives, conditionally for fixed $d$, $G_d\ll_{d,\epsilon}H^{2+\epsilon}$ off a proper exceptional set. The coordinate product costs at most $H^2$. The theorem supplies no control ruling out the collision curve in that exceptional set. Taking $k=3$ above shows why an exceptional polynomial of degree $o(d^4)$ cannot work for this full grid estimate. Even an upper bound on its degree by itself would require a way to exclude isolated points.
* [Grieve and Wang, Theorem 1.2](https://arxiv.org/pdf/1902.09109#page=2) allows small moving coefficients using the Subspace Theorem, with fixed positive degrees, a fixed number field and a fixed finite $S$ supporting all the input units. Here the full products have varying degree. Restricting to a fixed pair of shifts discards the sum of many small gcd contributions. If all prime powers of an integer of size comparable to $H$ are $H^{o(1)}$, every fixed finite $S$ captures only $o(\log H)$ of its log.
* [Xiao, Theorems 1.3 and 1.4](https://arxiv.org/pdf/2110.01751#page=2) allows almost $S$-units with a small **total** log contribution from places outside $S$. For the smooth inputs just described, nearly the entire height lies outside $S$. This also obstructs using [Noubissie's quantitative formulation, Theorem 9](https://arxiv.org/pdf/2611.11341#page=7), a preprint which gives bounds on exceptional hypersurfaces under a smallness hypothesis depending on degree. Even in its stated range a bound on the number of hypersurfaces would still permit exceptional points.
* Ordinary $abc$ concerns the radical of a primitive additive triple. Smoothness alone does not force a small radical. Even a squarefree product of many small primes has radical equal to itself. Applying $abc$ separately to neighboring shifts does not count how their prime divisors overlap the other window. A uniform truncated-counting inequality for the whole moving arrangement would need its own justification.
* [Chow and Yang, Theorems 1.2–1.4](https://arxiv.org/pdf/1902.06081#page=2) study metric multiplicative approximation along lines. Almost-everywhere conclusions do not exclude exceptional prescribed algebraic directions. Moreover the multiplicative condition concerns products of distances to integers, while here one must bound a sum of contributions from potentially many primes at a specific near-hit.

The unresolved issue is a bound that keeps the exact real branch while constraining the aggregate of the finite-place contributions at a single candidate. None of the cited results supplies that implication.
