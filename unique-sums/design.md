# How many rows can one shift carry?

15 December 2026 · Written arguments and finite checks · [Erdős 241, step H2](https://lefttosolve.com/p/Erdos241.erdos_241.R3.H4.R1.H2)

For every $n\ge4$ an integer $B_3$ set $B$ of size $n$ and span $N=O(n^4)$ attains the bound $Q(t)=2n-2$ at a shift $t\notin B-B$. **For odd $n$ the same shift attains $(2N+t)Q(t)=4Nn$.** A second construction has $n$ of order $N^{1/3}$ and $Q(t)/n$ arbitrarily close to two, with a density constant depending on the requested gap. Neither construction resolves the leading constant in H2.

Here $Q(t)$ counts ordered quadruples in $B^4$ with $a+b-c-d=t$. Repeated entries are allowed. The test chooses a shift from the set's own pair sums and checks that it avoids the set's actual differences.

## What a saturated shift looks like

Use the row argument from [Latour, Lemma 3.1(1)–(2)](https://arxiv.org/pdf/2612.20231v1#page=4) on packings of discrete simplices. A row consists of two unordered pairs $P,Q$ whose sums differ by $t$. When $t\notin B-B$ the two supports are disjoint. Distinct rows have disjoint positive supports and disjoint negative supports. Indeed if two positive pairs share a letter, cross-multiply the sum identities and cancel the common letter. Triple uniqueness forces the remaining multisets equal. Disjointness within each row forces the rows equal. The same applies on the negative side. These two properties require no assumption of a perfect packing.

If the support sizes in a row are $u,v\in\{1,2\}$, it contributes $uv$ ordered quadruples. Thus $Q(t)\le2n$. If $Q(t)\ge2n-1$, both sides cover all letters and each of the sums $\sum u(2-v),\sum v(2-u)$ is at most one. Every row has sizes $(2,2)$ apart from at most one $(1,1)$ row. Summing all $m$ row identities gives $mt=0$ in the first case. With one double row $(x,x)-(y,y)$ it gives $mt=x-y=t/2$. Both contradict $t\ne0$, proving $Q(t)\le2n-2$.

For a small example, $B=\{0,1,4,13,32\}$ contains the three pairs $(0,1),(4,13),(1,32)$ with sums $1,17,33$. Each step gives four ordered quadruples. Thus $Q(16)=8$ and $(64+16)8=4\cdot32\cdot5$.

## Make the chain arbitrarily long

Write $n=2k+c$ with $c=0$ or $1$. Choose a prime $p>\max(5,2k)$ of order $k$ by Bertrand's postulate. Put $M=6p$, $t=7M^3$ and $N=kt$. Start with $0,N$, include $1$ if $c=1$, and for $1\le i<k$ add both

$$
u_i=7\big(i+M(i^3\bmod p)+M^2(i^5\bmod p)\big),
\qquad v_i=c+it-u_i .
$$

The displayed letters lie in the interval since $0<u_i<t$. The odd powers serve as checks on signed labels, related to [the binary coding argument](bridge.md). Here the characteristic exceeds six.

Consider two triples of these formal letters with the same integer sum. Reduction modulo seven fixes the number of contributions of the unit offset, including the optional endpoint $1$. After removing that offset, reduction modulo $t$ gives a signed sum of at most six $u_i$ equal to zero modulo $t$. Divide by seven and read the three digits successively. Each signed digit sum has absolute value at most $6(p-1)<M$, so each vanishes. Thus in $\mathbb F_p$ the signed indices have zero power sums of degrees $1,3,5$. Pad with zeros to six entries. Newton's identities give zero elementary symmetric functions of odd degrees, so the monic polynomial of the six roots is even. Each nonzero root occurs as often as its negative. Since $p>2k$, the two triples have identical net counts of $u_i$ minus $v_i$ at every $i$.

Remove those common unpaired letters. Each remaining triple fragment has at most one complete interior pair. After subtracting the common unit offsets and dividing by $t$, reduction modulo $k$ identifies the pair index, with zero denoting no pair. The quotient then determines the number of endpoints $N$, and the offset count determines the number of letters $1$ when present. Padding by zeros finishes the proof. This also proves that all formal letters are distinct, by padding a singleton collision to triples.

There are now pairs of sums $c+it$ for $0\le i\le k$, using $(0,c)$ and $(c,N)$ at the ends. Consecutive pairs are disjoint. If their shift belonged to $B-B$, crossing that difference with the pair sums would contradict triple uniqueness. Each of the $k$ steps contributes four orderings except the first for even $n$, which contributes two. Hence $Q(t)=2n-2$. For odd $n$, $n=2k+1$ gives equality in the displacement bound at span $N$. This span need not be a prime cube.

## Near saturation at cubic scale

Fix $L\ge2$. For large primes $p$ take the nonzero square residues as integers in $[1,p-1]$. There are $\Omega_L(p)$ disjoint length-$L$ arithmetic progressions with one common positive difference $d$.

To see this, choose $m$ so that density $1/4$ in $[1,m]$ forces a length-$L$ progression by [Szemerédi's theorem](https://doi.org/10.4064/aa-27-1-199-245). For each step up to $p/(16m)$ choose a uniform valid start for an $m$-term progression in $[1,p-1]$. Each slot sees all but at most $p/16$ possible residues, so its probability of a square is at least $3/8$ for large $p$. A positive fraction of the starts therefore have square density at least $1/4$. Each resulting length-$L$ progression can occur in at most $m^2$ hosts, by the positions of its first two terms. This gives $\Omega_L(p^2)$ distinct progressions. Choose a common difference by pigeonhole and greedily keep disjoint progressions. Each choice removes at most $2L-1$ progressions of that difference.

For every selected residue keep both roots $x,p-x$ and map each root $x$ to

$$
\psi(x)=(x^2\bmod p)+3px+(3p)^2(x^3\bmod p).
$$

These letters are $B_3$ by the no-carry power-sum construction of [Ruiz and Trujillo, Theorem 1](https://arxiv.org/pdf/1302.0071#page=3). The two letters above a residue $r$ sum to $2r+3p^2+(3p)^2p$. Each progression gives $L-1$ disjoint-pair comparisons, with four orderings each, at the common shift $2d$ outside $B-B$. Thus

$$
Q(2d)\ge (2-2/L)n,\qquad n=\Theta_L(p).
$$

The span $S$ is at most $(3p)^3$ and at least $\binom{n+2}{3}/3-1$ by triple uniqueness. Translate the minimum to zero, reflect if needed to put the mean below or at $S/2$, and take a prime $P$ just above $S^{1/3}$ by Bertrand's postulate. Then $S\le P^3<24S$ for large $p$ and $n=\Theta_L(P)$. Translation and reflection preserve $Q$ by its symmetry. This rules out a fixed positive saving in $Q(t)/n$ that works across **every** positive density. It leaves open a saving at the specific density $n/P>1$ in H2.

## Disproof checks

Run `python3 -B unique-sums/tests/design.py` from the repository root. Direct enumeration passed all 766,465 unordered triples for $4\le n\le64$, including repeats. All 61 shifts saturated $2n-2$, with 30 displacement equalities. Explicit ordered quadruple enumeration cross-checked the pair histogram through $n=19$. On $\{0,1,5,12\}$ the shift six gives six rows with order counted, while the difference one gives twelve. Dropping the actual difference-set test would give the wrong bound.

| Prime | Length | Letters | Shift | Guaranteed | Observed $Q$ |
|---:|---:|---:|---:|---:|---:|
| 257 | 3 | 108 | 2 | 144 | 152 |
| 257 | 5 | 60 | 6 | 96 | 96 |
| 509 | 8 | 32 | 2 | 56 | 56 |

The square-residue search found no length-eight progression at 257. The asymptotic argument supplies no threshold at these sizes. The next question is how many different shifts can approach saturation simultaneously when $n/P$ is near one. The constructions are written proofs with finite controls, without Lean verification or a priority claim.
