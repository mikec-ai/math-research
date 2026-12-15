# An exact exclusion for every row with n + 2 prime

**Claim for review.** If $n+2$ is prime then every collision has even $d,b,c$ with $d=b+c$. This excludes unequal gaps for these rows over all spans, without a prime distribution hypothesis. The argument includes an integer computation. The remaining case includes true hits with $d=4,b=c=2$.

The [previous family argument](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra1/modular-family.md) treated small multiples of prime powers eventually. Here we specialize the modular argument to primes and exclude the remaining odd configuration at every height. This leaves the full [A394957](https://lefttoask.com/p/oeis-a394957) open.

## 1. Modular reduction

Write $B_i=\binom ni$ and consider

$$
 B_j+B_{j-d}=B_{j-b}+B_{j-c},\quad
 1\le c\le b<d\le j\le n/2,\quad
 t=n-2j,\quad a=d-b.
$$

Set $P=n+2,T=j+1$. When $P$ is prime, $2T<P$ since $P$ is odd. Then $B_i\equiv(-1)^i(i+1)\pmod P$ by reducing the numerator factors and cancelling $i!$. Thus $P\mid AT-B$ for

$$
 A=1+(-1)^d-(-1)^b-(-1)^c,\qquad
 B=d(-1)^d-b(-1)^b-c(-1)^c.
$$

- If $d,b,c$ are even, $A=0$ and $|B|<P$, forcing $d=b+c$. For $d$ even and $b,c$ of different parities, $A=2$ and $0<B<2d$, yielding $0<AT-B<P$. For $d$ even and $b,c$ odd, $A=4$ and $B=d+b+c$ is even. Thus $AT-B$ is even and strictly between $0$ and $2P$.
- If $d$ is odd and $b,c$ have different parities, $A=0$ and $-2d<B<0$. For $d$ odd and $b,c$ even, $AT-B=-2T+d+b+c$ is odd and strictly between $-P$ and $P$.
- For all three odd we have $0<AT-B=2T+d-b-c<2P$, so it must equal $P$.

We now exclude the following configuration **even without primality**.

$$
 d,b,c\text{ odd},\qquad t=d-b-c=a-c\ge1. \tag{1}
$$

## 2. Ratio bounds

Assume (1) for the rest of the argument. Put $Y=j+t+d$. Let $(m)_h=m(m-1)\cdots(m-h+1)$. Write $X_h=j-h$, $Y_h=j+t+1+h$ and use $X_{u:v}=\prod_{u\le h<v}X_h$ with the analogous convention for $Y_{u:v}$. Then

$$
 R_h=\frac{B_{j-h}}{B_j}=\frac{(j)_h}{(j+t+h)_h}
 \le (1+(t+h)/j)^{-h}
 \le \frac{j}{j+h(t+h)}.
$$

Since $1<R_b+R_c$, we get $j^2>ab c(d-c)$ and $R_b>1-R_c\ge ac/(j+ac)$. Also $(j+t+b)_b R_d$ is a positive integer from $R_d=R_b+R_c-1$. Hence

$$
 b\log_2(1+(d-c)/j)<\log_2(1+j/(ac)),\qquad
 d\log_2(1+(d+t)/j)\le b\log_2 Y. \tag{2}
$$

By binomial ratios $B_{j-h}-B_{j-h-1}$ is proportional to $(t+2h+1)w_h$ with $w_h=(j)_h/(j+t+h+1)_h$. These $w_h$ decrease from one. Summing the increments over $b\le h<d$ gives the same result as summing over $0\le h<c$. Thus
$$
 a(2d-c)w_{d-1}=a(t+d+b)w_{d-1}\le c(t+c)=ca.
$$
Consequently, for $j>d$,
$$
 (j-d)\ln((2d-c)/c)\le(d-1)(t+d), \tag{3}
$$
by the product for $1/w_{d-1}$ and $\ln(1+x)\le x$. Since $c<d/2$, the logarithm exceeds $\ln 3>1$. Thus $j\le3d^2$, also valid for $j=d$.

## 3. Smooth factors

Clearing denominators gives
$$
 X_{0:d}+Y_{0:d}=X_{0:c}Y_{c:d}+X_{0:b}Y_{b:d}.
$$
In particular $W=Y_{b:d}=(Y)_a$ divides $X_{0:d}$ and $X_{0:c}$ divides $Y_{0:d}$. Every prime dividing $W$ is at most $K_W=t+2d$ since it divides a positive difference $Y_k-X_h=t+1+k+h<K_W$. A prime dividing $X_{0:c}$ is similarly at most $t+d+c=d+a$.

Define $\theta(x)=\sum_{p\le x}\log_2 p$ over primes and put
$$
 S(K)=\theta(K)+\theta(\min(d,\sqrt Y))+\sum_{i\ge3}\theta(Y^{1/i}).
$$
We claim
$$
 \log_2\binom Ya\le S(K_W),\qquad
 \log_2\left(\frac{\binom jb}{\binom{j+a}c}\right)\le S(K_X),\qquad K_X=t+d+b=2d-c. \tag{4}
$$

For $p\le d$ the valuation in either numerator binomial is at most the number of powers $p^i\le Y$ by the factorial floor formula. Each floor difference is zero or one. For $p>d$ each length-$d$ block contains at most one multiple of $p$. The two blocks cannot both contain multiples of $p^2$ since $p^2>3d>K_W-1$. This proves the first bound by $W\mid X_{0:d}$.

For the second bound rewrite the cleared equality as
$$
 X_{0:b}(W-X_{b:d})=Y_{c:d}(Y_{0:c}-X_{0:c}).
$$
For $p>d$ the smaller valuation of $X_{0:b},Y_{c:d}$ is at most one, and is zero for $p>K_X$. Thus the valuation in $\binom jb$ is at most
$$
 [p\le K_X]+v_p((Y_{0:c}-X_{0:c})/c!).
$$
The latter argument is a positive integer smaller than $\binom{j+a}c$. Multiplying and taking logs proves (4).

## 4. All spans from $2^{40}$ onward

Use the elementary bound $\theta(x)\le2x$. For integer $m=2r$ the primes in $(r,2r]$ divide $\binom{2r}r\le2^{2r}$. For $m=2r+1$ those in $(r+1,2r+1]$ divide $\binom{2r+1}r\le2^{2r}$ by the two equal central terms. Induction gives the bound.

Since $Y<4d^2$, the part of $S$ for $i\ge3$ is at most $2(4d^2)^{1/3}\log_2(4d^2)<0.1d$ for $d\ge2^{40}$. This follows at $2^{40}$ by direct evaluation and the ratio to $d$ decreases thereafter. Thus $S(K_W)\le8.1d$ and $S(K_X)\le6.1d$.

If $b\ge d/8$, the first inequality of (2), using $\log_2(1+x)\ge x/(1+x)$, gives
$$
 j+d>\frac{d^2}{16\log_2(4d^2)}.
$$
Indeed $d-c>d/2$ and $1+j/(ac)\le4d^2$. Thus $j>2^{28}d$ since $d/\log_2(4d^2)$ increases. If $a\ge0.3d$, $\binom Ya\ge(j/d)^a>2^{8.1d}$. If $a<0.3d$ then $b-c>0.4d$ and
$$
 \frac{\binom jb}{\binom{j+a}c}
 \ge\left(\frac{j-b+1}{b}\right)^{b-c}
 \left(\frac{j-b+1}{j+a}\right)^c
 >2^{27\cdot 0.4d-d}>2^{6.1d}.
$$
Both alternatives contradict (4).

If $b<d/8$, then $a>7d/8$ and $j<1024d$ by the first bound in (4), since $\binom Ya\ge(j/d)^a$. The first inequality of (2) implies $b<15000$ since $d-c>7d/8$, $j+d<1025d$, and $\log_2(1+j/(ac))<12$. The second gives $d\le 1026\cdot15000\log_2(1026d)$, impossible at $d\ge2^{40}$ by the same monotonicity. This completes the large-span argument.

## 5. Exact finite proof for $3\le d<2^{40}$

Run `python3 -B screen.py` from this directory with Python 3.10+ and assertions enabled. There are no third-party dependencies. The [replay](replay.txt) records the 39 dyadic bands. After pruning, all 9,948 remaining tuples fail the exact cleared equation. The last surviving band before that direct check is $65\le d\le127$. No upper bound on the row index other than $j\le3d^2$ from section 2 is assumed.

The loop partitions odd $d$ in each band, odd $b,c$, and all integer $j$ in the indicated range. The boxes contain inclusive lower and upper bounds on those four variables. We first intersect with the ordering constraints and $j\le3d^2$, discarding empty boxes. A bisection in an odd variable puts the cut at an odd point and starts the second interval two higher. Each accepted terminal box has $d,b,c$ fixed, so the remaining $j$ values can be checked by direct substitution. All earlier exits use necessary conditions as follows.

**Logs.** Every logarithmic estimate in the code uses base two and scale $Q=256$. For each integer $1\le k\le2048$ the bit length of $k^Q$ minus one gives $\lfloor Q\log_2 k\rfloor$. The functions `lo` and `hi` truncate large inputs to their leading eleven bits, rounding outwards and adding back $Q$ times the number of omitted bits. This is exact interval arithmetic. The tests discard only boxes violating inequalities even after this relaxation. The constants $0.69<\ln 2<0.70$ suffice, for example by the positive series for $2\operatorname{artanh}(1/3)$ and a geometric tail.

**Elementary tests.** With lower-case box endpoints lower and upper-case endpoints upper, the code uses $\max(d-B,c+1)$ and $D-b$ to bracket the true gap $a$, and $\max(d-C,b+1)$ as a lower bound on the true $d-c$. In (2) use the upper endpoint of $j$ on both sides to weaken each constraint. In (3) lower bound the left using the nonnegative part of $j-D$ and $0.69$ times a lower bound for the base two logarithm. Ignore that test if the logarithmic bound would be vacuous. The earlier product bound on $j^2$ uses lower endpoints for all four positive factors.

**Primes in the endpoints.** For an individual tuple the $W$ interval is $(j+d-c,Y]$ of length $a$. Its portion above $K_W$ has length $\min(a,j-d)$. Direct Eratosthenes sieving checks that every run of 192 positive integers up to 13,000,000 contains a prime. Thus this portion cannot reach length 192 when $Y$ is within that table. For $D\le1023$ let $D_*$ be the upper odd endpoint of the enclosing dyadic band. Mark every multiple of each prime above $3D_*$ up to $3D_*^2+2D_*$. The code checks that there is no unmarked run of length 34 above $3D_*$. This excludes $a\ge34$ when the lower bound on $Y$ is at least $3D_*+34$. Finally the function `hit` tests for multiples $mp$ with $1\le m\le4$ in the common part of all $W$ intervals in the box and $p$ above the upper bound on $K_W$. It applies the same reasoning to the interval $(j-c,j]$ with prime threshold $d+a$. Missing a prime here only weakens pruning.

**Costs in (4).** Upper bound $\theta$ by summing the rounded prime logs to 200,000 and by $2x$ beyond that. The cube and higher roots use the upper bound $2^{\lceil m/i\rceil}$ where $m$ is the bit length of the upper bound on $Y$, optionally refined by integer bisection. The square term admits a useful additional bound. Use $U$ for the upper endpoint of $Y$, $k=\min(D,\lfloor\sqrt U\rfloor)$, and $z=\max(1,\lfloor\sqrt{U/50}\rfloor)$. A second power of a prime $z<p\le k$ can contribute in the factorial floor sum only if some number in the numerator block has the form $mp^2$. This block, of length at most $D$, may vary across the box. For each individual block, $1\le m\le M=\lfloor U/(z+1)^2\rfloor$, and successive $mp^2$ for a fixed $m$ are separated by more than $2mz$. Hence the number of contributing primes above $z$ is at most
$$
 M+\left\lfloor \frac{D(1+\operatorname{bitlength}(M))}{2z}\right\rfloor
$$
by the harmonic sum bound. Their total log weight is at most this number times $\log_2 k$. Add $\theta(z)$ for smaller primes, taking the minimum of the new estimate and $\theta(k)$. This argument applies separately to either numerator binomial in (4).

For the first left side of (4) use $a_{\min}\log_2 u-\log_2(a_{\min}!)$, with $u$ a lower bound on $j+d-c$. Indeed the factors of $W$ all exceed $u$ and also the true $a$, so every omitted factor after pairing with its denominator is at least one. For large factorials use $\ln(s!)\le s\ln s-(s-1)+\ln s$ by integration and $1/\ln 2>360/256$. For the second left side use the ratio lower bound displayed in section 4. If $v$ lower bounds $j-b+1$, its base two log form is bounded below by
$$
 (b-C)\log_2(v/B)-C\log_2(1+D/v)
$$
when the lower $b$ exceeds $C$ and $v>B$. Here $j+a=(j-b+1)+d-1$. The code omits the test otherwise.

**Controls.** The two sporadic rows 19 and 52 and 143 square witnesses satisfy the cleared identity and its divisibilities. The modular restriction fails on both sporadic rows when the prime assumption is dropped. The tuple $(n,j,d,b,c)=(9,4,3,1,1)$ has $P=11$ and passes the signed congruence while failing the equality. It tests the need to go beyond the initial congruence.

**Verification boundary.** The exclusion is a computer-assisted argument. Its finite portion uses integer arithmetic and the standard library, independently of the asymptotic estimate in [the counting draft](../../pascal-count/README.md). The full exclusion has not been checked in Lean.
