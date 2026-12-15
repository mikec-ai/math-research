# How many Pascal rows have a repeated pair sum?

[OEIS A394957](https://oeis.org/A394957) · [Question on Left to Solve](https://lefttosolve.com/p/oeis-a394957) · [Paper source](paper.tex) · [Prior work check](prior-work.md)

**Internal partial result.** The original conjecture remains open. The argument concerns the number of exceptional rows, and permits even an infinite sparse sequence of them. There has been no external referee decision or submission.

Let A(N) count rows through N in which two different unordered pairs of entries have equal sums. The available values are the distinct entries in that row. Either pair may repeat a value. The proposed estimate for every fixed η > 0 is

$$
A(N)=3\sqrt N+O_\eta\!\left(\exp((\log N)^{2/3+\eta})\right).
$$

The main term comes from Felix Huber's three square-offset patterns. The argument bounds the number of **individual equalities** outside those patterns by the error term. This implies a bound of order $N^\varepsilon$ for every fixed positive ε. The previous [proof draft and finite replay](https://github.com/mikec-ai/math-research/blob/435517dc6247228757f0f3cb336911e167008c2a/connections/pascal-replay-100000.md) remain archived.

## Formal result

The main Lean theorem is [count_of_fit](Fit.lean). A hit is a tuple (d,b,c,n,j) with 1 ≤ c ≤ b < d ≤ j ≤ n/2 and

$$
\binom n{j-d}+\binom n j=\binom n{j-b}+\binom n{j-c}.
$$

Consider a finite set of distinct hits, n ≤ N, d ≤ D, D positive. Set X = j and Y = n−j+d. Assume that for each shape (d,b,c) there is **one** slope ρ and intercept w for all its hits, satisfying

$$
\rho d^2\ge1,\qquad(1-\rho)d^2\ge1,\qquad Y>40000d^{14},\qquad
 Y|X-\rho Y-w|\le10000d^{12}.
$$

Lean proves the cardinality is at most $(D+1)^3(1+\lfloor\log_2 N\rfloor)40001D^{13}$ for N ≥ 1. The hypothesis is called Fit in the code. It contains neither a count bound nor a bound on the number of points on a line.

| Checked component | Source |
|---|---|
| Integer area and a rational secant strictly between slopes zero and one | [Strip](Strip.lean) |
| Rational root obstruction and root count for the falling factorial equation | [Section](Section.lean) |
| Genuine binomial equalities imply that equation | [Pascal](Pascal.lean) |
| Partition a dyadic band and pull the bound back to distinct (n,j) pairs | [Band](Band.lean) |
| Sum over all shapes and bands with no duplicate tuples | [Count](Count.lean) |
| Explicit constants and the conditional finite theorem | [Fit](Fit.lean) |
| Separate first- and second-order finite product bounds | [Products](Products.lean) |
| Separate bound for the product of unmatched primes | [Primes](Primes.lean) |

The last two results are standalone lemmas. The hand argument applies them. The prime equidistribution step, uniformity of the integral, bound on d, balanced expansion, derivation of Fit and the asymptotic conclusion remain outside the main Lean proof. The specific next target for formalization is the implication from the normalized polynomial equation and the asymmetric increment bound to Fit, for sufficiently large height. The external analytic theorem is not assumed as a Lean axiom.

## Reproduce

Use a Mathlib checkout at c44e0c8ee63ca166450922a373c7409c5d26b00b with its pinned Lean 4.19.0, Lake and dependencies installed. Python 3.10+ is sufficient for the numerical controls. From this directory run

    ./check.sh /absolute/path/to/mathlib
    python3 -B controls.py
    pdflatex -halt-on-error paper.tex
    pdflatex -halt-on-error paper.tex

[Reference output](replay.txt) records the clean build and tests. The script builds all eight local modules into a fresh temporary directory, treats warnings as errors and verifies the printed dependencies of seven theorems against the three standard Lean axioms.

The [controls](controls.py) test the analytic estimate without assuming any new integer collision exists. They bracket a real root of the scaled falling-factorial polynomial and the limiting slope by exact rational bisection at Y = 40001 d^14. They bound the intercept and the error on the resulting intervals, then deliberately reverse the intercept sign. There are 161 asymmetric shapes through span 13 and 12 stress cases at spans 16, 32 and 64. These tests check selected real roots, so they cannot establish the universal assertion or provide a counterexample to the original question.
