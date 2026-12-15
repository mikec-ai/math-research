# A394957 · From a smoothed prime sum to a count of possible exceptions

This verifies the main-term estimate on page 2 of the [counting draft](../../pascal-count/paper.tex), using a different proof. A pair of nested intervals gives an explicit lower bound without any assumption of independence of the reciprocal phases. I found no defect in the draft's integration by parts argument either.

The formal result [sparse_of_log_power](Power.lean) gives, for every positive integer $k$ and all sufficiently large $N$, at most $N^{1/k}$ failures through row $N$ of the [exact equivalence](../../pascal-count/Statement.lean). Its one premise is [LogPowerEstimate](Power.lean). The application of the published equidistribution theorem to give this premise is a **hand proof below**. The analytic number theory theorem itself and this application remain outside Lean. This result alone does not rule out an isolated extra row.

## What remains to be imported from the literature

The source is Matomäki, Radziwiłł, Shao, Tao and Teräväinen, [Singmaster's conjecture in the interior of Pascal's triangle, preprint Proposition 1.12(ii), page 6](https://arxiv.org/pdf/2106.03335v1#page=6), also [published as Proposition 1.13(ii)](https://doi.org/10.1093/qmath/haac006). I checked the preprint statement against the PDF with SHA-256 f2058a35ab3cb6f9f1ca6d5a78cdd9416eeb43f218c4277118650be47b63feba. Section 5 of that paper already uses prime windows to separate factorial products. A separate literature check found [Yudin, Lemma 5.2](https://arxiv.org/pdf/2610.01899v1), an application to square products of factorials using reciprocal exponent two and the exponential-sum part of the same proposition. It does not supply the shrinking rectangles used here. This screening was limited and makes no priority claim.

Fix a positive integer $w$. Take natural numbers $1\le Z\le d^w$, $0\le t\le Z$ and $d\le\ell g^2$ with $\ell\le d$ and $g=1+\lfloor\log_2 d\rfloor$. Put $P=1000d$ if $t<100d$ and $P=10d$ otherwise, and $\delta=\ell/(2P)$. In particular $0<\delta\le1/20$ for $d\ge1$. No lower bound of the form $Z\ge C(t+d)$ enters the external estimate.

Choose a smooth $\phi$ on $\mathbb R$, supported in $(0,1)$, valued in $[0,1]$ and equal to one on $[1/4,3/4]$. Let $f_\delta$ be the periodization of $u\mapsto\phi(u/\delta)$. In the small-$t$ branch let $h=1$. Otherwise take a smooth one-periodic function in $[0,1]$ supported modulo one inside $(1/8,1/2)$ and equal to one on $[1/4,3/8]$. These cutoffs exist by taking ordinary smooth step functions with transitions strictly inside the margins. Define
$$
 W(u,v)=f_\delta(u)h(v),\qquad F(u)=W(u,tu/Z).
$$
This satisfies every clause of [Profile](Extract.lean). When $t=0$ the small branch uses no division by $t$ in this construction. In the other branch $\tau=Z/t$ maps each plateau of $h$ to $[(m+1/4)\tau,(m+3/8)\tau]$. All derivatives of $W$ through order three are bounded by a fixed constant times $\delta^{-3}$, since at most one scaled translate contributes at any point. The derivative norm in the source is taken on $W$, before substitution of the phases.

Use exponent $j=1$, $A=14$, $\epsilon=1/4$, interval $[P,2P]$, and $(N,M)=(Z,t)$. The condition on the frequencies follows for sufficiently large $d$ depending only on $w$, since $w\log d\le(\log P)^{5/4}$ eventually. Identifying the real and complex sums, the stated error is bounded uniformly by
$$
  K_0\delta^{-3}P(\log P)^{-14}.
$$
As $g\le 2\log P/\log 2$ for $d\ge2$, choosing a natural $K\ge K_0(2/\log 2)^{14}$ gives exactly
$$
 \left|\sum_{P\le p\le 2P}F(Z/p)-
       \int_P^{2P} F(Z/x)\frac{dx}{\log x}\right|g^{14}
       \le KP(2P/\ell)^3
$$
over primes $p$. This proves the remaining hypothesis by hand. The same reasoning gives the broader range $Z\le\exp((\log d)^{1/\beta})$ by choosing $0<\epsilon<3/2-1/\beta$ when $2/3<\beta<1$. The Lean count uses just the polynomial range.

## What the machine checks

The following arguments only use the explicit profile axioms and the displayed error. In particular Lean need not treat a chosen smooth bump as a primitive with unknown derivative constants.

1. **Complete periods.** [Periods.lean](Periods.lean) proves an interval of length $B-A$ contains at least $B-A-2$ complete integer units, in the form of an inequality for increments of any monotone function. For $U=Z/P$ and $Z\ge8000(t+d)$ we have $U\ge8$. In the small branch, each full unit in $[U/2,U]$ contributes at least $\delta/2$ to the integral of $F$. In the large branch let $\tau=Z/t$. Then $\tau\ge32$ and $U/\tau\ge10$. Each full unit in $[U/(2\tau),U/\tau]$ contains a plateau of the second bump whose rescaled length is $\tau/8\ge4$. Its complete inner units contribute at least $\tau\delta/32$. Summing gives $\int_{U/2}^U F(u)\,du\ge U\delta/128$ in either case.
2. **Change of variables.** [Reweight.lean](Reweight.lean) checks the derivative, reversed endpoints, and the comparison with the logarithmically weighted integral. For $d\ge2000$ we have $2P\le d^2$ and $\log(2P)\le2g$. Thus
   $$
   \int_P^{2P} F(Z/x)\frac{dx}{\log x}
      \ \ge\ \frac{P^2}{2gZ}\int_{U/2}^U F(u)\,du
      \ \ge\ \frac{\ell}{512g}.
   $$
3. **Error control.** [Power.lean](Power.lean) proves the allowed discrepancy is at most $\ell/(1024g)$ for all sufficiently large $d$, since $P\le1000\ell g^2$ gives a bound $8\cdot1000^4K\ell/g^6$. This keeps the dependence on $K$ explicit. No feasible numerical threshold for $d$ is claimed.
4. **Prime extraction.** [Extract.lean](Extract.lean) checks all endpoints and converts the support clauses to $Z\bmod p<\ell$ and $2(t\bmod p)\le p$ for every prime with positive weight. Since each weight is at most one, [Transfer.lean](Transfer.lean) yields [PrimeRectangles](../../pascal-count/Residues.lean) with constants $C=8000$ and $L=1024$. The existing conditional count then applies.

## Controls and replay

Run `python3 -B controls.py` in this directory. Exact rational tests cover 45 windows across the branch change and 43 support incidences. If $Z=t$ in the large branch, the two plateau windows can be disjoint. Dropping the second support check can admit a prime that divides both opposite blocks even when $Z\ge8000(t+d)$. These are controls on the proof steps, not counterexamples to A394957.

The five files in [compilation order](files.txt) use the [pinned count modules](../../pascal-count/check.sh) and [additional Mathlib imports](modules.txt). All seven printed axiom checks gave only `propext`, `Classical.choice` and `Quot.sound` under Lean 4.19.0 with warnings treated as errors. The hypotheses of the theorems remain explicit.
