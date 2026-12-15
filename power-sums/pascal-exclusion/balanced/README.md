# An explicit exclusion near the middle of a Pascal row

**Claim for review, with an integer computation.** Write $B_i=\binom ni$. Assume
$$
 B_{j-d}+B_j=B_{j-b}+B_{j-c},\qquad 1\le c\le b<d\le j,\qquad 2j\le n.
$$
Put $t=n-2j$. The following two bounds cannot hold simultaneously:
$$
 \boxed{j\ge d^2,\qquad 8t\le d.}
$$
Thus, for instance, on an even row the middle entry cannot be the largest term of a collision of span at most $\sqrt{n/2}$. The assertion allows a repeated inner entry. Both the number of rows and the allowed span are unbounded. This is a partial exclusion for [A394957](https://oeis.org/A394957), with no claim of novelty or full classification. The complementary cases $j<d^2$ or $8t>d$ remain outside this proof.

Earlier [central estimates](../../pascal-locality/README.md) give finiteness over a wider region, leaving an unspecified finite set. Here we aim for zero solutions in the stated region, without assuming any of the prime distribution estimates from the [counting draft](../../pascal-count/README.md), the large finite row search or the fixed-span searches. The input for the computation is solely [check.py](check.py).

## Product constraints

Use $a=d-b$, $X_k=j-k$, $Y_k=j+t+1+k$, and $X_{u:v}=\prod_{u\le k<v}X_k$, similarly for $Y$. The ratio $B_{j-h}/B_j=X_{0:h}/Y_{0:h}$ gives, on clearing denominators,
$$
 Y_{0:d}+X_{0:d}=X_{0:c}Y_{c:d}+X_{0:b}Y_{b:d}.
$$
Thus $X_{0:c}\mid Y_{0:d}$ and $Y_{b:d}\mid X_{0:d}$. Also
$$
 Y_{c:d}(Y_{0:c}-X_{0:c})=X_{0:b}(Y_{b:d}-X_{b:d}).
$$
In particular for every $1\le B\le b$, the positive difference $Y_{0:c}-X_{0:c}$ is a multiple of $X_{0:B}/\gcd(X_{0:B},Y_{c:d})$. We obtain
$$
 (j-B+1)^B\le \gcd(X_{0:B},Y_{c:d}) (j+t+c)^c. \tag{1}
$$
See [Windows.lean](../../pascal-count/Windows.lean) for related algebra.

## An elementary gcd bound

Let $U,V$ be disjoint blocks of consecutive positive integers with lengths $r,s\le E$, entries at most $H$, and all cross distances at most $R$, where $R\ge E$. Write $G$ for the gcd of the products. Write $v_p$ for the exponent of $p$. Then
$$
 v_p(G)\le\min\big\{v_p((r-1)!)+\lfloor\log_p H\rfloor,\
 v_p((E-1)!)+\lfloor\log_p R\rfloor\big\}. \tag{2}
$$
For a single block remove a term of largest $p$-valuation. Each other term has valuation no greater than that of its distance to the removed term. For the first block the product of distances divides $(r-1)!$ by the binomial formula. The first bound follows. For the second, the two removed terms have a nonzero difference of size at most $R$, so the smaller of their valuations is at most $\lfloor\log_p R\rfloor$. Use that block, whose remaining contribution is bounded by $v_p((E-1)!)$. In particular $G\mid (E-1)!\operatorname{lcm}(1,\ldots,R)$. The use of $E$ in this last bound matters when the lengths differ.

## Large spans, $d\ge65536$

Here all logarithms are natural. Put $x=\log d>11.09$, $u=\log(j/d^2)\ge0$, $H=j+t+d$. Then
$$
 \log H\le2x+u+0.0001,\qquad \log(j-d+1)\ge2x+u-0.0001.
$$
Write $\theta(y)=\sum_{p\le y}\log p$, $\psi(y)=\sum_{p^k\le y,\ k\ge1}\log p$ and $\pi(y)=\#\{p\le y\}$. We use the following loose bounds, proved below for $y\ge65536$:
$$
 \psi(y)\le1.12 y,\qquad \pi(y)\log y-\theta(y)\le0.25 y .
$$
In particular $\pi(d)\le1.37d/x$. In (2) with $E=d$, $R\le2.125d$ primes $p>d$ contribute at most $\theta(R)-\theta(d)$ since $p^2>R$. For $p\le d$ use the first bound. Thus
$$
 \log G\le\log((r-1)!)+\pi(d)\log H+\theta(R)-\theta(d)
 \le\log((r-1)!)+d(1.621+0.124u)+1.12R. \tag{3}
$$

First suppose $a\ge r=\lceil0.31d\rceil$. Then the last $r$ terms of $Y$ divide $X_{0:d}$ as a product, so (3) bounds their product with $R\le2.125d$. For any $r=\lceil\alpha d\rceil$ with $\alpha=0.31$ or $0.25$, integration of $\log v$ gives $\log((r-1)!)\le r(\log r-1)+1$. Hence
$$
 \frac1d\log\frac{(j-d+1)^r}{(r-1)!}
 \ \ge\ \alpha(x+u+1-\log\alpha-0.0001)-1/d
$$
by monotonicity of $v(\log(j-d+1)+1-\log v)$ for $v\le d$. For $\alpha=0.31$ this exceeds $4.11+0.31u$, contradicting (3), which permits at most $4.001+0.124u$. Likewise if $c\ge r=\lceil0.25d\rceil$, use the first $r$ terms of $X$ against $Y_{0:d}$ with $R\le1.376d$. The lower bound exceeds $3.36+0.25u$, while (3) permits at most $3.163+0.124u$. We have proved $a<0.31d$ and $c<0.25d$.

Now take $B=\lceil0.69d\rceil\le b$ in (1). The longer block has length $d-c$ and the maximum cross distance is at most $1.816d$. The second bound of (2), using $E=d-c$ and $R=\lfloor1.816d\rfloor$, gives
$$
 B\log(j-B+1)\le \log((d-c-1)!)+1.12(1.816d)+c\log H .
$$
After bounding the log factorial by $(d-c)(\log(d-c)-1)+1$, the right side increases with $c$ up to $0.25d$. Dividing by $d$ therefore gives
$$
 0.69(2x+u-0.0001)
 \le 0.75(x+\log(0.75)-1)+1/d+1.12(1.816)+0.25(2x+u+0.0001).
$$
This fails already at $x=11.09$, $u=0$, with margin above $0.36$, and the margin increases with both variables.

### Elementary prime estimates used above

For real $y\ge30$ let $F(y)=\log(\lfloor y\rfloor!)$. In
$$
 A(y)=F(y)-F(y/2)-F(y/3)-F(y/5)+F(y/30)
$$
the coefficient of $\log p$ for each power $p^k$ is $m-\lfloor m/2\rfloor-\lfloor m/3\rfloor-\lfloor m/5\rfloor+\lfloor m/30\rfloor$, $m=\lfloor y/p^k\rfloor$. This is periodic modulo 30, takes only 0 and 1, and is 1 for $1\le m\le5$. Consequently $\psi(y)-\psi(y/6)\le A(y)$. This is Chebyshev's classical factorial comparison.

For $v\ge1$, integral comparison gives $|F(v)-(v\log v-v)|\le1+\log v$. Hence $A(y)\le0.922y+5(1+\log y)$, using $(\log2)/2+(\log3)/3+(\log5)/5-(\log30)/30<0.922$. Sum down by factors of 6 until the argument is below 30, where $\psi\le\log(30!)<90$. Thus
$$
 \psi(y)\le (6/5)0.922y+5(1+\log y)(1+\log y/\log 6)+90\le1.12y
$$
for $y\ge65536$, since the ratio on the right before the final comparison decreases there.

To avoid using this large-$y$ estimate below its threshold, bound $\theta(v)$ by $1.12v$ also for $1\le v<65536$ via the finite check in the script. For $v\ge y^{0.7}$ we have $\pi(v)\le y^{0.6}+\theta(v)/(0.6\log y)$. Integrating $\pi(v)/v$ over $[1,y]$ with $\pi(v)\le v$ in the first part gives
$$
 \frac{\pi(y)\log y-\theta(y)}y
 \le y^{-0.3}+0.3(\log y)y^{-0.4}+\frac{1.12}{0.6\log y}.
$$
At $y=65536$ the right side is less than $0.244$, and it decreases thereafter.

## Exact checks for the remaining spans

Run from this directory with Python 3.10 or later.

    python3 -B check.py

The [recorded output](replay.txt) comes from a run with assertions enabled. The check uses only integer arithmetic. It first verifies the 30 coefficients in Chebyshev's comparison and the small-$v$ bound on $\theta(v)$ by summing upper bounds on $32\log_2 p$ and using $\log 2<0.694$.

### Bands covering $56\le d\le65535$

Each band $D\le d\le E$ has $E-D\le D/32$. Write $T=\lfloor E/8\rfloor$, so $t\le T$. To check all $j\ge J$ at once, the subroutine cap gives integers $z,s$ certifying
$$
 G\le2^{z/32}(j/J)^s
$$
for blocks as in (2) with entries at most $H=j+T+E$. For each $p\le E$ choose either upper bound on its prime power contribution
$$
 p^{v_p((r-1)!)}(J+T+E)(j/J),\qquad
 p^{v_p((E-1)!)+\lfloor\log_p R\rfloor}.
$$
Every use of the first bound increases $s$ by 1. For $E<p\le R$ use $p$ as $p^2>R$. All constant factors are rounded up in units of $1/32$ bit, giving $z$. Specifically, for positive integer $m$ the bit lengths of $m^{32}-1$ and $m^{32}$ minus one respectively give $\lceil32\log_2 m\rceil$ and $\lfloor32\log_2 m\rfloor$, where the subtraction for the latter is after taking the bit length.

A terminal block of length $r$ from $Y$ has product at least $J^r(j/J)^r$, and an initial one from $X$ at least $(J-r+1)^r(j/J)^r$. Compare these with the gcd bound against the full opposite block, using $R=T+2E$ or $R=T+E+r$ respectively. A strictly larger lower constant with $r\ge s$ rules out all endpoint gaps at least $r$ by divisibility. A binary search chooses tests. Only successful tests reduce an upper bound on a gap, so its correctness requires no monotonicity of the bound.

Given $a\le A$, $c\le C$, put $B=D-A\le b$. For (1) use $R=T+B+E$. If $B\ge s+C$ and
$$
 (J-B+1)^B>2^{z/32}(J+T+C)^C,
$$
then all $j\ge J$ are excluded by (1). This is the middle test in the script. The checks round lower bounds down and upper bounds up.

Each band is tested first at $J=D^2$. For remaining bands the same procedure succeeds at $J=2^{26}$. For the gap $D^2\le j<2^{26}$, both endpoint products have only prime factors at most $P=T+2E$ by divisibility and the cross-distance bound. Their entries belong to the interval
$$
 [D^2-E+1,2^{26}+T+E).
$$
The verifier sieves out multiples of every prime above $P$ and looks for a run of $\lfloor D/7\rfloor+1$ consecutive unmarked entries. There is none in each band requiring this step. Descending $P$ allows reusing the previous marks. Thus $A=C=\lfloor D/7\rfloor$ are valid here, and the middle test at $J=D^2$ finishes the band.

### Spans below 56

For fixed $t,d,b,c$ let $j$ vary over integers from $d^2$ upward, always taking $n=2j+t$. The increments $B_{j-h}-B_{j-h-1}$ are proportional, with the same positive multiplier, to
$$
 (t+2h+1)\prod_{k<h}\frac{j-k}{j+t+k+2}.
$$
This follows by successive ratios. Divide the sum on $b\le h<d$ by the sum on $0\le h<c$. This ratio increases strictly with $j$, since each term in the first sum relative to each term in the second is strictly increasing. Its limiting value is $a(t+2d-a)/(c(t+c))$. A collision requires ratio 1. If the limit exceeds 1, double the upper search endpoint until the ratio reaches or exceeds 1, then test the first such integer by bisection. The sign of one minus the ratio is the sign of the cleared integer residual $Y_{0:d}+X_{0:d}-X_{0:c}Y_{c:d}-X_{0:b}Y_{b:d}$. This is the [fixed-$t$ monotonicity test](https://github.com/mikec-ai/math-research/blob/b9fd8a096c532c5d93e19bb1c148c9272d62a88b/power-sums/pascal/unequal.md).

All 159,264 choices with $2\le d\le55$ and $0\le t\le d/8$ pass the exclusion. As controls the same root search recovers rows 19 and 52 and all valid square-family witnesses for square roots from 3 through 100 when started at $j=d$ and supplied their respective $t$. Direct gcd calculations check the upper estimates for 3,332 other block pairs. These finite checks are independent of the large-span reasoning except for the small-prime bound described above. No machine-checked claim is made for this hand argument or for the verifier's correctness.
