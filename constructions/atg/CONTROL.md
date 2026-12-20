# One repeated diagonal suffices

**Result.** Consider the square with $a,a'$ at $(\pm1,0)$ and $b,b'$ at $(0,\pm1)$. Let $r,s\ge1$ and $M_i\in{\rm GL}_s(\mathbb Q)$ for every $1\le i\le r$. With the matrix row index at $b$, set

$$
U=\sum_{i=1}^r e_i\otimes e_i\otimes M_i.
$$

Every preflat satisfies $F(U)=2\log r+2\log s$. In particular this proves [Eto's Problem 7.13](https://hexagonmath.org/pdf/2612.04265v1#page=35) **for inputs supported on equality along one diagonal**. There $r=s=q$ and the integral blocks are identities modulo two, hence invertible over the rationals. Either diagonal can play this role. The blocks need neither commute nor have a common eigenbasis.

## Moving the endpoints

We use the [preflat rules](SQUARE.md#setting) and the [free copying operation](SQUARE.md#reproduction-and-extension-by-copying). Moving one leg of dimension $r$ through distance $d$ increases the price by at most $d\log r$. Attach a wire between its old and new positions and contract at the old position. This is also [Eto §7.2, T4](https://hexagonmath.org/pdf/2612.04265v1#page=32). Moving all four legs from the origin gives the required upper bound.

For $t>0$ move the two horizontal endpoints outward to $(-(1+t),y_b)$ and $(1+t,y_b)$, matching the left and right positions respectively. Leave both vertical endpoints fixed. The total cost is at most $2\sqrt{t^2+1}\log r$. The new horizontal segment passes through $b$. Copy its repeated label $i$ to $b$ at zero price, retaining the vertical coefficients. There apply the single rational linear map

$$
e_i\otimes v\longmapsto M_i^{-1}v .
$$

Every block becomes an identity. The result consists of two independent wires of lengths $2(t+1)$ and $2$. Consequently

$$
2(t+1)\log r+2\log s\le F(U)+2\sqrt{t^2+1}\log r.
$$

Since $2(\sqrt{t^2+1}-t)\le1/t$, letting $t$ grow proves equality at the original square. This argument uses no continuity of $F$, translation invariance, homogeneity, sum law or modularity. [Reach.lean](Reach.lean) proves the scalar implication, with the two price inequalities as hypotheses.

**Extension.** Write a general tensor in blocks $M_{ij}$ on $b,b'$. Suppose each $M_{ii}$ is invertible and the directed graph of nonzero off-diagonal blocks $i\to j$ has no directed cycle. A topological numbering $h$ makes the local weight total $-h(i)+h(j)$ nonnegative, vanishing exactly on the diagonal blocks. Apply the zero-level filter from the copying proof. The resulting tensor already costs the upper bound. In particular this handles arbitrary upper triangular blocks with invertible diagonal. The hypothesis may also be checked after rational local changes of basis.

## A test for genuinely different inputs

Write $K$ for the invertible matrix with row $(a,b)$ and column $(a',b')$, acting on $A\otimes B$ of dimensions $r,s$. Call it controlled on $A$ when it has the form above. Here is an obstruction to converting one crossing into another by a degeneration at the four original sites in the same dimensions. It also explains why the theorem stops at the smallest binary example.

On two copies let $P_A,P_B$ exchange their respective factors. For $m\ge1$ put

$$
S_A(K)=\operatorname{Tr}_{B^{\otimes2}}
  ((K^{-1})^{\otimes2}P_BK^{\otimes2}P_B),\qquad
V_m^A(K)=\operatorname{Tr}(P_AS_A(K)^m).
$$

Define the other orientation by interchanging $A,B$. A local change replaces $K$ by $(L_A\otimes L_B)K(R_A\otimes R_B)$. The doubled local matrices commute with each swap. The left changes cancel, the partial trace eliminates conjugation by $R_B^{\otimes2}$ and $S_A$ is conjugated by $R_A^{\otimes2}$. Thus $V_m^A$ is invariant. Its entries involve only powers of $\det K$ in the denominator, so equality persists at any invertible limit of same-format local degenerations. Invertibility of the limit forces the generic leg maps to be invertible. The invariant multiplies under tensor products after regrouping factors. The full swap commutes with $K^{\otimes2}$, so cyclicity of trace gives $V_1^A=\operatorname{Tr}P_A$ with the identity on both $B$ factors included, namely $rs^2$.

For a crossing controlled on $A$, the matrix $S_A$ is diagonal on $(i,j)$, with entries $\operatorname{tr}(R_{ij})\operatorname{tr}(R_{ji})$ where $R_{ij}=M_i^{-1}M_j$. Only $(i,i)$ contributes after the swap. Hence $V_m^A=rs^{2m}$. In the other orientation $S_B=\sum_{i,j}R_{ij}\otimes R_{ji}$ by expanding the joint matrix. In particular

$$
V_2^B=\sum_{i,j,k,l}\operatorname{tr}(R_{ij}R_{kl}R_{ij}^{-1}R_{kl}^{-1}).
$$

### A three-letter example

Take $M_0=5I_3$. Obtain $M_1,M_2$ by replacing, respectively, the first two and last two principal coordinates of $5I_3$ by the block $\left(\begin{smallmatrix}3&-4\\4&3\end{smallmatrix}\right)$. All blocks reduce to the identity modulo two. Each $M_i/5$ is orthogonal, so every commutator above has trace at most three, with equality only at the identity. The two rotations $R_{01}$ and $R_{02}$ do not commute. Thus $V_2^B<243$. A full paired tensor $T_C$ is controlled on both sides and has $V_2^B=243$. The example cannot degenerate to such a tensor in the original format. Yet the moving-endpoint argument gives its full price $4\log 3$.

### The binary obstruction

For the [binary witness](ORBIT.md), $K$ is $I_4$ with both opposite corner entries changed to $2$. Direct expansion gives $S_A=(4I+16P_A)/9$ and likewise in the other orientation. [crossing.py](crossing.py) verifies the matrices by exact rational arithmetic and independently checks the preceding three-letter computation. The symmetric and alternating subspaces have dimensions three and one. Thus

$$
V_m^A(W'_2)=3(20/9)^m-(-4/3)^m,\qquad V_2^A=352/27.
$$

For $m\ge2$, dividing by $4^m$ gives a positive number at most $3(5/9)^2+(1/3)^2<2$. This excludes a full-format degeneration of **any positive power** to an invertible controlled crossing on either side. It extends the single-copy obstruction to paired tensors in [Eto, Remark C.14](https://hexagonmath.org/pdf/2612.04265v1#page=62).

Even adjoining an invertible crossing $C$ as a tensor factor and returning it intact as a tensor factor on the same four ordered legs cannot enable that transformation. Some $V_m^A(C)$ for $m\ge2$ is nonzero. Indeed $P_A$ commutes with $S_A$ by conjugation with the full swap under the partial trace. On the two swap eigenspaces the traces of powers are sums of powers of eigenvalues with multiplicity. If all signed sums vanished from $m=2$ onward, a Vandermonde system on the distinct nonzero eigenvalues would make each signed multiplicity zero. That contradicts $V_1^A(C)>0$. Use such an $m$ to cancel the catalyst's invariant, and likewise for the other orientation.

This excludes specific reductions. It gives no lower price for $W'_2$ and leaves open approaches with additional sites, singular auxiliary tensors or asymptotic dimension loss. In particular **the full Problem 7.13 is still open in this work**.
