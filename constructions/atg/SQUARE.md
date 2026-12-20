# What changes when a corner of the square vanishes?

We recover [Eto, Theorem 7.8](https://hexagonmath.org/pdf/2612.04265v1#page=33) from a copying rule. We then give two explicit preflats with different values at the missing-corner tensor in §7.5. For the smaller class of flats we prove a strict upper bound. **We do not compute the exact value for flats or resolve Problem 7.13.** That problem requires an odd entry at every diagonal pair and allows other entries. Our example lacks one required entry.

This is a working mathematical argument for review. It makes no priority claim. The [formal and numerical checks](README.md#checks) cover specified parts.

## Setting

Use natural logs except for numerical values marked in bits. Put the four sites at ±(1,0), ±(0,1), in that order. For a nonzero rational matrix C with active row and column sets I and J, define

$$
T_C = \sum_{i,j} c_{ij}\ e_i\otimes e_i\otimes e_j\otimes e_j.
$$

Delete any unused letters by local maps, reversible on this tensor. Write r, c, e for the numbers of active rows, active columns and nonzero entries. Write d and f for the two lists of positive degrees. An active degree counts nonzero entries, irrespective of their signs.

Following [Eto, Definitions 3.1–3.2](https://hexagonmath.org/pdf/2612.04265v1#page=8), a **preflat** assigns a number F to rational tensors with their indices placed in the plane. It gives zero to zero, is nonincreasing under local linear restrictions with nonzero output, adds on nonzero tensor products, respects grouping of indices at coincident sites, and values a binary identity between two sites at their distance times log 2. A **flat** also obeys the sum and constant-placement laws. We use three elementary consequences.

* A wire of size q has value distance times log q. Sandwich its powers between two neighboring powers of a binary wire. One-letter extensions and invertible changes at a site preserve value by restriction in both directions and grouping. Nonzero tensors on one site cost zero.
* A shared q-label at the endpoints of a segment and at an interior site has the same value as the endpoint wire. One can erase the interior label. Conversely two wires through the interior site produce it by retaining equal labels there. The lengths add.
* A shared q-label at all four square sites costs $w\log q$ with $w=2\sqrt 2$, by [Eto, Theorem 3.4](https://hexagonmath.org/pdf/2612.04265v1#page=9). Only the bound for flats below needs this noncollinear mean-width result and the sum law.

## Reproduction and extension by copying

**Claim.** On the paired support above, for every preflat, if D is nonzero and its support is contained in that of C, then $F(T_D)\le F(T_C)$. Thus equal supports give equal values. In particular every full rectangular support gives $2\log r+2\log c$, recovering the stated square theorem for r = c.

Here are the details so that the support condition can be audited. The construction comes from [OpenAI, Proposition 5.2](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf#page=23) and [Eto, Appendix A and §7.3](https://hexagonmath.org/pdf/2612.04265v1#page=43). We spell out the preflat argument with arbitrary spectator indices.

1. A sum of integer weights, one weight per local basis letter at chosen sites, has range in [0,D] on the support. To keep terms of total weight j, supply a shared label of size D+1 at those sites. Label its values by distinct nonzero rationals t. At each site multiply by t to its local power, adding a scalar at one site from the inverse Vandermonde matrix. Erase the label. The resulting coefficient multiplier is the indicator of total j. For the zero level one can remove the cost entirely when the weights sum to a nonnegative integer on the support. In the kth tensor power, total zero requires zero in every copy. The overhead grows only as O(log(kD+1)), using a fixed tree of wires for the shared label. Divide by k and take the limit. All outputs used here are nonzero.
2. Suppose a tensor already repeats a letter h in {0,…,q−1} at opposite endpoints. Adjoin freely varying u,v at those endpoints and g at the centre, all with the same alphabet. These independent all-ones factors cost zero. Put n=q−1. The local weights $n-h+u,n-v,g$ have total in [0,4n]. Extract level 2n, so $g-h+u-v=0$. The cost is at most $2\log(4q-3)$ by the three-site observation above.
3. On these terms the local weights $-h^2+2hu,-2hv,g^2$ sum to $(g-h)^2$. Keep level zero for free. Exactly g=h and u=v remain. The output is the tensor with h copied to the centre, times a free-standing endpoint wire of size q. Subtract its value $2\log q$. The residual cost is at most $2\log4$. Apply the whole operation to the kth power with alphabet size $q^k$ and divide by k. Copying costs zero. Erasure gives equality. No other labels were touched.
4. Copy both diagonal labels to the centre in succession. There, multiply by $d_{ij}/c_{ij}$ on entries present in C, using zero elsewhere, then erase the centre. This yields exactly $T_D$. When the support is full, compare in both directions with the all-ones matrix, whose tensor is two independent wires. A zero cannot be turned into a missing entry by this multiplier.

## A pair of preflats that separate a sparse support

Let $u=(\cos\theta,\sin\theta)$ with $0\le\theta<2\pi$. For an offset t, project each site onto u. Use the measure $d\theta\,dt/4$ on the full circle times the real line. Set both functionals to zero on the zero tensor.

* **Cr** integrates the log rank of the matrix unfolding across the cut at t. This is the Crofton preflat from [Eto, Appendix B.3](https://hexagonmath.org/pdf/2612.04265v1#page=52).
* **B** uses cuts at t and t+1. Group all legs on the left, in the middle and on the right into parties L, M, R, with a trivial factor for an empty party. Integrate the log of the quantum spectral point with singleton weights (1/2, 0, 1/2) on those parties. Extend coefficients to the complex numbers. This fixed-width version was motivated by the three-party grouping in Eto's Appendix B.3.

For B we use [Christandl, Vrana and Zuiddam, Definitions 3.15–3.16, Theorem 3.30 and Corollary 3.31](https://arxiv.org/pdf/1709.07851). Its log value E in nats is the supremum of the average of the L and R marginal entropies under invertible local maps, with the vector normalized after applying the maps. Its exponential is additive on direct sums, multiplicative on products and monotone under restriction. The following argument needs no arithmetic preprint or conjecture for the two witnesses.

**Why these are preflats.** There are finitely many groupings and each integrand vanishes outside a bounded offset interval for a fixed placement. Local maps are still local within the grouped parties. Identifying legs at a point before or after grouping gives equivalent tensors, including harmless unused labels in the formal push operation. Additivity of log rank or E on products gives the product law after integration. For a wire, E is the mean of the two individual cut log ranks. Indeed each outer marginal contributes log q if the wire exits that party, and zero otherwise. The integral of either cut indicator in t is the absolute projected length, and the integral of the absolute cosine over the circle is four. This proves the wire law. B uses a fixed unit of length. No sum law or homogeneity is assumed of these witnesses.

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

Each fixed row is a rank-$d_i$ wire between M and R with a fixed L factor. The whole tensor is a restriction of their direct sum by forgetting row tags. Thus $\exp E\le\sum_i\sqrt{d_i}$. For equality, scale the individual R coordinates to have squared amplitudes $p_i/d_i$ with $p_i=\sqrt{d_i}/\sum_j\sqrt{d_j}$. Both outer marginals are diagonal, with distributions $(p_i)$ and $(p_i/d_i)_{ij}$. Their mean entropy is $H(p)+\frac12\sum_i p_i\log d_i=\log\sum_i\sqrt{d_i}$. The loss is exactly G(d).

For the left and middle intervals, t must lie in the intersection of $[-s,-b]$ and $[-b-1,b-1]$. Its length is $\min(s-b,s+b-1)$ because $s-b\le1$ and $s+b\ge1$. The right pair contributes the same length. In the first octant the two terms switch at $\sin\theta=1/2$. Hence each mixed length integrates to

$$
K=\int_0^{\pi/6}(\cos\theta+\sin\theta-1)\,d\theta+
\int_{\pi/6}^{\pi/4}(\cos\theta-\sin\theta)\,d\theta>0.
$$

Four octants per axis, two mixed intervals and the factor 1/4 give the claimed coefficient. Using the first integrand throughout would overcount the available offsets. The numerical replay rejected that earlier expression.

**Consequences.** Cauchy–Schwarz makes both G terms nonnegative. These two witnesses agree exactly when the two degree lists are each constant on their active labels. Agreement need not imply full support. For instance a perfect matching is regular on both sides.

For $T_0$ take the matrix with rows (0,1), (1,1). Both lists are (1,2), and

$$
\mathrm{Cr}(T_0)-B(T_0)=4K\log\frac{\sqrt6}{1+\sqrt2}>0.
$$

Dividing by log 2 gives respective values **3.5137533236 and 3.5004796493 bits**. Every convex combination also satisfies the preflat laws. This gives an interval of attainable values, without asserting that the endpoints are extremal.

## What the extra sum law buys on this example

For every **flat** the following bounds hold in bits.

$$
2\sqrt2 \ \le\ F(T_0)/\log2\ \le\ 2\log_2(1+2^{\sqrt2}) < 4.
$$

For the lower bound use the support comparison to retain only the two off-diagonal entries. Renaming yields a common bit at all four sites. For the upper bound put $R=\exp(F/w)$ on nonzero tensors and R(0)=0. By [Eto, Theorem 3.5](https://hexagonmath.org/pdf/2612.04265v1#page=10), R is additive on direct sums. Ordinary sums are their restrictions and therefore R is subadditive on ordinary sums. This step is specific to flats.

Swap the binary labels on both axes to forbid (1,1). In the nth power, the rows and columns are subsets X,Y of [n], with $X\cap Y=\emptyset$. At level $k=|X|+|Y|$, choose random subsets A by independent fair coins. A given pair has $X\subseteq A$ and $Y\subseteq A^c$ with probability $2^{-k}$. Taking $L=(2n+1)2^k$ independent draws leaves some pair uncovered with probability at most $3^n\exp(-(2n+1))<1$. Fix a cover for each k.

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

## Review scope

The main items to check independently are the grouped-party restriction, the equality witness for mixed cuts, the conditioning on the angle, and that the rectangle argument invokes the sum law only where supplied. These derivations use published inputs as stated. No independent review or end-to-end Lean proof of the integral identities is claimed.
