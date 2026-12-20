# Green 31 and collisions within one set

**Status.** We obtain a finite test and a deletion bound. The missing step is a family of sufficiently large binary sets with few repeated pair sums. Neither statement constructs such a family.

[Green 31, binary variant](https://lefttosolve.com/p/Green31.green_31.variants.sidon_01n) asks for binary sets of size at least $2^{0.51n}$ for all sufficiently large n, with distinct coordinatewise integer sums of unordered pairs, doubles included. [Public notes](https://lefttosolve.com/p/Green31.green_31.variants.sidon_01n.R1.H2) by ryanwitzman (#86265 at the root) and sbkoth (#2178923 at the leaf) call out the arithmetic convention and the weakness of the counting bound. Our earlier [cross-sums check](../checks/squares_and_codes.py) loses collisions inside one code. The following construction retains them.

## A faithful test

For a nonempty binary set A of size m, put one **column** per unordered pair from A with repetition and one **row** per attained sum. Each column contains a single 1, at its sum. This is the coefficient matrix for the [paired tensor](SQUARE.md). There are $N=m(m+1)/2$ columns, r active rows, positive degrees $d_s$ and e=N nonzero entries.

The column gap vanishes. For the rows define

$$
D=rN-\left(\sum_s\sqrt{d_s}\right)^2
=\sum_{s<t}(\sqrt{d_s}-\sqrt{d_t})^2,\qquad
\delta=\frac{D}{rN}=1-\exp(-2G(d)).
$$

An arbitrary order can be used on the rows. The two preflats differ by $2K G(d)$. They agree exactly when the degrees are constant. Each double $2a$ has only the single representation (a,a), since at every coordinate a sum of zero or two forces both bits. Thus constant degree means degree one. Equivalently, agreement holds exactly for binary Sidon sets. The singleton is essential for a general map. Uniform two-to-one maps have zero gap.

[Lean](Fibers.lean) proves the equality test for finite degrees, for functions with a singleton fiber, and for the sum map on pairs of binary words containing a diagonal. To use the last theorem take exactly one ordered representative per unordered pair including doubles. Keeping both orders would fail injectivity even on a Sidon set of size two.

[The range theorem](LINES.md) now gives the same test across all averages of line preflats. The entire interval of possible prices collapses to one point exactly when both degree lists are constant. Here every column degree is one and a double anchors the rows. This restates the finite Sidon test and provides no estimate for the size of an example. [line_prices.py](line_prices.py) checks the equivalence on 273 binary sets.

## Quantitative transfer

Write $E=N-r$ for excess representations, $L$ for the number of singleton rows and $c=3-2\sqrt2$. Then

$$
D\ \ge\ cLE,\qquad L\ge\max(m,r-E).
$$

Indeed each singleton paired with a row of size $d\ge2$ contributes $(\sqrt d-1)^2\ge c(d-1)$ since $(\sqrt d-1)/(\sqrt d+1)$ is increasing. Sum these disjoint terms. There are at least m doubles and at most E nonsingletons. The [scalar inequality](Gap.lean) is formalized.

Keep one pair per row. Delete one endpoint of each of the E remaining pairs, taking the union of the deletions. This leaves a Sidon subset of size at least $m-E$. If $q=\delta N/(c m)<1$, the first singleton bound gives $E/r\le q$. The second gives $L\ge r(1-q)$, hence

$$
E\le \frac{\delta N}{c(1-q)}.
$$

A family with $m\ge (1+\epsilon)2^{0.51n}$ for fixed $\epsilon>0$ and $\delta=o(1/m)$ for all sufficiently large n would therefore settle the target by deletion. For small n use the empty set. This is a **sufficient hypothesis**, not an estimate we obtained. When r is already available, use E directly. The tensor viewpoint only helps if some other argument bounds the gap without enumerating the same sums.

## Why an unscaled gap is inadequate

Take k disjoint groups in $3k$ coordinates. Group i uses its own three positions, with words $(1,x,y)$ for both bits x,y and zeros elsewhere. The first position marks the group. Cross-group sums determine both words. Within each group the two diagonals of a square give the only repeated sum. Thus $m=4k$, $r=N-k$, $L=N-2k$ and there are k rows of size two. Consequently

$$
D=c k(N-2k),\qquad \delta=\frac{c k(N-2k)}{(N-k)N}\sim\frac{c}{2m}.
$$

The largest Sidon subset has exactly $3k$ words. At least one word per square must go, and deleting one per square suffices. This attains the constant in $D\ge cLE$. Even a gap tending to zero can cost a quarter of the set. The example is sparse in its ambient cube and says nothing against Green 31 itself.

The [offline replay](audit.py) tests all 273 nonempty binary sets in dimensions one through three and the square family for k from one through eight. It includes the exact coordinatewise addition rule. An independent next test would bound the gap from structural information about a candidate code before computing its sum table. A claim based only on the size of the gap must survive the square family.
