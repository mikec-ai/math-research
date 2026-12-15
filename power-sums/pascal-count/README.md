# How many Pascal rows have a repeated pair sum?

[OEIS A394957](https://oeis.org/A394957) · [Left to Ask](https://lefttoask.com/p/oeis-a394957) · [Left to Solve](https://lefttosolve.com/p/oeis-a394957) · [Paper](paper.tex) · [Source audit](prior-work.md)

**Partial result for review.** The exact classification remains open. There is no external acceptance or submission. The proposed estimate permits even an infinite sparse sequence of extra rows.

Let $A(N)$ count rows $0\le n\le N$ where two different unordered pairs of entries have equal sums. Both pairs may use a repeated entry. Let $B(N)$ count failures through $N$ of the exact equivalence in the [indexed statement](https://github.com/lefttosolve2/open-math-agents/blob/89dcb9557f66fad3a4939dee43b144a16acdf7b1/statements/oeis-a394957.lean#L30-L40).

## What Lean checks

1. [Statement.lean](Statement.lean) checks the sumset definition by reflexivity. The theorem "listed_defective" proves the known direction unconditionally. Rows 6, 7, 19, 52 and every $z^2-d$ with $z\ge4$ and $d\in\{2,3,4\}$ have a repeated sum. Thus $B(N)$ counts precisely the extra rows.
2. [Total.lean](Total.lean) proves $3\lfloor\sqrt N\rfloor\le A(N)+9$ unconditionally. Its upper bound for an arbitrary span cutoff uses the explicit polynomial in [Exceptions.lean](Exceptions.lean). The finite count bounds individual equalities outside the square families and rows 6 and 7, so it includes the two further sporadic rows in the error.
3. With **one explicit prime distribution hypothesis**, [few_counterexamples](Statement.lean) and [error_of_rectangles](Residues.lean) give, for each positive integer $k$ and all sufficiently large $N$,

$$
 B(N)^k\le N,\qquad \left|A(N)-3\lfloor\sqrt N\rfloor\right|^k\le N.
$$

This gives an error of order $N^\varepsilon$ for every fixed $\varepsilon>0$. It does not give $B(N)=0$.

## The remaining hypothesis

[PrimeRectangles](Residues.lean) uses only integers and primes. Write $g=1+\lfloor\log_2 d\rfloor$. For each positive integer $w$ there must be constants $C,L$ such that for sufficiently large $d$, whenever $C(t+d)\le Z\le d^w$ and $d/g^2\le\ell\le d$, there are at least $\ell/(Lg)$ distinct primes satisfying

$$
 10d\le p\le2000d,\qquad Z\bmod p<\ell,\qquad 2(t\bmod p)\le p .
$$

The assumption is a premise of the theorems. Page 2 of the draft argues for it by applying [Matomäki et al., Proposition 1.12(ii)](https://arxiv.org/pdf/2106.03335#page=6). That application, including the uniform lower bound for the integral, still needs verification. The stronger proposed rate for every $\eta>0$,

$$
 A(N)=3\sqrt N+O_\eta\!\left(\exp((\log N)^{2/3+\eta})\right),
$$

uses a larger range of frequencies on pages 2 and 3 by hand. Neither the published analytic theorem nor its application has been formalized here.

## Proof map

| Step | Lean sources |
|---|---|
| Extract a tuple, clear denominators, exhibit the three square families | [Rows](Rows.lean), [Pascal](Pascal.lean), [Families](Families.lean) |
| Force one line per large asymmetric shape with error at most $4356d^{12}/Y$ | [Products](Products.lean), [Blocks](Blocks.lean), [Expansion](Expansion.lean), [Slope](Slope.lean), [Line](Line.lean), [Asymmetric](Asymmetric.lean) |
| Bound intersections with lines and diagonals, then sum over bands | [Strip](Strip.lean), [Section](Section.lean), [Band](Band.lean), [Count](Count.lean), [Fit](Fit.lean), [Diagonal](Diagonal.lean), [Unequal](Unequal.lean) |
| Pair opposite products, bound the integer $u=(Y-X)^2-(X+Y)$ and rule out whole parabolas | [Parity](Parity.lean), [Centered](Centered.lean), [Balanced](Balanced.lean), [Nonzero](Nonzero.lean), [Parabola](Parabola.lean), [CountBalanced](CountBalanced.lean) |
| Count all shapes and the actual rows | [Exceptions](Exceptions.lean), [Total](Total.lean) |
| Deduce a span bound and the two asymptotic statements from prime residues | [Primes](Primes.lean), [Windows](Windows.lean), [Magnitudes](Magnitudes.lean), [Growth](Growth.lean), [Residues](Residues.lean), [Statement](Statement.lean) |

The [earlier finite search through row 100,000](https://github.com/mikec-ai/math-research/blob/435517dc6247228757f0f3cb336911e167008c2a/connections/pascal-replay-100000.md) is independent of these proofs. The [previous formalization](https://github.com/mikec-ai/math-research/tree/428a2f8b608ae57f35b5d597b2c66dae253a2f6a/power-sums/pascal-count) assumed a strip condition called Fit. The present proof derives it wherever needed.

## Reproduce

Use a Mathlib checkout at c44e0c8ee63ca166450922a373c7409c5d26b00b with its pinned Lean 4.19.0, Lake and dependencies installed. Python 3.10+ is sufficient for the numerical controls. From this directory run

    ./check.sh /absolute/path/to/mathlib
    python3 -B controls.py
    pdflatex -halt-on-error paper.tex
    pdflatex -halt-on-error paper.tex

[Reference output](replay.txt) records the clean build and tests. The script builds all 30 local modules into a fresh temporary directory, treats warnings as errors and verifies the printed dependencies of 34 theorem outputs against the three standard Lean axioms.

The [controls](controls.py) test the asymmetric line estimate without assuming any new integer collision exists. They bracket a real root of the scaled falling-factorial polynomial and the limiting slope by exact rational bisection at Y = 40001 d^14. They bound the intercept and the error on the resulting intervals, then deliberately reverse the intercept sign. There are 161 asymmetric shapes through span 13 and 12 stress cases at spans 16, 32 and 64. These tests check selected real roots, so they cannot establish the universal assertion or provide a counterexample to the original question.
