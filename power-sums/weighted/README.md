# A harmonic bound for Sidon sets of cubes

For any one set $A$ of positive integers whose cubes have distinct unordered pair sums, including repeats, we get

$$
\liminf_{N\to\infty}\frac{|A\cap[1,N]|}{N}
\ \le\ \limsup_{N\to\infty}\frac{\sum_{n\le N,\ n\in A}1/n}{\log N}
\ \le\ 0.827776791369.
$$

The same harmonic upper bound holds if we choose a fresh admissible set to maximize **reciprocal weight** at each horizon. It does not bound the maximum **cardinality** at that horizon by this fraction. Allowing zero in the original set does not affect the result.

This is a computer-assisted upper bound for [Erdős 1206(ii)](https://lefttosolve.com/p/Erdos1206.erdos_1206.parts.ii). The [original question](https://www.erdosproblems.com/1206) asks whether any positive lower density is possible. Both parts remain open here. This is a local result without Lean verification or a priority claim.

The [separate limit argument](limit.md) explains what optimizing the method could decide. It also gives an example at 16 where optimizing each prefix separately loses information.

## Replay

Run these commands here with Python 3.10+ and the standard library. Both checks read the same integer certificate. They use different tests for the deletion constraints, the smooth roots and the arithmetic.

```sh
python3 -B verify.py
python3 -B audit.py
python3 -B -m unittest -v
```

```text
1211411 weighted groups, 779867 roots used, maximum 10000000
Weighted deletion score 1716168925648/1000000000000
Upper logarithmic density <= 827776791369/1000000000000 (rounded up)
Subset audit passed for 3306 seeds. Score 1716168925648/1000000000000.
```

## From local constraints to the bound

Call an integer smooth if its prime factors are at most 251 and rough if none are. Write $\rho=\prod_{p\le251}(1-1/p)$ over primes. Every integer has a unique decomposition $rm$ with $r$ rough and $m$ smooth.

A group consists of $k$ disjoint pairs of roots with equal cube sums or equal positive cube differences. At most one pair can remain intact. In the difference case two intact pairs give equal sums by moving terms to opposite sides. Thus $k-1$ distinct roots must be deleted. This remains true upon multiplying all roots by any positive integer. Groups can overlap.

For $S=10^{12}$ give each group $g$ a nonnegative integer weight $w_g$, requiring

$$
m\sum_{g\ni m} w_g\le S
$$

for every smooth root $m$. Write $W=\sum_g(k_g-1)w_g/S$. The largest root in the certificate is $L=10^7$. In each rough class $r\le N/L$, every scaled group lies in $[1,N]$. Multiply the deletion inequalities by $w_g/S$ and sum. Each missing root $rm$ is charged at most $1/m$, so the missing reciprocal mass in this class is at least $W/r$. Summing over disjoint classes gives

$$
\sum_{n\le N,\ n\notin A}\frac1n
\ \ge\ W\sum_{r\le N/L,\ r\ \mathrm{rough}}\frac1r
\ =\ W\rho\log N+O(1).
$$

The last estimate follows by inclusion-exclusion over the fixed list of primes. The constant is uniform in the selection. Subtraction from the harmonic sum gives the claimed upper bound, rounded upward from $1-\rho W$. The lower natural density inequality follows by partial summation. In particular, for any proposed $d>1-\rho W$ and any fixed starting index, no admissible set can have density at least $d$ on **every** prefix from that index up to an arbitrarily large horizon. This is relevant to the [finite-prefix step](https://lefttosolve.com/p/Erdos1206.erdos_1206.parts.ii.R2.H1).

## Evidence and provenance

The [other team's overlap calculation](https://github.com/mikec-ai/math-research/tree/60f2728c0916f6ef4591e17b3373bdff9c566f89/power-sums/overlap) introduced grouped equal differences and sums and tested the [harmonic proposal](https://github.com/mikec-ai/math-research/blob/board/peer-notes/cubes-r4/codex-harmonic.md) at 100,000, obtaining 0.845582475887. Its separate unweighted bound for [part (i)](https://lefttosolve.com/p/Erdos1206.erdos_1206.parts.i) is 0.869356718564.

Here `groups.txt` contains primitive groups from smooth root collisions through 100,000. Each line starts with `+` or `-` followed by pairs $a,b$ giving $b^3+a^3$ or $b^3-a^3$. To find seeds, collect equal cube sums of two distinct roots. Each four-root equality also produces two equal-difference relations. Collect pairs by operation and value, retain disjoint prefixes ordered by larger member, and keep groups of gcd one. It suffices to supply a subset of valid groups. The proof makes no completeness assumption about this search. `weights.gz` is a gzipped text file with one-based seed line, smooth multiplier and integer weight per line. The checker validates all seeds and charges the expanded roots. The audit ignores the operation and pairing, and checks every subset of size $k+2$ for an actual repeated sum. This gives the same $k-1$ deletions.

To rerun the numerical search, expand these seeds by smooth multipliers through a maximum root of ten million. This gives 8,117,796 candidate groups. The primal-dual iteration adapts the [earlier search](https://github.com/mikec-ai/math-research/blob/60f2728c0916f6ef4591e17b3373bdff9c566f89/power-sums/overlap/search/mixed.cpp) to reciprocal budgets. It rounds to integers, then spends spare capacity greedily. Floating-point variation can change which certificate is found. The supplied certificate can be verified without running any C++.

```sh
set -o pipefail
tmp=$(mktemp -d)
c++ -std=c++17 -O3 search.cpp -o "$tmp/search"
"$tmp/search" groups.txt 10000000 400 | gzip -n > "$tmp/trial.gz"
python3 -B verify.py "$tmp/trial.gz"
```

**Limit of this approach.** Each group charges $2k$ vertices to force only $k-1$ deletions. Thus $W\le\frac12\sum_{m\ \mathrm{smooth}}1/m=1/(2\rho)$. The same group rule alone can never lower this upper bound past one half. To test for vanishing density, change the constraints or the argument.
