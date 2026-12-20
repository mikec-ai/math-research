# An upper bound for every number of CZ copies from three onward

**Theorem.** Let $n\ge3$ and $N=2^n$. For exact rational restrictions on the four original legs,

$$
X_{r,s}\le T_{-1}^{\otimes n}\quad\Longrightarrow\quad
rs\le N^2/4=4^{n-1}.
$$

This removes the whole region between $N^2/4$ and the product bound from $r+s\le N+1$ in [Eto C.3](https://hexagonmath.org/pdf/2612.04265v1#page=57). For three copies [the bound is attained](CZ.md). For two copies $(2,3)$ is possible, as witnessed on the normalized Walsh matrix by row vectors $e_0,e_1+e_2-e_3$ and column vectors $e_0,e_1,e_2$. No optimality claim is made for $n\ge4$. The loss of two bits in the product upper bound is constant, so dividing by $n$ gives no strict asymptotic rate gap.

## What a large product would force

Use the notation and [reduction at equality](CZ.md#equality-in-the-rank-bound-forces-disjoint-supports) proved for arbitrary invertible matrices. The normalized sign matrix is $H_{xy}=(-1)^{x\cdot y}$ on $\mathbb F_2^n$. By symmetry take $r\le s$. If $rs>N^2/4$, the rank bound forces

$$
r=N/2-k,\qquad s=N/2+1+k,\qquad k(k+1)<N/2.
$$

Thus there are two families of nonzero vectors with disjoint supports within each family and $p_i^\top H q_j=1$ for all $i,j$. The [balanced obstruction](CZ.md#why-45-fails-for-every-order-eight-hadamard-matrix) handles $k=0$. The three-copy result handles $N=8$. Hence take $N\ge16$, $k\ge1$.

There are at least $2s-N=2k+2$ singleton column supports. Pick exactly $t=2k+2$ of their letters, called $S$. Translate one frequency to zero, absorbing the corresponding row signs into the $p_i$. Scale the two vector families reciprocally to make the weight at that singleton one. Write

$$
v_x=(H_{xy})_{y\in S},\qquad \sum_x p_i(x)v_x=u\quad\text{for every }i.
$$

The first coordinate of $v_x$ and of $u$ is one. Every coordinate of $u$ is nonzero since it is the reciprocal of the weight of its singleton column. Each particular signature $v$ occurs at most $N/t$ times. Indeed if $D=H_{:,S}$ then $\|Dv\|^2=N\|v\|^2=Nt$ while each occurrence contributes $t^2$.

At most one $p_i$ can be a singleton. Two singletons would both have weight one. Each of the $s>N/2$ disjoint column supports would need to meet the $N/2$ letters where their two rows agree.

## Counting short representations

Call a support of size two a pair. Its weights are $a,1-a$ with $a\notin\{0,1\}$. At each coordinate the two signs agree and give $\pm1$, or disagree and give $\pm(2a-1)$.

* If some $|u_j|\ne1$, no singleton is possible. Every pair uses the same unordered pair of signatures. On coordinates of absolute value one, both signs are fixed by $u$. On the others, the two opposite signs are determined by $u$ after choosing the sign of $2a-1$, and changing that choice merely exchanges the pair. At least $3r-N=N/2-3k$ pairs are needed, since every other support uses at least three letters. Consequently $N-6k\le2N/t$.
* If every $|u_j|=1$, every singleton and every letter of a pair has signature $u$. For $l\le1$ singletons and $b$ pairs, counting letters gives $2l+b\ge3r-N$. Thus $N-6k-3\le l+2b\le N/t$.

In both cases substitution of $t$ gives $N\le6(k+1)$. Combined with $2k(k+1)<N$ this forces $k<3$. The only possible power of two at least 16 is now $N=16$ with $k=2$, so $(r,s)=(6,11)$.

## The exceptional count

The six frequencies $S$ contain no affine plane of four points. Otherwise translate that plane to a subspace. Fourier inversion on the plane forces the six disjoint rows to give equal totals in each coset of its annihilator, after absorbing the translation signs. Some total is nonzero, but each coset has only four letters.

It follows that $S$ spans $\mathbb F_2^4$, since it contains zero and any six points in a three-dimensional binary affine space contain a plane. Indeed, among their fifteen unordered pairs two have the same nonzero difference, giving four distinct points. Therefore all sixteen signatures are distinct.

If some $|u_j|\ne1$, at least two pairs are needed, impossible since the same two signatures would be reused. Thus all $|u_j|=1$, no pair is possible, and the only support sizes are $1,3,3,3,3,3$. Multiply each chosen column by its sign on the singleton row, so the common vector becomes all ones. This preserves distinctness of signatures and orthogonality.

In each triple the three nonzero weights sum to one. At every coordinate the negative signs must have total weight zero. Hence the negative set is empty or a pair. At least two different pairs occur, since one pair alone would give two identical signatures. The resulting two zero pair sums force weights $1,1,-1$ in some order.

Write $p_0$ for the singleton and put $v=p_0+\frac13\sum_{i=1}^5p_i$. By disjointness $\|v\|^2=8/3$. Its pairing with each of the six chosen columns is $8/3$. These columns exhaust Parseval's identity,

$$
6(8/3)^2=16\|v\|^2=\|H^\top v\|^2.
$$

All remaining columns are orthogonal to $v$. A seventh $q_j$ is supported there and must pair to $8/3$, a contradiction. This completes the proof.

## Verification boundary

[Saturation.lean](Saturation.lean) proves the general reduction and [Three.lean](Three.lean) handles $n=3$. The counting and Parseval arguments for larger $n$ above have a second internal mathematical review, without an end-to-end formalization. The proof is for exact restrictions without extra tensors. It makes no claim about the assisted comparison in [Eto §7.6](https://hexagonmath.org/pdf/2612.04265v1#page=36).
