# A cubic obstruction for an entire Pascal row

For [A394957](https://oeis.org/A394957), write $B_i=\binom ni$ on the increasing half-row. A repeated pair sum is equivalent to
$$
 B_j+B_{j-d}=B_{j-b}+B_{j-c},\quad
 1\le c\le b<d\le j,\quad 2j\le n .
$$
Put $t=n-2j$ and $M=n\log n$ with the natural logarithm.

**Two explicit tests for no repeated pair sum.** Take $p$ an odd prime and $n\ge 4$.

1. If $n=p-2$ and a prime divisor $q$ of $p+2$ satisfies $q>\min(n,12M^{2/3})$, there is no collision.
2. If $n=2p-2$, $9M^{3/4}<p$ and there exists a prime $q>\sqrt{n+2}+4\sqrt M$ dividing either $n+3$ or $n+4$, there is no collision. Both size conditions must hold regardless of the choice of shift.

Each test applies to infinitely many rows. This is a hand proof. Its precursor [modular-family](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra1/modular-family.md) already proposed an eventual classification for these two forms of $n$, using an asymptotic span bound and a balanced expansion. Here the tests have explicit inequalities, allow all spans, and need neither of those asymptotic inputs. No claim about the rest of the rows follows.

## 1. First shift and parity

Use $T=j+1$ and weights $w_\ell=1,(-1)^d,-(-1)^b,-(-1)^c$ at $\ell=0,d,b,c$ respectively, retaining repetitions. For $n=p-2$ or $2p-2$, we have $j<p$. Thus
$$
 B_i\equiv(-1)^i(i+1)\pmod p\quad(0\le i\le j),\qquad
 \sum_\ell w_\ell(T-\ell)\equiv0\pmod p.
$$
The first congruence follows by reducing the falling factorial modulo $p$ and canceling $i!$.

Suppose $n=p-2$. Here $d<T$ and $2T<p$. If $d$ is even and $b,c$ are even, the sum $b+c-d$ has magnitude less than $p$ and forces $d=b+c$. If exactly one of $b,c$ is odd, call it $o$ and the even one $e$. The sum $2T-d-o+e$ is strictly between 0 and $p$. If both are odd, the even sum $4T-d-b-c$ is strictly between 0 and $2p$, so it cannot be a multiple of $p$.

If $d$ is odd and $b,c$ have opposite parities, the sum is $d-o+e$ strictly between 0 and $p$. For two even indices the odd sum $-2T+d+b+c$ is strictly between $-p$ and $p$. For two odd indices the sum $2T+d-b-c$ is strictly between 0 and $2p$, forcing $t=p-2T=d-b-c$. The only surviving cases are therefore
$$
 \text{(i) } d,b,c\text{ even},\quad d=b+c,\qquad
 \text{(ii) } d,b,c\text{ odd},\quad t=d-b-c.
$$

For $n=2p-2$ assume $9d<p$. We have $2p/3<T\le p$ since $2B_{j-1}>B_j$ implies $3j>n+1$. Write the sum as $A T-B$ with $A=\sum w_\ell$, $B=\sum \ell w_\ell$ and $|B|<3d$. If $A=0$ the congruence forces $B=0$, so $d=b+c$ with all indices even. If $A=2$ or $-2$, the distance of $AT$ to the next multiple of $p$ toward zero from $\pm 2p$ is greater than $p/3$. Thus $AT-B=\pm 2p$, impossible because $B$ is odd in every such case. If $A=4$ the multiple $3p$ is excluded by parity, leaving only $4p$, impossible since $T\le p$ and $B=d+b+c>0$. Hence only (i) survives.

## 2. Prime factors at the next two shifts

Suppose $d\ge3$, $k\in\{3,4\}$ and $q\mid n+k$ is prime with $q>t+2d$. Define
$$
 x_i=t+2i,\qquad f_3(x)=x^2-1,\quad f_4(x)=x^3-4x .
$$
Then
$$
 \sum_\ell w_\ell f_k(x_\ell)\equiv0\pmod q.
$$
To see this, normalize the binomial equality over the rationals by $B_{j-2}$. For $2\le i<d$ move from $i$ to $i+1$ by the ratio
$$
 \frac{B_{j-i-1}}{B_{j-i}}=\frac{j-i}{n-j+i+1}
 \equiv-\frac{x_i+k}{x_i-k+2}\pmod q.
$$
The reduced denominator lies strictly between zero and $q$. For $i=1,0$ move in reverse by the reciprocal, whose reduced denominator $x_i+k$ is in the same range. The identity
$$
 (x-k+2)f_k(x+2)=(x+k)f_k(x)
$$
and $f_k(x_2)\not\equiv0\pmod q$ give the normalized terms $(-1)^\ell f_k(x_\ell)/f_k(x_2)$ by induction in the two directions. This works even for $t=0,1,2$, where an attempted division starting at $B_j$ can meet a pole.

At (i), the second mixed differences give
$$
 \sum_\ell w_\ell f_3(x_\ell)=8bc,\qquad
 \sum_\ell w_\ell f_4(x_\ell)=24bc(t+d).
$$
At (ii), $x_d=x_0+x_b+x_c$, so the linear terms cancel and the cubic sum becomes
$$
 -3(x_0+x_b)(x_b+x_c)(x_c+x_0)=-24(d-c)d(d-b).
$$
In every displayed case all factors except the sign are positive with no prime factor as large as $q$. Thus (i) is excluded by either shift, and (ii) by the fourth shift.

## 3. Explicit size bounds

For $h\le d$,
$$
 R_h=\frac{B_{j-h}}{B_j}=\prod_{i=0}^{h-1}\frac{1-u_i}{1+u_i}
 \le \exp(-2h(t+h)/(n+1)),\qquad u_i=\frac{t+2i+1}{n+1}.
$$
Here $\log((1-u)/(1+u))\le-2u$. We have $R_b>1-R_1\ge1/n$ and $R_d\ge n^{-b}$ since $R_d=R_b+R_c-1$ is positive with denominator dividing $\prod_{i=1}^b(n-j+i)$. Therefore
$$
 b(t+b)\le M,\qquad d(t+d)\le bM,\qquad d\le M^{3/4}.
$$

At (i), $d=b+c\le2\sqrt M$. Also $(t+2)^2\le n+2$. Otherwise each second difference $B_s-2B_{s-1}+B_{s-2}$ for $2\le s\le j$ is positive, since its sign by binomial ratios is that of $(n+2-2s)^2-(n+2)$. This gives $B_j-B_{j-c}>B_{j-b}-B_{j-d}$, impossible. These inequalities prove test 2.

At (ii), if $t<d/2$ then $b\ge(b+c)/2>d/4$, giving $d<4\sqrt M$. Otherwise $bd\le2M$, so $d^3\le2M^2$. Hence $t+2d\le3d\le12M^{2/3}$. The same final bound holds at (i) for $n\ge4$. Since $t+2d\le n$, this proves test 1.

## 4. Infinitude

Baker and Harman, [Shifted primes without large prime factors](https://doi.org/10.4064/aa-83-4-331-361), Acta Arith. 83 (1998), [Theorem 2, p. 332](https://www.impan.pl/shop/publication/transaction/download/product/110107?download.pdf#page=2), prove $P^+(p-a)>p^{0.677}$ for infinitely many primes $p$, with $a$ any fixed nonzero integer as on p. 331. Apply the theorem separately with $a=-2$ and $a=-1$. For test 1 the exponent $0.677$ is strictly greater than $2/3$. For test 2 the chosen prime divisor of $p+1$ also divides $n+4$, and $9M^{3/4}=o(p)$. This proves the two infinitude statements without assuming infinitely many twin primes. The explicit tests above are valid independently of this application.

## 5. Controls

Run `python3 -B controls.py` here. Direct enumeration through row 320 gave no repeated sums in the 18 rows with both $n+2,n+4$ prime. Row 21 has $n+2$ prime but a genuine balanced collision at $(j,d,b,c)=(10,4,2,2)$, so the first shift alone is insufficient. Rows 19 and 52 also register. The program checks exact binomial ratios at both shifted moduli, including every $t$ from 0 to 2, with 1922 tests at shift three and 1934 at shift four.

As a concrete large example, test 2 certifies row 20,000,000,064. Trial division confirms $p=10,000,000,033$ and $q=84,745,763$ are prime, with $p+1=118q$. The script bounds the natural logarithm by the integer bit length and verifies both thresholds without floating point.

The separate [survivor check](check_survivors.py) reuses the [odd-case sieve](../local/screen.py) and replaces its polynomial evaluation with direct binomial coefficients for $j\le1500$ and exact rational ratios for larger $j$. The 39 bands gave 9,948 distinct surviving tuples, all rejected, with maximum $j=4102$. This independently checks the last stage only. The two explicit tests in this note do not depend on that sieve.
