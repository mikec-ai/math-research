# The price of a fixed total degree in the plane

**Theorem.** Let $S$ be a finite nonempty set in the Euclidean plane. At each site take the rational basis $e_0,\ldots,e_{d-1}$, where $d\ge 1$. Define

$$
T_d(S)=\sum_{\sum_{a\in S} i_a=d-1}\ \bigotimes_{a\in S} e_{i_a},
\qquad 0\le i_a<d .
$$

For every preflat $F$ in [Eto, Definition 3.2](https://hexagonmath.org/pdf/2612.04265v1#page=9),

$$
\boxed{F(T_d(S))=w(S)\log d.}
$$

Here $w$ is half the perimeter of the convex hull, with the length of a segment and zero for a point. Logs are natural. For $d=2$ on three sites the tensor is $W=e_{100}+e_{010}+e_{001}$. Its price on a unit equilateral triangle is $\tfrac32\log 2$. This answers the question about $W$ in [Eto, Remark 3.13](https://hexagonmath.org/pdf/2612.04265v1#page=15), including for flats. The statement requires an extension to a preflat on the entire plane. It does not assert uniqueness for an isolated spectral point calibrated only at those three sites.

**Prior work.** Justin Bronder gives the three-site evaluations for $W$ and truncated multiplication $S_d$ in a simultaneous adelic comparison system under the hypotheses of [Theorem 2.3, pp. 4–5](https://hexagonmath.org/pdf/2612.03652v1#page=4). The binary joining operation below comes from his equation (4), up to interchanging the two signs. His proof uses translated parallelograms for $W$ and invokes the [Gaussian cut formula for abelian codes, Theorem A.1](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf#page=92) in the general alphabet argument. Here a polynomial factorization gives a join for every $d$, and extending the convex hull replaces translation of a fixed configuration. The proof uses only the preflat laws and their consequences. This is a research note for review, with no priority claim.

## Price rules

We use monotonicity under rational local maps with nonzero output, additivity on products of nonzero tensors, grouping at coincident sites, and Euclidean wire normalization. One-letter factors let us take products on the union of site sets. By [Eto, Theorem 3.4](https://hexagonmath.org/pdf/2612.04265v1#page=9) a shared label $\Delta_I(q)=\sum_{j=0}^{q-1}\bigotimes_{i\in I}e_j$ costs $w(I)\log q$. In particular, a wire costs its length times $\log q$. We need two consequences of interpolation.

**Extreme degrees.** Assign integer weights to local letters and add them on a word. Keeping the terms of minimum or maximum total weight cannot raise the price. Indeed, after shifting and possibly negating weights, keep total zero in a range $[0,D]$. To keep any level $j$, use a shared label indexing $D+1$ distinct nonzero rationals $t$. Multiply locally by $t$ to the assigned power and at one site by a coefficient from the inverse Vandermonde matrix. Summing out the label multiplies a term of weight $a$ by $[a=j]$. For level zero in $N$ copies, total zero requires zero in every copy. The overhead is at most $w(I)\log(ND+1)$ on the participating sites $I$. Divide by $N$ and take the limit. See [Eto, Lemma A.2](https://hexagonmath.org/pdf/2612.04265v1#page=43).

**Copying to a third site.** Suppose two distinct sites $b,c$ already carry the same $q$-letter $h$ on the support, alongside any other registers. Adding a copy at a third site $z$ raises the price by at most

$$
\bigl(w(\{b,c,z\})-|b-c|\bigr)\log q. \tag{1}
$$

For clarity, apply the construction of [OpenAI, Proposition 5.2](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf#page=23) and [Eto, Lemma A.3](https://hexagonmath.org/pdf/2612.04265v1#page=43) with all other registers untouched. Write $a=q-1$ and adjoin independent all-ones vectors on letters $u,v,g$ from $0$ to $a$ at $b,c,z$. Select level $2a$ of the local weights $a-h+u,a-v,g$ at cost at most $w(\{b,c,z\})\log(4q-3)$. On the selected terms $g-h+u-v=0$. The new local weights $-h^2+2hu,-2hv,g^2$ sum to $(g-h)^2$. Keeping zero gives $g=h$ and $u=v$, hence the copied tensor times an independent $q$-wire from $b$ to $c$. Subtract the wire price. Apply this inequality to powers, with each word encoded as a single letter of alphabet size $q^N$, and divide by $N$ to obtain (1). The first limit for the extreme-degree rule is taken at each fixed alphabet size.

## First bounds

Put $k=d-1$ and write $P(S)=F(T_d(S))$. The case $d=1$ is immediate. For $d\ge2$,

$$
\operatorname{diam}(S)\log d\ \le P(S)\le w(S)\log d. \tag{2}
$$

For the lower bound fix every letter except a farthest pair to zero. The remaining matrix is the reversed identity. At one site the price is zero. For the upper bound choose $d$ distinct rational nodes $t$ and weights $\lambda_t$ with $\sum_t\lambda_t t^j=[j=k]$ for $0\le j\le k$. From $\Delta_S(d)$ produce the sum over $t$ of $\lambda_t\bigotimes_{a\in S}(\sum_{j=0}^k t^j e_j)$ by local maps. All degrees below $k$ vanish. The lowest degree gives $T_d(S)$. In particular (2) is exact on every collinear set.

## Joining one vertex

Let $b,c\in A$ be distinct, $z\notin A$, $B=\{b,c,z\}$ and $V=A\cup\{z\}$. We claim

$$
P(A)+P(B)\ \ge\ P(V)+|b-c|\log d. \tag{3}
$$

The goal is to turn the product of the two input tensors into the tensor on the union while recovering a shared label. We first specify the coefficients in a finite extension of $\mathbb Q$, then implement the price comparison over $\mathbb Q$.

### The two local maps

Take a primitive $d$th root of unity $\zeta$ and $K=\mathbb Q(\zeta)$. Work in $K[u,v]/(u^d,v^d)$. Write

$$
h_s=\prod_{j=0}^{s-1}(u-\zeta^jv),\qquad
g_t=\prod_{j=d-t}^{d-1}(u-\zeta^jv),\qquad 0\le s,t\le k.
$$

Empty products equal one. Denote an output letter $i$ at site $a$ by the formal monomial $x_a^i$, and write $L_a(u)=\sum_{i=0}^k x_a^i u^i$. At $b,c$ the output includes a second letter denoted by a power of $y_b,y_c$. The maps at $b,c$ take input letters $(p,q)$ from $A,B$, respectively.

$$
\begin{aligned}
b:\quad e_p\otimes e_q&\longmapsto [u^pv^q]\ L_b(u)\sum_{s=0}^k y_b^s h_s,\\
c:\quad e_p\otimes e_q&\longmapsto [u^pv^q]\ L_c(u)\sum_{t=0}^k y_c^t g_t .
\end{aligned}
$$

All other sites keep their letters. Since $T_d(A)$ and $T_d(B)$ fix the two input totals, the product after these maps is

$$
[u^kv^k]\ \left(\prod_{a\in A}L_a(u)\right)L_z(v)
  \sum_{s,t=0}^k y_b^s y_c^t h_s g_t .
$$

If $s+t>k$, the two products cover all factors of $u^d-v^d$, so $h_sg_t=0$ in the quotient. For $s+t=k$ they omit just the factor at index $s$. Polynomial multiplication before passage to the quotient gives

$$
h_sg_{k-s}=\sum_{j=0}^k\zeta^{sj}u^{k-j}v^j.
$$

Keep maximum total $y$-degree $k$ and reverse the $y_c$ letter. The two extra letters now agree on $s$. For every word of total $x$-degree $k$ with letter $\ell$ at $z$, its coefficient in sector $s$ is $\zeta^{s(k-\ell)}$. Indeed $j=k-\ell$, and the letters at $A$ sum to $j$. All other words vanish. The only correction needed depends on $s$ and $\ell$ at $z$.

### Rational implementation on powers

No preflat on $K$ is assumed. We adapt the field-basis argument in [OpenAI, proof of Lemma 2.3, pp. 10–11](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf#page=11), retaining the coordinates until the phase is removed. Fix a rational basis $\eta_1,\ldots,\eta_m$ of $K$. For $N$ copies expand the two powered local matrices as $\sum_i\eta_i B_i$ and $\sum_j\eta_j C_j$ with rational matrices $B_i,C_j$. The dimension $m=[K:\mathbb Q]$ is fixed as $N$ grows.

Supply $\Delta_B(m^2)$ with letter $(i,j)$. At $b,c$ apply $B_i,C_j$ respectively, discarding the tag there. At $z$ replace the tag by the coordinate vector of $\eta_i\eta_j$ in the chosen basis. By linearity the extra register at $z$ stores the coordinates of each coefficient of the powered output, including all cancellations. Its support outside that register is exactly the support over $K$.

Keep total $y$-degree $Nk$ by the extreme-degree rule. This forces degree $k$ in each copy. After reversal at $c$, copy the common word $\mathbf s$ to $z$ using (1) with $q=d^N$. At $z$, conditional on $\mathbf s$ and the letter word $\boldsymbol\ell$, multiply the coordinate register by

$$
\zeta^{-\sum_{\nu=1}^N s_\nu(k-\ell_\nu)} .
$$

Multiplication in $K$ by a fixed element is a rational linear map in the chosen basis. The register now always represents $1$. Erase it by a rational functional taking $1$ to $1$. The result is $T_d(V)^{\otimes N}\otimes\Delta_B(d^N)$. Consequently

$$
N P(V)+Nw(B)\log d
\le N(P(A)+P(B))+w(B)\log(m^2)
   +N\bigl(w(B)-|b-c|\bigr)\log d .
$$

Divide by $N$ and take the limit to prove (3). The construction charges for the copy at $z$ even when $z$ lies outside the segment $bc$.

## Extending the hull

Write $\delta(S)=w(S)\log d-P(S)\ge0$. Suppose adding $z$ replaces the hull edge $bc$ by $bz,zc$ and otherwise preserves the boundary, allowing adjacent straight segments to merge. Then

$$
w(V)-w(A)=\tfrac12\bigl(|b-z|+|z-c|-|b-c|\bigr)=w(B)-|b-c|.
$$

By (2) and (3), $\delta(A)\le\delta(V)$. Thus it suffices to enlarge the original set to hulls with $w-\operatorname{diam}$ arbitrarily small. All old sites remain in the tensor, including those that cease to be vertices.

**Reducing the number of vertices.** In a convex polygon with $r\ge5$ extreme vertices, the sum of the exterior turning angles at the ends of an edge averages $4\pi/r<\pi$ over the edges. Choose an edge $bc$ where the sum is less than $\pi$. Delete the supporting half-plane constraint for this edge. The remaining outward normals still have successive angular gaps strictly less than $\pi$ and hence positively span the plane. Their intersection of half-planes is bounded. Each remaining edge survives because its original segment is still present. In particular the two edges neighboring $bc$ now meet at a new vertex $z$ on their prolongations. The enlarged polygon is the hull after adding $z$, with one fewer extreme vertex. Its added boundary lengths are exactly as above.

For $r=4$ the same step works unless all neighboring sums equal $\pi$. In that event opposite sides are parallel. We are left with a triangle or a parallelogram.

**Triangle.** Write the vertices as $A,B,C$, let $u=(B-A)/|B-A|$, and add $E=A-tu$ and $G=B+tu$ in that order, $t>0$. The replaced edges are $AC$ and $BC$. The final hull is the triangle $EGC$. We have

$$
2\bigl(w(EGC)-|E-G|\bigr)
=|tu+C-A|+|tu+B-C|-2t-|B-A|\longrightarrow 0 .
$$

Here $w(EGC)$ denotes the width of the three vertices. The limit follows by rationalizing $|tu+x|-t\to u\cdot x$ for fixed $x$.

**Parallelogram.** With the same base $AB$, write the opposite vertices as $D=A+v$ and $C=B+v$. Add the same $E,G$ using edges $AD,BC$. The new hull $EGCD$ satisfies

$$
2\bigl(w(EGCD)-|E-G|\bigr)=|tu+v|+|tu-v|-2t\longrightarrow0 .
$$

In both cases (2) bounds the original deficit by these vanishing width excesses times $\log d$. This proves the theorem without translation invariance, the sum law, homogeneity or continuity.

## Consequences

**Repeated sites.** The same price holds with any positive number of legs at each site, imposing total degree $k$ over *all* legs. After grouping the legs at $a$, send $e_j$ to the sum of all basis words there with local total $j$. These images have disjoint supports and admit a rational left inverse, for instance by retaining only $(j,0,\ldots,0)$. This gives restrictions in both directions. In particular it covers the three-leg truncated multiplication tensor $S_d$ of Bronder and arbitrary positive multiplicities of its sites.

**Every rational $2\times2\times2$ tensor.** Put the three legs at $a,b,c$, allowing ties. Zero has price zero. A nonzero tensor of flattening rank one on some leg is a vector times a matrix $M$ on the other two. Its price is their distance times $\log\operatorname{rank} M$. If every one-leg flattening has rank two, its price is $w(\{a,b,c\})\log 2$.

To prove the last case, first observe that a restriction between rational tensors using local maps over a fixed finite extension of $\mathbb Q$ still gives a price inequality. On $N$ copies expand each powered map in a rational basis of the extension, as in the proof of (3). Supply a shared label for the tuple of basis indices, of size at most the extension degree raised to the number of legs. Apply the corresponding rational maps and multiply at one leg by the rational projection of the product of the selected basis elements under a linear functional taking $1$ to $1$. Summing out the labels gives the desired rational output on $N$ copies. Divide by $N$ to remove the fixed cost. In particular invertible local equivalence over a finite extension preserves price.

Take the two independent matrix slices on the first leg. Their span contains an invertible rational matrix. Otherwise both slices have rank one, and writing them as $uv^\top,xy^\top$ shows that either $u,x$ or $v,y$ are dependent, since otherwise their sum is invertible. This would force a one-leg rank of one. By rational basis changes take the slices to be $I,M$ with $M$ nonscalar. If $M$ has distinct eigenvalues, diagonalize over a field of degree at most two. The pencil spans the diagonal matrices there, giving the shared binary label by a first-leg basis change. For a double eigenvalue, subtract the scalar part and conjugate to get the slices $I,E_{01}$, indexing rows and columns from zero. Swapping the two columns yields slices $E_{01}+E_{10},E_{00}$, exactly $W$. The theorem and the shared-label law give the same value in both cases.

## Scope

The geometric step is planar. In particular the argument gives no price formula on a noncoplanar tetrahedron. The copying estimate requires an actual common letter on the support. The field calculation produces this letter only after degree selection, and the tag used for the rational implementation is paid for explicitly. Equality of these prices alone does not give an exact conversion between the excitation tensor and a shared label at the original sites. The proof is mathematical and has no end-to-end formal verification here. [Join.lean](Join.lean) checks the product identities, bivariate coefficients and power correction. [excitation.py](excitation.py) checks the rational tags, including a deliberately incorrect suffix as a negative control, for small alphabets.
