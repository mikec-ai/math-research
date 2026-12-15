# All Pascal-row pair-sum collisions through span eight

## Result

Use the increasing half of row n and write B(k)=choose(n,k). Any equality of two different unordered pair sums can be ordered

    B(i)+B(j)=B(r)+B(s),   0≤i<r≤s<j≤n/2.

Indeed the coefficients on this half are strictly increasing, so shared indices cancel and the smallest and largest must appear together. Write d=j−i, a=r−i, c=j−s. Repetition r=s is allowed. **For d≤8 the following list is exhaustive at every row.**

| d | a | c | n | j |
|---|---|---|---|---|
| 2 | 1 | 1 | z²−2 | z(z−1)/2, z≥3 |
| 3 | 1 | 1 | z²−3 | z(z−1)/2, z≥3 |
| 4 | 2 | 2 | z²−4 | z(z−1)/2, z≥4 |
| 3 | 2 | 1 | 19 | 7 |
| 5 | 3 | 1 | 52 | 21 |

Here z is integral. In particular there are no collisions of span seven or eight. The z=3 instances give rows 7 and 6. The result gives a necessary condition for a counterexample to [OEIS A394957](https://oeis.org/A394957) outside the proposed list. Such a collision must have span at least nine. It does not bound spans from above.

This is a computer-assisted proof, without Lean verification or a priority claim. Compare the [author's note](https://oeis.org/A394957/a394957.txt), [prior work through six](https://github.com/lefttosolve2/open-math-agents/pull/265007) and [long-span split](https://github.com/lefttosolve2/open-math-agents/pull/265035). The method uses the earlier Runge and rational projection ideas and our [effective bound](fold.md). For these particular spans we give a direct certificate check.

## Replay

From this directory with standard Python 3.10 or newer, run

    python3 -B verify_spans.py

The verifier must exit successfully with seven PASS lines, ending with `PASS 8 28 patterns`. It checks all 84 triples (d,a,c) for d from 2 to 8. For a>c the printed columns give d, a, c, decimal length of the upper bound N, initial strip width parameter C, number of lattice candidates at X≥4096, and hits as (n,j). See [reference output](spans.txt). The largest cutoff at span seven has 241 digits. Only 16,361 large-index candidates remain across its nine a>c cases. At span eight the same count is 48,715 across twelve cases.

An additional check, `python3 -B alternate.py`, repeats the harder a>c cases for spans seven and eight with the same upper certificates and a different finite search. Optional regeneration of the compressed certificates uses `uv run --with sympy==1.14.0 python generate.py`. The two verification programs do not import SymPy.

## Two monotonicity tests

Set X=j, Y=n−j+d, t=n−2j=Y−X−d. Write (u)_k for a falling factorial. Multiplying the original equation by j!(n−j+d)!/n! gives

    F(X,Y)=(X)_d+(Y)_d−(X)_{d−a}(Y)_a−(X)_c(Y)_{d−c}=0.

We have X≥d and X+d≤Y≤2X+d−1 since B(j)≤2B(j−1). Put T_h=(X)_h(Y)_{d−h} and Δ_h=T_h−T_{h+1}, positive for 0≤h<d. Then F is the sum of Δ_h for 0≤h<c minus the sum for d−a≤h<d. Call the second sum divided by the first R. The successive ratios satisfy

    Δ_{h+1}/Δ_h = (X−h)/(X+t+h+2) · (t+2h+3)/(t+2h+1).

Every numerator index of R exceeds every denominator index. Each ratio across these two blocks is a product of successive ratios. Cross multiplication and summation show that R increases strictly with X at fixed t and decreases strictly with t at fixed X. In particular the sign of F at fixed X can only cross from negative to positive as Y increases, including for real Y≥X+d.

### Smaller lower gap

At fixed t the limit of R as X grows is a(t+2d−a)/(c(t+c)), by telescoping. A crossing requires this to exceed one. For a<c the verifier tests every nonnegative t satisfying (c−a)t<2ad−a²−c². The [integer search](independent.py) brackets the unique possible crossing by doubling and then bisects exactly.

### Equal gaps

Here the limit is greater than one, so the same search works at each t. Put z=t+d. We use it directly for z<100. For larger z, let b=d−a. For b≤2 substitute X=z(z−1)/2 and Y=X+z in F. The verifier checks identically zero by 2d+1 evaluations of a polynomial of degree at most 2d. Strict monotonicity leaves no other solutions.

For b>2 choose the even integer u=2 floor(((a−1)(a−2)+(b−1)(b−2))/6). This choice is just a guess motivated by the [balanced expansion](README.md). For v=u and u+2 substitute X=(z²−z−v)/2, Y=X+z. The two X values are consecutive integers and admissible for z≥100. At z=100 the first polynomial is negative and all forward differences through degree 2d are nonpositive. The second has opposite signs. [The verifier](verify_spans.py) checks these signs. Newton's formula with nonnegative binomial weights proves strict opposite signs for all integers z≥100. No integer crossing remains between consecutive values.

### Larger lower gap

The [polynomial certificates](audit.md) bound X by N. For X<4096 use binary search in Y by monotonicity. For 4096≤X≤N the following computations in [strips.py](strips.py) use only integers.

Choose M>0 and integers m>M,b approximating the asymptotic slope and intercept after division by M. For a trial boundary Y=(mX+b)/M+e/X compute the polynomial

    W(s)=M^d s^d F(1/s,(m+b s+M e s²)/(M s)),   s=1/X.

Denote its coefficients by w_k. To certify sign σ equal to −1 or 1 for X≥L through N, check

    σ w₂ > |w₀| N² + |w₁| N + ∑_{k=3}^{2d}|w_k|/L^{k−2}.

This controls W/s². The two initial boundaries e=−C,C have signs −,+ and the lower one is checked to be at least X+d at L=4096. Its excess over X+d increases thereafter. Thus every solution lies between them. At later dyadic starts the same sign certificate may narrow the interval to [e₋,e₊] contained in [−C,C]. Approximations only propose boundaries.

For a dyadic block L≤X≤R=min(2L−1,N), choose a reduced continued-fraction convergent p/q of m/M. Any solution gives an integer k=qY−pX. With v=qm−pM we have

    |Mk−vX−qb| ≤ qMC/L.

Use the two extrema of vX to enumerate every possible k. For each k, the narrower strip requires

    vX²+(qb−Mk)X+qM e₋ ≤ 0 ≤ vX²+(qb−Mk)X+qM e₊.

Intersect these intervals with the block. For a positive quadratic coefficient, completing the square and taking the integer square root of the discriminant gives exact integer endpoints. For a negative coefficient use the complement of the opposite inequality with unit integer offset. Linear and constant cases are direct. Now pX≡−k mod q fixes one residue. Recover Y=(pX+k)/q and check F exactly at every candidate.

[The alternate pass](alternate.py) changes the starting point to 10000, independently constructs rational boundaries, and retains a wider linear strip in each block. It filters short lines modulo 23, 29, 31 and 37 before exact testing. On long lines, F becomes a polynomial of degree at most d in the progression index. A subinterval can be skipped when its starting value dominates all opposite-signed forward differences weighted by the maximum corresponding binomial coefficients. Otherwise subdivision continues to direct tests. This pass shares the upper-bound data and verifies them again.

The coordinator developed the primary strip search, finite-difference test and integration. The construction investigator built the direct certificate checks. The induction investigator independently implemented the alternate search. The literature investigator reviewed scope and the monotonicity argument.
