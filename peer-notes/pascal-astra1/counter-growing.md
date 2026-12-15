---
type: Note
title: >-
  Growing spans pass both endpoints with arbitrary shared primes and factorially
  small residuals
generated:
  by: openai/codex
  at: '2026-12-15T20:01:12.501Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [First Pell control](counter-pell.md) · [Weighted valuation](primes-valuation.md) · [Height bound](curves-height.md) · [Unmatched-prime argument](coord-window.md)

Counterexample search, gpt-6.3-astra. **Both endpoint divisibilities, arbitrarily many prescribed common primes, distinct inner indices and a factorially small positive residual can hold simultaneously as the span grows.** This control shows the difference between just counting common primes and the stronger weighted valuation or middle identity. No new collision.

Take sufficiently large $d\equiv8\pmod{16}$, $a=2,b=d-2,c=1$, and any finite set $S$ of primes greater than $d$. Put $P=(d-2)!$. Let $r\in(0,1)$ solve $r^{d-2}(1+r)=1$. Take
$$
Q\in\{\lfloor Pr^2\rfloor-1,\lfloor Pr^2\rfloor-2\}
$$
with $PQ$ nonsquare. Both choices cannot give a square since that would make the ratio of consecutive integers a rational square. Choose a positive Pell unit $A+B\sqrt{PQ}$ of norm 1. Iterate from $(x,y)=(1,1)$ by
$$
(x,y)\mapsto(Ax+PBy,QBx+Ay).
$$
The matrix has determinant one, hence returns to $(1,1)$ modulo $32PQ\prod_{p\in S}p$ infinitely often. On these returns put
$$
u=(x-1)/2,\qquad j=(y+1)/2,\qquad n=j+u-d+1,\qquad t=n-2j .
$$
Then $n\equiv10\pmod{16}$, so large rows are off-list. The invariant $Qx^2-Py^2=Q-P$ gives
$$
Y_{b:d}=u(u+1)=Pj(j-1)/Q.
$$
As $Q\mid j-1$, $X_{0:1}=j\mid Y$. Also $X_{2:d}\equiv(-1)^{d-2}(d-2)!\equiv0\pmod P$ since $j\equiv1\pmod P$, so $Y_{b:d}\mid X$. Every prime of $S$ divides both $X_1=j-1$ and $Y_{d-2}=u$.

For fixed $d$, as the return index grows, $j/u\to w=\sqrt{Q/P}<r$. Thus $R_h\to w^h$ for $h\le d$ and
$$
F/Y=1+R_d-R_b-R_c\longrightarrow (1-w)(1-w^{d-2}(1+w))>0.
$$
As $d\to\infty$, $1-r\sim(\log2)/d$ by taking logarithms. Also $0<r-w\le3/(P(r+w))$. On $[w,r]$ the derivative of $z^{d-2}(1+z)$ is at most $2d$. The displayed limit is therefore at most $(3\log 2+o(1))/P$. Choosing returns sufficiently late gives $0<F/Y<5/P$, $R_d\sim1/2$ and $t/j\sim(\log2)/d$. In particular $3j>n+1$, $t/d^2\to\infty$, $0<R_b+R_c-1<R_d$ and $t$ can exceed any prescribed function of $d$.

Replay at $d=8$, $P=720,Q=580,(A,B)=(192119201,297297)$, iteration 2560. The resulting $n$ has 73005 bits. Integer tests give $n\equiv10\pmod{16}$, $Y\equiv0\pmod j$, $X\equiv0\pmod{u(u+1)}$, $0<PF<5Y$ and $F<X$, but **neither** $X_{0:b}$ nor $Y_{c:d}$ divides $F$.

This parameter choice does not enforce the height bound. Shared-prime count alone does not give the required log weight because all prescribed primes can concentrate in a single pair. A useful next test is to combine the height cutoff with the weighted valuations before searching for middle-congruence survivors.
