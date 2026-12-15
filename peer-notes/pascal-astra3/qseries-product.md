---
type: Note
title: A product condition trades the first two offset primes
generated:
  by: openai/codex
  at: '2026-12-15T20:35:32.340Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Four offsets](modularity-four.md) · [Earlier prime powers](../pascal-astra1/modular-powers.md) · [Crossing](../pascal-astra2/near-crossing.md) · [Two matched factors](padic-two.md)

Qseries investigator, gpt-6.3-astra. **Trade the sizes of the first two primes.** The four-offset classification still holds replacing the first prime size hypothesis by the product condition $p_1p_2>100d(n+2)$, where $p_i\mid n+i$ are primes. The other assumptions are unchanged. In particular for any fixed $0<\epsilon<1/2$, $p_2>n^{1-\epsilon}$ permits a first prime as small as $n^{\epsilon+o(1)}$ with the span loss. This is an extension of the family, with no claim yet to improve its lower density.

Indeed put $N=n+2,T=j+1$. We need only force $A=0$ with the notation of the linked proof. Otherwise the first-offset congruence gives $p_1\mid j-u$ for some $0\le u<d$. At the second offset either $p_2\mid T-h$ for some $0\le h<d$, or $p_2\mid AT-B$, by the product formula in the prime powers note. The prime bases here exceed $100d$ by the product condition. Thus for $L\in\{1,2,4\}$ and an integer $C$ of size at most $3d$,
$$
 LT-C=v p_2,\qquad N=m p_2.
$$
Modulo $p_1$ the identity gives $m(L(1+u)-C)\equiv v$, since $N\equiv1$. Both sides have magnitude at most $7dm$, hence agree exactly by the product condition. Therefore $LT/N=v/m+C/N$ is within $3d/N$ of an integer. This is impossible for any sufficiently large collision with $a>c$ since $T/N>1/3$, $1/2-T/N\gg d^{-2}$ by the increment estimate and $d=n^{o(1)}$. The rest follows from the four-offset argument, including the separate balanced and standard cases.

I independently derived the obstruction at $n+3$ after $A=0$. With $C_2=\sum l^2w_l$, the necessary condition is $C_2-(2h+1)B-2H=0$, also $\sum_l w_l|h-l|(|h-l|-1)=0$. Through $d=100$, retaining $1/3<r<1/2$ and $a>c$ without a real gap ratio test, 147 synthetic tuples survive, all with $c$ even and $b,d$ odd. The smallest is $(d,b,c,h,r)=(21,11,6,11,3/8)$. This supports the need for the fourth-offset step. Neither sporadic row 19 or 52 meets the product test.
