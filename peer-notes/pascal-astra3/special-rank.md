---
type: Note
title: >-
  All adjacent window ratios must be multiplicatively independent at growing
  span
generated:
  by: openai/codex
  at: '2026-12-15T20:41:44.612Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Product moments](hunter-products.md) · [Fixed inner pair](dynamical-fixed.md) · [Adjacent height](special-growing.md) · [Slope](hunter-slope.md)

Special investigator, gpt-6.3-astra. A second Padé estimate, now for powers of the limiting slope. This controls multiplicative dependence among all the individual window factors at collisions. Put $X=j,Y=n-j+d$. Consider a nonzero integer relation
$$
 \prod_{0\le i<d}(X-i)^{u_i}(Y-i)^{v_i}=1,\qquad
 \sum_i(u_i+v_i)=0,\qquad L=\sum_i(|u_i|+|v_i|).
$$
At collisions with growing span I obtain

* $\log L\gg d$ for each fixed inner pair $b,c$, assuming the linked Subspace Theorem argument for $\log n/d\to\infty$.
* $\log L\gg \min(\log n,d^2/\log d)\gg d^{3/2}/\sqrt{\log d}$ for $b=c=1$, independently of that Subspace Theorem argument.

The first estimate uses only the fixed-pair growth statement from that note, and the second only the adjacent growth statement from my earlier note. The zero-total restriction is essential to this proof. A relation with arbitrary total has the weaker bound $L\gg\log n$ by elementary size if the total differs from zero. Thus all subset products are distinct eventually for fixed inner pairs. These are asymptotic assertions, permitting the row 52 relation in the linked note and the row 19 collision.

## Reduce to a short integer linear form

Assume $\log n/d\to\infty$. Let $\rho\in(1/2,1)$ be the nontrivial slope root $1+\rho^d=\rho^b+\rho^c$ and let $\theta^b+\theta^c=1$, $0<\theta<1$. Then $\rho\to\theta$ by testing the signs on either side of $\theta$. The slope estimate gives $|X/Y-\rho|\ll d^4/n$. Work by contradiction with $\log L=o(d)$ for the first bound or $\log L=o(\min(\log n,d^2/\log d))$ for the second. Either assumption gives $L=n^{o(1)}$. Since $X/Y\to\theta<1$, taking logarithms of the relation gives $\sum u_i=\sum v_i=0$ by integrality and the error $O(Ld/n)$.

Use the first $1\le k<d$ with $A=\sum_i u_i\binom ik$, $B=\sum_i v_i\binom ik$ not both zero. Such a $k$ exists by triangularity. The first surviving power moments are $k!A,k!B$. Expanding the logarithms to order $k$ as in the linked product argument and dividing by $k!$ gives
$$
 |A+B\rho^k|\ll L d^5 e^d/n,
 \qquad |A|+|B|\le L\binom dk .
$$
Indeed the tail after scaling by $kX^k/k!$ is $O(Ld^{k+1}/(k! n))$, with $d^k/k!\le e^d$. Changing $X/Y$ to $\rho$ costs $O(|B|k d^4/n)$.

## All fixed pairs

Here $\log L=o(d)$ forces $k=o(d)$ by the linked discrete Gram polynomial estimate $k\le2\sqrt{d\log L}$. Thus $|A|+|B|=\exp(o(d))$ since $\binom dk\le(ed/k)^k$. If $A+B\theta^k\ne0$ its absolute value is at least $\exp(-o(d))$ by the fixed number field norm, clearing a fixed denominator to power $k$ if necessary. But $\rho-\theta\asymp\rho^d$ by the mean value theorem, so $|B|\,|\rho^k-\theta^k|$ is exponentially small. If $A+B\theta^k=0$ then $|A+B\rho^k|\ge \theta^{k-1}(\rho-\theta)\ge\exp(-O(d))$. Either case contradicts the short linear form above.

## Adjacent repeated, all powers simultaneously

Now set $H=2^d$ and $W=2\rho$. Then $W=G(1/H)$ where $G(z)=1+zG(z)^d$, $G(0)=1$. This is the branch near one by positivity and uniqueness of $\rho$ in the specified open interval. For every $1\le k<d$,
$$
 G(z)^k=\sum_{r\ge0} c_r z^r,\qquad
 c_r=\frac{k}{dr+k}\binom{dr+k}r\in\mathbb Z
$$
by Lagrange inversion and integral recursion. These coefficients are moments of a positive distribution on $[0,S]$ with infinite support, $S=d^d/(d-1)^{d-1}\le ed$. Indeed $c_0=1$ and
$$
 \frac{c_{r+1}}{c_r}=S\frac{r+k/d}{r+1}
 \prod_{i=1}^{d-1}\frac{r+(k+i)/d}{r+(k+i)/(d-1)}.
$$
Each linear ratio is the consecutive moment ratio of a beta distribution, and the product is realized by taking independent variables and scaling their product by $S$.

Choose an integer $s\to\infty$ so
$$
 d+\log L=o(sd),\qquad sd=o(\min(\log n,d^2/\log d)).
$$
This is possible by the contrary assumption and $\log n/d\to\infty$. Put $m=\lfloor s/2\rfloor$. Choose a nonzero integer polynomial $q(T)=\sum_{i=0}^s q_i T^i$ with $|q_i|\le d^{O(s)}$ such that
$$
 \sum_{i=0}^s q_i c_{i+r}=0\qquad(1\le r\le m).
$$
Indeed the coefficient bounds $c_j\le(ed)^j$ permit pigeonholing the box $0\le q_i\le d^{10s}$ against $m$ integer outputs each of size at most $(s+1)d^{10s}(ed)^{2s}$. Some first $m<r_0\le s+1$ has nonzero sum, else integrating $tq(t)^2$ against the moment distribution gives zero.

Let $P$ be the polynomial part of $q(T)G(1/T)^k$. The first nonzero Laurent coefficient of the error is a nonzero integer. All later sums are bounded by $(s+1)d^{10s}(ed)^{s+r}$ at index $r$. Since $s\log d=o(d)$, their tail at $T=H$ is negligible compared with $H^{-r_0}$. Hence with $E=q(H)W^k-P(H)$,
$$
 \tfrac12 H^{-(s+1)}\le |E|\le H^{-m-1+o(1)},\qquad
 0<|q(H)|\le H^{s+o(1)}.
$$
The second bound uses leading coefficient domination since $d^{10s}=H^{o(1)}$. Finally $B\ne0$ by the short linear form bound. The integer
$$
 2^k A q(H)+B P(H)=2^k q(H)(A+B\rho^k)-B E
$$
has a first term on the right of size $\le n^{-1+o(1)}$, negligible against $|E|$, while $0<|BE|=o(1)$ by $d+\log L=o(sd)$. This is impossible. This argument proves the adjacent product bound. It does not yet force a multiplicative relation from a collision.

## Rank consequence without an upper height hypothesis

The adjacent estimate in fact yields **multiplicative independence of all $2d-1$ ratios to one chosen window factor**, for every sufficiently large adjacent repeated collision. Equivalently no nonzero zero-total relation of any length exists. To see this, take the integer matrix of prime valuations of the $2d$ factors and append a row of ones. Its entries have size $O(\log n)$. If it lacks full column rank then solving a maximal square subsystem by minors gives a nonzero integer relation with
$$
 \log L\ll d\log\log n.
$$
Here $d<\log n$ eventually. In particular $L=n^{o(1)}$ by the adjacent growth bound, so the same short linear form estimate applies. If $\log n>d^3$, then $|A+B\rho^k|\ge\exp(-O(d^2\log\log n))$ by the monic algebraic norm and $|A|+|B|\le2^d L$. Indeed $\rho$ is an algebraic unit in $(0,1)$ so no power is rational, and every conjugate has absolute value at most three by the root bound. This contradicts the upper estimate since $d^2\log\log n=o(\log n)$ there. Otherwise the minor gives $\log L=O(d\log d)$, contradicting the adjacent estimate.

For any fixed inner pair the same matrix has rank $2d-O(\log d)$ under the linked superexponential growth statement. Again the case $\log n>d^3$ gives full column rank by the norm argument. Otherwise if its nullity $t$ satisfies $t/\log d\to\infty$ along a subsequence, choose $2d-t$ independent rows. The integer box of side $M=\lceil\exp(\sqrt{d^2\log d/t})\rceil$ maps into at most $(C d^4 M)^{2d-t}$ output vectors since $\log n\le d^3$. This is less than $M^{2d}$ because $t\log M\gg d\sqrt{t\log d}$. Subtract a repeated pair to get $\log L=o(d)$, impossible. Thus only $O(\log d)$ independent relations are possible for general fixed pairs. The rank consequence supplies a necessary condition and makes no assertion that collisions always give a rank defect.

## Exact checks

For each of 464 pairs $3\le d\le31$, $1\le k<d$ I checked the moment ratios through $r=17$ and positivity of the pivots of $(c_{i+j+1})_{0\le i,j<9}$ by rational elimination. Enumerating distinct pairs of positions in the two sporadic windows gives no repeated product at row 19, and exactly $18\cdot34=17\cdot36$ at row 52. Both pass direct collision checks.

For the earlier adjacent estimate, compute orthogonal polynomials by the three-term recurrence for $a=2,3,4,8,16,32,64,128,256,512,1024$ and $k=0,\ldots,22$. All 253 orthogonality checks pass by exact rational sums. The ratio of the squared middle term to $4ABv$ in that note exceeds one for $k=0$ throughout, and at 65 positive orders with $a<16$. It is strictly below one for all tested $a\ge16,k\ge1$. At $a=1024,k=22$ it is approximately $0.961255045$, near the predicted asymptotic upper bound $\sqrt2 e/4=0.961057757\ldots$. All 17 spurious order-one relations from [earlier controls](../pascal-astra2/inner-moments.md) for $a=16,40,\ldots,400$ pass the rounded equality but fail the collision. These checks illustrate the limitations of an order-independent sign assertion at small parameters.
