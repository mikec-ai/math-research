# How much information survives modular smoothing?

**Provisional written result.** Combining the scalar [modular energy estimate](frontier.md) across moduli with integer residue counts alone cannot improve its leading constant. There is a sequence of actual integer sets with

$$
n^3/N\longrightarrow 2/\kappa
$$

that passes the following tests simultaneously.

* Every modulus $q$ and every width $L>0$ satisfy (7) of the modular estimate, even with the exact inner product in place of its logarithmic upper bound.
* Every modulus $q$ and every integer multiple $L$ of $q$ with $L/q\ge\sqrt n$ satisfy the stronger smoothed inequality (6). This keeps all the squares in (5) available. It includes the width used there whenever $q\le N$.
* The interval can have length a prime cube, with the minimum, span and mean required by H2. Every set in the sequence fails pair uniqueness and hence the zero-shift conclusion of H1. This result leaves H2 open. It tests what happens when the individual shift restrictions are replaced by these averages.

Here $n$ is the set size, $N$ the upper endpoint, and $\kappa$ the minimum of $\int |\widehat\mu|^4$ over probabilities on $[0,1]$. Write $H=\mu*\widetilde\mu$ at a minimum. Let $Q(t)$ count ordered quadruples of difference $a+b-c-d=t$, and $m(t)$ ordered pairs of difference $t$. The counts $v_d$ of pairs of residue difference $d\bmod q$ give $E_q=\sum_d v_d^2=\sum_{q\mid t}Q(t)$.

## What happens at $q$ comparable to $n^2$?

Our examples have, uniformly over all moduli,

$$
E_q=n^4/q+2n^2+O\big(n^{-1/32}(n^4/q+n^2)\big).
\tag{A}
$$

Thus at $q\sim\alpha n^2$ for fixed $\alpha>0$, the variance sum $\sum_d(v_d-n^2/q)^2$ is $(2+o(1))n^2$. The diagonal consumes at least $(1-o(1))n^2$ since $v_0\ge n$. Rounding the remaining counts to integers gives the lower bound

$$
n^2\left(1+\alpha\{1/\alpha\}(1-\{1/\alpha\})-o(1)\right),
$$

where braces denote fractional part. Indeed if the variance is $O(n^2)$, then $v_0=O(n)$ and the mean of the other counts tends to $1/\alpha$. The closest integers on either side minimize their squared deviations at fixed sum. The displayed coefficient is at most two. Our examples pass every residue-count constraint valid for arbitrary integer sets, including the exact inequality $v_0\le n^2/q+\sqrt{E_q-n^4/q}$.

Write $\rho_L=(1-|x|/L)_+/L$, $K_L=\rho_L*\rho_L$, $M=N+L$, $b_*=\langle H,\rho_{L/M}\rangle$. Testing the [first variation](frontier.md) with a uniform probability on $[0,L/M]$ gives $b_*\ge\kappa$. The exact form of (7) is

$$
\kappa E_q\le 2n M/q+2n^2 M/(3L)+2n v_0 b_*.
$$

Take $N=(\kappa/2)(1+\eta)n^3$ with $\eta=\Theta(n^{-1/128})$ positive. For example, for large primes $P$ choose $N=P^3$ and $n=\lfloor(2/\kappa)^{1/3}P(1-P^{-1/128})\rfloor$. The first term alone is at least $\kappa(1+\eta)n^4/q$. The last is at least $2\kappa n^2$ and the middle contributes at least $2n^2/3$. Hence (A) suffices uniformly, regardless of width.

## A single set for all the tests

Let $\epsilon=n^{-1/64}$. Sample $n$ independent copies of the integer

$$
Z=\lfloor N Y\rfloor,\qquad
Y=\frac{X+\epsilon(U+V)/2}{1+\epsilon},
$$

where $X$ has the minimizing law $\mu$ and $U,V$ are independent uniform on $[0,1]$, independent of $X$. The density $g$ of $Y$ is bounded by $O(\epsilon^{-1})$ and has Lipschitz constant $O(\epsilon^{-2})$ by the triangular smoothing. Its energy $\int|\widehat g|^4$ is at most $(1+\epsilon)\kappa$ by smoothing and rescaling. The chance of any tie among the $n$ samples is $O(n^2/(N\epsilon))=o(1)$.

Initially count by indices. Exactly $2n^2-n$ quadruples have identical index multisets on both sides. For each other quadruple, collect the terms with the same index and discard zero coefficients. The difference $D$ has $k=2,3$ or $4$ distinct active indices, with coefficients in $\{-2,-1,1,2\}$. For each ordered list of active indices and each fixed coefficient pattern there are at most a constant number of copies when $k=3,4$ and $O(n)$ when $k=2$ due to a possible cancelled index.

For four distinct indices, every point probability satisfies

$$
\Pr(D=t)\le ((1+\epsilon)\kappa+O(1/(N\epsilon^2)))/N .
\tag{B}
$$

Indeed condition on the three other real inputs and integrate $g$ on the remaining interval of length $1/N$. Replacing the rounded inputs by the original ones and averaging the interval changes $N$ times this probability by $O(1/(N\epsilon^2))$. The resulting value is the density of the continuous difference at $t/N$. It is bounded by its value at zero, $\int|\widehat g|^4$, by Cauchy applied to translates of the pair-sum density.

For the scalar test with four distinct indices, $\Pr(q\mid D)\ge1/q$ by Cauchy on the law of a pair sum modulo $q$. Conditional on $X,U$ the input $N Y$ is uniform on an interval of length $N\epsilon/(2+2\epsilon)$. A single residue occupies at most its average length plus one there, so the upper bound is $1/q+O(1/(N\epsilon))$. For fewer indices, conditioning on all but one gives at most twice this bound because a coefficient of magnitude two costs at most two residue classes. Thus the expectation in (A) has the stated accuracy. It suffices to handle $q\le 2N+1$ since larger moduli count only exact ties.

For the smoothed test let

$$
F(D)=L K_L(D)\mathbf1_{q\mid D},\qquad L/q\ge\sqrt n,\quad q\mid L .
$$

This lies between zero and one. Since $\sum_j K_L(jq)=1/q$, (B) bounds the expected sum over all four-distinct rows by $(\kappa+O(\epsilon))n^4 L/(qN)$. The rows with two or three active indices have expected total $O(n^3 L/(qN\epsilon))$ by conditioning on one variable, whose maximum atom is $O(1/(N\epsilon))$. The margin in $N$ covers both errors.

## Why the estimates hold simultaneously

For the scalar test take $F(D)=\mathbf1_{q\mid D}$ and $p=\max(n^{-2},1/q)$. For the smoothed test take

$$
p=\max(n^{-5/2},\min(1,L/N)/q).
$$

In either test, conditioning on the other inputs gives an expectation at most $C p/\epsilon$ in any one active variable. For the smoothed test use the smaller of the residue bound and $O(L/(qN\epsilon))$ from the point masses. Here $q\le 2N+1$ and $p=O(L/(qN))$ for the smoothed widths.

For each fixed pattern let $S_k$ be the sum of $F(D)-\mathbb E F(D)$ over its rows, counting multiplicities. For an even integer $m$, write $\|S_k\|_m=(\mathbb E |S_k|^m)^{1/m}$. Then

$$
\|S_k\|_m\ll_m
n^{\mathbf1_{k=2}}\max(1,n(p/\epsilon)^{1/k})^{k-1/2}.
\tag{C}
$$

Expand the moment. A row sharing no active input with any other row has centered mean zero independently. In the remaining terms at least $m$ of the $km$ positions have repeated indices. Thus there are $v\le(k-1/2)m$ distinct indices, with at most $O_m(n^v)$ assignments before the possible multiplicities. Expand each centered product into random and constant factors. If the random rows cover $w$ vertices, choose rows successively, each introducing a fresh vertex, until they cover all $w$. This takes at least $w/k$ rows. Discard other random factors since they lie in $[0,1]$. Integrate the selected rows in reverse order using a fresh variable each time. Each costs at most $\min(1,Cp/\epsilon)$. The constant factors cover the other $v-w$ vertices and cost the same bound per row. Each term therefore contributes $O_m((p/\epsilon)^{v/k})$. Summation proves (C).

With $p\ge n^{-5/2}$ and $\epsilon=n^{-1/64}$ the right side of (C) divided by $n^4p$ is $O_m(n^{-1/6})$. The largest exponent from $k=4$ is $-1/2+5/16+7/512<-1/6$. Take $m=128$. Markov gives probability $O(n^{-17})$ of exceeding $n^{-1/32}n^4p$ for each pattern and test. The $O(n^9)$ choices with $q\le2N+1$, $L\le n^6$ and the finitely many patterns therefore succeed simultaneously with probability tending to one.

This proves (A). For the smoothed test, the sum over all nontrivial rows is at most $2nL/q$ after using the margin in $N$. The same bound holds trivially when $L>n^6$ since $q\le2N$ and $F\le1$. Divide by $L$ and restore the $2n^2-n$ trivial rows. Their contribution is bounded by $2n\,m(0)K_L(0)$. Thus

$$
\sum_{q\mid t} Q(t)K_L(t)
\le 2n/q+2n\sum_{q\mid t}m(t)K_L(t),
$$

as in (6). The lower estimate (5) holds for every set.

Finally count four-distinct rows with $D=0$. Their expectation is at least $n(n-1)(n-2)(n-3)/(2N+1)$ by Cauchy on integer pair sums and at most $(2+o(1))n$ by (B). Apply the same moment calculation with $k=4$, $p=1/N$ and $F(D)=\mathbf1_{D=0}$. Its bound relative to $n^4/N$ is $O(n^{-1/2+3/8+7/512})=o(1)$. With high probability these extra collisions occur and number at most $5n/2$. Rows with three active indices and $D=0$ have expectation $O(n^3/(N\epsilon))=o(n)$ by the maximum atom bound. Those with two are impossible on distinct samples. Thus with high probability $2n^2-n<Q(0)\le 2n^2+3n$. For $q>2N$ only zero contributes, and $3nK_L(0)=2n/L\le2n/q$ gives (6) for every positive multiple $L$.

The minimizing law has support of diameter one, since stretching a shorter interval to unit length would strictly lower its energy. Both endpoint neighborhoods therefore have positive mass. The perturbation and rounding tend uniformly to zero in normalized coordinates, so the sample has span greater than $N/24$ with probability tending to one. Intersect all the events and translate the minimum to zero. If needed reflect within the span to put the mean at or below $N/2$. Neither operation changes the tests.

The check isolates a limitation of the smoothed inequalities. Pointwise controls on the actual differences, arithmetic constraints specific to triple uniqueness, or substantially narrower joint tests are still available.

## Finite controls

Run `python3 -B unique-sums/tests/stability.py` from the repository root. At $n=5,N=36$ both sets below pass the scalar test for all widths using just $\kappa\le2/3$ and $b_*\ge\kappa$. Triple uniqueness would force $Q(0)=45$.

| Set | $Q(0)$ | Failures of (6) in 2,952 checks |
| --- | ---: | ---: |
| $0,12,13,22,26$ | 49 | 0 |
| $0,1,2,8,9$ | 65 | 60 |

The script enumerates ordered pairs and quadruples directly. It checks every $q\le72$ and $1\le L/q\le41$ integral. For larger ratios $K_L\le2/(3L)$ gives (6) immediately. For larger moduli only the zero term remains and $Q(0)\le3n^2$ suffices for the scalar test. For (6) one needs $Q(0)\le 2n^2+3n$ at $L=q$, which suffices for all positive multiples. Both examples pass both cutoffs. The second set fails even at $q=1$, $L=3$. The code also checks the exponents in the moment bound. These controls do not verify the asymptotic proof.
