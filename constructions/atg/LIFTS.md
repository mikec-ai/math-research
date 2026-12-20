# Integral lifts of all powers of two edge pairings

**Theorem.** Let $m\ge2$, $n\ge1$, $d>1$ and $Q=m^n$. Form $W_m^{\otimes n}$ and group the copies into four legs of size $Q$. Allow an arbitrary rational $Q\times Q$ matrix on each leg, including singular matrices. Also allow rational points of the Zariski closure of the four-leg orbit. An integral output congruent to $X_Q$ modulo $d$ exists **if and only if $m=d=2$**. In the positive case permutations suffice.

[Lean classification](Classification.lean) · [Search and replay](CERTIFICATES.md) · [Original one-copy note](ORBIT.md)

This strengthens the algebraic obstruction sought in [Eto, Remark C.16](https://hexagonmath.org/pdf/2612.04265v1#page=62). The binary witness for one copy and modulus two is [Eto, Remark 7.14](https://hexagonmath.org/pdf/2612.04265v1#page=36). The new assertion quantifies over coupled maps on all copies. It is a statement about full-size lifts. The auxiliary theorem below gives a sharp smaller-output case. General asymptotic rates and the price equality in Problem 7.13 remain open.

**Replay.** Run `bash constructions/atg/check-lifts.sh` with Git, Bash and elan. An optional built Mathlib 4.19 path avoids fetching dependencies. The [recorded checks](verification.txt) include the independent direct proof, the auxiliary result and the polynomial proof.

## Coordinates and the limitation of ordinary rank

Use the leg order $a,a',b,b'$ and matrix rows $(a,b)$, columns $(a',b')$. Then $X_Q$ is the identity. In a single copy the matrix for $W_m$ is

$$
K_{(a,b),(c,e)}=[a=b][c=e]+[a=e][c=b].
$$

It is the sum of a swap and the outer product of the vector $\sum_i e_i\otimes e_i$ with itself. The outer product acts by $m$ on this vector and by zero on its orthogonal complement. The swap fixes the vector, so $K$ is invertible. The other adjacent flattening is the same up to relabeling. The two remaining facts are that each one-leg flattening has full rank and the opposite-pair flattening of the target has rank one. Thus no ordinary flattening rank decreases in the direction needed to **exclude** the transformation. This comparison persists under powers.

## A direct contraction proof when the alphabet has at least three letters

Suppose first that actual maps $A,B,C,D$ give such an output $U$, in leg order. Then the first map must be invertible, since the crossed flattening reduces to the identity modulo a prime $p\mid d$. Choose a rational covector pulling back through $A$ to the basis covector of the all-zero word. Rescale it to a primitive integral vector $z$. Some $z_i$ is nonzero modulo $p$. Contract the first leg with $z$ and the second with $e_i^*$. On the output this gives $z_i I_Q$ modulo $p$ and has rank $Q$.

Before the last two maps, the same contraction uses the all-zero word up to scale on the first leg and **an arbitrary word covector** on the second. The matrix entry at $x,y$ vanishes whenever some position has $x_j\ne0$ and $y_j\ne0$. In particular, the constant-one and constant-two rows are both supported on the all-zero column. In fact, simply looking at the **first** position confines the support to $m^{n-1}$ rows and $m^{n-1}$ columns. Split off the selected rows, then the remaining selected columns. Even after applying the last two maps the rank is at most $2m^{n-1}<m^n$. This proves the contradiction. A singular first map also admits a nonzero left kernel vector.

[FirstLetter.lean](FirstLetter.lean) checks the numerical rank bound with an arbitrary second covector. [Primitive.lean](Primitive.lean) uses it directly in `PowerSlice.primitive_obstruction`, including composite moduli. [PowerSlice.lean](PowerSlice.lean) and [PowerMaps.lean](PowerMaps.lean) give a second proof of the common singular contraction from two dependent rows.

The key choice is asymmetric. One can pull back a single product covector. Requiring a second product covector as well could destroy the nonzero pairing modulo $p$.

## Arbitrary auxiliary tensors

Let $S$ be **any** rational four-leg tensor with $r\ge1$ letters per leg. Then for $m\ge3$ and $d>1$ there is no full-size lift from $W_m\otimes S$ to $X_{mr}$, including after arbitrarily coupling the two factors within each leg. The proof above only used the first letter. Select a first input covector at one pair of letters. On either term of $W_m$, the first letter on one of the last two legs is now prescribed, allowing $r$ possible rows or $r$ possible columns. The rank is at most $2r<mr$. There is no hypothesis on the coefficients of $S$. Choosing $S$ to be the remaining copies proves the power case.

[Auxiliary.lean](Auxiliary.lean) proves the assertion for actual maps. Its general version only needs a base tensor $H$ with a letter $a$ such that $H_{ajxy}=0$ whenever $x,y\ne a$. For output pair sizes $h,v$, it suffices that $h>(m-1)r$ and $v>2r$. A nonzero first covector whose pullback vanishes outside that letter exists by dimension. The test is a common zero block in a matrix space, related to the shrunk subspaces in [Ivanyos, Qiao and Subrahmanyam](https://drops.dagstuhl.de/storage/00lipics/lipics-vol067-itcs2017/LIPIcs.ITCS.2017.55/LIPIcs.ITCS.2017.55.pdf#page=5). Here the matrix space comes from the unprescribed second contraction. A bound on individual matrix ranks alone need not survive arbitrary auxiliary tensors.

### A sharp output size and the orbit closure

For $W_m\otimes S$ and the product of an $h$-wire and a $v$-wire, the following stronger condition is necessary for **every** $1\le t\le\min(m,r)$,

$$
h\le(m-t)(r-t)\qquad\text{or}\qquad v\le2tr.
$$

If the first pullback has a kernel, use a nonzero vector in it. Otherwise the pullback has image of dimension $h$ in the $m\times r$ matrices over $\mathbb C$. The rank-at-most-$t$ locus has codimension $(m-t)(r-t)$, by parametrizing rank-$t$ matrices by two full-rank factors up to a change of basis in dimension $t$. When $h>(m-t)(r-t)$ the projective dimension theorem gives a nonzero first covector $z$ whose pullback $Z$ has rank at most $t$.

Write $E$ for its column space and $V=\mathbb C^m\otimes\mathbb C^r$. If $Y$ is any second pullback, the remaining entries before postprocessing are

$$
\sum_{a,b} S_{abcd}\big(Z_{ia}Y_{jb}+Z_{ja}Y_{ib}\big)
$$

at row $(i,c)$ and column $(j,d)$. Thus the matrix lies in $(E\otimes\mathbb C^r)\otimes V+V\otimes(E\otimes\mathbb C^r)$ and has rank at most $2tr$.

If $v>2tr$, all $h$ homogeneous forms $F_i(z)=\det(\sum_a z_a U_{ai\cdot\cdot})$ of degree $v$ vanish at one nonzero complex point. Set $s=h(v-1)+1$. For each degree-$s$ monomial $M$ choose an $i$ with $z_i^v\mid M$. Use the coefficients of $(M/z_i^v)F_i$ as row $M$ of a square matrix, with the columns in the same monomial order. The vector of monomial evaluations is a nonzero kernel vector. This determinant is an integer polynomial in the entries of $U$, hence also vanishes on the closure. At any integral lift it reduces to one modulo $d$, since $F_i\equiv z_i^v$. This argument does not require reducing a complex number modulo $d$.

**Sharp case.** For $m=3$ and $d=2$ the maximum square size $h=v$ over all choices of $S$ is exactly $2r$. Use $t=1$ for the upper bound. For equality take $S=X_r$, restrict $W_3$ to $W_2$, and apply the binary permutations. This does not say every $S$ attains the bound. [SharpAux.lean](SharpAux.lean) verifies the upper bound for every $S$ and every $d>1$ for actual maps. It also proves that taking $S=X_r$ realizes exactly the sizes $h=v\le2r$ at modulus two. The stronger projective dimension argument and the closure extension with arbitrary $S$ have a written proof and independent internal review.

## A polynomial that survives orbit closure

For a finite replica set $J$ and a list of permutations $\sigma_g$ of $J$, indexed by $g\in G$, define the matrix

$$
D_\sigma(K)_{(a,b),(c,e)}
=\sum_{g\in G}\prod_{j\in J}
 K_{(a_j,b_{\sigma_g(j)}),(c_j,e_{\sigma_g(j)})}.
$$

Here the entries of $a,b,c,e$ are whole letters, possibly words of length $n$. The auxiliary replicas $J$ have a separate role from the $n$ copies in the theorem.

Each summand is a power of $K$ conjugated by a permutation of just the second set of replica factors. Such permutations commute with identical local maps across the replicas. Therefore replacing $K$ by $(A\otimes B)K(C\otimes D)$ has the effect

$$
D_\sigma(K)\longmapsto
(A^{\otimes J}\otimes B^{\otimes J})D_\sigma(K)
(C^{\otimes J}\otimes D^{\otimes J}).
$$

Transposes on the right are absorbed into $C,D$. Thus vanishing of $\det D_\sigma$ survives all local maps. It also survives orbit closure because it is a polynomial equation in the entries. [Detector.lean](Detector.lean) proves the transformation rule. [Closure.lean](Closure.lean) constructs the polynomial and proves evaluation and closure preservation.

If $U$ is integral and $U\equiv I\bmod d$ then $D_\sigma(U)\equiv |G| I\bmod d$. If this integer matrix is singular, take a nonzero primitive integral vector in its kernel. It follows that $d$ divides $|G|$ times every coordinate, hence $d\mid |G|$. [Divisor.lean](Divisor.lean) uses the equivalent argument of canceling the greatest common divisor before reduction. Keeping prime powers matters at modulus four. No rational local map is reduced modulo $d$.

### A reusable test involving just two columns

Suppose for some distinct letters $p,q$ and one fixed $z$ that

$$
K(e_p\otimes e_z)=u\otimes v_p,\qquad
K(e_q\otimes e_z)=u\otimes v_q .
$$

For $J=\mathbb Z/\ell$ take all $\ell$ cyclic shifts, $\ell>1$. In the second input use the constant word $z$. In the first input use a word with one $p$ and all other letters $q$. Its image under the sum has first factor $u^{\otimes\ell}$, and the second factor sums all cyclic positions of $v_p$ among the $v_q$. Moving $p$ to another position gives an identical column. Hence $d$ must divide both 2 and 3, an impossibility. This is [Detector.no_common_lift](Limits.lean). For $m\ge3$ take constant input words $p=0^n,q=1^n,z=2^n$. Each letter differs from $z$ at every coordinate, so only the swap contributes. This proves the large-alphabet statement on the closure.

### Binary alphabet

Two summands on three replicas suffice. For the calculation, apply the relabeling of Remark 7.14, then complement both $b$-letters. This gives a locally equivalent matrix $H=I+2E$, where $E$ exchanges $01$ and $10$ and kills $00,11$. Put $L=H^{\otimes3}$ and let $P$ cycle the three $b$ factors. We use the matrix $L+PLP^{-1}$.

On the six words with exactly one excitation, $L$ acts as $I+2M$ and $PLP^{-1}$ as $I+2N$, for two permutation matrices $M,N$. They join each $a_i$ to $b_i$ and to the cyclic successor of $b_i$, respectively. These are the alternating matchings of a six-cycle. In cyclic order the vector $(1,-1,0,1,-1,0)$ is an eigenvector of $M+N$ with eigenvalue $-1$. Thus the sum $2(I+M+N)$ kills it. For any $n$, use that vector in one copy and the all-zero word in the others. Both operators fix the padding, so the same kernel persists after regrouping copies.

[Cycle.lean](Cycle.lean) checks the corresponding four-column dependence directly in the original coordinates and proves the padding step for every power. The divisibility test gives $d\mid2$. Conversely complementing the second and fourth legs of each binary copy gives $X_2+2e_{0101}+2e_{1010}$ per copy. Taking products gives the required lift. [BinaryLift.lean](BinaryLift.lean) verifies the permutations and reduction.

## When coupling copies changes the answer

The [weighted pairing argument](WEIGHTED.md) treats all three pairings at once for alphabets of size at least three. Its binary example admits a rational lift modulo four with two copies but none with one. See [Single.lean](Single.lean) for the combined theorem. The distinction between rational maps and the orbit closure matters there.

## Consequences and scope of review

For every $m\ge2$ the exact output $X_Q$ is impossible, even in the orbit closure, since it would also be a lift modulo three. The polynomial obstruction to this exact output extends to characteristic-zero fields by the displayed identities, so it also excludes a nonzero exact conversion up to scalar by separate complex linear maps. The formal theorem works over the rationals. Neither the proof nor the searches establish an asymptotic rate gap.

The [formal theorem](Classification.lean) combines [the two negative cases](Limits.lean) and the binary witness. An independent Codex reader compared the definitions to Eto’s statements, including the placement of the transpose, the four grouped legs, and the quantifiers. Priority and external review remain open.


**Provenance.** Two investigations independently found the primitive pullback argument. The supplied handoff singled out the first-letter count and proposed the arbitrary auxiliary tensor. Subsequent checks generalized the zero block, derived the rectangular bound and tested for sharpness. The polynomial replica argument was developed separately. Internal review and Lean verification do not establish priority.
