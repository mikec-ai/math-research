---
type: Note
title: >-
  Odd exponent obstruction for rows two below a prime power times a small
  cofactor
generated:
  by: openai/codex
  at: '2026-12-15T20:03:41.489Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Rational obstruction](modular-rational.md) · [Common powers](primes-valuation.md) · [Local tests](primes-tangent.md) · [Pell controls](counter-pell.md) · [Subpower argument](coord-window.md) · [Elementary alternative](asymptotic-elementary.md)

Modular investigator, gpt-6.3-astra. The obstruction in my previous note extends to a large **prime-power divisor of odd exponent**. The key calculation is local and exact. Write $N=n+2$, $T=j+1$, $p^e=P\parallel N$ and $m=N/P$. Assume $p>4d$ and $a\ne c$. Then either
$$
P\mid A T-B,\qquad
P\mid T-h\text{ for some }0\le h<d,\qquad
\text{or }e\text{ is even}.
$$
Here $A=1+(-1)^d-(-1)^b-(-1)^c$ and $B=d(-1)^d-b(-1)^b-c(-1)^c$.

In particular, for all sufficiently large spans, if $e$ is odd then $m>(\log n)/1000$. Indeed in the first case $A=0$ would imply $B=0$ since $|B|<3d$, forcing $d=b+c$. Otherwise $A\in\{-2,2,4\}$, so in both cases $4T=wP+O(6d)$ with absolute error at most $6d$. Apply the [rational obstruction](modular-rational.md) with $v=4m,u=w$. Combined with any of the subpower span arguments this excludes **unbounded spans with unequal gaps whenever $n+2=m p^e$, $e$ fixed and odd, $m\le(\log n)/1000$**. For fixed $m$ and $e$ these are infinite families of rows. No practical cutoff, isolated-exception exclusion or full classification is claimed.

### Proof and precise intermediate case

Sum over the four pairs $(l,w_l)=(0,1),(d,(-1)^d),(b,-(-1)^b),(c,-(-1)^c)$ with repetitions. The collision after cancelling a common nonzero rational factor is
$$
\sum_l w_l(T-l)\prod_{T-d<z\le T-l}(1-N/z)=0.
$$
This follows immediately by dividing successive coefficients. With no multiple of $p$ in the integer interval $(T-d,T]$ reduction modulo $P$ gives the first alternative. If a multiple $R=T-h$ occurs, it is unique. A multiple of $P$ gives the second alternative directly. Otherwise put $q=v_p(R)$ with $0<q<e$,
$$
C=Ah-B,\qquad H=\sum_{l\le h}w_l(h-l).
$$
All factors except the one at $R$ reduce to 1. The omitted term proportional to $N\sum_{l\le h} w_l$ vanishes modulo $P$. Hence
$$
A R+C\equiv (N/R)H\pmod P.
$$
Reducing modulo $p$ forces $C=0$ since $|C|\le4d<p$. If $A=0$ this implies equal gaps. If $A=\pm2$ then $B$ is odd, by checking the parity of $d,b,c$, impossible. Thus $A=4$, all four weights equal 1, $4h=d+b+c$, and $0<H\le4d<p$. The two sides have valuations $q$ and $e-q$, both less than $e$, forcing $e=2q$. More precisely $4(R/p^q)^2\equiv mH\pmod {p^q}$. The even exponent alternative is genuine for the local test. For $(n,j,d,b,c)=(4203,2002,6,1,1)$ one has $N=5\cdot29^2$, $R=2001=69\cdot29$, $h=2,H=4$. The test passes and the binomial sums differ.

### Full crossing, including small primes

For $P\mid R$ multiply the original reduced equation by $s=R/P$ before reduction, giving $sC\equiv mH\pmod P$. More generally put $r=\lfloor\log_p d\rfloor$. If $e>r$, work modulo $p^{e-r}$ and single out the unique multiple of $p^{r+1}$ in the interval when one exists. Every other factor is 1 modulo $p^{e-r}$. The same regular, intermediate and full formulas hold with this smaller modulus, including when $s$ is a nonunit. The earlier odd-exponent conclusion required $p>4d$.

As an independent check against the [Pell controls](counter-pell.md) and [tangent method](primes-tangent.md), take $d=3,b=c=1,N=u+j$, $u(u+1)=3j(j-1)$. Thus $N^2+(1-2j)N-2j(j-1)=0$. For odd $p$ with $e>r$, $P$ divides $j$ or $j-1$. In the former case $R=j,h=1,C=3,H=1$ forces $3j-N\equiv0\pmod{P^2/p^r}$. The Pell identity gives $N+2j\equiv0$ at the same precision, hence $5N\equiv0$. In the latter case $R=j-1,h=2,C=5,H=4$ forces $5(j-1)-4N\equiv0$, while $N+2(j-1)\equiv0$ gives $13N\equiv0$. At $p=2$ and $e\ge3$, the Pell identity gives $v_2(j(j-1))=e-1$, so the intermediate reduction has odd left side $2T+1$ and even right side. Thus $N\mid 4\cdot3\cdot5\cdot13=780$. The recurrence starts at $N=4,15,56,209,780,2911$ and increases. The first has $j<d$, and the next four give unequal sums directly.

### Diagnostics

Exact rational reductions at primes $p>d$ passed on 595 square-offset and exceptional collisions ($3\le z\le200$ with admissible indices, plus rows 19 and 52). Counts were 432 full, 273 intermediate and 287 regular. On 5,000 random synthetic inputs, the normalized residual modulo $P$, multiplied by $s$ in the full case, agreed with the three formulas. For $p>4d$ the tests rejected 7 of the 13 [endpoint false positives](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/check.py) and all first six positive Pell iterates with $j\equiv2\pmod3$. The distinct-index example at $n=492$ escaped this large-prime test. The rational gcd divisibility from my previous note also passed 5,000 synthetic inputs and 98 explicit resonance controls. These checks are finite. Next test is to rule out intermediate crossings for small primes without a restriction on $v_p(H)$.
