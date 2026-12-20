# What changes when a corner of the square vanishes?

**Deleting one of the four coefficients from a fully supported two-by-two matrix strictly lowers its square price for every preflat.** A seven-rectangle certificate gives an upper bound below four bits. A packing argument gives a common lower bound. [The exact bounds](#bounds-for-the-missing-corner) and [the independent agent review](REVIEW.md) explain what is proved and what has been checked.

We first recover [Eto, Theorem 7.8](https://hexagonmath.org/pdf/2612.04265v1#page=33) and evaluate two explicit preflats on the missing-corner example in §7.5. The exact value for flats remains unresolved here. **Problem 7.13 remains open in this study.** It requires odd entries on the paired support and even entries everywhere else. Our example lacks one required odd entry.

**Follow-up.** [Conditional copying](BARRIER.md) now gives a stronger common lower bound and a limitation of rectangle covers. The original bounds and their proofs below remain valid. [Line averages](LINES.md) have a sharp attainable range. [One repeated diagonal](CONTROL.md) covers a genuine subclass of Problem 7.13. The [algebraic orbit proof](ORBIT.md) answers a separate question in Remark C.16.

## Setting

Use natural logs except for numerical values marked in bits. Put the four sites at ±(1,0), ±(0,1), in that order. For a nonzero rational matrix C with active row and column sets I and J, define

$$
T_C = \sum_{i,j} c_{ij}\ e_i\otimes e_i\otimes e_j\otimes e_j.
$$

Delete any unused letters by local maps, reversible on this tensor. Write r, c, e for the numbers of active rows, active columns and nonzero entries. Write d and f for the two lists of positive degrees. An active degree counts nonzero entries, irrespective of their signs.

Following [Eto, Definitions 3.1–3.2](https://hexagonmath.org/pdf/2612.04265v1#page=8), a **preflat** assigns a number F to rational tensors with their indices placed in the plane. It gives zero to zero, is nonincreasing under local linear restrictions with nonzero output, adds on nonzero tensor products, respects grouping of indices at coincident sites, and values a binary identity between two sites at their distance times log 2. A **flat** also obeys the sum and constant-placement laws. We use three elementary consequences.

* A wire of size q has value distance times log q. Sandwich its powers between two neighboring powers of a binary wire. One-letter extensions and invertible changes at a site preserve value by restriction in both directions and grouping. Nonzero tensors on one site cost zero.
* A shared q-label at the endpoints of a segment and at an interior site has the same value as the endpoint wire. One can erase the interior label. Conversely two wires through the interior site produce it by retaining equal labels there. The lengths add.
* A shared q-label at all four square sites costs $w\log q$ with $w=2\sqrt 2$, by [Eto, Theorem 3.4](https://hexagonmath.org/pdf/2612.04265v1#page=9). The rectangle arguments below use this noncollinear mean-width result. Only the last upper bound also needs the sum law.

## Reproduction and extension by copying

**Claim.** On the paired support above, for every preflat, if D is nonzero and its support is contained in that of C, then $F(T_D)\le F(T_C)$. Thus equal supports give equal values. In particular every full rectangular support gives $2\log r+2\log c$, recovering the stated square theorem for r = c.

Here are the details so that the support condition can be audited. The construction comes from [OpenAI, Proposition 5.2](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf#page=23) and [Eto, Appendix A and §7.3](https://hexagonmath.org/pdf/2612.04265v1#page=43). We spell out the preflat argument with arbitrary spectator indices.

1. A sum of integer weights, one weight per local basis letter at chosen sites, has range in [0,D] on the support. To keep terms of total weight j, supply a shared label of size D+1 at those sites. Label its values by distinct nonzero rationals t. At each site multiply by t to its local power, adding a scalar at one site from the inverse Vandermonde matrix. Erase the label. The resulting coefficient multiplier is the indicator of total j. For the zero level one can remove the cost entirely when the weights sum to a nonnegative integer on the support. In the kth tensor power, total zero requires zero in every copy. The overhead grows only as O(log(kD+1)), using a fixed tree of wires for the shared label. Divide by k and take the limit. All outputs used here are nonzero.
2. Suppose a tensor already repeats a letter h in {0,…,q−1} at opposite endpoints. Adjoin freely varying u,v at those endpoints and g at the centre, all with the same alphabet. These independent all-ones factors cost zero. Put n=q−1. The local weights $n-h+u,n-v,g$ have total in [0,4n]. Extract level 2n, so $g-h+u-v=0$. The cost is at most $2\log(4q-3)$ by the three-site observation above.
3. On these terms the local weights $-h^2+2hu,-2hv,g^2$ sum to $(g-h)^2$. Keep level zero for free. Exactly g=h and u=v remain. The output is the tensor with h copied to the centre, times a free-standing endpoint wire of size q. Subtract its value $2\log q$. The residual cost is at most $2\log4$. The zero-level limit above is taken first at each fixed alphabet size. Apply the whole operation to the kth power with alphabet size $q^k$ and divide by k. Copying costs zero. Erasure gives equality. No other labels were touched.
4. Copy both diagonal labels to the centre in succession. There, multiply by $d_{ij}/c_{ij}$ on entries present in C, using zero elsewhere, then erase the centre. This yields exactly $T_D$. When the support is full, compare in both directions with the all-ones matrix, whose tensor is two independent wires. The multiplier cannot create a nonzero entry where C vanishes.

## A pair of preflats that separate a sparse support

Let $u=(\cos\theta,\sin\theta)$ with $0\le\theta<2\pi$. For an offset t, project each site onto u. Use the measure $d\theta\,dt/4$ on the full circle times the real line. Set both functionals to zero on the zero tensor.

* **Cr** integrates the log rank of the matrix unfolding across the cut at t. This is the Crofton preflat from [Eto, Appendix B.3](https://hexagonmath.org/pdf/2612.04265v1#page=51).
* **B** uses cuts at t and t+1. Group all legs into parties L, M, R according to the intervals $(-\infty,t)$, $[t,t+1)$ and $[t+1,\infty)$, with a trivial factor for an empty party. Integrate the log of the quantum spectral point with singleton weights (1/2, 0, 1/2) on those parties. Extend coefficients to the complex numbers. This fixed-width version was motivated by the three-party grouping in Eto's Appendix B.3.

For B we use [Christandl, Vrana and Zuiddam, Definitions 3.15–3.16, Theorem 3.30 and Corollary 3.31](https://arxiv.org/pdf/1709.07851v3#page=27). We apply this theorem after grouping. Zero singleton weights are allowed. CVZ use base two, so we multiply their logarithmic value by log 2 in nats. For nonzero tensors the resulting E is the supremum of the average of the L and R marginal entropies under invertible local maps, with the vector normalized after applying the maps. Its exponential is additive on direct sums, multiplicative on products and monotone under restriction. The following argument needs no arithmetic preprint or conjecture for the two witnesses.

**Why these are preflats.** Each of finitely many groupings is measurable. When the sites lie in a disk of radius D about the origin, both integrands vanish outside $[-D-1,D]$ in offset. A nonzero scalar with no legs has value zero. Local maps are still local within the grouped parties. Identifying legs at a point before or after grouping gives equivalent tensors, including unused coordinates in the formal push operation. Those factors are independent all-ones vectors. Adjoining such a vector or selecting one of its coordinates gives restrictions in both directions, including for an empty fibre. Additivity of log rank or E on products gives the product law after integration. For a wire, E is the mean of the two individual cut log ranks. Indeed each outer marginal contributes log q if the wire exits that party, and zero otherwise. The integral of either cut indicator in t is the absolute projected length, and the integral of the absolute cosine over the circle is four. This proves the wire law. B uses a fixed unit of length. No sum law or homogeneity is assumed of these witnesses.

### Evaluation

For a positive list d put

$$
G(d)=\log\frac{\sqrt{|d|\sum_i d_i}}{\sum_i\sqrt{d_i}},\qquad
K=1+\sqrt 2-\sqrt 3-\pi/6.
$$

Then on the square

$$
\begin{aligned}
\mathrm{Cr}(T_C)&=2(\sqrt2-1)\log(rc)+(4-2\sqrt2)\log e,\\
\mathrm{Cr}(T_C)-B(T_C)&=2K\bigl(G(d)+G(f)\bigr).
\end{aligned}
$$

We give the calculation.

For one direction write $s=\max(|u_x|,|u_y|)$ and $b=\min(|u_x|,|u_y|)$. Suppose the row label is outermost. The projected sites occur in order row, column, column, row at $-s,-b,b,s$. Ignore the finitely many ties. The three interior intervals have lengths $s-b,2b,s-b$. Their cut ranks are r,e,r. The middle matrix is diagonal up to permutation, and the outer rows have disjoint supports. On the other four octants use c in place of r. Integrating gives the first formula.

For the second formula express Cr as the integral of the **mean** of the log ranks at t and t+1 by translation in t. If either cut is exterior or both cuts are in the same interval, E equals this mean by bipartite rank. If they are in opposite outer intervals, both outer parties see the same row label. Their entropy is at most log r each, achieved by scaling each row to equal squared norm. The opposite outer leg kills off-diagonal terms of either marginal.

The remaining case has one cut in an outer interval and one in the middle interval. Up to reversing the parties, the grouped tensor is

$$
\sum_{ij\in\operatorname{supp}C}c_{ij}\ |i\rangle_L\ |j\rangle_M\ |i,j\rangle_R.
$$

Each fixed row is a rank-$d_i$ wire between M and R with a fixed L factor. The whole tensor is a restriction of their direct sum by forgetting row tags. At L keep row i, at M send $(i,j)$ to j and at R keep $(i,j)$. Thus $\exp E\le\sum_i\sqrt{d_i}$. For equality, use an invertible diagonal map at R with entries $\sqrt{p_i/d_i}/c_{ij}$ on the active coordinates and one elsewhere. This gives squared amplitudes $p_i/d_i$ with $p_i=\sqrt{d_i}/\sum_j\sqrt{d_j}$. Both outer marginals are diagonal, with distributions $(p_i)$ and $(p_i/d_i)_{ij}$. Their mean entropy is $H(p)+\frac12\sum_i p_i\log d_i=\log\sum_i\sqrt{d_i}$. The loss is exactly G(d).

For the left and middle intervals, t must lie in the intersection of $[-s,-b]$ and $[-b-1,b-1]$. Its length is $\min(s-b,s+b-1)$ because $s-b\le1$ and $s+b\ge1$. The right pair contributes the same length. In the first octant the two terms switch at $\sin\theta=1/2$. Hence each mixed length integrates to

$$
K=\int_0^{\pi/6}(\cos\theta+\sin\theta-1)\,d\theta+
\int_{\pi/6}^{\pi/4}(\cos\theta-\sin\theta)\,d\theta>0.
$$

Four octants per axis, two mixed intervals and the factor 1/4 give the claimed coefficient. Using the first integrand throughout would overcount the available offsets. The numerical replay rejected that earlier expression. [Angular.lean](Angular.lean) checks the intersection length, an exact counterexample to the old expression, the integral of that length and positivity of K.

**Consequences.** Cauchy–Schwarz makes both G terms nonnegative. These two witnesses agree exactly when the two degree lists are each constant on their active labels. Agreement need not imply full support. For instance a perfect matching is regular on both sides.

For $T_0$ take the matrix with rows (0,1), (1,1). Both lists are (1,2), and

$$
\mathrm{Cr}(T_0)-B(T_0)=4K\log\frac{\sqrt6}{1+\sqrt2}>0.
$$

Dividing by log 2 gives respective values **3.5137533236 and 3.5004796493 bits**. Every convex combination also satisfies the preflat laws. This gives an interval of attainable values, without asserting that the endpoints are extremal.

## What the two witnesses cannot establish

**Prior construction.** [Eto, Appendix B.3, pp. 51–53](https://hexagonmath.org/pdf/2612.04265v1#page=52) already combines these same three-party quantum weights with ranks. In fact the preflat $F_{\rm rot}$ defined there already separates this example from Cr. In Eto's gap formula on p. 53, replace the two offsets by t and 2t and integrate the loss only over positive t. On each octant a mixed pair occurs when $b/2<t<\min(b,s/2)$. Its length is $\min(b,s-b)/2$. Integrating from 0 to $\pi/4$ with the switch at $\arctan(1/2)$ gives

$$
\mathrm{Cr}(T_C)-F_{\rm rot}(T_C)=
\tfrac12(1+\sqrt2-\sqrt5)\bigl(G(d)+G(f)\bigr).
$$

Thus Eto's construction gives about **3.5100251022 bits** at the missing corner. The fixed-width rule used here is a variation. It is translation invariant by changing the offset variable. It fails homogeneity because shrinking the square by a factor less than 1/2 makes it impossible for both parallel cuts to be interior. B then coincides with Cr, which scales linearly.

**Neither Cr nor B is a flat.** Place three points on a line at 0, a, 2a with $0<a<1/2$. Take the direct sum of a binary wire between the first two points and one between the last two points. Each summand has a one-letter leg at the remaining point. Both adjacent cuts along the line have rank three on the direct sum, since each sees a rank-two block and a rank-one block. Thus Cr assigns $2a\log 3$, and B agrees because the diameter is below one. Each summand costs $a\log 2$ and the shared binary label costs $2a\log 2$. In the common direct-sum format the summands are zero-padded without changing their prices. The sum law would require $2a\log 3\le 3a\log 2$, contradicting $9>8$.

**Genuine inputs to Problem 7.13.** [Eto, Remark C.15](https://hexagonmath.org/pdf/2612.04265v1#page=62) already explains the limitation of the cone generated by these measurements. Here is a direct check. Let U be integral with q letters per site and reduce modulo two to the tensor of two independent diagonal wires. For each grouping by two parallel thresholds:

* If two adjacent vertices are in the same party, unfold U with this pair against the other pair. Modulo two the matrix is a permutation, hence it is invertible over the rationals. An invertible map on the adjacent pair alone sends this unfolding to that of the two wires. It is local within the party, even if that party contains other vertices.
* Otherwise, outside a zero-measure set of directions, the order is outer, inner, inner, outer. Consecutive grouping forces the middle pair to form M and the outer vertices to form L and R. Fix the two middle coordinates to the same letter. The resulting L–R matrix reduces to the identity modulo two, so it has rank q. This restriction forces E to be at least $\log q$, and the two outer dimensions give the reverse inequality.

For a single cut the first case always applies. Consequently **both witnesses give exactly** $4\log q$ on every admissible U. A counterexample to Problem 7.13 cannot come from tuning the cut spacing in this family. The missing-corner matrix violates its parity hypothesis.

## Bounds for the missing corner

Write $h(p)=-p\log_2 p-(1-p)\log_2(1-p)$ and $w=2\sqrt2$. The review gives the following bounds on $F(T_0)/\log 2$. The decimals below are rounded. The exact expressions define the bounds.

| Class | Lower bound | Upper bound |
|---|---:|---:|
| All preflats | 3.1747827451 | 3.9801329368 |
| Flats | 3.1747827451 | 3.7477398755 |

Exchange 0 and 1 on all four legs so the forbidden entry is (1,1). The nth power represents pairs of disjoint subsets X,Y of an n-element set, with X repeated at the horizontal endpoints and Y repeated at the vertical endpoints. All allowed coefficients are one.

### Seven rectangles give a preflat upper bound

For n=3, write subsets as three-bit masks, numbered from 0 to 7. Take the first three rectangles in the table together with their transposes, then the final symmetric rectangle once.

| Row masks | Column masks | Also take transpose |
|---|---|---|
| 1, 3 | 0, 4 | yes |
| 2, 6 | 0, 1 | yes |
| 4, 5 | 0, 2 | yes |
| 0, 7 | 0, 7 | no |

They cover all 27 disjoint pairs once each, with one extra cell (7,7). [Seven.lean](Seven.lean) checks all 64 multiplicities and the strict cost comparison.

Start with one shared seven-valued label at the four sites times two independent binary diagonal wires. At each horizontal endpoint map the rectangle tag and its wire bit to the corresponding row mask. At each vertical endpoint use the tag and its wire bit for the column mask. These are local linear maps on basis elements. The result has exactly the listed multiplicities. Now remove (7,7) by the earlier support comparison. This last step is a price inequality using the auxiliary centre and amplification. It need not be an exact four-site restriction. Thus

$$
\frac{F(T_0)}{\log 2}\le\frac{w\log_2 7+4}{3}<4.
$$

For strictness, $7^{16}<2^{45}$ and $45^2<8\cdot16^2$. This uses no sum law.

### Packing disjoint blocks gives a preflat lower bound

Take $n=8m$ for positive m. Restrict attention to rows and columns of size $3m$. Write $N=\binom{8m}{3m}$, $M=\binom{4m}{3m}$ and $L=\lfloor N/(4M)\rfloor$. Since $M=4\binom{4m-1}{m-1}$ and $N/M\ge2^{3m}$, both $M/2$ and L are positive integers.

We select L rectangles, each with $M/2$ fresh rows and $M/2$ fresh columns. Before any step at most $LM/2\le N/8$ rows and as many columns have been used. A uniformly random half-set A offers the M rows contained in A and the M columns contained in its complement. Each fixed letter on either side has probability M/N of being offered by symmetry. At most $M/4$ offers in total are used in expectation. Some A therefore offers at least $M/2$ unused letters on each side. No independence between the two sides is required.

Keep just these blocks by the support comparison, deleting cross-block entries. Row and column sets are disjoint across blocks on their respective sides. Relabel each retained letter by its block and its index within that block. This gives the product of a shared L-label and two independent wires of size $M/2$. Hence

$$
n F(T_0)/\log 2\ge w\log_2 L+4\log_2(M/2).
$$

By Stirling's formula, the normalized log sizes of N and M tend to $h(3/8)$ and $h(3/4)/2$. Rounding L changes its logarithm by a bounded term. We conclude

$$
F(T_0)/\log 2\ge w h(3/8)+(2-\sqrt2)h(3/4).
$$

### A tighter upper bound for flats

For flats put $R=\exp(F/w)$ on nonzero tensors and R(0)=0. By [Eto, Theorem 3.5](https://hexagonmath.org/pdf/2612.04265v1#page=10), R is additive on direct sums. Ordinary sums are their restrictions and therefore R is subadditive on ordinary sums. This step uses the extra sum law.

At level $k=|X|+|Y|$, choose random subsets A by independent fair coins. A given pair has $X\subseteq A$ and $Y\subseteq A^c$ with probability $2^{-k}$. Taking $L=(2n+1)2^k$ independent draws leaves some pair uncovered with probability at most $3^n\exp(-(2n+1))<1$. Fix a cover for each k.

Assign each pair to its first covering A, then split by $i=|X|$. Each resulting support lies in a rectangle of size

$$
\binom{|A|}{i}\binom{n-|A|}{k-i}\le\binom nk.
$$

By the support comparison its nonempty piece has R at most $\binom nk^{1/\sqrt2}$. As the assignment partitions all terms, subadditivity gives

$$
R(T_0)^n\le (n+1)(2n+1)\sum_{k=0}^n 2^k\binom nk^{1/\sqrt2}
\le (n+1)^2(2n+1)(1+2^{\sqrt2})^{n/\sqrt2}.
$$

Take nth roots. The upper bound is about 3.747740 bits and is strictly below four since $2^{\sqrt2}<2^{3/2}<3$. The two preflat examples alone imply neither endpoint of this bound for flats.

## Verification status

Three separate Codex reviewers found no counterexample to the original corrected calculation. The [review report](REVIEW.md) distinguishes their independent checks, the additional bounds derived during review, and the limits of the [Lean replay](verification.txt). The tensor and asymptotic arguments remain mathematical proofs for scrutiny. No end-to-end formal verification or literature priority is claimed.
