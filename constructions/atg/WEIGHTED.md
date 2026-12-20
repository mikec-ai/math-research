# Which weighted pairings have integral lifts?

In the [power theorem](LIFTS.md) use the matrix order $(a,b)$ versus $(a',b')$. Let $I$ be the identity, $P$ the swap and $\Omega$ the outer product of $\sum_i e_i\otimes e_i$ with itself. These are the three possible pairings. Write

$$
K=\alpha I+\beta\Omega+\gamma P
$$

for primitive integer coefficients, meaning $\gcd(\alpha,\beta,\gamma)=1$. Any nonzero rational coefficient triple can be rescaled to this form since a scalar can be absorbed into a leg map. Fix $n\ge1$ and $d>1$. The target is the full identity modulo $d$ on $n$ copies grouped into four legs. As before, the four rational maps can couple copies arbitrarily. The positive statements below give actual rational orbits. The exclusions hold even on the Zariski closure.

| Alphabet | Criterion |
|---|---|
| $m\ge3$, any $d$ | Exactly $d\mid\beta$ and $d\mid\gamma$. |
| $m=2$, $\alpha=0$, any $d$ | Exactly $d\mid\beta+\gamma$. |
| $m=2$, any coefficients, odd $d$ | Exactly $d\mid\beta+\gamma$ and $d\mid\alpha\beta$. |

For general binary coefficients and even $d$ we give necessary conditions and an example where the answer for actual rational maps changes with the power. The table does not classify that case.

## The three-replica test

For a crossed matrix $K$, put $L=K^{\otimes3}$, with the replicas regrouped. Write $T$ for the conjugate of $L$ obtained by cycling the three second-factor slots. Put $D=T-L$. These operators transform with the same left and right multipliers under independent maps on the four legs, as in [the cyclic argument](LIFTS.md#a-polynomial-that-survives-orbit-closure). For integers $h,b$ use the polynomial test

$$
\mathcal A_{h,b}=h(D\otimes D)+3b^2(L\otimes L).
$$

Singularity is preserved under local maps and on orbit closure. At an integral lift $U$, we have $D\equiv0$ and $L\equiv I$ modulo $d$. Multiplying $\mathcal A_{h,b}$ on the left by the adjugate of $L\otimes L$ gives a singular integral matrix congruent modulo $d^2$ to

$$
3b^2\det(L\otimes L) I .
$$

A primitive integer kernel vector forces $d^2$ to divide the scalar. The determinant is a unit modulo $d$. Thus $d^2\mid3b^2$, which implies $d\mid b$, including at the prime three.

### Detecting the required singularity

Suppose there are linearly independent letters $v,w$ over $\mathbb C$ such that $K(v\otimes v)=\lambda(v\otimes v)$ and $K$ acts on $w\otimes v,v\otimes w$ by $aI+bP$, with $a,b$ integers. In three replicas use the six independent words with one $w$ and five $v$'s. Each unshifted or shifted matching contributes two vacuum pairs and one mixed pair. Split this six-dimensional space by the simultaneous rotation of the three replica labels on both sides. In an eigenspace for a primitive cube root $\omega$, there are two basis vectors, one for each side carrying $w$. Up to reversing the cyclic orientation, the restrictions are

$$
L=\lambda^2\begin{pmatrix}a&b\\b&a\end{pmatrix},\qquad
T=\lambda^2\begin{pmatrix}a&b\omega^2\\b\omega&a\end{pmatrix}.
$$

Indeed the off-diagonal move sends the marked letter to the same index in $L$ and to the next or previous index in $T$. Hence $\det L=\lambda^4(a^2-b^2)$ and $\det D=-3\lambda^4b^2$ on this space. On its alternating square each repeated operator acts by its determinant. Consequently $\mathcal A_{a^2-b^2,b}$ kills a nonzero vector. This proof uses no division by $\lambda$ or either determinant.

On $n$ grouped copies take this sector in one copy and the vacuum in the others. Both operators on the sector acquire the common multiplier $\lambda^{3(n-1)}$. Thus the same singularity holds for every positive $n$. The complex basis is used only to witness the vanishing of a polynomial with integer coefficients on the source.

### Applying the test

Let $v=e_0+i e_1$ with $i^2=-1$. All pairings here use the ordinary bilinear dot product, without conjugation.

* If $m\ge3$, take $w=e_2$. The contractions with $\Omega$ vanish since $v^\top v=v^\top w=0$. Thus $\lambda=\alpha+\gamma$, $a=\alpha$, $b=\gamma$, forcing $d\mid\gamma$. Transposing the second local matrix coordinate (interchanging legs $b,b'$) exchanges $\Omega,P$ and fixes $I$. This relabeling sends every permitted transformation to one with permuted leg maps, and likewise preserves closure. It forces $d\mid\beta$. Conversely $\alpha$ is then a unit modulo $d$. Multiply one output leg by an integer inverse of $\alpha^n$ modulo $d$.
* If $m=2$, take $w=(e_0-i e_1)/2$. Then $v^\top w=1$ and $\sum_i e_i\otimes e_i=v\otimes w+w\otimes v$. Hence $\lambda=\alpha+\gamma$, $a=\alpha+\beta$ and $b=\beta+\gamma$. This forces $d\mid\beta+\gamma$. If $\alpha=0$, this is sufficient. Indeed $\Omega-P=J\otimes J$ with $J=\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right)$. Invert both $J$ factors in each copy and rescale by an integer inverse of $\beta^n$ modulo $d$.

## A second test for binary letters

Keep $v,w,a,b,\lambda$ from the binary case. In two replicas put $L=K^{\otimes2}$ and take $T$ conjugated by exchanging the two second-factor slots. The difference of the words $(ww,vv)$ and $(vv,ww)$, in replica order, has eigenvalue $\lambda^2$ for $L$. In the shifted matching it is the alternating vector on the two mixed states, so its eigenvalue for $T$ is $a^2-b^2$. Again pad with the vacuum in remaining copies.

Thus $(a^2-b^2)L-\lambda^2 T$ is singular, including under the allowed operations. The integral scalar argument gives

$$
d\mid a^2-b^2-\lambda^2=4\alpha\beta-2b\lambda .
$$

It follows that $d\mid4\alpha\beta$. For odd $d$ this gives the second necessary condition in the table. For sufficiency fix each prime power $p^e\mid d$ separately. Since $b\equiv0$ and the coefficients are primitive, at least one of $\alpha,\beta$ is a unit at $p$. The other then vanishes modulo $p^e$. Use either a scalar inverse or the $J$ construction according to the nonzero coefficient. Combine each entry of the four local maps by the Chinese remainder theorem. Their determinants are units modulo $d$, so they are invertible over $\mathbb Q$.

## Coupling two copies changes the answer for rational maps

Let $K=I+2J\otimes J$ and $d=4$. This is the triple $(1,2,-2)$. There is no one-copy lift by rational maps, but two copies have such a lift. [Single.lean](Single.lean) and [Activation.lean](Activation.lean) verify both sides over the rationals.

For an integral output $(A\otimes B)K(C\otimes D)\equiv I\bmod 4$, the product of the four determinants has 2-adic valuation zero since $\det K=9$. Some row $a$ of $A$ has squared norm of valuation at most that of $\det A$. Scale $A$ to integers with an odd entry. If its determinant is odd, some row has mixed parities. Otherwise a row with an odd entry has squared norm of valuation at most one. Scaling back preserves the comparison. Choose such rows $a,b$ of $A,B$. Reshaping the corresponding output row gives a two-by-two determinant $2(aa^\top)(bb^\top)\det C\det D$ of valuation at most one. But a matrix unit modulo four requires valuation at least two or determinant zero.

On each grouped leg use the two basis pairs $v_s=e_{00}+s e_{11}$ and $(J\otimes I)v_s=e_{10}-s e_{01}$ for $s=\pm1$. On each pair $J\otimes I=J$ and $I\otimes J=-sJ$. On paired blocks of signs $s,t$ the two-copy matrix is $(I+2J\otimes J)(I+2stJ\otimes J)$, either $5I+4J\otimes J$ or $-3I$. Both are integral and congruent to the identity modulo four.

The one-copy obstruction requires **rational maps**. Over $\mathbb Q(i)$ local changes diagonalize $K$ to $\operatorname{diag}(-1,3,3,-1)$. Its negative is a rational integral lift in the Zariski closure. Polynomial identities on the rational invertible changes extend by density to changes over the extension.

## Verification

The general table has a written proof and internal review. [Weighted.lean](Weighted.lean) proves the integer divisibility test and the two-by-two identities (put $u=a,v=b-a$). The embedding of that block, padding, and final classification in the table are mathematical arguments. [Single.lean](Single.lean) combines the one-copy exclusion and the [two-copy witness](Activation.lean) including orbit membership. The [unweighted classification](Classification.lean) has its own end-to-end proof in Lean.
