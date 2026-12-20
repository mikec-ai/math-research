# Why a rectangle cover cannot close the missing-corner calculation

This note tests a proposed exact formula using two complementary arguments. It proves a limitation of a proof strategy. **The exact value on flats remains undetermined.** Use the paired tensor and [support comparison](SQUARE.md#reproduction-and-extension-by-copying) throughout. All logarithms are natural.

Let $G$ be a nonempty bipartite support, $w=2\sqrt2$, $p=\sqrt2$ and $a=1/p$. For a distribution on its edges let $X,Y$ be the row and column. Define

$$
E(G)=\exp\max_{P}\big[(1-a)(H(X)+H(Y))+(2a-1)H(X,Y)\big].
$$

## Lower bound by sharing conditional information

For every preflat, $F(T_G)\ge w\log E(G)$.

First suppose the graph is biregular with $r$ rows, $c$ columns and $e$ edges. Let $f=e/c$ and $d=e/r$. We can append the row label at both column sites at a cost of at most $(w-2)\log(2f)+O(\log\log(e+2))$.

* Choose $k=\lceil\log_2 e\rceil+1$ maps from rows to $2f$ colors so each edge has a map isolating its row within that column's neighbors. A uniform random coloring fails for a fixed edge with probability at most $(f-1)/(2f)<1/2$. Take independent maps and apply the union bound.
* Supply a common map index at all four sites for $w\log k$. Copy the row with index and the column to the center. Retain the first isolating index for each edge there. Erase the center. Each edge now occurs once. The row endpoints can each append the selected color locally.
* Copy that color to both column endpoints. The price increment is at most $(w-2)\log(2f)$ by the incremental version of [Eto, Lemma A.3](https://hexagonmath.org/pdf/2612.04265v1#page=43). To see why this works with spectators, use the lemma's three filters on a letter already repeated at a finite set $I$ of sites, leaving all other indices untouched. The first filter costs at most $w(I\cup\{z\})\log(2|I|(q-1)+1)$ for $q$ letters. The next two are zero filters. They return an independent shared $q$-label at $I$ along with the new copy at $z$. Apply to powers with alphabet $q^n$ and divide by $n$. The net increment is at most $(w(I\cup\{z\})-w(I))\log q$. Telescope over the two new sites. Here $w(S)$ denotes the shared-label coefficient of a site set.
* The column and the chosen map and color determine the row. Decode it locally, then discard the map and color. Repeat with rows and columns interchanged, preserving the earlier copies.

The output is a common $e$-label. Apply to tensor powers of this biregular graph and divide by the power to remove the index and rounding costs. This gives

$$
F(T_G)\ge w\log e-(w-2)\log(fd)
=(w-2)\log(rc)+(4-w)\log e.
$$

In a general power keep only words of a fixed rational joint type on the edges, at lengths divisible by a common denominator. Coordinate permutations act transitively on each marginal type class, so this support is biregular. Its normalized log counts converge to $H(X),H(Y),H(X,Y)$. Divide by length and optimize. The lower bound follows by continuity. For the missing corner placing $1-2t$ on the edge joining the two degree-two vertices and $t$ on each other edge at $t=0.37$ already gives more than 3.410 bits. This is a lower estimate, not a proposed exact value.

## Test the best conceivable rectangle cover

For a flat, a cover of $G^{\otimes n}$ by arbitrary rectangles $S\times T$, including rectangles that overshoot, gives

$$
\exp(nF(T_G)/w)\ \le\ \sum_{S\times T}(|S||T|)^a.
$$

Assign each edge to one rectangle and mask out all other cells of that rectangle. Use the flat sum law. Can this upper bound converge after taking $n$th roots to the lower expression $E(G)$?

For the missing corner the answer is **no**. Relabel so the forbidden entry is $(1,1)$. Put

$$
W=\begin{pmatrix}1/2&1\\1&0\end{pmatrix},\qquad \gamma=(7/6)^{1/3}.
$$

Its operator norm from $\ell^{3/2}$ to $\ell^3$ is at most $\gamma$. By positivity and scaling it suffices to test $(1,x^2)$ with $x\ge0$ and take the limiting case of a zero first coordinate. After cubing this is

$$
P(x)=24[(7/6)(1+x^3)^2-(1/2+x^2)^3-1]
=4x^6-36x^4+56x^3-18x^2+1\ge0.
$$

[The replay](cover_dual.py) verifies positive coefficients after clearing denominators in the three substitutions $x=t/(2+2t),(1+3t)/(2+2t),(3+2t)/2$ for $t\ge0$. These cover the half-line up to endpoints, handled by continuity.

The tensor power norm is at most $\gamma^n$. Indeed apply one factor in the second coordinate, exchange $\ell^3$ of $\ell^{3/2}$ for the bounding $\ell^{3/2}$ of $\ell^3$ by Minkowski, and apply the other factor in the first coordinate. Iterate. Hölder thus bounds the weight of any rectangle under $(W/\gamma)^{\otimes n}$ by $(|S||T|)^{2/3}\le (|S||T|)^a$. All weight is on required entries. Every cover, even fractional, must therefore cost at least $(5/(2\gamma))^n$.

But $E(G)\le2(3/2)^{\sqrt2-1}<5/(2\gamma)$. The first inequality uses the three individual entropy caps. For the second, cube after dividing by two and use $3(\sqrt2-1)<5/4$ and $32\cdot375^4>243\cdot224^4$. Thus **even an optimal cover at every power leaves a strict gap to this entropy expression**. This does not rule out an exact answer from different lower and upper arguments. It also does not assert that either expression extends to a flat.
