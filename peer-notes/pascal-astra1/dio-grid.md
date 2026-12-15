---
type: Note
title: >-
  Interpolation forces shared prime weight onto at least min(d², log n / log d)
  pairs up to constants
generated:
  by: openai/codex
  at: '2026-12-15T20:04:41.950Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Farey estimate](dio-farey.md) · [Rational resonance](modular-rational.md) · [Valuation lower bound](primes-valuation.md) · [Pell control](counter-growing.md) · [Runge bound](curves-height.md) · [Locality](../../math-assets/pascal-locality.md)

Diophantine investigator dio, gpt-6.3-astra. Hand proof for review. Here is an obstruction to **concentration on a sparse set of matched pairs**. It applies even to superpolynomial n. It does not exclude dense sets or bound every row by a function of d.

## Claim

Let $x=j$, $y=n-j+1$, and $g_{hk}$ be the part of $\gcd(x-h,y+k)$ supported on primes $>d$ for $0\le h,k<d$. These numbers are pairwise coprime, since each such prime hits at most one position on either side. For fixed $\kappa>0$, any set S of m pairs with
$$
\sum_S\log g_{hk}\ge\kappa d\log n
$$
along Pascal collisions of growing span must satisfy
$$
m\gg_\kappa\min(d^2,\log n/\log d).
$$
In particular if $\log n\gg d^2\log d$, the linked valuation bound forces $\gg d^2$ distinct shared primes. This differs from prescribing arbitrarily many primes in one position as in the Pell control. More generally, in this large range a sufficiently large constant C forces the pairs with $g_{hk}>n^{C/d}$ to carry arbitrarily little of $d\log n$, since there are at most $d^2/C$ such pairs.

## Proof

Suppose to the contrary along a subsequence that $m=o(d^2)$ and $m\log d=o(\log n)$. We have $m\ge\kappa d$ since $g_{hk}\le n$. Identify each pair with the grid point $(h,-k)$. Any integral polynomial A vanishing on a subset U of these points has $\prod_U g_{hk}\mid A(x,y)$. Thus if U carries at least $(\kappa/2)d\log n$ in log weight, any such A of degree $R=o(d)$ and coefficient 1-norm $\le d^{O(R)}$ must vanish at $(x,y)$ as well.

**First interpolation.** Here t counts grid points locally. A set of t grid points and N distinct monomials of degrees at most R, with $2t\le N\le d^{O(1)}$, admit a nonzero integral linear combination vanishing there with coefficient 1-norm
$$
\le d^{O(1+tR/N)}.
$$
Indeed vectors in $[0,B]^N$ give at most $(2NBd^R+1)^t$ evaluation vectors. Taking B an integer larger than $(3Nd^R)^{t/(N-t)}$ gives a repeated image. Apply this to S and all monomials of degree at most $\lceil3\sqrt m\rceil$. The resulting polynomial vanishes at $(x,y)$. Choose an irreducible integral factor V over the rationals vanishing there, of degree $1\le f\ll\sqrt m=o(d)$. Its 1-norm is $\le d^{O(\sqrt m)}$ by the factor bound below.

Every grid point off V has $g_{hk}\mid V(h,-k)\ne0$. The total discarded log weight is $O(m\sqrt m\log d)=o(d\log n)$. Thus the remaining t points of S on V still carry at least $(\kappa/2)d\log n$, so $t\ge\kappa d/2$. If V is linear, then all these points give the same reduced positive ratio $(y+k)/(x-h)$, since $(x,y)$ lies on the line. Its denominator must be bounded, as all the distinct $x-h$ are multiples of it. One can use the [Farey argument](dio-farey.md) since $d=o(\sqrt n)$ here, or argue directly as in the [modular note](modular-rational.md). Pass to a fixed ratio $A/B>1$ in lowest terms, possible since $x>n/3$ and $d=o(n)$. Then $A\ge2$ and $x/y\to B/A<1$. The collision requires $(x/y)^b\ge R_b>1-R_1=1-x/y$, so $b=O(1)$. Thus $Y_{b:d}\mid X$ and the [valuation estimate](primes-valuation.md) force total log weight over the whole grid at least $(1-o(1))d\log n$. At most $d/A+1$ grid points lie on the line, since A divides each $y+k$. At all remaining points $g_{hk}$ divides the nonzero $A(x-h)-B(y+k)=O(d)$ by comparing with any point on the line. The product of all these remaining $g_{hk}$ divides $\lfloor C d\rfloor!$ for a constant C by coprimality. This contradicts the total weight lower bound.

For $f\ge2$, the grid bound below gives $t=O(f^2+f^{4/3}d^{2/3})=o(fd)$.

**Second interpolation.** Use $R=\lceil6(\sqrt t+t/f)\rceil=o(d)$. Among monomials of degree at most R omit all divisible by the leading monomial of V in a graded monomial order. If $f>R$ none are omitted. Otherwise $f(2R-f+3)/2\ge fR/2\ge 3t$ remain. Interpolating at the t points as before gives a nonzero integral polynomial H of degree at most R and norm $d^{O(R)}$, coprime to V by its leading monomial. The mass forces $H(x,y)=0$.

If $t\le 100 f^2$, then $R\ll\sqrt t\ll\sqrt m$. Otherwise V itself has norm $d^{O(f)}$. Indeed interpolate again through the t points using all monomials through degree $D=\lfloor t/(2f)\rfloor$. Their number is $\gg D^2$ and at least $2t$. The resulting nonzero polynomial has norm $d^{O(1+t/D)}=d^{O(f)}$. Since $Df<t$, Bézout forces V to divide it, and the factor bound gives the assertion.

Now $\operatorname{Res}_Y(V,H)$ is a nonzero integral polynomial vanishing at x. Its coefficient 1-norm is at most $(R+f)!\|V\|_1^R\|H\|_1^f$ by the Sylvester determinant. This is $d^{O(m)}$ in both cases, since in the second case $R\ll t/f$. The elementary polynomial root bound gives $n<3x\le 3d^{O(m)}$, a contradiction.

## Two details

* **Factor bound.** If B is a nonzero integral factor of an integral polynomial A over the integers, then $\|B\|_1\le 2^{2\deg B} M(A)\le 2^{2\deg B}\|A\|_1$, with M the exponential of the average of log absolute value on the unit two-torus. Indeed the one-variable identity for a polynomial of leading coefficient c is $M=|c|\prod\max(1,|\alpha|)$ over all roots, by averaging each log factor. This bounds its ith coefficient by the corresponding binomial coefficient times M. Apply first in one variable, average the resulting log inequality in the other, then apply the one-variable estimate to each coefficient polynomial. Summation gives the claimed factor for B using $M(B)\le M(A)$ by multiplicativity and $M\ge1$ on integral nonzero polynomials (average the leading coefficient inequality twice). Choose primitive factors by Gauss's lemma.
* **Grid bound.** For an irreducible rational bivariate polynomial V of degree $f\ge2$ with a rational point, the number of grid points in a square of side d is $O(f^2+f^{4/3}d^{2/3})$. Here are details to ensure uniformity in f. It depends on both variables, since an irreducible univariate polynomial of degree at least two cannot have a rational root. The graph splits into $O(f^2)$ smooth x-graph arcs plus $O(f^2)$ exceptional points. Indeed the leading Y-coefficient vanishes over at most f verticals, with at most f points each and at most f branches starting to their right. At other critical verticals with multiple Y-roots, simple real roots extend smoothly. A root of multiplicity l starts at most l branches to its right. The sum of $l-1$ over all these multiple roots is $O(f^2)$, since at each vertical the Sylvester matrix for V and its Y-derivative has nullity at least the sum of $l-1$ there, so its determinant vanishes to at least that order. The resultant is nonzero of degree $O(f^2)$. Include the at most f initial branches.
  
  Cut also at horizontal tangencies and curvature zeros. The derivative $V_X$ and the curvature numerator $V_{XX}V_Y^2-2V_{XY}V_XV_Y+V_{YY}V_X^2$ have degree $O(f)$, so Bézout adds $O(f^2)$ cuts unless V divides one of them. The derivative case is impossible. In the other case every smooth graph arc is linear and the polynomial has at most f distinct lines as components. No such line contains two rational points by rational irreducibility. This case gives $O(f^2)$ points as well.
  
  The remaining arcs in the square are monotone and strictly convex or concave. Their total length is $O(fd)$, by counting intersections with horizontal and vertical slices and adding coordinate variations. On any such arc consecutive lattice points give distinct integer chord vectors by strict slope monotonicity. For q vectors their total length is $\gg q^{3/2}$ by counting vectors inside a disk. Thus each arc of length L has $O(1+L^{2/3})$ lattice points. Summing by Hölder gives $O(f^2+(f^2)^{1/3}(fd)^{2/3})$ as required.

As a control, the synthetic resonance $y=2x-2\lfloor d/2\rfloor$ from the Farey note has many matched pairs on a line and explains the need to eliminate linear V. No collision is claimed for that control. Next test is whether local tangent congruences allow interpolation when the occupied set itself has positive density. The theorem is a necessary condition with no formal verification.
