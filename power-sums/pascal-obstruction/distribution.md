# A large set of exact congruences that any surviving pair must satisfy

This deduction combines the [reviewed hand argument](height/README.md) with the elementary [prime valuation estimate](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra1/primes-valuation.md). It applies when $b+c<d$, $d\to\infty$ and $\log n/d\to\infty$. It uses no claim that the weights are uniformly distributed.

**Conclusion.** Some rectangle of exact zeros of $F$ on the integer grid carries shared prime powers at a number of distinct cells growing faster than $d$. Even after deleting any $O(d)$ chosen cells and any $O(d)$ chosen primes, one can keep a bipartite graph with both sides of size at least $(1/4-o(1))d$, minimum degree tending to infinity, and pairwise coprime edge labels. At every retained vertex the product of its incident labels is at least $n^{1/10}$. These statements are necessary conditions on a hypothetical sequence.

## Finding the rectangle

Use $A_r=(X)_r$, $B_r=(Y)_r$ for falling products here, with $X=j,\ Y=n-j+d,\ a=d-b$. For $0\le h,l<d$ let $q_{hl}$ retain only primes $p>d$ in $\gcd(X-h,Y-l)$. These labels are pairwise coprime because such a prime hits at most one position in each interval. For the same reason the product of labels on $[0,r)\times[0,s)$ equals the part of $\gcd(A_r,B_s)$ supported above $d$.

The following three rectangles consist entirely of zeros of $F(h,l)$, by the four product formula. The right column is a lower bound for the logarithm of the label product divided by $\log n$.

| Rectangle | Lower bound |
|---|---|
| $[0,c)\times[0,d)$ | $c-o(d)$ |
| $[0,d)\times[0,a)$ | $a-o(d)$ |
| $[0,b)\times[0,d-c)$ | $b-c-o(d)$ |

Indeed $A_c\mid B_d$ and $B_a\mid A_d$. For the last rectangle use
$$
 A_b((X-b)_a-B_a)=B_{d-c}(A_c-(Y-d+c)_c).
$$
The rightmost difference is nonzero since $Y-d+c>X$ and has magnitude at most $n^c$. Thus $A_b/\gcd(A_b,B_{d-c})\le n^c$. Every interval factor is in $[n/4,n]$ eventually, using $3X>n+1$ from dividing the original equation by $B_d$. Removing primes through $d$ from a consecutive product costs at most $\log(d!)+\pi(d)\log n=o(d\log n)$ by counting multiples of each prime power. This proves the table.

Choose the largest lower bound. The three main terms sum to $d$, so the weight is at least $d/3-o(d)$.

## Deletion and minimum degree

Give each cell weight $\log q_{hl}/\log n$. Every vertex has total incident weight at most one. By the split-slice result the maximum individual weight is $\varepsilon_d=o(1)$. Deleting $O(d)$ primes touches at most $O(d)$ edges, so even deleting those edges outright and $O(d)$ more cells costs only $o(d)$ weight. Discard edges of weight zero.

Write $m$ for the selected main term. Each rectangle has exactly $d+m$ vertices before deletion, counting both sides. Repeatedly remove vertices with incident weight below $1/10$. If the smaller surviving side has size $s$ and the other has size $t$, the remaining weight is at most $s$ and at least
$$
 m-o(d)-(d+m-s-t)/10\ \ge\ (9m-d+2s)/10-o(d).
$$
It follows that $s\ge(9m-d)/8-o(d)\ge d/4-o(d)$. Every surviving vertex has degree at least $1/(10\varepsilon_d)$, which tends to infinity. Every edge has at least one distinct prime. In particular the number of both occupied cells and distinct primes divided by $d$ diverges. No rate of divergence follows here.

## The information to keep next

For every surviving edge $e=(h,l)$ put $q_e=q_{hl}$ and $L_h=X-h,\ R_l=Y-l$. Let $U_h,V_l$ be the residual integers obtained by dividing $L_h,R_l$ by their incident products. Taylor expansion at the exact grid zero gives
$$
 F_x(h,l)\ U_h\prod_{e'\ni h,\ e'\ne e}q_{e'}
 + F_y(h,l)\ V_l\prod_{e'\ni l,\ e'\ne e}q_{e'}
 \equiv 0\pmod{q_e}.
$$
In fact the two products with their residuals equal $L_h/q_e,R_l/q_e$, respectively, and $q_e^2\mid F(X,Y)$ at a collision. Furthermore the reconstructed $L_h$ differ by the prescribed row offsets, and likewise for $R_l$. The shifted values $L_h+h$ and $R_l+l$ must give the same pair $X,Y$ across the graph, even between components. These are genuine constraints discarded by the weight models. The [local congruence](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra1/primes-tangent.md) alone predates this result.

A useful falsification test is to try to realize these two families of exact differences and the edge congruences simultaneously with the stated minimum incident weight and the real strip, while requiring a nonzero residual. Filling the cells with arbitrary disjoint primes only solves the multiplicative part. The surviving graph need not contain a four-cycle by the degree estimate alone, and products on the retained edges need not be large enough for the congruences to imply equality by size alone.
