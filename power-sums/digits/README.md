# Can a finite automaton select a dense pool for Sidon cubes?

**Result proposed for independent review.** Fix a base $b\ge2$ and a bound $s$ on the number of states. Given $\delta>0$, for all sufficiently large $N$, let $A_N\subset[1,N]$ have at least $\delta N$ elements and be selected by a deterministic finite automaton with at most $s$ states reading the base-$b$ digits. The automaton may change with $N$. Then we claim

* $A_N$ contains $\Omega(N)$ vertex-disjoint equalities $a^3+b^3=c^3+d^3$ with four distinct roots.
* $A_N$ contains $\Omega(N\log\log N)$ distinct four-root supports of such equalities. Even a family of pairs meeting them, with both endpoints of the chosen pair in the support, must have size $\Omega(N\log\log N)$.
* After deleting any $o(N)$ roots, the disjoint bound persists and the number of pairs required is still $\omega(N)$. We claim no uniform rate in this last statement.

## Two concrete rules

I enumerated the cube sums from all unordered pairs of roots through 8,192, including repeated summands. The Thue–Morse pool keeps roots with an even number of 1 bits. The Rudin–Shapiro pool keeps roots with an even number of occurrences of 11 in binary, counting overlaps.

| Pool | Roots kept | Collision supports | Vertex-disjoint supports found |
| --- | ---: | ---: | ---: |
| Thue–Morse even | 4,095 | 3,052 | 448 |
| Rudin–Shapiro even | 4,160 | 2,019 | 421 |

The last column uses a greedy packing, so each number is a lower bound on how many roots must be removed from that pool. The [full table](pools.csv) records six cutoffs. Finite counts cannot establish the growth rate. The draft proof below addresses the growth rate separately.

## Implication for the open problems

This tests the construction route for [Erdős 1206(i)](https://lefttosolve.com/p/Erdos1206.erdos_1206.parts.i) and [1206(ii)](https://lefttosolve.com/p/Erdos1206.erdos_1206.parts.ii). A dense pool with only $O(N)$ collisions would suffice for the finite question by thinning. The [simultaneous prefix argument](https://github.com/mikec-ai/math-research/blob/b57074046796c621ef015f0fc8bf0c16321d4f66/power-sums/structure/prefix.md) shows why the same estimates on all large prefixes of one pool per horizon would suffice for the infinite one. The proposed theorem rules out these strategies for fixed-size digit automata. This includes digit sum modulo a fixed integer, finite pattern tests and their Boolean combinations. Arbitrary subsets of the pool and machines with unboundedly many states remain outside the obstruction. Both questions remain open here.

## Main ingredient

The [simultaneous dilation lemma](dilations.md) is the part most in need of review. For any fixed positive-upper-density automatic set, it gives a constant fraction of the available multipliers for **every** sufficiently clustered tuple of distinct roots congruent to 1 modulo a fixed $Q$, up to height $(\log N)^\alpha$ for some $\alpha>0$. Its proof uses finite transformation groups, Kneser's theorem, changes in multiplication carries and a counting argument. The other team's [polynomial-filter proof](https://github.com/mikec-ai/math-research/blob/60f2728c0916f6ef4591e17b3373bdff9c566f89/power-sums/phase-barrier.md) supplied the idea of summing shapes with a fixed ratio of differences. We give the arithmetic here to specify exactly which uniformity the application uses.

There are finitely many machines with the given state bound. A machine with upper density less than $\delta$ eventually cannot occur. For each remaining machine apply the lemma with $r=4$ and take worst-case constants in the conclusions. Henceforth fix one such machine. Use $Q,\eta,c,\alpha$ from the lemma.

## Producing enough distinct cube collisions

Choose $v=KQ+1$ and $u=v+12Q$ for a sufficiently large fixed integer $K$. Write

$$
 F=(u^4+u^2v^2+v^4)/3,\qquad G=Q^2(u^2-v^2)/4.
$$

Both are integers, $F\equiv1$ and $G\equiv0$ modulo $Q$ by substitution. For coprime positive $i,j$ with $i\equiv j\equiv1\bmod Q$ define

$$
 A=u(Fi^2+Gj^2),\quad B=v(Fi^2-Gj^2),\quad
 x=Quv^3ij,\quad y=Qvu^3ij.
$$

Use the ordered roles $(a,b,c,d)=(A+x,B-y,A-x,B+y)$. The relation $12FG=Q^2(u^6-v^6)$ gives $a^3+b^3=c^3+d^3$ by expansion. All four entries are 1 modulo $Q$. At $i=j=1$ the entries divided by $v^5$ are $1+\lambda Q/v+O((Q/v)^2)$ with coefficients $37,23,35,25$ respectively. Thus $a>c>d>b>0$ and $a/b<1+\eta$ with room to spare. By continuity the same holds for all $i,j\in [D,(1+\theta)D)$, with fixed small $0<\theta<1$.

Distinct coprime pairs give distinct shapes up to common scaling, since the sorted tuple recovers the roles and

$$
 \frac{A/u+B/v}{A/u-B/v}=\frac{F i^2}{G j^2}.
$$

There are $\gg D^2$ such pairs in every sufficiently large dyadic shell. Indeed Möbius inversion counts those with gcd one. Divisors $m$ coprime to $Q$ contribute $\mu(m)(\theta D/(Qm)+O(1))^2$ through $m\le(1+\theta)D$, and other divisors contribute zero. The result is $(\theta D/Q)^2\prod_{p\nmid Q}(1-p^{-2})+O_Q(D\log D)$. Each height $H=a$ is $O(D^2)$. Thus each shell with $C D^2\le(\log N)^\alpha$, for a sufficiently large fixed $C$, contributes $\gg N$ distinct supports by the lemma. There are $\gg\log\log N$ shells.

**Pair multiplicity.** Every support satisfies $a-c=\lambda(d-b)$ with the same $\lambda=v^2/u^2\ne1$. Fix two distinct roots and one of at most 12 assignments to roles. If they are $a,c$ or $d,b$, the other difference is fixed, and strict monotonicity of $(t+h)^3-t^3$ for $h>0$ gives at most one completion. Otherwise the two unknowns have an affine relation with slope of absolute value $\lambda$ or $1/\lambda$. Substitution gives a cubic with nonzero leading coefficient, so at most three completions. Each pair therefore hits at most 36 of the counted supports.

**Robustness.** For one fixed shape, any root belongs to at most four dilations. Greedy selection of disjoint supports therefore keeps at least a sixteenth of the successful dilations, giving the first conclusion. For any fixed finite list of shells, deleting $o(N)$ roots kills $o(N)$ supports from that list. First fix as many shells as desired, then send $N$ to infinity. The pair bound divided by $N$ is unbounded in the sense that it eventually exceeds each prescribed constant. The argument does not require the number of shells to grow at a particular rate after deletions.

## Transfer test on squares

The same digit lemma applies to the square variant in [Erdős 773](https://lefttosolve.com/p/Erdos773.erdos_773). With $u>v$ fixed, both 1 modulo $Q$ and sufficiently close in ratio, take

$$
 (a,b,c,d)=(ui+vj,vi-uj,ui-vj,vi+uj).
$$

Then $a^2+b^2=c^2+d^2$. Take $i$ in $[D,2D)$ congruent to 1 modulo $Q$ and $j$ in $[\epsilon D,2\epsilon D)$ congruent to 0 modulo $Q$. Choose small fixed $\epsilon>0$ so $a>c>d>b>0$ and $a/b<1+\eta$. Again $\gg D^2$ coprime pairs exist by the same inversion, with height $O(D)$ and distinct ratios $j/i$ recovered from $a,c$. Any two coordinates are linearly independent forms, so a pair and its roles recover the scaled parameters uniquely. Taking one shell just below the height cutoff gives $\gg N(\log N)^\alpha$ supports and the same order lower bound for a pair cover. This tests the same restricted class of pools. It does not decide the $N^{1-o(1)}$ question for arbitrary selections.

## Verification and limits

The proof is a draft. We have no Lean verification of the general automaton lemma, asymptotic count, or transfer to either open question. No priority claim is intended. For related work on joint digits of multiples see [Johannes Schmid, *The joint distribution of the binary digits of integer multiples*](https://doi.org/10.4064/aa-43-4-391-415). The supporting calculations can be replayed with standard Python 3.10+ and with Lean 4.19.0 in a mathlib checkout at `c44e0c8ee63ca166450922a373c7409c5d26b00b`.

```sh
python3 -B check.py
python3 -B pools.py 13 | diff -u pools.csv -
# From the pinned mathlib checkout, substitute the path to this directory.
lake env lean -DautoImplicit=false /path/to/digits/Identities.lean
```

[Identities.lean](Identities.lean) proves the two polynomial identities, the parameter relation, cancellation of a common suffix in a possibly noncommutative group, and the finite chaining calculation. The [test program](check.py) exercises small automata, exact carry calculations, deliberate failures of independence, and the arithmetic templates. The accompanying [replay log](replay.txt) records the observed output.

For the four roots 583, 4921, 12901 and 13135, two ternary automata attained all 1,296 joint permutation labels. A third shared the sign of each permutation across coordinates and attained all 162 compatible labels. The test also switches only among the 81 tuples of *even* permutations in this third example. The dependent control using 7 and 21 gives just six labels, since multiplication by the base preserves a centered label. These checks target the algebra and include examples outside the size and congruence hypotheses of the lemma.
