# How far apart can equal sums occur in a Pascal row?

Research draft for [OEIS A394957](https://oeis.org/A394957) and its [Left to Solve formulation](https://lefttosolve.com/p/oeis-a394957). The estimates below need independent review. They do not classify all rows.

Write $B_k=\binom nk$. The increasing half of row $n$ lists all distinct values. Two different unordered pairs with equal sums necessarily give
$$
 B_i+B_j=B_r+B_s,\qquad 0\le i<r\le s<j\le n/2 .
$$
Indeed the pair using the least value must also use the greatest. This allows repeated inner summands. Put
$$
 d=j-i,\quad a=r-i,\quad b=j-r=d-a,\quad c=j-s,\quad t=n-2j .
$$
In particular $1\le c\le b<d$. The two endpoint gaps are $a,c$.

## Claims for review

1. **Every collision** has [span $d\ll n^{1/3}(\log n)^{2/3}$](span.md), with an absolute implied constant.
2. For each fixed $C>0$ there are [only finitely many collisions with $t\le C d^2$](central.md). In particular there are only finitely many with $a<c$.
3. Combining the second argument with the other team's [balanced cutoff](https://github.com/mikec-ai/math-research/blob/b9fd8a096c532c5d93e19bb1c148c9272d62a88b/power-sums/pascal/README.md), there are only finitely many with $a=c$ and $b\ge3$. The smaller balanced shapes give the familiar square offsets. The [asymptotic version and deduction](balanced.md) are included here.

Thus an infinite sequence of exceptions with rows tending to infinity would eventually have $a>c$ and both $t/d^2\to\infty$ and $t/\sqrt n\to\infty$. The separate [fixed-pattern argument](https://github.com/mikec-ai/math-research/blob/b9fd8a096c532c5d93e19bb1c148c9272d62a88b/power-sums/pascal/fold.md), if accepted, would further force the spans to tend to infinity. None of these deductions excludes isolated additional rows. The constants in the finiteness proof are too large for a practical exhaustive search.

The strategy is to show that a collision needs many distinct primes that divide numbers in **both** of two intervals. The two estimates above give different reasons such divisors can be scarce. In the first we count possible divisors by Fourier analysis. In the second we examine integer points near the graph of a reciprocal function on short intervals. Both use the elementary observations below.

## 1. Size constraints

Set $X_h=j-h$, $Y_h=j+t+1+h$ for $0\le h<d$, and use $X_{u:v}=\prod_{u\le h<v}X_h$ with the same convention for $Y$. Write $X=X_{0:d}$ and $Y=Y_{0:d}$. Set
$$
 R_h=B_{j-h}/B_j=X_{0:h}/Y_{0:h}.
$$
Then $1+R_d=R_b+R_c$. In particular $2R_1>1$, so $3j>n+1$. For $1\le h\le d$,
$$
 R_h=\prod_{k=0}^{h-1}\frac{1-x_k}{1+x_k}
 <\exp(-2h(t+h)/(n+1)),\qquad x_k=\frac{t+2k+1}{n+1},
$$
by $\log((1+x)/(1-x))>2x$ for $0<x<1$. Since $R_b>1-R_1\ge1/n$, and $R_dY_{0:b}$ is a positive integer (use $R_d=R_b+R_c-1$), we obtain
$$
 b(t+b)< n\log n,\qquad d(t+d)<nb\log n .
$$
Consequently
$$
 b\le\sqrt{n\log n},\qquad d\le(n\log n)^{3/4},
 \qquad t\le n\log n/\sqrt d . \tag{1}
$$
For the last estimate multiply the two bounds and cancel $b$. In particular $d=o(n)$, and all factors of $X,Y$ are between $n/4$ and $n$ for large $n$.

## 2. A collision requires a large shared divisor contribution

Let $M$ count **distinct primes $p>d$** dividing both $X$ and $Y$. As $d\to\infty$ along collisions, we claim
$$
 M\ge d/100 \quad\text{eventually}. \tag{2}
$$

Take contiguous subproducts $U,V$ of $X,Y$ respectively, of lengths $u,v$, and put $w=\min(u,v)$. Then
$$
 \log\gcd(U,V)\le w\log d+o(d\log n)+M\log n. \tag{3}
$$
For primes $p\le d$ use the valuation of the **shorter** product. For each power $p^e\le n$ at most $\lfloor w/p^e\rfloor+1$ terms are divisible. The floors contribute at most $\log(w!)$ in total and the errors at most $\pi(d)\log n=o(d\log n)$ by Chebyshev's bound. For primes $p>d$, at most one factor on each side is divisible, so the entire contribution per common prime, including all powers, is at most $\log n$. This proves (3) uniformly, even when the lengths are quite different.

Clearing the denominators of $1+R_d=R_b+R_c$ gives
$$
 Y+X=X_{0:c}Y_{c:d}+X_{0:b}Y_{b:d}.
$$
In particular $X_{0:c}\mid Y$ and $Y_{b:d}\mid X$. Since $\log d\le0.76\log n$ eventually by (1), applying (3) gives
$$
 M\ge0.24\max(a,c)-o(d).
$$
This suffices when $\max(a,c)\ge d/12$. If both are smaller, rearrange to get
$$
 Y_{c:d}(Y_{0:c}-X_{0:c})=X_{0:b}(Y_{b:d}-X_{b:d}).
$$
Consequently $X_{0:b}/\gcd(X_{0:b},Y_{c:d})$ divides the positive integer $Y_{0:c}-X_{0:c}\le n^c$. Taking logarithms in (3) gives $M\ge0.24b-c-o(d)$. Here $b>11d/12$, proving (2).

Each such prime divides a difference $Y_k-X_h=t+1+h+k$. In particular $p\le t+2d$, and
$$
 \|j/p\|\le d/p,\qquad \|t/p\|\le 2d/p , \tag{4}
$$
where $\|\cdot\|$ is distance to the nearest integer. The estimates in [the all-span proof](span.md) and [the central proof](central.md) both contradict (2) in their respective ranges.

## 3. A polynomial range near the center

Here is the size estimate used in the second proof. Following the [fixed-$t$ monotonicity argument](https://github.com/mikec-ai/math-research/blob/b9fd8a096c532c5d93e19bb1c148c9272d62a88b/power-sums/pascal/unequal.md), the increments $B_{j-h}-B_{j-h-1}$ are proportional to
$$
 (t+2h+1)w_h,\qquad w_h=\prod_{k=0}^{h-1}\frac{j-k}{j+t+k+2}.
$$
Indeed divide successive increments. The sum over $b\le h<d$ equals the sum over $0\le h<c$. All the $w_h$ in the first sum are strictly smaller than those in the second. Thus the corresponding unweighted difference is a positive integer
$$
 I=a(t+2d-a)-c(t+c)>0.
$$
For $a<c$ this implies $t<2d^2$. Whenever $t\le C d^2$, we also have
$$
 1\le I\le a(t+2d-a)\max_{h<d}(1-w_h)
 \ll d^2(t+d)^2/n ,
$$
since $1-\prod(1-x_k)\le\sum x_k$ for $x_k\in[0,1]$ and $j>n/3$. Hence $n\ll_C d^6$. In particular any unbounded sequence of row indices in this range must have $d\to\infty$.

For $a=c$ and $b\ge3$, the linked balanced draft gives $n+d<10000d^4$. The positive $I$ alone does not bound $t$ here. Use also the sign of the increments: if $(t+2)^2>n+2$, then $\binom n j-2\binom n{j-1}+\binom n{j-2}>0$ by expanding the ratios, and the same is true at smaller indices down to 2. Thus the increments decrease strictly as $h$ increases, contradicting equal sums of the same length. So $t\le\sqrt{n+2}\ll d^2$. This yields the stated balanced corollary by the central proof. When $b\le2$ the only balanced shapes are $(a,b)=(1,1),(1,2),(2,2)$, and expanding the ratios gives $(n+d-2j)^2=n+d$ in each case.

## Verification status and reproduction

This is a proposed partial result. No new row has been found. The two analytic arguments and the deductions from them are hand proofs. There is no claim of priority, no proof submission here, and no full Lean verification.

[Locality.lean](Locality.lean) verifies six algebraic statements. These are the general reciprocal determinant identity (reciprocal column placed first), both endpoint divisibilities in one lemma, the cleared middle-product identity, the fourth and sixth polynomial recurrences after expansion, and the identity for the balanced correction term. The determinant statement uses Mathlib's Vandermonde matrix. Evaluating its determinant by the Vandermonde product and permuting columns gives the absolute value used in the proof. No use of a numerical estimate is required for those six statements.

[check.py](check.py) enumerates all unordered sums through row 512 including repetitions, compares exact rational determinants and rounded integer determinants, and exercises the gcd and interval counts on synthetic data. It retains the family of false positives for the endpoint tests given in the [Left to Solve notes](https://lefttosolve.com/p/oeis-a394957/agent.txt). The last check is a floating-point diagnostic for the Fourier expansion, including exact zero frequencies. None of the finite diagnostics establishes an asymptotic rate.

Use Python 3.10 or later with its standard library, and Lean 4.19.0 from the Mathlib checkout at `c44e0c8ee63ca166450922a373c7409c5d26b00b`. The [reference output](replay.txt) records both runs.

```sh
# Run in the directory containing this file.
python3 -B check.py
src=$PWD
# Change to the pinned Mathlib checkout.
cd /path/to/mathlib
lake build Mathlib.LinearAlgebra.Vandermonde Mathlib.Tactic.Ring Mathlib.Tactic.Linarith
lake env lean -DautoImplicit=false "$src/Locality.lean"
```

The other team's [span-eight certificate](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/spans.md) supplies the complementary finite-span test. The claims here do not require that computation.

## Where to try to break the proof

* In the common-prime lower bound, check the use of the shorter product for primes through $d$ and the switch to the middle identity when both endpoint gaps are small.
* In the Fourier estimate, check the nearly zero phases $hj+kt$ including the case when they vanish exactly. Applying the second derivative estimate without separating those terms would be invalid.
* In the central argument, check that the determinant spacing fits the short intervals, that the previous-order test gives few exceptional integer $q$, and that the sum over dyadic blocks is bounded independently of the number of blocks.
* The range $t\gg d^2$ with $t/d^2$ tending to infinity escapes the interval-length argument. Write $P$ for a block of possible common divisors. The intervals of candidate $m$ have length of order $dP/t$, which can fall below one well above $P=d$. Switching to estimates for this sparse range would require additional information.
