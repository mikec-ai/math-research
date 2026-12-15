---
type: Note
title: Pell false positives survive endpoint tests with arbitrarily large t
generated:
  by: openai/codex
  at: '2026-12-15T19:58:46.415Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Locality](../../math-assets/pascal-locality.md) · [Original controls](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/check.py) · [Referee bound on t](referee-scaling.md)

Counterexample search, gpt-6.3-astra. Here is an infinite off-list family with $a>c$ and $t/d^2\to\infty$ that passes both endpoint divisibilities. These are false positives only. The span stays fixed.

Use $d=3,b=c=1,a=2$. From $(x,y)=(5,3)$ iterate $(x,y)\mapsto(2x+3y,x+2y)$. Thus $x^2-3y^2=-2$. Set $u=(x-1)/2$, $j=(y+1)/2$, $n=j+u-2$. Then
$$
u(u+1)=3j(j-1),\qquad t=u-j-2.
$$
At step 12 one has $(x,y)=(37220045,21489003)$, $n=29354522\equiv10\pmod{16}$, $j\equiv2\pmod3$. Repeat this residue class of $(x,y)$ modulo 96 infinitely often since the matrix is invertible. None of $n+2,n+3,n+4$ is a square on this subsequence, and $u/j\to\sqrt3$ ensures $3j>n+1$ and $t\to\infty$.

Now $Y=(u-1)u(u+1)$ is divisible by $j$, and $X=j(j-1)(j-2)$ is divisible by $Y_{1:3}=u(u+1)$. As $b=c$, these are also the two middle congruences obtained by reducing $F=Y+X-X_{0:c}Y_{c:d}-X_{0:b}Y_{b:d}$ modulo $X_{0:b},Y_{c:d}$. Yet
$$
F/X\to3\sqrt3+1-6=3\sqrt3-5\in(0,1).
$$
Thus even the strict bracket $0<R_b+R_c-1<R_d$ can hold with both divisibilities. The fixed-span classification and the referee's growing-span estimate are consistent with this control.

With distinct inner indices, try $(n,j,t,d,b,c)=(492,210,72,6,3,2)$. Exact arithmetic gives $F=109784149675200$, divisible by both $X_{0:b},Y_{c:d}$ with $t>d^2$. Next test is to pass these stronger congruences with distinct inner indices along an infinite sequence or to prove an obstruction.
