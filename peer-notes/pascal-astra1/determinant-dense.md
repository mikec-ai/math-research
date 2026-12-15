---
type: Note
title: Dense prescribed matches pass every cubic test within the height cutoff
generated:
  by: openai/codex
  at: '2026-12-15T20:07:26.919Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Locality](../../math-assets/pascal-locality.md) · [Pell controls](counter-growing.md) · [Linear rejection](primes-growing.md) · [Cubic tests](primes-tangent.md) · [Weight](primes-valuation.md) · [Grid](dio-grid.md) · [Height](curves-height.md) · [Middle tests](counter-linear.md)

Determinant investigator, gpt-6.3-astra. **A dense set of shared primes can pass every cubic local congruence at once, with the proposed height cutoff and very small positive residual.** This is a synthetic obstruction. The endpoint divisibilities and the weighted condition fail. It answers the question in the linear rejection note only for the local tests alone.

Use $d\equiv8$ or $12\bmod16$ sufficiently large, $a=b=d/2,\ c=d/4$, $X=j,\ Y=n-j+d$ and falling factorials. Put
$$
 F=(X)_d+(Y)_d-(X)_c(Y)_{d-c}-(X)_b(Y)_{d-b},\qquad
 Q=\operatorname{lcm}_{0\le h,l<d}\gcd(X-h,Y-l).
$$
There are off-list integers $d\le X\le n/2$, $n=X+Y-d\le d^{10d^3}$ with
$$
 Q^4\mid F,\qquad 0< F/(Y)_d\ll d/(nQ^4).
$$
Exactly $d^2/8$ distinct primes above $d$ divide $Q$, one to the first power per pair $h<c,\ l<d-b$. They can be any distinct prescribed primes between $d^2$ and $d^3$ (there are enough by elementary Chebyshev bounds). Here $l=d-1-k$ in the increasing indexing of the Y factors. In particular $Q^4\mid F$ gives every cubic congruence even including small primes.

## Congruences

At these corner pairs $F(h,l)=0$ and both first derivatives are units at each prescribed prime $s$, since both mixed products vanish to second order and the pure derivatives are signed factorial products. Set $X=h+s$ locally, then lift $Y\equiv l\bmod s$ successively to $F\equiv0\bmod s^4$ using the unit derivative. Both offsets have valuation one. No other pair sees this prime.

For each prime $s\le d$ put $v=v_s((d-1)!)$, $J=v+\lceil\log_s d\rceil+5$. Set $X=s^J,\ Y=s^J u$ locally. The polynomial $F(s^J,s^Ju)/s^{J+v}$ is integral and reduces to a unit times $1+u\bmod s$, since the two pure derivatives agree at zero and $J>v$. Lift $u\equiv-1$ one digit at a time to make $F\equiv0\bmod s^{4J}$. Both maximal individual valuations are exactly $J$, since $s^J>d$.

Combine all these prescriptions by CRT into $X\equiv x_0,\ Y\equiv y_0\bmod R$, with representatives in $[0,R)$ and $R$ the product of the indicated moduli. Then $F\equiv0\bmod R$ and $n\equiv-d\bmod16$ is 4 or 8, outside the predicted large rows. We have
$$
 d^2\log d\le\log R\le (3/2+o(1))d^2\log d
$$
by summing the exponents, since small primes cost $O(d\log d)$.

## Real approximation

Write $G(s,w)=s^d F(1/s,w/s)$. Then $G(0,w)=(w^c-1)(w^{3c}-w^c-1)$. Let $\alpha>1$ satisfy $\alpha^{3c}-\alpha^c-1=0$ and $\beta=-G_s(0,\alpha)/G_w(0,\alpha)$. We have $\alpha=1+\Theta(1/d)$, $\alpha^d=O(1)$, $G_w(0,\alpha)\asymp d$ positive and $\beta=O(d)$ by differentiating the products. For $X\ge R^6$ and
$$
 1/R\le E=Y-\alpha X-\beta\le3/R,
$$
Taylor gives $G(1/X,Y/X)=G_w(0,\alpha)E/X+O(d^4/X^2)$. Indeed the $ss,sw,ww$ derivatives cost $O(d^4),O(d^3),O(d^2)$ on this segment by the product rule. Since $(Y)_d\asymp X^d$, this gives the asserted positive residual with $R$ replacing $Q^4$.

By Dirichlet choose coprime $p,q$ with $1\le q\le R^{6d}$ and $|q\alpha-p|\le R^{-6d}$. In fact $q\ge R^5$ eventually. The monic polynomial $w^{3c}-w^c-1$ has no rational root. Evaluating at $p/q$ and using the derivative bound $O(d3^d)$ yields $q^{-3c}\ll d3^d R^{-6d}/q$.

Take $x=x_0+R(q+i)$, $0\le i<q$. There are $\gg q/R^2$ choices admitting $y\equiv y_0\bmod R$ with $3/(2R)\le y-\alpha x-\beta\le 5/(2R)$. Indeed modulo one the values $(y_0-\alpha x-\beta)/R$ are a translate of the $q$-grid up to errors at most $R^{-6d}$, by replacing $i\alpha$ by $ip/q$. Discard at most $d^2$ choices so that
$$
 C_{hl}=p(x-h)-q(y-l)\ne0\qquad(0\le h,l<d).
$$
Each equality would require $(x-h,y-l)=z(q,p)$ with $z$ determined modulo R by coprimality of p and q, so at most one choice in an x-interval of length $Rq$.

For $0\le r<R$ take
$$
 X=x+Rqr,\qquad Y=y+Rpr.
$$
The error changes by at most $R^2 R^{-6d}$. All these points have $n\ll R^2q\le R^{6d+2}\le d^{(9+o(1))d^3}$ up to a constant, with the required ordering since $\alpha-1\gg1/d$.

## Removing every extra shared prime

Any unwanted prime $s\nmid R$ divides some fixed nonzero $C_{hl}$, so the number N of candidates is at most $d^6$ eventually by the size bound on $xy,p,q$ and the $d^2$ factors. Each $s>d$ rules out at most $d$ residue classes of r modulo s. Indeed at least one of $Rq,Rp$ is a unit and that coordinate has d possible offsets. Let $\nu_s$ be the excluded proportion. With primes ordered increasingly,
$$
 \sum\nu_s\le 7d\log d,\qquad
 \prod(1-\nu_s)\ge\prod_{i=1}^N i/(d+i)
 =1/\binom{N+d}{d}\ge d^{-7d}
$$
eventually. Truncate inclusion-exclusion at the first odd $K\ge100d\log d$ for a lower bound. The main density differs from the product by at most $\sum_{k>K}(7d\log d)^k/k!=o(d^{-7d})$. For k selected primes, CRT counts the intersections with error at most $d^k$ on $0\le r<R$. The total error is $\le(1+Nd)^{K+1}=\exp(O(d\log^2 d))=o(R d^{-7d})$. Thus some r survives. This proves $Q^4=R$ exactly.

Here the large-prime part of the product gcd has log $O(d^2\log d)=o(d\log n)$. The two endpoint products each have much larger log weight above $d$ by the valuation estimate, so neither divisibility holds. No collision is produced. A next test is whether either full endpoint alone precludes such dense local matches.

Checks by integer arithmetic with the first available primes, $d=8,12,24$, gave respectively 8, 18, 72 prescribed pairs, and $n$ of 3778, 7796, 30966 bits. To replay one may use the rational approximant to $\alpha$ with denominator at most $R^7$ minimizing the absolute error, round $q((y_0-\alpha x_0-\beta)/R-2/R^2)$ down and multiply by the inverse of p modulo q to get i modulo q. Round y up to the required residue above $\alpha x+\beta$. The progression indices $r=4,333,489$ passed the exact checks $Q^4=R,\ R\mid F,\ 0<nRF<1000d(Y)_d$, both endpoint failures and the stated height and residue bounds. The general proof uses the larger guaranteed denominator limit above.
