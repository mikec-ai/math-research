# Every affine line at once is compatible with the shared-prime grid

**Hand proof for review, 16 December 2026.** This is a limitation of one proposed approach to [A394957](https://lefttoask.com/p/oeis-a394957). The construction gives real weights. It leaves open whether integers realizing them can satisfy the collision and the thin real approximation.

## The model and result

The starting points are the [conditional distribution law](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra3/jet-quantitative.md) and the [difference-line formula](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra3/additive-difference.md). The proof below is independent of the distribution law.

Use falling factorials. For integers $1\le c\le b$, $a>c$, $d=a+b$, write

$$
F=(X)_d+(Y)_d-(X)_b(Y)_a-(X)_c(Y)_{d-c}.
$$

For $d\le j\le n/2$ take $X=j$, $Y=n-j+d$. Dividing by $(Y)_d$ shows $F(X,Y)=0$ exactly when
$$
\binom nj+\binom n{j-d}=\binom n{j-b}+\binom n{j-c}.
$$
The relevant real branch at infinity has $X/Y\to\rho\in(0,1)$ with $1+\rho^d-\rho^b-\rho^c=0$. The rational root test makes $\rho$ irrational. Thus for fixed shape every nonconstant rational affine form has growth exponent one on this branch, even using its full real expansion.

There is a uniform comparison for the usual transformed blocks. Assume the [real strip estimate](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra2/counting-audit.md) $|X/Y-\rho|\ll d^4/n$, $Y\asymp n$, and $\log n/d^2\to\infty$. For bounded integers $u,v$ not both zero and $w=O(d)$,
$$
\frac{\log |uX+vY+w|}{\log n}=1+O(d/\log n)=1+o(1/d).
$$
In fact $|u\rho+v|\ge\exp(-O(d))$. For $u\ne0$ substitute $-v/u$ in the slope polynomial. If nonzero the result has modulus at least $|u|^{-d}$, and the derivative along the bounded intervening interval is $\exp(O(d))$. The only rational roots possible are $\pm1$. The gap $1-\rho\gg d^{-2}$ follows by Rolle from the derivative $a-c$ at one and the second derivative bound $4d^2$ on $[0,1]$. This estimate controls the error **per line**, with no claim on arbitrary sums of those errors.

Remove the factor $X+Y-d+1$ if $1+(-1)^d-(-1)^b-(-1)^c=0$, and denote the remaining polynomial by $V$ and its degree by $f$. The factor follows by substitution. The leading slope $-1$ when present is simple by differentiation and $a>c$. The only other possible rational slope is $+1$, also simple. A line $X=Y+k$ cannot divide $F$ since specializing on both axes would force $k=0$ and $F(T,T)$ has nonzero linear term. Hence $V$ has no rational line factor. No irreducibility theorem is needed.

Use the cells $P=(h,l)$ in $[0,d-1]^2\cap\mathbb Z^2$ on $V$. For a rational affine line $L$ write $I(P,L)$ for the order at $P$ of $V$ restricted to $L$, zero off the line. Call a line **complete** if all its finite intersections with $V$ over $\mathbb C$ are cells. We study one simultaneous system for nonnegative weights $w_P$,

$$
\sum_P I(P,L)w_P\le 1\quad\text{for every rational line }L,
\qquad \text{with equality for every complete line.} \tag{1}
$$

This model retains the full multiplicities in each restriction. In the language of divisors it assigns each branch above $P$ the same unit weight $w_P$. The corresponding matched gcd weight is $\mu(P)w_P$ where $\mu$ is the multiplicity of $V$ there. Indeed the sum of the orders of a generic line over the branches is $\mu$, and for any line the sum is $I(P,L)$. At a simple cell this is the usual order of the linear form along the curve, charged against the log of the prime part shared by $X-h$ and $Y-l$. We allow the unused portion of an incomplete line to come from outside the original grid. No consistency of that portion with other outside points is imposed.

**Theorem.** For every sufficiently large $d$, uniformly in the shape, (1) is feasible with

$$
\max_P |w_P-1/f|=O(d^{-2}),\qquad
\sum_P\mu(P)|w_P-1/f|=O(d^{-1}).
$$

The corrections preserve the full uniform-weight totals for all vertical and horizontal lines. Consequently one can take arbitrary products of linear forms and sum their inequalities with arbitrary nonnegative coefficients. One can subtract complete-line identities as well. These operations cannot give a strict contradiction in (1). The qualifier about complete lines matters. For $b=c=1$, $V(T,T)=-2(d-1)(T)_{d-1}$, so the uncorrected uniform weights miss an exact requirement by $1/d$. Since these $d-1$ roots are simple, both error orders in the theorem are best possible uniformly.

## The only missing powers

The initial allocation $1/f$ has total $1$ on any complete line except possibly $D_k$ given by $X-Y=k$. Indeed the total affine intersection number is $f$ except in direction $+1$. For the latter, write it as $f-e_k$, where $e_k$ is either 1 or 2. To see this, in $F(T,T-k)$ the offsets of summand $q$ are $[0,q)$ and $[k,k+d-q)$ for $q=d,0,b,c$ with signs $+,+,-,-$. Relative to $q=d$, the sum of offsets changes by $z_q=(d-q)(k-q)$, and their sum of squares changes by $(k+d-1)z_q$. Thus the degree $d-1$ coefficient is
$$
(a-c)k-ab-c(d-c).
$$
If it vanishes, $z_0=z_b+z_c$, so the degree $d-2$ coefficient by the second elementary symmetric formula is $z_bz_c>0$, since $k=b+c+2bc/(a-c)>b$. Removing the optional line lowers the degree of the restriction by one as well.

**Localization.** There is an absolute bound on $|k|$ for complete $D_k$. Integrality of $k$ follows from the presence of a finite intersection. Suppose to the contrary there is a sequence with $k\to+\infty$ after swapping axes if necessary. The swap can change the gap ordering. In this paragraph use $c\le b$ for the two mixed lengths in the new first coordinate and $a=d-b$. The coefficient formulas still hold with these lengths, and the order loss $e=e_k$ is still one or two. Pass to a subsequence with constant $e$.

On $D_k$ all the grid roots of $F(T,T-k)$ are consecutive, say $k,\ldots,M-1$. Indeed on integer $k\le h\le d-1$ the pure terms vanish and the two subtracted terms are nonnegative and nondecreasing. All $h\le(k+d-1)/2$ in this interval occur because $h+(h-k)<d$. Thus $M>(k+d-1)/2$. Completeness means that **all** roots of $F(T,T-k)$ are real in $[k,M)$, including the one from the optional line.

For $R>1$ let $G_d(R)=F(-Rd,-Rd-k)/(-Rd-k)_d$. Pass to subsequences so $k/d\to\kappa\in[0,1]$ and each mixed length is fixed or divergent. The pure first product in the ratio tends to zero, at most $(1-k/(Rd+k+d))^d$ in magnitude. A mixed length $q$ gives
$$
\prod_{i=0}^{q-1}\frac{Rd+i}{Rd+k+d-q+i}.
$$
This tends to zero for divergent $q$. If $q\le d/2$ all factors are bounded away from one, and if $q>d/2$ use the same base bound as for the pure term with exponent $q$. For fixed $q$ the limit is $(R/(R+\kappa+1))^q$. Thus the limit $G$ is one minus the contributions from fixed lengths only.

Cancel the common factors from $k$ to $M-1$ in $G_d$. The remaining denominator roots $j=M,\ldots,k+d-1$ lie to the right of all remaining numerator roots $r$, counted with multiplicity. There are $e$ more denominator roots. Set $m=M/d$ and write
$$
(R+m)^eG_d(R)=A_d
\prod_r\frac{R+r/d}{R+m}\prod_j\frac{R+m}{R+j/d},
$$
where $A_d$ is $(-1)^e$ times the leading coefficient of $F(T,T-k)$ divided by $d^e$.

Choose fixed $1<R_1<R_2$ where $G$ is nonzero. In the log of the absolute value on the right, every factor after $A_d$ is nondecreasing. Its log increase from $R_1$ to $R_2$ is at least a fixed positive multiple of $m-r/d$ or $j/d-m$ respectively, by differentiation since the scaled roots lie in $[0,2]$. The left-hand log difference is bounded. Hence
$$
\sum_r(m-r/d)+\sum_j(j/d-m)=O(1).
$$
The second sum gives $k=O(\sqrt d)$ since there are at least $k$ consecutive remaining denominator roots. Thus $\kappa=0$. Also the total log of the products is $O(1/R)$ uniformly for $R>1$. Evaluating at $R_1$ shows $A_d$ stays bounded and away from zero. Pass to $A_d\to A\ne0$. Taking limits first in $d$ and then in $R$ gives $\lim_{R\to\infty}R^eG(R)=A$.

Both mixed lengths diverging would give $G=1$, and both fixed would give $G(\infty)=-1$. Thus only $c$ is fixed, $e=1$ and $A=c$. The leading coefficient now gives
$$
A_d=((d-b)(b-k)+c(d-c+k))/d\to c .
$$
Consequently $(d-b)(b-k)/d\to0$. If $b>d/2$ infinitely often this contradicts $k=o(d)$ and $d-b\ge1$. Otherwise it forces $b=k$ eventually. But on $D_b$ the pure first product cancels the mixed product with length $b$, leaving a polynomial divisible by $(T-b)_{d-c}$. For $b>c$ this has the root $T=d$, outside the grid and off the optional line. This proves localization.

## Room on crossing lines

Fix $u=1/32$. Work in a square $B_d$ with both coordinates in $[u d,1.01u d]$. Each grid point there is on $V$, since each mixed term has a factor of length at least $d/2$. More generally for $0\le h,l\le d/10$, the two partials of $F$ are the respective pure factorial derivatives times positive factors in $[1/2,3/2]$. For example,
$$
F_Y(h,l)=((Y)_d)'(l)\left(1-
\sum_{q=b,c}\frac{(h)_q}{(l-d+q)_q}\right)
$$
where terms with $q>h$ are omitted, and repeated terms are counted twice. Each retained ratio has magnitude at most $(1/8)^q$. The same calculation applies after swapping axes. Neither the optional line nor a singularity meets this small square. In $B_d$, the line of slope $+1$ through a cell meets it simply. For $h=l$ the two derivatives have the same sign, and for $h\ne l$ their pure magnitudes $h!(d-1-h)!$, $l!(d-1-l)!$ differ by a factor greater than three.

We claim every rational line crossing a cell in $B_d$ other than an axis-parallel line or a $D_k$ leaves at least $\eta d$ finite intersections outside the grid for some absolute $\eta>0$. Use the larger varying coordinate as $x$ and write $y=y_0+t(x-x_0)$ with $0<|t|\le1$ and $(x_0,y_0)$ the indicated cell. Either order of the axes is permitted.

* For $|t|\le1/2$, use $u d/4\le x\le u d/3$. Here $u d/2< y < 2u d$. At half-integer $x$, the sign of $F$ is that of $(x)_d$. Indeed in each mixed term pull out the pure product on its longer side. The remaining ratio has length $m\le d/2$, of the form $(v)_m/(w-d+m)_m$ for $0\le v,w\le d/10$. Its first factor in absolute value is at most $1/4$ and all others at most one since $|v-i|\le d-m-w+i$. The expression is valid even if a pure product vanishes. Moreover $|(y)_d/(x)_d|$ tends to zero exponentially. For $0\le z\le d/10$ the absolute falling factorial equals $|\sin\pi z|\Gamma(z+1)\Gamma(d-z)/\pi$ by reflection. Stirling gives the exponential by strict increase of binary entropy on these separated subintervals, with $|\sin\pi x|=1$. Consecutive half-integer samples therefore give one distinct real root per intervening interval. At most half the intervening integers plus one can give grid roots, since the reduced denominator of $t$ is at least two.
* For $1/2<|t|<1$, take consecutive integer samples of $x$ from $x_0$ to $x_0+\lfloor ud/4\rfloor$. All $x,y$ stay in $[0,d/10]$. Whenever $y$ is nonintegral the sign is that of $(y)_d$, by the same small-ratio calculation as for $F_Y$, with real $y$ in the bracket. Each integer $y$ crossed strictly inside a unit interval of $x$ gives opposite endpoint signs and hence a root with nonintegral $x$. For $N$ intervals and reduced denominator $s\ge3$ there are at least $|t|N-N/s-2$ such crossings.
* For $t=-1$, there are only $x_0+y_0+1$ candidate cells. All except possibly the midpoint meet the line simply by the partial derivative comparison. At a midpoint $h=l$ with both mixed lengths on each side greater than $h$, the pure quadratic coefficient of $F(h+z,h-z)$ has magnitude $2h!(d-1-h)!(H_{d-1-h}-H_h)$ with $H_i$ the harmonic numbers. Each mixed quadratic coefficient has magnitude $(h!)^2(q-1-h)!(d-q-1-h)!$, at most $h!(d-1-h)!/(d-1-h)$ by factorial products. Thus the multiplicity is two. In the remaining midpoint case $h\ge c$, the partials differ. Indeed put $r_i=(h)_i/(d-1-h)_i$ for $i\le h$ and zero otherwise. Successive positive ratios are at most $1/8$. The correction to the $Y$ derivative has magnitude $|(-1)^c r_c+(-1)^b r_b|\ge7r_c/8$, including $b=c$. The correction to the $X$ derivative has magnitude at most $r_c/4$ since $a,d-c>c$. Hence this intersection is simple.

All the sign-change intervals are away from $X+Y=d-1$. This proves the claim. We also record that on any non-axis line the total intersection multiplicity **within** $B_d$ is at most $f$, by degree.

## Repairing the weights

Let $K$ be the largest absolute offset of a complete $D_k$, or zero if there are none, and $M=2K+1=O(1)$. Use a common interval of $N\gg d$ integers $h$ near the center of $[ud,1.01ud]$ so that for every complete $D_k$ all four cells below are in $B_d$. For each $h$ and $k$ add $e_k/(fN)$ times the signs

| Cell | Sign |
|---|---|
| $(h,h-k)$ | $+$ |
| $(h+M,h-k)$ | $-$ |
| $(h,h-k+2M)$ | $-$ |
| $(h+M,h-k+2M)$ | $+$ |

These changes cancel on each row and column, including its intersection multiplicities since all modified cells are simple for these directions. The four offsets $k,k+M,k-2M,k-M$ are distinct across all pairs of offset and position, and for a fixed pair the cells are distinct as $h$ varies. Hence the pointwise perturbation is $O(d^{-2})$, preserving positivity. Its total absolute size is $O((K+1)/d)=O(d^{-1})$.

On $D_k$ the missing weight $e_k/f$ has been supplied. The positive spill onto $D_{k-M}$ is at most $2/f$ and that line is incomplete. Its initial deficit was at least $2/f$ since at least one intersection is at infinity and at least one finite intersection is outside the grid. All other affected difference lines lose weight. Every other crossing line with a change starts with slack at least $\eta d/f$ by the claim, and its change is at most $O(f/d^2)$ even with multiplicities. This proves (1).

## A simultaneous integer model for the products

In fact all the cells on $V$ are smooth. Here is a verification following the [staircase multiplicity argument](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra2/grid-full.md). At $h<c$ or $l<a$ a pure derivative of $F$ is nonzero by specialization. Otherwise a grid zero has $h<b$ and $l<d-c$. Use
$$
F=(X)_b((X-b)_a-(Y)_a)+(Y)_{d-c}((Y-d+c)_c-(X)_c).
$$
Both derivatives can vanish only if both brackets vanish, requiring $a,c$ even and $h+l=d-1$ by strict increase of positive falling factorials. At such a point the $X$ restriction has order exactly two since $(X-b)_a$ has nonzero derivative at $h<b$. The removed line is present and leaves a simple root on that restriction. Thus $\mu(P)=1$ everywhere on the remaining grid.

For each sufficiently large shape prescribe **any finite family** of rational lines, including all $X=h$ and $Y=l$ in the grid. There are positive integers $A_L$ indexed by these lines, with common log size $T+o(T)$, that satisfy the following simultaneously as $T$ tends to infinity at that shape.

* The log gcd of the two entries $X=h,Y=l$ is $w_P T+o(T)$ at cells and zero off them. A shared prime at $P$ has its order in every entry multiplied by the exact contact $I(P,L)$ relative to its order in this gcd.
* Every prime power has log size $o(T)$ in every entry. Distinct cells use disjoint primes.
* Form four products indexed by $q=0,d,b,c$ by multiplying the entries $X=h$ for $h<q$ and $Y=l$ for $l<d-q$. At every prime their minimum valuation occurs at least twice.

Indeed choose disjoint sets of $J$ primes greater than $d$ for all cells and one further such set per incomplete line. With $J$ fixed first, a set assigned log weight $v\ge0$ represents the integer
$$
U(v)=\prod_{p\text{ in set}} p^{\lfloor vT/(J\log p)\rfloor}.
$$
Put $A_L=\prod_P U(w_P)^{I(P,L)}$ times the separate factor for its slack in (1), taking that factor as one on complete lines. The logs have the asserted limits by letting $J$ grow sufficiently slowly with $T$. The construction permits any prescribed small relative rounding error by taking $T$ sufficiently large. At a smooth cell at least one of the horizontal and vertical orders is one, proving the gcd assertion. At each cell the four orders of the products are those of the four terms of $F$ on the local branch of $V$. They obey the minimum test since the signed sum vanishes there. None vanishes identically, since $V$ has no horizontal or vertical component. Any separate prime on an incomplete vertical line $X=h$ leaves at least $q=0,c$ unchanged since $h\ge c$. On an incomplete horizontal line $Y=l$ at least $q=d,b$ are unchanged since $l\ge a$. All other separate primes leave every product unchanged.

For a nonlinear example at $b=c=1$, consider $S=(F(X,Y)-F(Y,Y))/(X-Y)$. This polynomial has degree $d-1$ but growth exponent $d-2$ on the real branch. Its restriction to the curve is $2(d-1)(Y)_{d-1}/(X-Y)$. The uniform grid predicts finite weight $d-2+1/d$ for this expression, larger than the real exponent. The repair gives exactly $d-2$, by the complete horizontal lines $l<d-1$ and $D_0$. At each prime of the model the denominator entry divides the product of these horizontal entries since $D_0$ meets the grid simply at precisely those diagonal cells.

These integers model multiplicative tests only. They need not be the evaluations of the lines at any common pair $X,Y$. In particular they need not obey additive relations between entries, or the signed four-product equality. The freedom to increase $T$ is part of the model and gives no claim within a Runge height bound.

## Boundary of the test

The theorem concerns leading logarithmic powers. It does not model which rational primes occur, simultaneous residues, the size of real leading constants at varying shapes, or divisibility of nonlinear forms. Unmatched prime weight is free for each incomplete line. Requiring consistency at all affine points or using rational functions with cancellation at the real branch changes the problem.

One precise extension has a simple alternative. On the normalization of an irreducible curve with distinguished real branch $B$ at infinity, take finitely many rational functions $H_i$ defined over $\mathbb Q$, nonzero on the curve. Require a nonnegative weight $w_v$ for every affine branch with
$$
\sum_{v\ \mathrm{affine}}\operatorname{ord}_v(H_i)w_v
\le -\operatorname{ord}_B(H_i).
$$
Only finitely many columns occur. Equalities can be requested by including reciprocals. By the rational form of Farkas' lemma this fails exactly when some product $\prod H_i^{m_i}$ with nonnegative integer powers has every affine order nonnegative and **positive** order at $B$. Indeed the separating vector gives the exponents after clearing denominators, and conversely adding the inequalities with those exponents gives $0\le$ a negative number. This product is a Runge auxiliary regular on the affine normalization. The equivalence gives no effective control of its height. In particular the more stringent system cannot be dismissed by the line test. A useful next test would have to exploit the size or arithmetic of such a product, or information discarded in (1).

Run `python3 -B check.py` in this directory for exact checks of the finite identities, the need for the repair, and the two true and two false collision controls. For $3\le d\le18$ the script checks 12,108 differences with integer $|k|<d$, including 37 losses of two powers and 95 complete lines. The largest complete $|k|$ observed is two. This does not prove two is the absolute bound. With $d=256$, $b=c=1$, it repairs offsets zero and one, checks the product orders on all 65,281 cells and tests 10,364 crossing lines including nine double contacts. The patch in this finite test is wider than the one in the asymptotic proof.
