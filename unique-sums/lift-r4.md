# Prescribing short differences in an oversized Sidon set

15 December 2026 · Provisional paper proof for [Erdős 241, H2](https://lefttosolve.com/p/Erdos241.erdos_241.R3.H4.R1.H2)

Write $N=p^3$, $\Delta=B-B$ and $Q(t)=\#\{(a,b,c,d)\in B^4:a+b-c-d=t\}$. A row cancels if a letter occurs on both sides. The [cyclic Sidon lift](sidon-control.md) usually has many extra rows at its closest gap. We can force a growing list of short gaps to have **no** extra rows while keeping both off-difference bounds.

## Claim

For every sufficiently large prime $p$, let

$$
n=\lfloor1.01p\rfloor,\quad T=\lfloor p^2/16\rfloor,\quad
h=\lfloor\sqrt p/1000\rfloor.
$$

Prescribe **any** $h$ distinct positive odd integers $d_i\le T$, $0\le i<h$. There is an integer Sidon set $B\subset[0,N]$ of size $n$, containing zero, with span $>N/24$ and mean $\le N/2$, such that

$$
\begin{aligned}
\Delta\cap[1,T]&=\{d_i:0\le i<h\},\qquad Q(d_i)=4n-4,\\
t\notin\Delta:\quad Q(t)&\le 2n-2,\qquad (2N+|t|)Q(t)\le4Nn.
\end{aligned}
$$

In fact $Q(t)\le6n-6$ for every nonzero $t$. There is a nontrivial equal triple sum, so the [signed triple cap](lean/Energy.lean) fails as well. This is a limitation on short-difference tests at a small constant times $n^2$. It leaves H2 and windows of fixed positive relative length $T/N$ open.

## Plant the prescribed pairs

Choose a prime $h<r<2h$. Write

$$
v_i=2ri+(i^2\bmod r),\qquad y_i=2p^2v_i.
$$

The $v_i$ are Sidon. An equal pair sum forces equal index sums because each pair of residuals sums to less than $2r$. Modulo $r$ the sum of squares then fixes the product, recovering the two indices with multiplicity. Put

$$
P=\{W+y_i,\ W+y_i+d_i:0\le i<h\},
$$

where $W$ is a common uniform even integer in $[0,N/2]$, independent of the bulk sample below. All letters fit since $v_i<4h^2$ and $8p^2h^2+T<N/2$ eventually. Distinct indices give distances greater than $T$.

In any quadruple on $P$ with shift of magnitude at most $T$, the coarse pair sums agree because $3T<2p^2$. The index multisets thus agree, so match the slots across the two sides by index. For an odd shift exactly one matched pair differs, leaving a cancellation. For a zero shift either both pairs agree or the offsets cancel. In the latter case the two indices coincide by distinctness of the $d_i$, and the unordered letters still agree. This proves the planted Sidon property even with repeated indices.

For $r>16$ the identity $y_0+2y_3=2y_1+y_4$ forces a nontrivial triple collision after adding $W$. All planted letters will survive. The common translation will make mixed equations with unequal numbers of planted slots on the two sides inexpensive to remove.

## An even bulk sample

Take $k=\lfloor1.09p\rfloor$ independent draws. As in the [cyclic construction](sidon-control.md), take a prime $q\asymp p^{11/10}$, $m=q-1$, $M=qm$ and $L=\lfloor N/(2M)\rfloor$. Use the $m$ Ruzsa labels $s\in[0,M)$ with CRT coordinates $(j\bmod m,b^j\bmod q)$ for a primitive root $b$ and $0\le j<m$. A nonzero label difference determines the index difference and then the second index by division modulo $q$. Thus the labels are cyclic Sidon. Each draw is

$$
Z=2(s+MH),
$$

where $s$ and $H$ are independent uniform choices of a label and a height in $\{0,\ldots,L-1\}$, respectively. In particular $m^2L\sim N/2$.

For rows on different draw indices require different labels. After conditioning on other draws, a specified linear equation with one fresh variable of coefficient $\pm1$ or $\pm2$ costs at most $1/(mL)=O(p^{-1.9})$ in probability. With two fresh variables of unit coefficients it costs at most $2/(m^2L)=O(p^{-3})$ by cyclic Sidon and one fixed height given the other. For opposite signs the numerator improves to one. These bounds are uniform in the exposed draws and apply to the joint event including distinctness. There is no division by a probability of distinctness.

### Simultaneous row estimates

On the initial draws write $C_t$ for the count of ordered rows at shift $t$ using four distinct indices and labels. Use $R_u,D_t$ for $x+y-z=u$, $2x-y-z=t$ on three distinct indices and labels, and $F_u$ for $2x-y=u$ on two distinct indices and labels. With probability tending to one, simultaneously for all integer targets,

$$
 C_t\le\mathbb E C_t+p^{0.8},\qquad
 R_u,D_t,F_u\le p^{0.3}.
$$

Here are details of the moment argument. Expand a 64th moment, centering the individual indicators for $C_t$ only. Group terms by the equality pattern of indices. Connect rows sharing an index. Within each component order the rows starting anywhere and repeatedly adjoining a row touching an earlier one. Integrate in reverse order. For $j$ fresh indices there are at most $k^j$ choices, times the applicable conditional probability bound above. For a centered row the absolute value costs at most the indicator plus its mean. A singleton centered component vanishes by independence before applying these bounds.

The first four-slot row costs $O(p)$, and every subsequent row in that component costs $O(1)$ since $j\le3$. There are at most 32 components. For $R,D,F$ each row costs $O(p^{0.1})$ or less. With three fresh slots one can use two unit coefficients, and with two fresh slots even a single-variable bound suffices. With none the cost is bounded. The finite number of patterns gives moment bounds $O(p^{32})$ and $O(p^{6.4})$ respectively. Markov and a union bound over $O(p^3)$ targets give the assertion.

For odd $t$, $C_t=0$. For even $t$, at most $m^2$ ordered quadruples of distinct labels give the required residue of $t/2$ modulo $M$. Indeed, after fixing one opposed pair the other has at most one representation. Conditional on such labels, the target height difference $z$ satisfies $z/L=t/N+O(1/L)$ uniformly on $|t|\le2N$. The sum of two independent uniform heights has mass $L^{-1}(1-|j-(L-1)|/L)_+$ at $j$. Correlating the two triangles and using a Riemann sum gives probability $L^{-1}(g(t/N)+O(1/L))$, uniformly by Lipschitz continuity, where

$$
g(u)=\int_{\mathbb R}(1-|x|)_+(1-|x-u|)_+\,dx
=\begin{cases}
2/3-u^2+|u|^3/2 & |u|\le1,\\
(2-|u|)_+^3/6 & |u|\ge1.
\end{cases}
$$

Hence $\mathbb E C_t\le (2k^4/N)(g(t/N)+o(1))$ for every $|t|\le2N$. For $0\le u\le1$,

$$
(1+u/2)g(u)=2/3+u/3-u^2+u^4/4
\le 2/3+u/3-3u^2/4\le19/27.
$$

For $1\le u\le2$ the product is at most $1/3$. This gives the drift estimate with an elementary uniform-height law.

## Delete unwanted gaps and rows

Only bulk letters are deleted. Count the following defects in the original sample, requiring different labels at distinct bulk indices in each row after the first test.

* For equal labels delete repeats, with expected cost at most $\binom{k}{2}/m=o(p)$. The surviving bulk is Sidon.
* For each bulk pair of different labels at distance at most $T$, delete one endpoint. There are at most $T+1$ possible even shifts, each of probability at most $1/(m^2L)$ including label distinctness. The expected cost is at most $(1.09^2/16+o(1))p$.
* Delete any bulk draw within distance $T$ of a planted letter. By uniform $W$ the expected cost is $O(kh(T+1)/N)=o(p)$.
* Remove one bulk draw from each mixed row without cancellation at a shift in $\{0,d_0,\ldots,d_{h-1}\}$. Mixed means both planted and bulk slots occur. If the planted signs do not balance, conditioning on all bulk draws fixes at most one $W$, of probability at most $4/N$. Otherwise there is one planted slot on each side, leaving a difference of two distinct bulk draws, of probability at most $1/(m^2L)\le4/N$ for large $p$. Repeated slots within one side are allowed. Thus the expected cost is at most

$$
 \frac{4(h+1)}N\big((k+2h)^4-k^4-(2h)^4\big)
 \le (32\cdot1.09^3\cdot10^{-6}+o(1))p.
$$

The sum of expected costs is below $0.075p$ for all sufficiently large $p$. By Markov there is positive probability bounded away from zero of at most $0.08p$ deletions. Simultaneously we may impose the row estimates and require at least $0.2p$ initial draws in each outer quarter of the interval, since the heights are uniform and $L\to\infty$. Trim further to size $n$ keeping all plants. This is possible since $k+2h-n\ge0.08p$ eventually. The total number removed is $(0.08+o(1))p$, so the span exceeds $N/24$.

Zero-shift deletions ensure the union is Sidon since a cancelling equality is trivial. All surviving short gaps are prescribed ones. At each of them no noncancelling row remains, by the planted argument, the mixed deletions and the evenness of the bulk. Negative shifts follow by symmetry. At a nonzero actual difference there are exactly $4n-4$ cancelling rows by appending one letter to its unique ordered pair.

## Check every remaining shift

At a nonzero shift, pure bulk rows without cancellation contribute at most $C_t+D_t+D_{-t}+1$, the final one for two repeated pairs by Sidon. With exactly one planted slot there are at most $8h(\max R_u+\max F_u)=o(p)$ noncancelling rows. With at least two planted slots, specify two of their positions and letters. The remaining two slots have at most two choices by Sidon, since an opposed pair cannot cancel. Thus these rows cost at most $6(2h)^2\cdot2=48h^2$.

For the full noncancelling count $Q_{\rm nc}$ and $0<|t|\le2N$ we obtain

$$
(1+|t|/(2N))Q_{\rm nc}(t)
\le \left(\frac{38}{27}\,1.09^4+96\cdot10^{-6}+o(1)\right)p
<2n-2.
$$

This gives both required inequalities off $\Delta$ and the relaxed bound on $\Delta$. Translate the minimum to zero and reflect about the midpoint of the span if necessary to meet the mean condition. These operations preserve the counts and the short gaps.

The construction has a detectable parity bias. It puts all but $h$ letters in one parity class. At **every** odd shift the pure bulk contribution vanishes, giving $Q_{\rm nc}(t)\le48h^2+o(p)$. Thus these tests leave open what happens if one also requires substantial noncancelling counts at nearby odd shifts.

## Additional estimate outside the window

The same construction can ensure

$$
\sum_{t\in\Delta,\ |t|>T} Q_{\rm nc}(t)>0.37p^3.
$$

We give the argument separately. All additional probabilistic estimates hold with probability tending to one, so they are compatible with the deletion budget above.

For even $t$ with $2M\nmid t$ we have uniformly on $|t|\le N$

$$
 C_t=\frac{2k^4}{N}\left(g(t/N)+o(1)\right).
$$

Indeed the nonzero label differences occupy $m(m-1)=M-2m$ residues. Intersecting this set with a translate gives at least $M-4m$ choices for a pair of represented differences at the desired separation. To discard a coincidence between slots of the two pairs, choose the repeated label. For the remaining two slots there are at most two possibilities by the cyclic Sidon property, since the difference target after an opposite-sign cancellation is nonzero. Thus $M-O(m)$ four-distinct label rows remain. The height calculation and the two-sided centered moment bound give the formula.

Write $a=1.01$, $b=1.09$ and let $A$ be the final bulk before normalization. For every ordered $x\ne y$ in $A$ the shift $x-y$ satisfies the displayed conditions because the labels differ. Initially count the rows in $C_{x-y}$ avoiding both endpoint **labels**. With high probability no label occurs 20 times, by a union bound of $\binom{k}{20}/m^{19}=o(1)$. Thus avoiding both labels loses at most $160\max R_u$ rows per pair. The bound $g(u)\ge2/3-u^2$ for $|u|\le1$ gives

$$
 \sum_{x\ne y\in A}(C_{x-y}-160\max R_u)
 \ge \left[2b^4\left(\tfrac23a^2-\tfrac16 b^2\right)-o(1)\right]p^3.
$$

Here $|A|=(a+o(1))p$. We bounded the sum of $(x-y)^2/N^2$ over surviving pairs by that over all initial ordered pairs, which is $(1/6+o(1))k^2$ with high probability by concentration of the first two empirical moments of $Z/N$. Their expectations converge to $1/2$ and $1/3$.

Fix a deleted draw in one of the four slots. The three remaining slots and both endpoints constitute a five-variable equation with unit coefficients of both signs, on distinct indices with pairwise distinct labels. For any fixed target the expected initial count is at most $k^5/(m^2L)$ by exposing an opposed pair last. Uniformly in the target, the count exceeds its expectation by at most $p^{1.8}$ with high probability. In the centered 64th moment argument above, the first row in each component now costs $O(p^2)$, and subsequent rows cost at most $O(p)$ since at most four indices are fresh. Hence the moment is $O(p^{96})$, sufficient for the union bound over integer targets in range and the finitely many sign patterns.

There are $(b-a+o(1))p$ deleted draws and four possible slots. Subtracting all their losses leaves a coefficient at least

$$
 2b^4\left(\tfrac23 a^2-\tfrac16 b^2\right)-8(b-a)b^5-o(1)>0.37.
$$

The surviving endpoint differences are distinct by Sidon, all larger than $T$ in magnitude. Every surviving row has four distinct letters, proving the estimate. Since each noncancelling count is at most $2n-2$, at least a constant times $p^2$ differences have positive excess.

## Finite check

Run `python3 -B unique-sums/tests/lift_r4.py` from the repository root. A small variant uses three coarse labels $0,1,3$ at spacing $242$ and six even lifts. At $p=11$ the twelve letters

$$
0,1,20,242,245,298,656,726,731,914,1054,1116
$$

have only the prescribed gaps $1,3,5$ through $7$. Each has count $44$, the peak off the differences is $20$, and the first excess occurs at $19$. Replacing $1054$ by $268$ preserves Sidon and both off-difference inequalities but creates $0+268-245-20=3$. The script also checks the planted formula with repeated indices. These examples test the mechanism separately from the asymptotic constants.
