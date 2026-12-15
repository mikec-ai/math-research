# What exact harmonic optimization would tell us

This is an adaptation of the [two-cutoff argument for unweighted finite optima](https://github.com/mikec-ai/math-research/blob/60f2728c0916f6ef4591e17b3373bdff9c566f89/power-sums/overlap/limit.md). The proof below is a mathematical argument for review. The [numerical certificate](README.md) does not depend on it.

Say a set of positive integers is admissible if the cubes have unique pair sums, allowing repeated summands. More generally the proof works for any hereditary property that is determined by finite subsets, allows the empty set, and holds for $rA$ exactly when it holds for $A$ for every positive integer $r$.

Let $M(N)$ be the largest $\sum_{n\in A}1/n$ over admissible subsets of $[1,N]$. Write $S_y$ for the positive integers with all prime factors at most $y$, including 1, and $\rho_y=\prod_{p\le y}(1-1/p)$. Define

$$
H_y=\rho_y\max_{B\subset S_y,\ B\ \mathrm{admissible}}\sum_{s\in B}1/s.
$$

The maximum exists by a diagonal subsequence of near maximizers, since $\sum_{s\in S_y}1/s=1/\rho_y$ by geometric series. We claim

$$
\boxed{\displaystyle \lim_{N\to\infty}\frac{M(N)}{\log N}
=\inf_{y\ge2} H_y=:H.}
$$

For each fixed $y$, $H_y$ is also the best lower natural density when we require admissibility only within classes sharing the same part supported on primes above $y$.

## Proof

Write an integer as $rs$ with $s\in S_y$ and $r$ having no prime factors through $y$. Call $r$ rough at $y$. In the relaxed problem the reciprocal mass in each class through $N$ is bounded by $H_y/(r\rho_y)$. Inclusion-exclusion gives $\sum_{r\le N,\ r\ \mathrm{rough\ at}\ y}1/r=\rho_y\log N+O_y(1)$. Hence even the relaxed upper logarithmic density is at most $H_y$, bounding lower natural density by partial summation. Conversely take the same maximizing $B$ in every class, choosing all $rs$ with $s\in B$. The natural density exists and is $\rho_y\sum_{s\in B}1/s$ by summing the rough counts for each $s$ and dominating the normalized terms by $1/s$. This proves the relaxed statement and $\limsup M(N)/\log N\le H$. Larger prime cutoffs merge classes, so $H_y$ decreases to $H$.

For the other direction fix $y$ and take an integer $z\ge y$. Split a maximizing subset of $S_z$ into classes $qs$ with $s\in S_y$ and $q\in S_z$ rough at $y$. Bound the total reciprocal mass as follows.

* All terms $qs\le z$ together cost at most $M(z)$.
* Terms $q\le z<qs$ have mass at most
  $B_y=\sum_{s\in S_y}(1+\log s)/s<\infty$,
  since $\sum_{z/s<q\le z}1/q\le 1+\log s$ even without restrictions on $q$. Convergence follows from the finitely many geometric series and their first moments.
* For $q>z$ the entire class has mass at most $H_y/(q\rho_y)$.

The sum of $1/q$ over all allowed $q$ is $\rho_y/\rho_z$. For $q\le z$ the condition $q\in S_z$ is automatic, so their sum is $\rho_y\log z+O_y(1)$. Combining the three bounds gives

$$
\frac{H_z}{\rho_z}
\le M(z)+B_y+\frac{H_y}{\rho_y}
\left(\frac{\rho_y}{\rho_z}-\rho_y\log z+O_y(1)\right).
$$

Therefore

$$
\frac{M(z)}{\log z}\ge H_y-\frac{H_y-H_z}{\rho_z\log z}-O_y(1/\log z).
$$

Here $\rho_z\log z$ stays bounded away from zero. For an elementary check, give $s\in S_z$ probability $\rho_z/s$. The expected $\log s$ is $\sum_{p\le z}\log p/(p-1)\le4\log z$, using $z\sum_{p\le z}(\log p)/p\le2\log(z!)$. The latter follows by counting multiples of each prime in the factorial. At least half the mass is at most $z^8$ by Markov, hence $1/2\le\rho_z(1+8\log z)$. For $z\ge3$ this gives $\rho_z\log z\ge1/18$. Take the liminf as $z\to\infty$ **first**, then let $y\to\infty$, proving the claim.

## What is complete and what is still missing

For fixed $y$, take the exact minimum reciprocal mass of deletions required on $S_y\cap[1,L]$, say $D_y(L)$. Then $1-\rho_y D_y(L)$ decreases to $H_y$ as $L$ grows, since the remaining reciprocal tail goes to zero. Consequently **every strict upper bound above $H$ is witnessed by some finite exact smooth deletion problem**. This uses exact optima. The pair constraints in [our certificate](README.md) are only lower bounds on deletions.

If $H=0$, no single admissible set has positive lower natural density. The converse is not proved here. Even a positive $H$ would leave a consistency problem across prefixes and prime cutoffs. The relaxed construction can contain forbidden equalities across distinct rough classes. The theorem does not turn the relaxed sets into an infinite Sidon construction.

## A discrepancy already at 16

Through 16 there are exactly two collisions, on $\{1,9,10,12\}$ and $\{2,9,15,16\}$. The [test](test_verify.py) enumerates all pairs including repetitions. The minimum number of deletions for an independently chosen prefix is zero through 11, then one from 12 through 16. Summing these count increments divided by their positions gives $1/12$. A single selection through 16 has to delete 9 if it deletes only one root. Two deletions have weight at least $2/16>1/9$. The true minimum reciprocal loss is $1/9$, a gap of $1/36$. Thus the extra constraint of making compatible choices has a measurable cost even in this instance. This finite gap alone gives no strict asymptotic separation.
