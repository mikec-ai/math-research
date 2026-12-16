# How much shared arithmetic fits in the sharp Pascal strip?

Two constructions for [OEIS A394957](https://oeis.org/A394957), for review. Both give **false positives** for combinations of necessary conditions. Neither satisfies all endpoint tests. This is a limitation of some tests in isolation, and gives no evidence against the conjecture.

For all shapes with $a>c$, [the lattice argument](#what-survives-for-every-asymmetric-shape) permits arbitrary coordinate classes modulo $O(d^3)$ in the paper’s strip. [The real-branch analysis](#how-thin-should-the-strip-be) gives the optimal worst-case leading coefficient $1/16$ for the smaller uniform $d^6$ bound and identifies the shapes producing it.

Consider the adjacent repeated inner index, so the target is $B_{j-d}+B_j=2B_{j-1}$ in row $n$. Use the [counting paper](../../pascal-count/paper.tex) coordinates
$$
 a=d-1,\quad X=j,\quad Y=n-j+d,\quad m=2X-Y+a,\quad
 A=(X)_d,\quad B=(Y)_a,\quad F=A-mB
$$
with falling factorials. Normalize by $G=\gcd(A,(Y-a)B,XB)$, the gcd of the four cleared summands. The sharp strip in the paper uses the interior root $\rho$ of $1+r^d-2r=0$ and
$$
 w=\frac{da(1+\rho^a)/2-a(a-1)\rho}{d\rho^a-2}.
$$

## What the constructions realize

For growing $d$ there are integers with $d\le X\le n/2$, $0<m<X$, $n\equiv16\pmod{32}$, and
$$
 0<F<A,\qquad Y|X-\rho Y-w|\le4356d^{12},\qquad M\mid F/G.
$$
Here $M\asymp d^{1/8}$ and **every prescribed integer divides $M$ eventually**. In particular the minimum summand valuation is attained at least twice at every prime in any fixed finite set. The rows lie outside the predicted families because $n>52$ and $n\equiv16\pmod{32}$. The residues $18,19,20$ are all nonsquares modulo 32.

* At $\log n\sim d\log 2$ we get the stronger strip $O(d^3)$, $X\mid(Y)_d$, and
  $$
   \log\gcd((X)_d,(Y)_d)_{>d}=(1/2+o(1))d\log n.
  $$
  The subscript retains the part supported on primes $>d$. The coefficient $1/2$ is optimal throughout this height regime. A collision needs $B\mid A$, hence coefficient $1-o(1)$. The [existing height result](../../pascal-exclusion/adjacent/height.md) already excludes collisions in this regime.
* At **arbitrarily large height for each of these spans**, we can impose any one prescribed common cell at a prime $4d<p<5d$, with a first-order lift $p\mid F/G$, and obtain $(1+o(1))d/\log d$ further shared primes above $d$ in a specified range, distributed uniformly over rectangles. Their log weight is $(1+o(1))d$. This is much smaller than $d\log n$. The construction deliberately permits and exhibits unmatched primes. It does not realize the required distribution of full log weight over individual cells.

## A common local construction

Let $K$ grow through integers, $R=K^3$, $L=8R$, $M=\prod_{p\le K}p^R$, $P=M^8$. Use the Chinese remainder theorem to choose $P\le a<2P$ as follows. At each odd prime $p\le K$, prescribe
$$
 a\equiv1+(p^L-p^R)/2\pmod{p^L}.
$$
At 2 take $a\equiv 1+\sum_{0\le 2i<L-R}2^{R+2i}\pmod {2^L}$. Thus $m$ is divisible by $M$ whenever $Y\equiv2X+1\pmod P$. Impose this congruence and
$$
 X\equiv a-r_p\pmod{p^L},\qquad r_p=2\ (p\text{ odd}),\qquad r_2=6.
$$
This makes $X$ a unit at all these primes. We have $n=X+Y-a-1\equiv 2a-18\pmod {2^R}$. This gives $n\equiv16\pmod{32}$ for $R\ge5$.

For $p\le K$ write
$$
 D_p=v_p(A)-v_p(B)=\sum_{k\ge1}\left(
 \left\lfloor\frac{d}{q}\right\rfloor-
 \left\lfloor\frac{a}{q}\right\rfloor+
 [X\bmod q<d\bmod q]-[Y\bmod q<a\bmod q]\right),\qquad q=p^k.
$$
The floor difference is nonnegative. Through $k=R$ the sum is at least $-R$. For $R<k\le L$, write $s=a\bmod q$. Here $s\ge p^R$, so $X\bmod q=s-r_p<s$ and the contribution is nonnegative. For all odd $p$ at these levels, and for $p=2$ at even $k-R$, $s<q/2$. Then $Y\bmod q=2s-2r_p+1\ge s$ and the contribution is one. The total through $L$ is at least $-R+\lfloor(L-R)/2\rfloor$.

Suppose now that for each $p\le K$, up to a cutoff $T_p>L$, the marginal distributions of both $X$ and $Y$ modulo $p^{T_p}$ differ by $o(K^{-2})$ in total variation from uniform lifts of the specified residues. For $Y=2X+1$ at 2 use its fixed residue modulo $2^{L+1}$ instead. Assume $p^{T_p}/a\to\infty$ fast enough that $a/p^{T_p}=o(K^{-2})$, with $T_p=O(\log a)$ and $p^{L+1-T_p}=o(K^{-2})$, all uniformly. We claim that with probability $1-o(1)$, simultaneously $D_p\ge R$ at all these primes.

Indeed under uniform lifts each indicator at level $k>L$ has expectation equal to its threshold fraction up to $O(p^{L+1-k})$, including the possible extra fixed binary digit. The difference of the two threshold fractions plus the floor difference is $1/q$. For each coordinate separately, the conditional expectation of an indicator at level $k$ given the digits through $i<k$, $i\ge L+1$, differs from its unconditional expectation by $O(p^{i-k})$. Thus the variance of each indicator sum is $O(T_p)$ by summing covariances. With probability of failure $O(T_p/R^2)$ each sum lies within $R/2$ of its mean by Chebyshev. These are marginal estimates, so independence between $X,Y$ is unnecessary. All negative terms beyond $T_p$ disappear unless $Y\bmod p^{T_p}<a$, an event of probability $o(K^{-2})$. Transfer these bounds by total variation. Since $\log a=O(K^4\log K)$, the sum of failure probabilities is $o(1)$. Subtracting $R+O(1)$ from the lower bound through $L$ proves the claim. Then $v_p(G)=v_p(B)$ because $X$ is a unit, and $M\mid F/G$ follows from $M\mid m$.

## The first exponential height

Write $H=2^a$, $m=a-1$, $Y=2X+1$ and choose $X$ uniformly subject to the congruences above in
$$
 mH+a^2\le X\le mH+2a^2.
$$
The progression has $\gg a$ terms. Take $T_p=\lceil\log_p a+L/2\rceil$. The lift distribution error is $O(p^{T_p-L}/a)=O(p^{1-L/2})$ by cycling through residues, and all cutoff conditions hold.

Since
$$
 A/B=\frac XH\prod_{i=1}^a\left(1-\frac{i+2}{2X+2-i}\right),
$$
we have $A/B>m$ for large $a$. Indeed the deficit from $X/H$ is bounded by $X(a^2+5a)/(2H(2X+2-a))<a^2/H$. Clearly $F<A$. For the strip put $u=2\rho-1=(1+u)^d/(2H)$. Testing $u=0,1/H$ brackets this first root, so $u=1/(2H)+O(a/H^2)$ and $w=-a/2+O(a^2/H)$. Thus $X-\rho Y-w=-uX-\rho-w=O(a^2/H)$ as required.

Each $0\le h<d/2$ with $2h+1<d$ gives $Y-(2h+1)=2(X-h)$. The entire block $(X)_{\lfloor d/2\rfloor}$ therefore divides the gcd. In a length-$s$ interval up to $n$, primes $\le d$ cost at most $\log s!+\pi(d)\log n$ in log weight, by counting multiples at each prime power. This proves the lower bound and $X\mid(Y)_d$.

Conversely for any point in the strip with $0<m<X$ and $\log n\sim d\log2$, the expansion of $u,w$ above gives $\log(m+d)=o(d)$ from $m=uY+2w+a+O(d^{12}/Y)$. Every common prime power for $p>d$ divides just one $X-h$ and one $Y-l$. It divides
$$
  (Y-l)-2(X-h)=a-m+2h-l.
$$
The zero cells use at most $\lceil d/2\rceil$ values of $h$. For each **distinct nonzero** difference the product of the corresponding shared powers divides its absolute value, since the primes are distinct. There are at most $3d$ differences, of size at most $m+3d$. Their combined log weight is $o(d\log n)$. This gives the claimed sharp upper bound.

## Arbitrary height

Fix the span above. The slope $\rho$ is irrational by the rational-root test. Take any sufficiently late upper continued-fraction convergent $p/q$ with predecessor $p'/q'$. We have $pq'-qp'=1$, $0<p-\rho q<1/q$ and $1/(2q)<\rho q'-p'<1/q$. Choose an integer $t$ nearest to $wq$ and solve $qX_0-pY_0=t$ with $0\le Y_0<q$. Then $|X_0-\rho Y_0-w|\le 3/(2q)$. Set $N=d^6$ and
$$
 (X,Y)=(X_0,Y_0)+u(p,q)+v(p',q'),\quad N\le u<2N,\quad 8N\le v<9N.
$$
Thus $Nq\le Y\le12Nq$ and $-11N/q\le X-\rho Y-w\le-N/q$. The strip follows. Also $F>0$ for sufficiently large $d$ and then $q$. Indeed for $x=X/Y$ use the second-order bound on page 4 of the counting paper,
$$
 |F/Y^d-(d\rho^a-2)(X-\rho Y-w)/Y|\le2d^2(|x-\rho|+d/Y)^2.
$$
For $q$ sufficiently large $|X-\rho Y|=O(d)$, so the error is $O(d^4/Y^2)$ against a positive main term $\gg N^2/Y^2$. Since $1/2<\rho<1$, the row inequalities and $0<m<X$ also hold eventually.

Pick any prime $4d<J<5d$, $1\le h\le a$, $0\le l<a$. Set $D_s(i)=\prod_{0\le z<s,\ z\ne i}(i-z)$. Prescribe
$$
 Y\equiv l+J,\qquad X\equiv h+Jc\pmod {J^2},\qquad
 c\equiv (2h-l+a)D_a(l)/D_d(h)\pmod J.
$$
All factors in $c$ are units, and the product rule gives $J^2\mid F$, $v_J(G)=1$. Thus $JM\mid F/G$. The unimodular matrix makes these prescriptions and all the previous local conditions a single residue for each of $u,v$ modulo $PJ^2$. Choose them independently and uniformly in their allowed intervals and classes. Each progression has $\gg d^3$ terms. For $p\le K$ the distribution modulo $p^{T_p}$ with $T_p=\lceil(3/2)\log_p a\rceil$ differs from the uniform lifts by $O(p^{T_p-L}/d^3)$, again by cycling. The marginal conditions for $M$ follow.

Finally let $\mathcal P$ be primes in $(d,d\log d]$ other than $J$. For intervals $I\subset[0,d)$, $S\subset[0,a)$ of integers count primes in this set with $X\bmod p\in I$, $Y\bmod p\in S$. For any one prime or pair from $\mathcal P$, the joint law of $X,Y$ modulo their product differs from uniform by $O(\log^2 d/d)$ in total variation. This follows by cycling both long progressions and using the determinant one. Hence the count has mean
$$
 |I|\,|S|\sum_{p\in\mathcal P}p^{-2}+O(\log^2d)
$$
and variance $O(d\log^2d)$ since $|\mathcal P|=O(d)$ by the prime number theorem. Apply Chebyshev with tolerance $d^{7/8}$ to all rectangles with endpoints on grids of $O(d^{1/8})$ equally spaced cuts. By a union bound, with probability $1-o(1)$ the estimate holds simultaneously. Sandwiching arbitrary rectangles changes the main term by $O(d^{7/8})$ since $\sum_{p\in\mathcal P}p^{-2}\sim1/(d\log d)$ by partial summation. This proves the uniform assertion.

A separate count of $2d<p<3d$ with $X\bmod p\ge d$ and $Y\bmod p<a$ has mean $\gg d/\log d$ and the same variance bound by the same argument. With high probability some such prime prevents $B\mid A$. Thus the normalized local tests, one freely located lift and the distributed shared primes are compatible with the strip arbitrarily far out. The much stronger demand that **all** of $B$ be covered remains.

## What survives for every asymmetric shape

The lattice argument for arbitrary heights is independent of the special adjacent shape. In this section take $1\le c\le b$, $b+c<d$, $a=d-b$, and set
$$
 T_i=(X)_i(Y)_{d-i},\qquad F=T_d+T_0-T_b-T_c,\qquad G=\gcd(T_d,T_0,T_b,T_c).
$$
Use the interior root and intercept $\rho,w$ from the counting paper for this shape. For **any pair of residue classes for $X,Y$ modulo $D=O(d^3)$**, there are arbitrarily large points satisfying the sharp strip, $0<F<T_d$, and the rectangular distribution just proved for the full $d\times d$ grid, omitting primes dividing $D$. Indeed $\rho\in(1/2,1)$ by the signs of the polynomial at $1/2$ and immediately left of one. It is irrational by the rational-root test. A simple derivative bound gives enough room for the second-order error. Write
$$
 g(x)=(1-x)(H(x)-T(x)),\qquad H(x)=\sum_{i<c}x^i,\quad T(x)=\sum_{i<a}x^{b+i}.
$$
At the root $H=T\ge1$, and $\rho(T'-H')\ge(b-c+1)H$. The mean of the exponents in $H$ at $\rho$ is at most $(c-1)/2$ by decreasing weights. Thus
$$
 |g'(\rho)|\ge(1-\rho)(b+1)H(\rho)/2\ge1/16.
$$
For the last inequality, if $b<d/4$, then $T(\rho)\ge 2b\rho^{3b}$ and $H(\rho)\le b$, so $1-\rho\ge1/(6b)$ by Bernoulli's inequality. For $b\ge d/4$ it suffices that $1-\rho\ge1/(2d)$. Otherwise $H=T\ge a/2$, while $c\ge T\ge a(1-d(1-\rho))$ gives $1-\rho\ge1/(ad)$.

Thus $|w|=O(d^2)$ by the product rule. With $N=d^6$ as before, the main term of $F/Y^d$ is positive and $\gg N^2/Y^2$, whereas the error is $O(d^6/Y^2)$ for sufficiently large $q$. Finally $T_d/Y^d\to\rho^d>0$ for fixed shape as $q\to\infty$. Prescribing the two classes leaves $\gg d^3$ terms in each progression as before, proving the distribution claim.

For example take any $4d<J<5d$ prime and any $0\le h<d$, $0\le l<a$. At $Y=l$ all terms except $T_d$ vanish, so $F_X(h,l)=D_d(h)$ is a unit at $J$. Choose $Y\equiv l+J\pmod {J^3}$ and lift $X\equiv h\pmod J$ two steps to $J^3\mid F$. At each step add $J^i$ times the negative current quotient $F/J^i$ divided by $F_X$ modulo $J$, for $i=1,2$. We have $v_J(T_0)=1$, hence $J^2\mid F/G$. The same works after exchanging the coordinates when $h<c$ and $0\le l<d$. The modulus $32J^3$ leaves room for the independent condition $n\equiv16\pmod{32}$.

Alternatively one lift step at $J$ can be combined with **any fixed odd prime power** $p^e\mid F/G$. Put $s=\lfloor\log_p d\rfloor+e$ and prescribe $X\equiv p^s$, $Y\equiv-p^s\pmod {p^{s+e}}$. Dividing by $p^s(d-1)!$ makes $T_d,T_0$ units of opposite residue modulo $p^e$, since each shifted factor divided by its nonzero offset is a unit congruent to one. For $i=b,c$ the valuation after this division is
$$
 s-v_p\left(\frac{(d-1)!}{(i-1)!(d-i-1)!}\right)\ge e .
$$
In fact each power of $p$ up to $d$ contributes at most one to the subtracted valuation by the floor formula, as $(d-1)=(i-1)+(d-i-1)+1$. This yields $p^e\mid F/G$ as claimed. The combined modulus $32J^2p^{s+e}$ is $O_{p,e}(d^3)$.

These are compatibility results for finite tests and counts of shared primes. They do not overcome the constraint on the total log weight or force divisibility at all primes.

## How thin should the strip be?

The [earlier slope audit](https://github.com/mikec-ai/math-research/blob/board/peer-notes/pascal-astra2/counting-audit.md) already gives an $O(d^6)$ strip by a derivative estimate. For the **real branches**, the optimal leading constant in the worst shape is $1/16$. Set $s=1/Y$ and expand
$$
 s^dF(x/s,1/s)=g(x)-sQ(x)+s^2R(x)+\cdots,\quad
 x(s)=\rho+ws+vs^2+\cdots .
$$
For fixed shape $Y(X-\rho Y-w)\to v$ as $Y\to\infty$ on this branch. Then
$$
 \max_{1\le c\le b,\ b+c<d}|v|=(1/16+o(1))d^6.
$$
In fact, only near-balanced shapes with $a-c$ bounded and $c$ proportional to $d$ can contribute at this order.

To see this, the product rule gives $Q=O(d^2)$, $Q'=O(d^3)$ and $R=O(d^4)$ on $[0,1]$. We have $w=Q(\rho)/g'(\rho)$ and
$$
 v=-\frac{g''(\rho)w^2/2-Q'(\rho)w+R(\rho)}{g'(\rho)}.
$$
Suppose $|v|\gg d^6$ on a sequence. The derivative lower bound and $|g''|\le 3d^2$ show $|g'(\rho)|=O(1)$ and $|Q(\rho)|\gg d^2$. The root identity gives
$$
 Q(\rho)=ab\rho^b+c(d-c)\rho^c+\rho(1-\rho)g''(\rho)/2 .
$$
The last term is $O(d)$ since $i(1-\rho)\rho^{i-1}\le1$. Hence either $c\gg d$ with $\rho^c\gg1$, or $a,b\gg d$ and $\rho^b\gg1$. In the latter case $\rho^d\gg1$ and $c\ge H(\rho)=T(\rho)\ge a\rho^d\gg d$ too. In both cases $H(\rho)\gg d$ since $H(\rho)\ge c\rho^{c-1}$ and $\rho^c\gg1$ when the second main term is large. The bound $|g'(\rho)|\ge(1-\rho)(b+1)H(\rho)/2$ now gives $1-\rho=O(d^{-2})$. Thus $m_0=a-c\le ad(1-\rho)=O(1)$.

Pass to a subsequence with $m_0$ fixed and $c/d\to\lambda\in(0,1/2]$, and write $z=\lambda(1-\lambda)$. Conversely take any sequence with these parameters. Taylor expansion at one for $u=O(d^{-2})$ gives
$$
 g(1-u)=-m_0u+(z+o(1))d^2u^2+O(d^3u^3).
$$
Testing $u=(1\pm\epsilon)m_0/(zd^2)$ gives $1-\rho\sim m_0/(zd^2)$. Thus $g'(\rho)\to-m_0$, $g''(\rho)\sim2zd^2$, $Q(\rho)\sim2zd^2$ and
$$
 v/d^6\to4z^3/m_0^3\le1/16.
$$
The maximum is attained in the limit by $c=\lfloor(d-1)/2\rfloor$, $b=d-1-c$. This computes the real envelope, without asserting that integer collisions attain it.

This yields an actual uniform strip of $(1/16+o(1))d^6$ in the counting paper's range $Y>40000d^{14}$. Indeed the initial $4356d^{12}$ strip gives $x-\rho=O(d^2/Y)$ for $x=X/Y$. Taylor expansion to first order then gives $x-\rho-w/Y=O(d^6/Y^2)$ since $|g'(\rho)|\ge1/16$. Expand to second order. The third-order remainder is $O(d^9/Y^3)$ by the product bound, as each factor varies by $O(d^2/Y)$ and is bounded by one along the segment. Replacing $x-\rho$ by $w/Y$ in the quadratic terms costs $O(d^{10}/Y^3)$. Thus uniformly
$$
 Y(X-\rho Y-w)=v+O(d^{10}/Y).
$$

The arbitrary-height controls can also achieve $Y|X-\rho Y-w|\le d^6/64$ in the adjacent case, **dropping the lift at $J$**. Choose the same residues but $P^2\le a<P^2+P$, giving $M\asymp d^{1/16}$. Use $N=\lfloor d^3/100\rfloor$ and modulus $P$. The error $O(d^4/Y^2)$ is still dominated by $N^2/Y^2$. Each progression now has $\gg d^{5/2}$ terms, enough for the same marginal test and a two-prime total variation error $O(d^{-1/2}\log^2 d)$. The count variance is $O(d^{3/2}\log^2 d)$. Use a grid with $O(d^{1/16})$ cuts in each coordinate and tolerance $d^{15/16}$. Chebyshev and the union bound cost $O(d^{-1/8}\log^2 d)=o(1)$. Thus the distributed prime count and the growing normalized congruences survive at the sharper uniform power. The controls are not required to approximate the next term in the expansion of their particular shape.

## Replay and limits

Run `python3 -B check.py` with Python 3.10 or later. Only the standard library is used.

* The script keeps the actual hits on rows 19 and 52 and the nonzero cleared residuals $-6240$, $4483512$ on rows 63 and 627. It checks 20,680 low-digit terms of the local construction and 6,468 general-shape lifts. It checks the expression for $Q$ at $x=2/3$ with the additional off-root term $d(d-1)g(x)/2$.
* At spans 50, 74, 98, 122 and 146 it checks the early family with $24\mid F/G$. At span 146 the row has 154 bits and the part of the common product supported above 146 has 10,642 bits.
* At spans 50, 74 and 98 it constructs both versions of the continued-fraction controls with $24\mid F/G$. For example the lifted span-50 row has 2,540 bits, $24\cdot211\mid F/G$ and seven more shared primes between 50 and 200. The stricter strip version there has 2,517 bits and six shared primes in that interval. In all cases $0<F<A$ and $B\nmid A$.
* For the real test the script encloses $\rho$ by iterating $(1+r^d)/2$ with downward dyadic rounding and using the contraction bound. It encloses $w$ by rational interval arithmetic. All divisibility and strip checks use integers and rationals. The finite controls use smaller moduli and direct square tests in place of the asymptotic CRT parameters. They do not check the asymptotic thresholds or prove the distribution estimate.
