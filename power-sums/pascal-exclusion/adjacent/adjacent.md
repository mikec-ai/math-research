# Adjacent repeats force smooth numbers in both product intervals

An unconditional argument for review for [OEIS A394957](https://oeis.org/A394957). It concerns the [large-span question](https://lefttoask.com/p/oeis-a394957) when both inner indices are one below the largest. Neither the full classification nor a Lean proof is claimed.

## Statement

Write $B_i=\binom ni$. Suppose
$$
 B_{j-d}+B_j=2B_{j-1}, \qquad 3\le d\le j\le n/2 .
$$
For **each fixed** $\delta>0$ there is an $N_\delta$ such that, at every such equality with $n>N_\delta$, every prime power dividing **any** of the following integers is less than $n^\delta$.
$$
 n+1,\quad n+2,\quad 3j-n-1,\quad
 j-i\ (0\le i<d),\qquad n-j+k\ (2\le k\le d).
$$

Thus if either $n+1$ or $n+2$ has at most $r$ distinct prime divisors for any fixed $r$, there is no such collision for sufficiently large $n$. The conclusion also applies when there are arbitrarily many prime factors alongside a single prime power exceeding $n^\delta$. There is **no restriction on how fast $d$ grows**. For example $n=2^s-2$ is excluded eventually. Span two gives a square family and is deliberately outside the statement.

An explicit numerical starting row is unknown. The proof still permits isolated exceptions and unbounded sequences with very smooth factors. The known hit at $(n,j,d)=(19,7,3)$ is consistent with this asymptotic assertion.

## Coordinates and proof strategy

Put $a=d-1$, $X=j$, $Y=n-j+d$, $m=2X-Y+a=3j-n-1$, and $(x)_d=\prod_{i=0}^{d-1}(x-i)$. The binomial ratios give
$$
 F(X,Y)=(X)_d-(2X-Y+a)(Y)_a=0,\qquad 1\le m<j.
$$
Work along an unbounded sequence of rows. The two preliminary height facts proved in the [appendix](height.md) allow us to take $d\to\infty$ and $\log n/d\to\infty$. They use no prime estimates.

The new step is a determinant estimate for polynomials of **any fixed degree** evaluated at the asymptotic slope. It rules out even one common divisor of size $n^\delta$ at any nonsingular cell. The earlier [column bound](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra3/divisors-columns.md) left a vanishing proportion of possible exceptional columns at these heights. The earlier [pointwise result](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra3/divisors-smooth.md) assumed $\log n/(d^2\log d)\to\infty$.

## 1. A polynomial cannot get too close to zero at the slope

Write $H=2^d$ and let $W=W_d(T)$ be the branch with $W(0)=1$ of
$$
 W=1+T W^d .
$$
For fixed integers $k,s\ge1$, the $s(k+1)$ functions
$$
 T^h W_d(T)^i,\qquad 0\le h<s,\quad 0\le i\le k
$$
have independent first $s(k+1)$ Taylor coefficients at zero for all sufficiently large $d$. Each entry is polynomial in $d$ over $\mathbb Q$ by recursion, expanding $W^d=(1+(W-1))^d$ to fixed order. **Specialize $d=k+1$.** Substitute $T=(w-1)/w^{k+1}$ and multiply by $w^{(k+1)(s-1)}$. The functions become
$$
 (w-1)^h w^{(k+1)(s-1-h)+i}.
$$
Their orders at $w=0$ are all distinct. Their degrees are at most $s(k+1)-1$, so no nonzero combination can vanish to order $s(k+1)$ at $w=1$. The change of variable is simple at $w=1$. Thus the determinant polynomial is nonzero.

For each $i$ subtract from $T^s W^i$ a linear combination of that basis, canceling those initial coefficients. This produces rows of a matrix $P(T)$ with leading term $T^s I$ and
$$
 P(T)(1,W,\ldots,W^k)^{\mathsf t}=O(T^{s(k+1)}).
$$
Cramer's rule gives a common denominator and numerators bounded by a polynomial in $d$ for fixed $k,s$. Adding multiples of the other columns to the first shows $T^{s(k+1)}$ divides $\det P$ in formal series. Hence $\det P=T^{s(k+1)}$. The errors at $T=1/H$ are at most $d^{O_{k,s}(1)} H^{-s(k+1)}$. Indeed on $|T|\le d^{-3}$ the branch stays within $1/d$ of one by Rouché on that circle in the $W$ plane, and one can use the Cauchy bound for the tail.

Multiply $P(1/H)$ by $H^s$ and the common denominator. This gives $k+1$ independent integer rows of size $H^{s+o(1)}$ whose scalar products with $(1,W,\ldots,W^k)$ at $T=1/H$ are bounded by $H^{-ks+o(1)}$.

Let $q$ be a nonzero integer polynomial of degree at most $k$, with coefficients at most $H^C$ in magnitude for fixed $C$. Choose $s>C$. Replace one row by its coefficient vector so the determinant stays nonzero. Applying the same column operation as before bounds its absolute value by
$$
 H^{ks+o(1)} |q(W_d(1/H))| + H^{C-s+o(1)}.
$$
This determinant is a nonzero integer. Consequently $|q(W_d(1/H))|\ge H^{-ks-1}$ for sufficiently large $d$, uniformly in $q$.

## 2. No auxiliary equation of bounded degree

Set $U=2X/Y$. The appendix gives $m/j\le(2/3)^a$ and $Y=2j-m+a$, so $U=1+o(1/d)$. At the collision
$$
 1+(X)_d/(Y)_d=2X/(Y-a).
$$
Replacing the $d$ factors in the ratio by $X/Y$ costs $O(d^2/n)$ by telescoping since each lies in $[0,1]$, and $j>n/3$. Thus $|1+U^d/H-U|=O(d^2/n)$. The derivative of $1+u^d/H-u$ is bounded away from zero on $|u-1|\le1/d$, giving
$$
 |U-W_d(1/H)|=O(d^2/n).
$$

No nonzero integral polynomial $J(x,y)$ of bounded degree and coefficients $\exp(O(d))$ can vanish at $(X,Y)$ along this sequence, even if $J$ varies. Otherwise take its top homogeneous part $J_k$ and use $q(u)=2^k J_k(u/2,1)$. Dividing the equality by $Y^k$ bounds $|q(U)|$ by $\exp(O(d))/n$. The same bound, with a changed constant, holds at $W_d(1/H)$ by the derivative bound for $q$. Since $\log n/d\to\infty$, this contradicts §1. A nonzero constant is immediate.

## 3. Uniform common-divisor bound at rational centers

Fix a positive integer $B$. For integers $h,l=O(d)$ where $F$ has a nonzero constant or linear part at $(h/B,l/B)$,
$$
 \gcd(BX-h,BY-l)=n^{o(1)}
$$
uniformly, meaning no fixed positive power of $n$ is attained along a subsequence. This extends the [factorial interpolation method](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra3/divisors-germ.md) to fixed denominators.

Let $u=Bx-h$, $v=By-l$ and
$$
 f(u,v)=F((u+h)/B,(v+l)/B)/d!.
$$
Set $D=\operatorname{lcm}(1,\ldots,d)$, so $\log D=O(d)$ by the elementary Chebyshev bound. The Taylor coefficients of total degree $s$ have denominators dividing
$$
 E D^{s+1},\qquad E=B^d\prod_{p\mid B}p^{v_p(d!)}=\exp(O_B(d)).
$$
Indeed expand each normalized falling factorial by Vandermonde as a sum of $\binom{h/B}{k-i}\binom{u/B}{i}$. For the first factor the numerator in the falling product contains at least $\lfloor(k-i)/p^e\rfloor$ multiples of $p^e$ for $p\nmid B$ by counting residues. For the second, expand
$\binom{u/B}{i}=(-1)^{i-1}(u/B)i^{-1}\prod_{r=1}^{i-1}(1-u/(Br))$
when $i>0$. The coefficient of degree $s$ costs $B^s D^s$. In $F=(x)_d+(y)_d-2x(y)_{d-1}$ the mixed normalized term contributes one additional denominator $d$, dividing $D$, and the total degrees of falling products are at most $d$. This proves the denominator claim. All coefficients have absolute values $\exp(O(d))$ by bounding each unnormalized product in coefficient norm by $(C d)^d$ and dividing by $d!$.

Fix $r$ large and work over $\mathbb Q$ modulo $(u,v)^r$. The quotient by $f$ has dimension at most $r$. With nonzero linear part and zero constant one variable can be solved successively as a power series in the other, and with nonzero constant the quotient is zero.

Take $R=\lceil\sqrt{2r}\rceil$. Since $\binom{R+2}2>r$ there are integer polynomials $J\ne0$ of degree at most $R$ and $A$ of degree below $r$ with
$$
 J \equiv A f\pmod{(u,v)^r}.
$$
The coefficients can be taken of size $\exp(O_{r,B}(d))$ by clearing the fixed-order denominators and using maximal minors in this fixed-dimensional linear system. More explicitly, the nullspace has a basis from solving for pivot variables with each free variable in turn set to the determinant of the pivot minor. At least one basis vector has nonzero $J$.

Write $U_0=BX-h$, $V_0=BY-l$, $Q=\gcd(U_0,V_0)$. Evaluating at $(U_0,V_0)$ gives
$$
 Q^r\mid E D^{r+1} J(U_0,V_0).
$$
Indeed $f$ vanishes there and terms of $J-Af$ have degree $s\ge r$. At a prime with $e=v_p(Q)\ge v_p(D)$ the claimed divisibility follows from $se-(s-r)v_p(D)\ge re$. For smaller $e$ use integrality of $J$ directly. Section 2 ensures this evaluated $J$ is nonzero by the invertible change of variables. Hence $r\log Q\le R\log n+O_{r,B}(d)$. Taking $r$ arbitrarily large proves the bound for the indicated centers.

## 4. Consequences for individual prime powers

At any center with $x=i\in\{0,\ldots,a\}$ and $y=l\in\{0,\ldots,a-1\}$, the partial derivative $F_x$ is the nonzero derivative of $(x)_d$ at $i$. Thus the gcd of each $X-i$ with each $Y-l$ is $n^{o(1)}$. The same holds for $\gcd(X-i,m)$ by using the center $(i,2i+a)$, where $F_y=(2i+a)_a\ne0$.

For a prime $p$ and a block of $s$ consecutive positive integers, the valuation of the product is bounded by the greatest single valuation plus $v_p((s-1)!)$. This follows by counting multiples of each $p^e$ after discarding a position of maximum valuation. The latter factorial costs $O(d)$ in log weight uniformly in $p$ for $s\le d$. In $(X)_d=m(Y)_a$ every factor on the right divides the left product. A large prime power in any one of them would force a large common divisor with a single $X-i$. Conversely each prime power of $X-i$ must split between $m$ and $(Y)_a$, so the same argument applies. This proves the product-interval claims.

Finally write $\varepsilon=(-1)^a$. Direct substitution gives
$$
 F(x,a-x)=(1-3\varepsilon)(x)_d,\qquad
 F(x,a-1-x)=(x)_a\big((1-3\varepsilon)x-a-\varepsilon\big).
$$
As $X+Y=n+d$, the first expression at $X$ is divisible by $n+1$ and the second by $n+2$. The consecutive product bound settles $n+1$. For $n+2$ it remains to control its gcd with the linear factor. Put $z=(a+\varepsilon)/(1-3\varepsilon)$. If $z$ is one of $0,\ldots,a-1$ this reduces to an $X-i$ already treated. Otherwise the second restriction has a simple root at $z$, so the gradient of $F$ at $(z,a-1-z)$ is nonzero. Section 3 with $B=4$ applies, since $4z$ is integral. The linear factor equals $\pm 2(X-z)$ or $\pm 4(X-z)$, and any common divisor with $n+2$ divides both $4(X-z)$ and $4(Y-(a-1-z))$. This proves the statement.

## Replay and limitations

Run `python3 -B check.py` with Python 3.10 or later. It tests 100 nonzero determinants of the Taylor system using the coefficients of $W_d^i$ from Lagrange inversion and 20 singular controls obtained by setting $d=k$. At that value $TW^d=W-1$ lies in the proposed basis span in two ways. This illustrates the need for the sufficiently-large-$d$ qualification. It also tests 11 rescaled Catalan matrices in the appendix and 9,160 factorial coefficients at integral and denominator-four centers.

A direct comparison with binomial sums and both offset restrictions on 66,729 triples through row 120 finds only $(19,7,3)$ in this shape. It keeps row 52 as a distinct-inner hit and rejects the earlier near misses on rows [63](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra2/construct-pell.md) and [627](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra2/construct-restricted.md). These checks exercise identities and finite controls only. They do not verify the asymptotic thresholds.
