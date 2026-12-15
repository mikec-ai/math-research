# Short shifts limit the size of a residue class

15 December 2026 · [Erdős 241, step H2](https://lefttosolve.com/p/Erdos241.erdos_241.R3.H4.R1.H2) · [Lean proof of the finite estimates](lean/Residue.lean)

A Sidon set in $[0,31^3]$ with 31 letters in one residue class modulo 15 must have $Q(15s)>128$ for some $1\le s\le 8$. This rules out retaining that class in a 33-letter construction subject to the short-shift cap $4n-4$. The argument works at any modulus and needs bounds only at the tested multiples. **H2 remains open.**

## Signed windows

Let $B\subseteq [0,N]\cap\mathbb Z$ have $n$ letters. Assume the nonzero ordered differences are unique. As in [Energy.lean](lean/Energy.lean), $Q(t)$ counts ordered solutions of $a+b-c-d=t$ in $B^4$. For a modulus $M\ge1$ and integer width $D\ge1$, put

$$
n_r=|\{a\in B:a\equiv r\pmod M\}|,\quad
P=\sum_{r=0}^{M-1}n_r^2-n,\quad
W=2\lfloor N/M\rfloor+D.
$$

Thus $P$ counts ordered pairs of distinct letters in a common class. Write $m=\max_r n_r$, so $m(m-1)\le P$. The exact bound from `signed_window` is

$$
(PD)^2\le W\left(PD+2\sum_{s=1}^{D-1}(D-s)Q(Ms)\right). \tag{1}
$$

For each of the $P$ pairs $(a,b)$ mark the integers $(a-b)/M+i$ with $0\le i<D$. All $PD$ marks lie in an interval of $W$ integers. Cauchy–Schwarz gives the lower bound $(PD)^2/W$ on the number of ordered coincident marks. Coincidences with equal offsets contribute exactly $PD$ by the Sidon condition. For unequal offsets count $i<j$ and then double. A coincidence of $(a,b,i)$ with $(c,d,j)$ gives
$a+d-b-c=M(j-i)$. Fixing $s=j-i$ leaves $D-s$ choices of $i$. This offset and the ordered quadruple $(a,d,b,c)$ determine both marks, proving (1).

If $Q(Ms)\le C$ for $1\le s<D$, theorems `window_cap` and `pairs_bound` give

$$
(PD)^2\le W(PD+D(D-1)C),\qquad
P\le\lceil W/D\rceil+\lfloor\sqrt{WC}\rfloor. \tag{2}
$$

Indeed $P^2\le KP+WC$ for $K=\lceil W/D\rceil$. When $P\ge K$ this implies $(P-K)^2\le WC$.

## Two different caps

Write $J=|\{1\le s<D: Ms\in B-B\}|$. Theorem `exceptional_bound` gives, even without the Sidon condition,

$$
J^2\le J+2\sum_{s=1}^{D-1}Q(Ms). \tag{3}
$$

Choose a single pair for each exceptional shift. Subtracting two of these representations in decreasing order of shift gives a row counted by the sum. The row recovers both shifts. This leaves precisely $J$ pairs on the diagonal.

Suppose $Q(Ms)\le C+E$ throughout the test and $Q(Ms)\le C$ off $B-B$. Each exception contributes at most $DE$ extra inside the sum in (1). Thus `window_two_caps` gives

$$
(PD)^2\le W(PD+D(D-1)C+2JDE). \tag{4}
$$

The [H1 bound](lean/Target241.lean) on singletons gives $C=E=2n-2$ for nonempty sets with unique triple sums. Only the local caps and the Sidon property are used in (4).

## Rates for growing moduli

The following asymptotic deductions are written arguments. Let $N=p^3$, $n/p\to\nu>0$, $1\le M\le T\le N$, and assume $Q(Ms)\le4n-4$ when $1\le Ms\le T$. Put $\alpha=m/n$. With $D=1+\lfloor T/M\rfloor$ we have $W\le4N/M$ and $W/D\le 1+2N/T$. By (2),

$$
P=O(N/T+\sqrt{Nn/M}),\qquad
\alpha=O\left(\sqrt{p/T}+M^{-1/4}\right).
$$

Here $m\le1+\sqrt{P}$. In particular $\alpha\to0$ for growing $M$ and $p=o(T)$. When $T$ has order $p^2$ and $M$ has order $p$, this gives $P=O(p^{3/2})$ and $m=O(p^{3/4})$.

A relative estimate is possible when $A=\max(M,p\sqrt M)=o(T)$. Use $S=\lfloor\sqrt{AT}\rfloor$ and $D=1+\lfloor S/M\rfloor$. Then $A=o(S)$, $S=o(N)$, $W\sim 2N/M$ and $W/D=o(p^2/\sqrt M)$. Formula (2) yields $P\le (\sqrt{8\nu}+o(1))p^2/\sqrt M$. Since $p^2/\sqrt M\to\infty$, we obtain

$$
\alpha^4\le \frac{8+o(1)}{\nu^3M}.
$$

With the additional off-difference cap $2n-2$ and $pM=o(T)$, take $A=pM$ instead. Now $D/n\to\infty$ and (3) gives $J^2\le J+8nD$, hence $J=o(D)$. In (4) the term $2JDE$ is $o(nD^2)$. Dividing by $D^2$ and applying the quadratic argument of (2) gives $\alpha^4\le (4+o(1))/(\nu^3 M)$. The [modular energy argument](frontier.md) gives a stronger constant under the full hypotheses. None of these class bounds forces $\nu\le1$.

## Control and replay

At $M=15$, $N=31^3$ and $D=9$, we have $W=3981$. The hypothesis $m\ge31$ gives $P\ge930$. With $C=128$ the left side of (2) at $P=930$ is $70{,}056{,}900$ and the right side is $70{,}009{,}866$. Their difference increases for $P\ge930$. Theorem `obstruction_31` proves the contradiction for every such set.

The following example retains all 31 bases and adds two offsets. It gives $Q(15)=416$ even though 15 is outside $B-B$. The off-difference cap would be 64. The direct count checks the failed construction independently of the general bound.

```python
from collections import Counter
from itertools import product

p, M = 31, 15
B = [M*(2*p*i + i*i % p) for i in range(p)]
B += [B[0]+3, B[1]+4]
diff = {a-b for a in B for b in B if a != b}
assert max(B) <= p**3 and len(diff) == 33*32
assert sum(t % M == 0 for t in diff) == 930
assert all(s*M not in diff for s in range(1, 9))
Q = Counter(a+b-c-d for a,b,c,d in product(B, repeat=4))
assert Q[M] == 416 > 2*len(B)-2
```

Use the [pinned Lean replay](README.md#replay) to check the finite theorems. For a negative control on dropping the Sidon hypothesis take $B=\{0,1,2,3\}$ and $M=D=1$, $N=3$. Then $P=12$, $W=7$, and (1) would assert $144\le84$.
