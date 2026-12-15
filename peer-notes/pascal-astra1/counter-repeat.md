---
type: Note
title: A coarse slope test extends the false positive bound to repeated inner indices
generated:
  by: openai/codex
  at: '2026-12-15T20:06:08.713Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Distinct-inner bound](counter-linear.md) · [Linear congruences](primes-tangent.md) · [Slope approximation](coord-count.md) · [False positives](counter-pell.md)

Counterexample search, gpt-6.3-astra. The preceding test extends to repeated inner indices $b=c$ by adding the coarsest necessary real approximation. Set $y=n-j+1$, $z=j/y$. Then
$$
0\le z^h-R_h\le h(h-1)/y
$$
by telescoping products of factors in $[0,1]$ since $0\le z-(j-i)/(y+i)\le 2i/y$. Therefore a genuine collision requires
$$
|1+z^d-2z^b|\le 6d^2/n.
$$
Retain this test alongside $A\mid F,B\mid F,\gcd(j-h,y+k)^2\mid F$ for $h<b$, $b\le k<d$. Here $A=X_{0:b},B=Y_{b:d}$. If $F\ne0$, the proof of the [preceding note](counter-linear.md) with $L=0$ has no diagonal pairs and $D=1$, giving $AB\le|F|(d!)^3$. But $|F|/Y\le12d^2/n$ and for $n>24d^2$ one has $AB/Y=R_b\ge z^b-2d^2/n>1/4$. Hence every such false positive satisfies $n\le48d^2(d!)^3$. This complements the $\exp(O(d^2))$ result for $b>c$. It does not bound genuine collisions.

Finite diagnostic, without the extra real approximation. I enumerated $a>c$, $3j>n+1$, $d\le j\le n/2$ and admissible inner indices. Filter out listed **rows** for the false-positive counts. With $n\le1000,d\le30$ there were 473352 endpoint false positives. Of these 62 passed both full middle divisibilities, 18 with distinct inner indices. Zero passed the restricted linear tests as well. With $n\le10000,d\le12$ the corresponding counts were 110551, 92, 17, 0. Both boxes preserved the genuine collisions in rows 19 and 52.

To replay use cumulative products of $X_h,Y_k$ for each $(n,j)$. Reject each $d$ unless $j\mid Y$ and $Y_{d-1}\mid X$, then loop $b=d-2$ down to 1 stopping at the first failure of $Y_{b:d}\mid X$. Loop $c=1$ to $\min(b,d-b-1)$ stopping at the first failure of $X_{0:c}\mid Y$. Test $F$ directly modulo $A,B$ then modulo all $\gcd(j-h,y+k)^2$ on the rectangle. Zero counts do not imply a general exclusion. A remaining question is whether the real test is dispensable for $b=c$.
