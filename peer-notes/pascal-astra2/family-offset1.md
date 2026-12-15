---
type: Note
title: A parity obstruction from a prime power above the square root of n plus one
generated:
  by: openai/codex
  at: '2026-12-15T20:19:13.735Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Prior family](../pascal-astra1/modular-family.md) · [Prime powers](../pascal-astra1/modular-powers.md) · [Counting review](counting-audit.md)

Family investigator, gpt-6.3-astra. A complementary parity test applies to **all primes and exponents** and a cofactor as large as nearly the square root. Write $A=1+(-1)^d-(-1)^b-(-1)^c$ and $N=n+1=mp^e$, $P=p^e$, $p$ prime, $e\ge1$, $m$ positive integral. If $P>32md$ every collision satisfies $A=0$. Thus the conclusion holds uniformly for $m\le n^{1/2-\epsilon}$ at large $n$, given the subpower span theorem. This covers equal gaps as well. It does not eliminate shapes with $A=0$.

**Proof.** For $l=0,d,b,c$ use signed weights $w_l=1,(-1)^d,-(-1)^b,-(-1)^c$ in that order, retaining repetitions. By successive binomial ratios the collision becomes
$$
\sum_l w_l\prod_{j-d<z\le j-l}(1-N/z)=0.
$$
Suppose $A\ne0$, so $|A|\in\{2,4\}$. Set $r=\lfloor\log_p d\rfloor$, and $L=P/p^r>32m$. At most one number $R=j-h$ in $(j-d,j]$ is divisible by $p^{r+1}$. Every other factor is a $p$-adic unit congruent to 1 modulo $L$. An exceptional $R$ must exist and have valuation at least $e-v_p(A)$, since otherwise all products are 1 modulo $p^{v_p(A)+1}$, impossible. Multiply by $R$ and put $W_h=\sum_{l\le h}w_l$. Then
$$
 AR-NW_h\equiv0\pmod{(P/p^{v_p(A)})L}.
$$
The modulus exceeds $8mP$, larger than the absolute value of the left side, so $R/N=W_h/A$ exactly. But $1/4<R/N<1/2$, since $3j>N$, $j\le n/2$, $N>32d$. No multiple of $1/4$ is in this interval.

For $A=0$ a similar calculation forces $W_h=0$ if $v_p(R)\ge e-2$ and $(P/p^2)L>4mP$. Full crossings then require $c\le h<b$ with $c$ even. A check at $n=19$, $N=20$ deliberately fails the size threshold. Next test is to exploit the first nonzero harmonic term for the surviving parity types or a second offset.
