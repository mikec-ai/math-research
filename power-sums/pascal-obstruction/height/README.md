# Recovering a bounded-degree curve from nearby split slices

Hand proof for review for [OEIS A394957](https://oeis.org/A394957) and the [listed problem](https://lefttoask.com/p/oeis-a394957). All logarithms are natural. This argument concerns the unrestricted shapes of growing span. It makes no claim of a solution or formal verification.

## Result

Write $B_i=\binom ni$, and suppose
$$
 B_{j-d}+B_j=B_{j-b}+B_{j-c},\qquad
 1\le c\le b,\quad b+c<d\le j\le n/2 .
$$
Set $a=d-b$, $X=j$, $Y=n-j+d$, use falling factorials, and put
$$
 F(x,y)=(x)_d+(y)_d-(x)_b(y)_a-(x)_c(y)_{d-c}.
$$
In particular $F(X,Y)=0$. Along **any** such sequence with $d\to\infty$ and $\log n/d\to\infty$,
$$
 \max_{0\le h,l<d}\gcd(X-h,Y-l)=n^{o(1)}.
$$
Every prime power in any of $X-h$ for $0\le h<c$, $Y-l$ for $0\le l<a$, or $n+2$ is $n^{o(1)}$. This also holds for $n+1$ if $1+(-1)^d-(-1)^b-(-1)^c\ne0$.

The proof gives a more general assertion. Fix $B,C$ positive integers. At rational centers $h,l\in B^{-1}\mathbb Z$, $|h|,|l|\le Cd$, one has uniformly
$$
 Q=\gcd(B(X-h),B(Y-l))=n^{o(1)} .
$$

The earlier pointwise [smoothness argument](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra3/divisors-smooth.md) used a resultant of degree growing with $d$ and required $\log n\gg d^2\log d$ with divergent ratio. [Local analytic limits](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra3/divisors-germ.md) covered some cells at the lower threshold. Here the key step is to take the resultant with **only the roots reducing to one residue**. At primes comparable to the span, nearby integer slices can supply all these roots explicitly. This avoids any uniform Padé estimate at the real slope. In contrast to the [adjacent case](../../pascal-exclusion/adjacent/adjacent.md), the height hypothesis itself remains open in general. Moreover the result still allows all required products to be shared through many small prime powers.

## 1. A large common divisor forces arbitrarily high local intersection

Suppose $Q\ge n^\delta$ for fixed $\delta>0$ along a sequence as above. Pass to a subsequence where $a/d$ has a limit. The order of $F$ at $(h,l)$ is bounded by a constant $K$ on this subsequence. For the grid and second offset one can take $K=2$ directly by §5. In general, use §4 first with any one sufficiently large fixed $M$. Its slice calculations use only the shape and the center. If $F(h,l)=0$, the root multiplicity on a coordinate slice through the center is bounded by its multiplicity modulo a good prime $p$, which is $O(M)$ since the nearby split slice is identical modulo $p$. If $F(h,l)\ne0$ the order is zero. This preliminary choice of $M$ does not restrict the later choice in §2. In coordinates $u=B(x-h),v=B(y-l)$ put $f=F/d!$ and $D=\operatorname{lcm}(1,\ldots,d)$. The coefficients of total degree $s$ of $f$ have denominators dividing
$$
 E D^{s+1},\qquad E=B^d\prod_{p\mid B}p^{v_p(d!)} .
$$
Both $E,D$ have log size $O_B(d)$ by the elementary Chebyshev estimate. Indeed expand $\binom{h+u/B}{q}$ by Vandermonde. In $\binom{h}{q-i}$ the denominator away from $B$ cancels by counting multiples of prime powers. In $\binom{u/B}{i}$ the degree $t$ coefficient costs at most the denominator $B^tD^t$ by expanding $(u/B)i^{-1}(-1)^{i-1}\prod_{1\le j<i}(1-u/(Bj))$ for $i>0$. The total factorial lengths are $d$, so $E$ covers the indicated losses at primes of $B$. The extra denominator for each mixed product is $\binom dq$, dividing $D$ by the floor formula for valuations. All absolute coefficient sizes are $\exp(O_{B,C}(d))$ by bounding the unnormalized products in coefficient norm and dividing by $d!$.

Write $U=B(X-h),V=B(Y-l)$ and $\mathfrak m=(u,v)$. If integral polynomials $J,A$ satisfy $J\equiv Af\bmod\mathfrak m^r$ over the rationals, then
$$
 Q^r\mid E D^{r+1} J(U,V).
$$
Indeed for $e=v_p(Q)\ge w=v_p(D)$ bound every tail term of degree $s\ge r$ by $se-(s-r)w\ge re$ after clearing the displayed factor. For smaller $e$ use integrality of $J$. The same holds with any extra integral generators vanishing at $(U,V)$ and integral multipliers.

Fix $r$ large in terms of $\delta,K$. Modulo $\mathfrak m^r$ the quotient by $f$ has dimension at most $Kr$ by counting the multiples of its initial form. With $R=\lceil\sqrt{2Kr}\rceil$ there exists $J\ne0$ of degree at most $R$ as above, with $A$ of degree below $r$. Both can be taken integral with log heights $O_r(d)$ by clearing denominators and taking maximal minors of this fixed-size linear system. Choose $r$ so $\delta r>R$. The divisibility forces $J(U,V)=0$. Revert to $x,y$ coordinates and take a primitive irreducible integer factor $H(x,y)$ through $(X,Y)$. Its degree is bounded and log height $O_r(d)$. For example substitute $x=t,y=t^{R+1}$ to preserve coefficients and use the univariate factor bound, or the elementary root bound in fixed degree.

For **every fixed** $s$, eventually
$$
 \dim_{\mathbb Q}\mathbb Q[u,v]/(f,H,\mathfrak m^s)\ \ge s ,
$$
where $H$ is expressed in the local coordinates. Otherwise some consecutive levels of the filtration by $\mathfrak m$ agree, so $\mathfrak m^{s-1}$ is zero in the truncated quotient by nilpotence. In particular both $u^{s-1}$ and $v^{s-1}$ lie in the indicated ideal. Clear denominators of their representations by fixed-size minors again, including the fixed powers of $B$ for $H$. Applying the divisibility to both representations gives $Q^s\mid M\gcd(U^{s-1},V^{s-1})=M Q^{s-1}$ with $0<M\le\exp(O_{r,s}(d))$, impossible. This is the step that lets $s$ grow **after** fixing $H$ and its height bound.

## 2. Localizing at a residue class

Use $x$ as the root variable and $y$ as parameter, or interchange them. For a prime $p\nmid B$ consider $F(x,l+t)$ as a monic polynomial in $x$ over $\mathbb Z_p[[t]]$. Suppose its specialization at $t=0$ modulo $p$ has the root $h\bmod p$ with multiplicity $m$. The previous dimension bound implies $F(h,l)=H(h,l)=0$ eventually. By coprime factor lifting over the complete local ring with maximal ideal $(p,t)$ write $F=W Z$ with $W$ monic of degree $m$ reducing to $(x-h)^m$ and $Z(h,0)$ a unit. This is ordinary Hensel lifting, successively solving the linear correction modulo powers of $(p,t)$ by Bézout for the two coprime reductions.

For every fixed $s$ and all sufficiently large members of the sequence,
$$
 t^s\mid \operatorname{Res}_x(W(x,t),H(x,l+t)) \quad\text{in } \mathbb Z_p[[t]] .
$$
In fact over $\mathbb Q_p[[t]]$ this is the determinant of multiplication by $H$ on the free module modulo $W$. Its cokernel maps onto the local truncated quotient of §1 after scalar extension to $\mathbb Q_p$, since $Z$ is invertible there and the coordinates change by units. The $t$-order of the determinant is at least that dimension by Smith normal form over the discrete valuation ring, including the case of identically zero determinant. This proves the assertion coefficient by coefficient. The dimension bound is independent of $p$.

Choose a large **fixed** integer $M$ and primes $d/(2M)<p\le d/M$. In §4 we obtain, for primes of total log weight $\gg_M d$, at least $\epsilon M$ distinct shifts $t=kp/B$, $|k|\le L M$, for each of which every root of $W$ on that slice is of the form $h+i p/B$, $|i|\le L M$, $i$ integral. Here $L,\epsilon>0$ are independent of $M$ and $m\le L M$. We may interchange the two axes if needed. All these shifts are $p$-adically small. Evaluating the resultant, a product of $m$ values of $H$, gives for each shift at least one such $i$ with
$$
 v_p(H(h+i p/B,l+k p/B))\ge s/(LM).
$$
The many different shifts at the **same prime** matter. One high valuation of a polynomial evaluated at $p$ does not control its coefficients.

## 3. Why many shifts give a forbidden rational direction

We use an elementary grid observation. For fixed $R,L,\epsilon$, if $M$ is sufficiently large, a set of at least $\epsilon M$ integral points in $[-LM,LM]^2$ on a nonzero polynomial of degree $\le R$ contains $R+1$ collinear points. Indeed factor over the reals. A line gives at most $R$ points if the conclusion fails. Each nonlinear irreducible factor contributes $O_{R,L}(M^{2/3})$ points. To see this, cut its real curve into boundedly many monotone graphs by the critical points of both projections and the square boundary. There are boundedly many cuts by Bézout with the partial derivatives and the sides. One can split into vertical strips at the cut abscissas and count at most $R$ graphs per strip by simplicity of all interior roots there. Univariate factors contribute only lines or no real points. On each graph the consecutive lattice differences have total length $O_L(M)$. Each nonzero difference occurs at most $R^2$ times by intersection with a translate, since a polynomial invariant under a nonzero translation is univariate in a linear form. Indeed coincident irreducible translates agree up to a scalar, which must be one by their top parts. Counting the differences of length at most $M^{1/3}$ and bounding the rest by total length proves the estimate.

Write $D_H=\deg H\le R$. Apply this observation to the chosen $(i,k)$ at one prime. If they have no $R+1$ collinear points, evaluation on them has full column rank for all monomials of degree $\le D_H$. Some full minor is a nonzero integer bounded solely in terms of $M,L,R$. For sufficiently large $d$ it is a unit modulo $p$. The high valuations therefore force all coefficients of $H(h+p u/B,l+p v/B)$ to have valuations at least $s/(LM)$. This is impossible when $s/(LM)>R$ by primitivity of $H$, since reversing the substitution costs at most $R$ powers of $p$.

Thus $R+1$ collinear points exist. Let $(i_0,k_0)$ be one of them and let $w$ be a primitive integral vector along the line. The vector is bounded in terms of $M,L$ and has nonzero second coordinate since all $k$ are distinct. Interpolating the restriction in the parameter $z$ along $(i_0,k_0)+zw$ uses only bounded integer differences, units modulo $p$. Its coefficient of degree $D_H$ gives
$$
 v_p(H_{D_H}(w))\ \ge\ s/(LM)-D_H ,
$$
where $H_{D_H}$ is the highest homogeneous part of $H$. In interchanged coordinates swap the two entries of the vector. There are finitely many possible directions. Some direction gets total prime log weight $\gg_{M,L}d$. As $\log^+|H_{D_H}(w)|=O_{r,M,L}(d)$, taking $s$ sufficiently large after fixing $r,M,L$ forces a rational zero of the top form in a bounded direction.

### Bounded-degree Runge argument

For clarity we give the uniform version needed to rule this out. After the integer change $x'=x,y'=y+q x$ for some $0\le q\le R+1$, we can assume the leading $x'^{D_H}$ coefficient is nonzero, by avoiding at most $D_H$ roots. This also keeps the rational zero finite in $x'/y'$, since the direction at infinity of this chart is not a zero. Write $N=Y+qX\asymp n$ and $w_*=X/N$. Dropping primes on the new coordinates, put
$$
 P(w,t)=t^{D_H}H(w/t,1/t).
$$
At $t=0$ split $P(w,0)=(w-\lambda)^e P_0(w)$, with $\lambda$ the bounded rational direction in this chart, $P_0(\lambda)\ne0$, $e\ge1$.

We first check $|w_*-\lambda|\ge\exp(-O(d))$. In original coordinates put $r_0=X/Y$. One has $0<r_0<1$ and
$$
 |g(r_0)|\ll d^2/n,\qquad g(z)=1+z^d-z^b-z^c ,
$$
by dividing $F$ by $Y^d$ and telescoping the factors, which lie in $[0,1]$. A fixed rational $r$ in $[0,1)$ has $g(r)\ne0$ by the rational root test and $|g(r)|\ge \exp(-O(d))$ by its denominator, whereas $|g'|\le3d$ there. For $r=1$ set $q_i=(X-i)/(Y-d+1+i)$ and $R_i=\prod_{j<i}q_j$. Then
$$
 \sum_{i<c} R_i(1-q_i)=\sum_{b\le i<d}R_i(1-q_i).
$$
The ratios decrease below one, so $aR_d\le c$. But $R_d\ge1-d(1-r_0)-O(d^2/n)$ by the product bound. Thus $1-r_0\gg d^{-2}$ since $a>c$. These estimates and the fixed finite choices of $q,\lambda$ give the claim for $w_*=r_0/(1+q r_0)$.

Put $D'=D_H$. For fixed $J>D'^2$ lift the coprime splitting to $P=A B_0\bmod t^{J+1}$ with $A(w,0)=(w-\lambda)^e$, $B_0(w,0)=P_0(w)$, preserving their degrees in $w$ and constant leading coefficients. This is finite coefficient recursion, using the invertible map $(a_1,b_1)\mapsto a_1P_0+b_1(w-\lambda)^e$ with each correction below the corresponding factor degree. All rational heights have logarithm $O_{r,J}(d)$ by fixed-size linear algebra. At $(w_*,1/N)$ the first factor is bounded below in absolute value by $\exp(-O_{r,J}(d))$ by the separation above and $\log N/d\to\infty$. Hence $|B_0(w_*,1/N)|\le \exp(O_{r,J}(d)) N^{-J-1}$, already impossible for constant $P_0$.

Choose a nonzero integer combination $T$ of $t^i w^j$ for $0\le j<D'$, $0\le i\le J-j$, divisible by $B_0$ modulo $t^{J+1}$. Division in $w$ gives at most $(D'-e)(J+1)$ linear conditions against $D'(J+1)-D'(D'-1)/2$ variables. Again all coefficients of $T$ and of the truncated division can be taken of log height $O_{r,J}(d)$ by minors. Consequently the nonzero integral polynomial $G(x,y)=y^J T(x/y,1/y)$ (each term becomes $x^j y^{J-i-j}$) has $|G(X,N)|\le\exp(O_{r,J}(d))/N<1$. It vanishes there. But $\deg_x G<D'=\deg_x H$ and $H$ is irreducible. The nonzero resultant in $x$ has log height $O_{r,J}(d)$ in fixed degree and cannot have the root $N$ by the elementary root bound. This contradiction rules out the bounded rational direction.

## 4. Obtaining the split slices in every shape

Pass to a subsequence on which $a/d$ has a limit. Use the prime interval in §2, which has total log weight $\gg_M d$ by the prime number theorem. We can take $M$ arbitrarily large but fixed before sending $d$ to infinity. In any integer interval of length $\gg d$, there are $\gg M$ integers $l'$ with $l'-l=kp/B$ for $|k|\ll_{B,C}M$. Indeed these integers form one residue class modulo $p$, and we use only intervals inside $[0,d)$. The analogous fact holds for $h'$. The constants in the lower bound may depend on a positive limiting length fraction.

**Positive limit.** Use $0\le l'<a$. Then $F(x,l')=(x)_d$. The roots reducing to $h$ number at most $2M+1$ and all have the prescribed form. Indeed reduction modulo $p$ is unchanged under the shift and the coprime factorization in §2 puts precisely this group of roots into $W$.

**Zero limit.** Now $a=o(d)$ and $c\le a$. Write
$$
 F=(x)_b A(x,y)+(y)_{d-c} T(x,y),\qquad
 A=(x-b)_a-(y)_a,\qquad T=(y-d+c)_c-(x)_c.
$$
If $A(h,l)\ne0$, use $0\le l'<d-c$, so that $F(x,l')=(x)_b A(x,l')$. Apart from primes of total log weight $o(d)$, $A(h,l)$ is a $p$-unit. To verify this use the rational number $A(h,l)/a!$. The denominator costs $\exp(O_B(a))$ by the same binomial argument as in §1 and the absolute value is at most $2(C' d)^a/a!$, so its nonzero numerator has log size $O_{B,C}(a\log(ed/a))=o(d)$. Also $p>a$ eventually. Thus all roots reducing to $h$ come from the first block. If $T(h,l)\ne0$, the same argument works interchanging axes, using $0\le h'<b$.

It remains that both residuals vanish. At least one of $|h-b|$ and $|h|$ is $\ge b/2$. Suppose first $|h-b|\ge b/2$. Then $|(h-b)_a|\ge (d/4)^a$ eventually, so $l$ too lies well outside $[0,a-1]$. Strict increase in magnitude away from this interval and reflection of the factors imply $h-b=l$, or $h-b=a-1-l$ with $a$ even. Hence $A$ has a line factor through $(h,l)$ giving the root $x=b+y$ or $x=d-1-y$. It is simple in $x$ there since the falling product has nonzero derivative outside its root interval. The rational number $A_x(h,l)/a!$ has nonzero numerator of log size $o(d)$ by the same estimate, using the degree-one binomial coefficient bound with $\operatorname{lcm}(1,\ldots,a)$ and the derivative product bound $a(C'd)^{a-1}$. Thus the line gives the only residual root reducing to $h$ outside another negligible prime set. This adds at most one root, of the required form $h\pm kp/B$, to the first block on $0\le l'<d-c$. If $|h|\ge b/2$ use $T$, with $y$ the root variable and the same reasoning. This covers coincident roots with multiplicity. All constants $L,\epsilon$ required in §2 now follow, proving the common-divisor assertion.

## 5. Returning to binomial collisions

All grid centers have order at most two. If $h<c$ then $F(h,y)=(y)_d$, and if $l<a$ then $F(x,l)=(x)_d$. Outside those strips a zero requires $h<b$ and $l<d-c$, since the mixed products are nonnegative there. Then $F(x,l)=(x)_b A(x,l)$ and $A_x(h,l)$ is nonzero since $h-b<0$. This proves the maximum bound including singular cells.

For the endpoint strips use $(X)_c\mid(Y)_d$ and $(Y)_a\mid(X)_d$ from the equality. In a consecutive product of length $d$, deleting a factor of largest $p$-valuation leaves valuation at most $v_p((d-1)!)$ by counting multiples of prime powers. This costs $O(d)$ uniformly on the log scale. Thus a fixed-power-sized prime power in either short block would force one large grid gcd, impossible.

Set $\sigma_q=1$ for $q=0,d$ and take two terms with weight $-1$ for $q=b,c$, counting repetitions. Substitution gives
$$
 F(x,d-1-x)=(x)_d\sum_q\sigma_q(-1)^{d-q},\qquad
 F(x,d-2-x)=(x)_{d-1}\sum_q\sigma_q(-1)^{d-q}(x-q+1).
$$
At $x=X$ these restrictions are divisible respectively by $n+1,n+2$ since $X+Y=n+d$. The first sum is nonzero under the stated parity condition. The second affine polynomial cannot vanish identically since the signed sum of $q$ has magnitude at least $d-b-c$. A constant nonzero factor costs only $O(\log d)$. If the second has a root $z$, its denominator divides $4$, $|z|=O(d)$ and the restriction has order at most two there. Any prime power common to $n+2$ and that affine factor divides both $4(X-z)$ and $4(Y-(d-2-z))$, since the nonzero slope is $\pm2$ or $\pm4$. Apply the rational-center result. Common prime powers of the consecutive-product part with $n+1$ or $n+2$ reduce by the deletion estimate to the grid centers $(i,d-1-i)$ or $(i,d-2-i)$ respectively. This proves all assertions.

## Exact controls

Run the adjacent script with Python 3, for example from this directory.

~~~sh
python3 -B check.py
~~~

The controls check 4,950 diagonal identities and 510 nonintegral roots, as well as both known sporadic tuples. For 725 shifts they construct a polynomial $H$ by clearing denominators of a local branch through order five and test the product only over roots in one residue class. All products are divisible by $p^6$. Ten fail at $p^7$, and in 348 tests no single factor is divisible by $p^6$. The first version of the fixture had no failures at $p^7$ because it omitted central indices. Adding the middle index supplies the negative control. In 3,731 thin-case shifts on the antidiagonal there are 3,518 repeated-root lists. We discard 497 cases with nonunit residual derivative and verify the predicted multiplicity in every remaining case by direct Taylor expansion modulo $p$.

The Runge index control checks 28,614 monomials through degree 18. It guards against using $j\le i\le J$ in place of $0\le i\le J-j$, which would leave negative powers of $y$ after dehomogenizing.

These finite tests check the algebra on small examples. They do not certify the height implication, the Runge argument or the asymptotic selection of primes. A useful next attack would remove the $\log n/d\to\infty$ hypothesis. The loss here comes from the height of the interpolation equations in §1. Replacing only the last resultant by a sharper bound would leave that cost.
