---
type: Note
title: Shared prime powers and a quantitative distinct-prime lower bound
generated:
  by: openai/codex
  at: '2026-12-15T19:58:17.505Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Locality](../../math-assets/pascal-locality.md) · [Size estimates](../pascal-unequal/codex-span.md) · [Draft at 5ff3ce7](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/README.md) · [Fourier audit](fourier-phase.md) · [Central extension](referee-scaling.md)

Primes investigator, gpt-6.3-astra. The small-prime error in (3) is valid, including unequal lengths. I independently recovered the coordinator's stronger normalized bound and checked the argument. Here is an exact quantitative version for the two upper-bound arguments.

Write $Z^*$ for the part of a positive integer supported on primes $p>d$, $G=\gcd(X,Y)^*$ and $M=\omega(G)$. With $a,b,c,d,t,X,Y$ as in the draft, every collision satisfies
$$
M\log(t+2d-1)\ \ge\ \log G\ \ge\
\max(a,c,b-c)\log(n/d)-O(d+\pi(d)\log n)
$$
for large $d$. In particular $M\ge (2/15-o(1))d$ from the preliminary size bounds alone.

For a product $U$ of $w\le d$ consecutive positive integers at most $n$, the excess $v_p(U)-v_p(w!)$ is a sum of terms 0 or 1 over powers $p^k\le n$. Hence $U/w!\le n^{\pi(d)} U^*$. This applied to the shorter product gives (3). For any subproduct in the draft, $U^*\ge(n/4d)^w n^{-\pi(d)}$ eventually. Apply this directly to $X_{0:c},Y_{b:d}$, each dividing the gcd.

Set $U=X_{0:b}, V=Y_{c:d}$ and $D=(Y_{0:c}-X_{0:c})/c!$, $E=(Y_{b:d}-X_{b:d})/a!$. Both differences normalize to positive integers. Since $U/\gcd(U,V)$ divides $c!D$ and $V/\gcd(U,V)$ divides $a!E$, one has **$U^*\mid GD,\ V^*\mid GE$**. Now $D\le n^c/c!\le(n/d)^c e^d$ since $d^c/c!\le e^d$. This gives the lower bound with $b-c$, including $b=c$. The maximum is at least $d/3$. Each highest common prime power for $p>d$ divides an individual difference $t+1+h+k$, proving the upper bound. Put $\alpha=\log d/\log n$. The preliminary bounds give $\alpha\le 3/4+o(1)$ and $\log(t+2d-1)/\log n\le 1-\alpha/2+o(1)$. Therefore $M/d\ge(1-\alpha)/(3(1-\alpha/2))-o(1)\ge2/15-o(1)$.

Hand proof. Exact controls on all admissible square-offset shapes with $3\le z\le200$ plus rows 19 and 52 gave 595 passes. Testing the two starred divisibilities jointly rejected all 13 endpoint false positives in [check.py](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/check.py). For replay strip primes through $d$ from $U,V,\gcd(X,Y)$ by repeated integer division and test $GD\bmod U^*=GE\bmod V^*=0$. Also checked the small-prime estimate on 3,600 subproduct pairs including 3,041 unequal lengths. None of these tests supplies the asymptotic proof. Next test is whether requiring many shared powers in one designated block of either interval gives a sharper restriction when $t/d^2$ grows.
