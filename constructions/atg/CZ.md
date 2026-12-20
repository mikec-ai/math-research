# Three copies of the CZ tensor give maximum product 16

[All-copy upper bound](POWERS.md) · [Lean theorem](Three.lean) · [Exact enumeration](cz_check.py)

**Verification.** The Lean theorem starts with the four local maps and the original source. [Saturation.lean](Saturation.lean) proves the rank equality reduction. [Walsh.lean](Walsh.lean) excludes (4,5). [Cube.lean](Cube.lean) and [Six.lean](Six.lean) use a finite dual certificate in place of the chord argument below. The kernel checks all 6,561 assignments of the eight rows to three parts for each of two canonical sign patterns. [CZFour.lean](CZFour.lean) verifies the witness. A separate integer elimination enumerates 67,620 and 47,628 partitions with selected singleton columns. Neither calculation assumes the original maps merge basis letters.

**Theorem.** Over the rationals, using exactly three copies and one linear map on each of the four legs,

$$
\max\{rs:r,s\ge1,\ X_{r,s}\le T_{-1}^{\otimes 3}\}=16.
$$

The maximizing pair is $(4,4)$. In particular, the answer to the question after [Eto, Corollary C.6, p. 58](https://hexagonmath.org/pdf/2612.04265v1#page=58) about $(4,5)$ is **no**. We also exclude $(3,6)$, the only other way up to exchange to beat 16 under the rank bound.

Use the leg order $a,a',b,b'$ and write

$$
T_C=\sum_{x,y} C_{xy}\,e_x\otimes e_x\otimes e_y\otimes e_y,\qquad
X_{r,s}=\sum_{i=1}^r\sum_{j=1}^s
e_i\otimes e_i\otimes e_j\otimes e_j.
$$

Here $\le$ denotes exact restriction as in [Eto, Definition 2.4](https://hexagonmath.org/pdf/2612.04265v1#page=6). The maps can have arbitrary rational entries. By [Eto, Definition 7.2 and Example 7.3](https://hexagonmath.org/pdf/2612.04265v1#page=31), complementing every bit on all four legs identifies $T_{-1}^{\otimes 3}$ with $T_H$ for

$$
H_{xy}=(-1)^{x\cdot y},\qquad x,y\in\mathbb F_2^3.
$$

This Walsh matrix is symmetric and $HH^\top=8I$. The binary field indexes the letters. All tensor coefficients are rational.

## Equality in the rank bound forces disjoint supports

For an invertible $N\times N$ matrix $C$, [Eto, Proposition C.3](https://hexagonmath.org/pdf/2612.04265v1#page=57) gives $r+s\le N+1$. We show that **at equality** every restriction implies the existence of vectors $p_1,\ldots,p_r$ and $q_1,\ldots,q_s$ in $\mathbb Q^N$ satisfying

$$
p_i^\top Cq_j=1\quad\text{for all }i,j, \tag{1}
$$

with disjoint supports within each family. Unused input letters are allowed.

Indeed the four maps give matrices $P_x$ and $R_y$ of rank at most one by taking the outer product of the two image vectors on each repeated letter. Write $P,R$ for the matrices whose columns are their vectorizations. The restriction implies

$$
P C R^\top=\operatorname{vec}(I_r)\operatorname{vec}(I_s)^\top.
$$

Sylvester's inequality gives $\operatorname{rank}P+\operatorname{rank}R\le N+1$. The span of the $P_x$ contains $I_r$, so any basis selected from them has at least $r$ elements. Likewise $\operatorname{rank}R\ge s$. At equality the two ranks are exactly $r,s$.

Select a basis $u_i v_i^\top$ of the first span from the generators. Express $I_r$ in this basis. All coefficients are nonzero by rank, so absorb them into the $u_i$. With $U,V$ the matrices of these columns, $UV^\top=I_r$. Thus conjugation by $U^{-1}$ takes this rescaled basis to the diagonal matrix units. Every $U^{-1}P_x U$ is diagonal of rank at most one, hence its diagonal entries $p_i(x)$ have at most one nonzero value for each $x$. The same argument gives $q_j(y)$ for the second span. Both identities are fixed by conjugation, which proves (1).

Conversely (1) with disjoint supports gives a restriction for **any** $r,s$ by [Eto, Lemma C.2](https://hexagonmath.org/pdf/2612.04265v1#page=56). Send $e_x$ on the first two legs to $e_i$ and $p_i(x)e_i$ when $x$ belongs to the support of $p_i$. Use the analogous maps for $q_j$ on the last two legs. Send unused letters to zero.

## Why (4,5) fails for every order-eight Hadamard matrix

More generally, let $H$ be a sign matrix with $HH^\top=NI$ and $N\ge8$. Put $h=N/2$. We exclude $(h,h+1)$ for $T_H$.

Suppose (1) holds. At least two of the $h+1$ column vectors $q_j$ are supported on single letters. Multiply rows of $H$ by signs so that the first such column is all ones, absorbing those signs into the $p_i$. Rescale the two vector families reciprocally so that the corresponding singleton has weight one. The second singleton column of $H$ is a sign vector $z$ whose two signs each occur $h$ times by orthogonality. For a common nonzero scalar $\alpha$, every $p_i$ satisfies

$$
\sum_x p_i(x)=1,\qquad \sum_x z_xp_i(x)=\alpha.
$$

If $\alpha\ne\pm1$, every $p_i$ must hit both halves of $z$, with respective sums $(1+\alpha)/2$ and $(1-\alpha)/2$. Disjointness forces exactly one letter per half per vector. Consequently $\sum_i p_i=(\mathbf1+\alpha z)/2$. This is orthogonal to every remaining column of $H$. For any remaining $q_j$ this gives zero in place of $\sum_i p_i^\top Hq_j=h$.

If $\alpha=\pm1$, every $p_i$ uses exactly one letter in the half with $z_x=\alpha$, with weight one. Its weights on the other half sum to zero. At most $h/2$ vectors can use that half since each such vector needs at least two letters there. At least two $p_i$ are therefore singletons of weight one. The corresponding rows of $H$ agree at exactly $h$ columns. Every $q_j$ must hit an agreeing column, since otherwise its pairings with the two rows would be negatives of each other. This contradicts the existence of $h+1$ disjoint supports.

## Why (3,6) fails for the eight-letter Walsh matrix

Six disjoint nonempty supports on eight letters force at least four singleton $q_j$. Use the four corresponding frequencies. Translating them all by $y_0$ multiplies row $x$ of the Walsh matrix by $(-1)^{x\cdot y_0}$, a sign we can absorb into each $p_i(x)$. We can therefore include frequency zero and normalize each $p_i$ to have total weight one. At each of the four frequencies $y$ the three values $\sum_x p_i(x)(-1)^{x\cdot y}$ are equal and nonzero by (1).

If the four frequencies form a plane, Fourier inversion on that two-dimensional subspace shows that all three vectors have the same total on each coset of its annihilator. Indeed the four values are the Walsh transform of the four coset totals. Some total is nonzero, yet each coset contains only two letters.

Otherwise the three nonzero frequencies form a basis. Use their three dot products with $x$ as the new binary coordinates. Regard these coordinates as rational numbers when taking weighted sums. The three vectors now have the same affine moment

$$
m=\sum_{x\in\{0,1\}^3}p_i(x)x,
\qquad m_k\ne\tfrac12\quad(k=1,2,3),
$$

since the value at basis frequency $k$ is $1-2m_k$. We will show this is impossible even for signed weights.

### A common vertex

Suppose first that one support is a singleton. Flip coordinates to move that vertex to zero, so $m=0$. Each remaining support needs at least three vertices since any two distinct nonzero cube vertices are linearly independent. At least one support is a triple since only seven vertices remain.

At each coordinate of the triple there are zero or two ones. A single one would have a nonzero weight, and three ones would have total weight one. The three distinct patterns with two ones cannot all occur, since that would make all three pair sums of the weights zero. Thus either a coordinate vanishes throughout the triple or two coordinates are identical throughout it. Together with zero the triple exhausts the four vertices in that plane. On all remaining vertices either $x_k=1$ or $x_k+x_l=1$ for a fixed choice of coordinates. Their affine moment cannot be zero.

### A common point on a chord

Otherwise the smallest support has size two. By flipping coordinates write it as $\{0,v\}$, so $m=cv$ for $c\ne0,1,1/2$. A second pair with this moment would have both vertices zero outside the support of $v$. In every coordinate of $v$ equal to one it must put the bit one on the endpoint of weight $c$. Because $c\ne1/2$ this is the same endpoint throughout, reproducing the first pair. Thus the remaining two supports are triples.

Write $c=A/B$ in lowest terms with $B>0$. The weights of both triples have denominators dividing $B$. Indeed any three distinct cube vertices project to three distinct vertices of a coordinate square. Choose one coordinate splitting the triple and another separating the two vertices tied in the first coordinate. The equations for total weight and those two moments have determinant $\pm1$.

Some prime divides $A$ or $B-A$. Otherwise both integers would be $\pm1$, forcing $B=2$ and $c=1/2$. Such a prime does not divide $B$. Reduce the **affine moment equations** modulo that prime. The first pair becomes a singleton and the common moment becomes a vertex. Flip coordinates if necessary to make this vertex zero.

Both other triples still have three nonzero weights, since distinct nonzero cube vertices remain pairwise linearly independent over every field. As above, each coordinate of each triple has zero or two ones. Hence the bitwise XOR of each triple is zero. The XOR of all seven nonzero cube vertices is also zero, so the one remaining vertex would be zero. This contradiction rules out $(3,6)$.

## Construction at (4,4)

Number the binary words by $x_1+2x_2+4x_3$, and let $e_k$ denote the coordinate vectors indexed by $0,\ldots,7$. Take

$$
\begin{aligned}
(p_1,p_2,p_3,p_4)
&=\bigl(e_0,\ e_1,\ e_2+2e_4-2e_6,\ e_3+(e_5-e_7)/2\bigr),\\
(q_1,q_2,q_3,q_4)
&=\bigl(e_0,\ e_4,\ e_2+(e_7-e_1)/3,\ e_6+3(e_3-e_5)\bigr).
\end{aligned}
$$

The supports in each family partition the eight letters. The rows $p_i^\top H$ form the matrix

$$
\begin{pmatrix}
1&1&1&1&1&1&1&1\\
1&-1&1&-1&1&-1&1&-1\\
1&1&3&3&1&1&-5&-5\\
1&-1&0&0&1&-1&-2&2
\end{pmatrix}.
$$

Multiplying it by each $q_j$ gives the all-ones column. The converse to (1) supplies the four maps.

Finally, $r+s\le9$. If $r+s\le8$, the product is at most 16 with equality only at $(4,4)$. On the line $r+s=9$ the products up to exchange are $8,14,18,20$. The two larger ones have been excluded, including their transposes by symmetry of $H$. This proves the theorem.

**Scope.** The argument concerns exact four-leg restrictions without auxiliary tensors. It leaves degenerations, assisted restrictions and the asymptotic extraction rate in [Eto §7.6](https://hexagonmath.org/pdf/2612.04265v1#page=36) separate. The general Hadamard obstruction above excludes only the balanced pair on the rank-bound line.
