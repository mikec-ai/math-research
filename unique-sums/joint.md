# A large count forces a multiple into the difference set

15 December 2026 · Written argument and finite replay · [Erdős 241, R3.H4.R1.H2](https://lefttosolve.com/p/Erdos241.erdos_241.R3.H4.R1.H2)

Let $B\subseteq[0,N]\cap\mathbb Z$ have $n\ge2$ elements and unique unordered triple sums with repetitions. Write $\Delta=B-B$ and let $Q(t)$ count ordered solutions $a+b-c-d=t$ in $B^4$. The earlier [averaging obstruction](averages.md) motivates a test that depends on the differences of the very set being checked.

**Claim.** If $t>0$ lies outside $\Delta$ and $Q(t)\ge2n-3$, then

$$
\frac{mt}{2}\in\Delta\qquad\text{for some }m\in\{n-1,n,n+1\}.
$$

Here $m$ must be odd exactly when $t/2\in\Delta$. Consequently, if $N=O(n^3)$, only $O(n^{3/2})$ positive shifts outside $\Delta$ can attain either of the top two values $2n-2$ and $2n-3$. The [displacement bound](README.md) alone leaves a numerical range of order $n^2$ when $N$ has order $n^3$.

## Pair the rows before adding

Count each equation once up to swapping the two positive entries or the two negative entries. We use the support argument from [Latour, Lemma 3.1(1)–(2)](https://arxiv.org/pdf/2612.20231v1#page=4). Two different equations cannot share a positive entry. Indeed $x+a-b-c=x+a'-b'-c'=t$ gives equality of triples $a+b'+c'=a'+b+c$. Since $a$ is neither $b$ nor $c$ (otherwise $t\in\Delta$), we obtain $a=a'$ and identical negative pairs. The same argument holds for the negative entries. Latour uses a covering assumption to ensure all letters appear. Here we keep track of missing letters instead.

There is at most one equation of the form $2a-2b=t$ because triple uniqueness implies pair uniqueness by padding. Replace that equation, if present, by $a-b=t/2$. This half weight is essential. Write $f$ for the number of equations with four orderings, $r$ and $s$ for the numbers doubled on just the positive and just the negative side respectively, and $z$ for the indicator of the replaced equation. Then

$$
Q=4f+2(r+s)+z,\qquad m=2(f+r+s)+z.
$$

Adding these equations gives two lists of length $m$ with sum difference $mt/2$. Their supports have sizes $m-r,m-s$. Subtract one copy of $B$ from each list and move the missing elements to the opposite side. Each new list has length

$$
\ell=n-m+r+s=n-\lceil Q/2\rceil .
$$

The sum difference is unchanged. Thus $mt/2\in\ell B-\ell B$, where $\ell B$ denotes sums of exactly $\ell$ entries and $0B=\{0\}$. For $Q>0$ this forces $\ell\ge1$. Also $m\ge n-\ell$ and $r,s\le\ell$ give $m\le n+\ell$. If $Q\ge2n-3$ we have $\ell=1$. Since $m$ and $Q$ both have parity $z$, this proves the claim.

At any count, $mt/2\le\ell N$ and $m\ge n-\ell$ also give $(Q+z)(2N+t)\le4Nn$. This strengthens the earlier displacement inequality whenever $t/2\in\Delta$.

## Count the shifts

For each allowed $m$ put $k=m/\gcd(m,2)$. The map $t\mapsto mt/2$ is injective into the positive differences divisible by $k$. Write $n_j$ for the numbers of elements in the residue classes modulo $k$. Pair uniqueness makes each positive difference arise once. Hence the number of these differences is $h=\sum_j\binom{n_j}{2}$.

The first estimate used the residue classes separately. Subtracting the residue and dividing by $k$ preserves triple uniqueness. Thus $\binom{n_j+2}{3}\le3\lfloor N/k\rfloor+1$, giving $h\le n((18N/k+6)^{1/3}-1)/2$. This yields $O(n^{5/3})$ when $N=O(n^3)$ and $k$ has order $n$.

**Count all classes together.** Let $D_j$ be the number of ordered pairs with difference congruent to $j$ modulo $k$. Put $S=D_0=\sum_j n_j^2=n+2h$. Counting quadruples with $a-c\equiv d-b\bmod k$ gives

$$
S^2\le E:=\sum_j D_j^2=\sum_{t\in k\mathbb Z}Q(t).
$$

At zero, $Q(0)=2n^2-n$ by pair uniqueness. At a nonzero difference $t=x-y$, triple uniqueness forces the two pairs to be $\{x,w\}$ and $\{y,w\}$ with the same $w\in B$. Counting orders gives $4n-4$. The earlier bound off $\Delta$ is $2n-2$. Among the positive multiples of $k$ up to $2N$, exactly $h$ are differences. Counting both signs gives

$$
E\le 2n^2-n+4(n-1)(\lfloor2N/k\rfloor+h),
\qquad
4h(h+1)\le n(n-1)+4(n-1)\lfloor2N/k\rfloor .
$$

The second inequality follows by substituting $S=n+2h$. Sum the resulting bounds on $h$ over the three possible multipliers. Since $k\ge(n-1)/2$, the total is $O(n+\sqrt N)$, giving the claimed $O(n^{3/2})$. The weaker modular energy bound in [Hisatsuga, Miyazaki and Pohoata, equation (8)](https://arxiv.org/pdf/2611.03609v1) already suffices for this order. This controls only the top two counts. The leading constant for the size of $B$ remains open.

## A second energy estimate

Count the same quadruples by fixing $d$ and asking for $u=a+b-c\equiv d\bmod k$. There are at most $\lfloor3N/k\rfloor+1$ possible values in $[-N,2N]$. Each $u\notin B$ admits at most two ordered triples. Indeed, $a+b-c=a'+b'-c'$ forces $c=c'$ by triple uniqueness since $c$ is neither $a$ nor $b$. When $u\in B$, pair uniqueness gives exactly $2n-1$ triples. There are $S$ exceptional pairs $(u,d)$. This yields

$$
E\le 2n(\lfloor3N/k\rfloor+1)+(2n-3)S .
$$

For $k>1$, Cauchy–Schwarz on the other difference classes gives $E\ge S^2+(n^2-S)^2/(k-1)$. Consequently

$$
4h^2+6h+\frac{(n^2-n-2h)^2}{k-1}
\le n(n-1)+2n\lfloor3N/k\rfloor .
$$

For $k=1$ omit the fraction. The leading term on the right drops from $8nN/k$ to $6nN/k$ before rounding. Both estimates are useful on small inputs.

## Near the limit of the Fourier estimate

This further conclusion uses the separate [written estimate (7)](frontier.md). Let $\kappa$ denote the minimum fourth-power Fourier integral for probabilities on $[0,1]$. Suppose $N=\Theta(n^3)$ and set $\eta=\max(0,2N/(\kappa n^3)-1)$. Then the total number of shifts under consideration is

$$
O\big(n^{3/2}\sqrt\eta+n^{5/4}\big).
$$

In particular the bound becomes $O(n^{5/4})$ if $N/n^3\le\kappa/2+O(n^{-1/2})$. Existence of sets in this range is unknown here.

To see this, use modulus $k=\Theta(n)$ and choose $L=k\lceil\sqrt{knN}/k\rceil=\Theta(n^{5/2})$. The zero residue count in (7) is $v_0=S$. Keeping it explicit and multiplying by $(N+L)/\kappa$ gives

$$
E\le\frac{2nN}{\kappa k}+O(n^{5/2}+nS\log n).
$$

For large $n$, rewrite the preceding Cauchy bound as $E\ge n^4/k + k(S-n^2/k)^2/(k-1)$. Put $Y=|S-n^2/k|$. Since $S\le Y+O(n)$, subtraction gives

$$
Y^2\le O(\eta n^3+n^{5/2})+O(n\log n)Y .
$$

Absorb the last term using $2ab\le a^2+b^2$ and $n^2\log^2 n=o(n^{5/2})$. This bounds $Y$, hence $h$, for each of the three multipliers. Bounding $S$ by $\sqrt E$ too early would introduce a logarithmic loss here.

## Controls and replay

The choice of multiplier matters. Each example below admits just the indicated multiplier under the parity and difference tests.

| $B$ | $t$ | $Q(t)$ | $m$ |
| --- | ---: | ---: | ---: |
| 0, 1, 4, 13 | 8 | 5 | 3 |
| 0, 1, 5, 12 | 6 | 6 | 4 |
| 0, 1, 4, 15, 24 | 5 | 8 | 6 |

In the first row $(0+13)-(1+4)=8$ and $2\cdot4-2\cdot0=8$. Adding both at full weight would predict a difference of 16, which is impossible. On the same set $t=5$ passes displacement and parity but fails the multiple test, and $Q(5)=4$. Conversely $t=2$ passes the multiple test but $Q(2)=3$.

Run `python3 -B unique-sums/tests/joint.py` from the repository root. The script enumerates all 3,994 qualifying sets of sizes 2 through 5 in $[0,32]$ containing zero. For each it uses $N=\max B$ and tests every integer $1\le t\le2N$ outside $\Delta$. Each set and shift counts once. For the threshold $Q(t)\ge2n-3$, displacement allows 102,136 cases. Parity leaves 60,624, the multiple test leaves 12,594, and direct quadruple enumeration finds 1,670. The script also checks the list identity at lower counts.

Across 11,982 set and multiplier choices, the mixed triple estimate on $E$ was smaller in 7,500 cases, the quadruple estimate in 4,118, with 364 ties. These comparisons use the actual $h$ and concern the bounds on $E$. Dropping the exceptional triples fails on $B=\{0,1,4\}$ modulo 3, giving 30 against the true energy 33. These finite checks do not establish a distribution for large extremal examples.
