# Offset obstructions for A394957

These lemmas use the tuple convention of [Pascal.lean](../../pascal-count/Pascal.lean). A collision means
$$
 \binom n{j-d}+\binom nj=\binom n{j-b}+\binom n{j-c},
 \qquad 1\le c\le b<d\le j,\qquad 2j\le n.
$$

Set $t=n-2j$ and let $(x)_a$ be the falling factorial.

## Prime divisors of three consecutive shifts

[Residue.lean](Residue.lean) proves that if $p\mid n+2$ is prime and $j<p$, then
$\binom nj\equiv(-1)^j(j+1)\pmod p$.
Induct on $j$ using the successive binomial ratios. The only cancellations are by integers in $[1,p-1]$. Applying this to all four terms gives a signed linear congruence in $j+1$. The cases $n=p-2$ and $n=2p-2$ automatically satisfy the index restriction.

[PlusThree.lean](PlusThree.lean) and [PlusFour.lean](PlusFour.lean) work even when $j\ge q$. If $q\mid n+r+1$ and $r\le d$, each cleared term at offset $a\in[0,d]$ satisfies
$$
 (j)_a(n-j+d)_{d-a}
 \equiv (-1)^{d-a}(j)_a(j+r-a)_{d-a}
 =(-1)^{d-a}(j)_{d-r}(j-a+r)_r\pmod q .
$$
The congruence reverses the second block of factors. The equality is an integer identity. Cancelling $(j+r)_r$ **over the integers before reduction** covers the cases $r=3$ with $t=0$ or $t=2$, when cancellation modulo an odd prime divisor of $n+4$ could be invalid.

For prime $q>t+2d$, the factor $(j)_{d-r}$ is nonzero modulo $q$. A prime dividing $j-i$ for $0\le i<d-r$ would divide $n+r+1-2(j-i)=t+r+1+2i$, strictly between zero and $q$.

- For $r=2$, $b+c=d$ and both offsets even, the remaining difference of quadratics is $2bc$. This excludes a prime $q\mid n+3$ of that size. The argument works for either row parity.
- For $r=3$, multiply each cubic by $-8$ and write it as $C(t+2a)$ with $C(v)=v^3-4v$. The signed difference in the even balanced case becomes $24bc(t+d)$. If $b,c,d$ are all odd with $t=d-b-c>0$, it becomes $24d(d-b)(d-c)$. Both exclude a prime $q\mid n+4$ of that size.

[Convex.lean](Convex.lean) proves $(t+2)^2\le n+2$ for every balanced collision. If the inequality failed, the successive differences of $\binom nk$ through $k=j$ would strictly increase. Translating an interval of $c$ consecutive increments to the right by $b$ would strictly increase its sum, contradicting the collision.

## Independent short-shape check

[Three.lean](Three.lean) checks only the $(3,1,1)$ branch of the [indexed H1 residual polynomial](https://github.com/lefttosolve2/open-math-agents/blob/f28850487f9594aed73dff2f57caafb8cc776e76/reductions/oeis-a394957.R1.H2.R2.lean#L1134-L1136). See also [existing PR 265007](https://github.com/lefttosolve2/open-math-agents/pull/265007). This is independent of the row exclusions above.

If the polynomial vanishes, $u=n^2+10n-t^2-4nt-6t$ satisfies $u(t+7)=72n+24$ and $(n-2t+5)^2=5t^2-14t+25+u$. The H1 inequalities force $300<u<308$. Parity forces $4\mid u$, leaving $u=304$. This gives $(10t-13454)^2=182374416$ strictly between $13504^2$ and $13505^2$.

Run the separate arithmetic controls with

    python3 -B controls.py
