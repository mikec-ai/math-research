# Unequal endpoint gaps in Pascal rows

The [OEIS problem](https://oeis.org/A394957) asks for a classification of whole rows. Work on the increasing half-row with an equality

    C(n,i)+C(n,j)=C(n,r)+C(n,s),   0≤i<r≤s<j≤n/2.

Write d=j−i, a=r−i, c=j−s and t=n−2j. In this document a,c denote endpoint gaps. In the [balanced calculation](README.md) the shifts were a and b=d−a. These conventions agree when c=a.

**Partial results.** No collision with a<c exists at any row for d≤96. When a>c the [two-branch argument](fold.md) gives computable upper bounds for every fixed triple d,a,c. These bounds can be far too large for enumeration. The [adjacent double-summand case](adjacent.md) gives a complementary lower bound when a=d−1 and c=1. We do not exclude all collisions with a>c. Neither the existence of a finite procedure at each span nor a search over bounded spans settles the full conjecture.

## Fixed distance from the center

Set B_h=C(2j+t,j−h) and Δ_h=B_h−B_{h+1} for 0≤h<d. The equation is R=1 where

    R=(∑_{d−a≤h<d} Δ_h)/(∑_{0≤h<c} Δ_h).

For 0≤h<d−1, divide successive increments to get

    Δ_{h+1}/Δ_h = (j−h)/(j+t+h+2) · (t+2h+3)/(t+2h+1).

At fixed t every such ratio increases strictly in j. Every numerator index exceeds every denominator index, so the ratio of each numerator increment to each denominator increment strictly increases. Summing their cross-multiplied inequalities over all pairs proves that R increases strictly. The limiting increment weights are proportional to t+2h+1 by telescoping. Thus the limiting ratio a(t+2d−a)/(c(t+c)) must exceed 1, recovering the inequality in [PR 265035](https://github.com/lefttosolve2/open-math-agents/pull/265035).

For a<c this gives exactly the candidate range 0≤(c−a)t<2ad−a²−c². For each t there is at most one integer crossing. Test j=d and otherwise find consecutive integers bracketing the sign change. For a>c the same uniqueness holds but the inequality permits unbounded t.

## Two exact searches

[The Python search](independent.py) doubles then bisects using exact products. [The C++ search](unequal.cpp) proposes a bracket by floating point bisection. GMP integer signs alone certify its endpoints. A bad proposal triggers a wider bracket and exact bisection. Failure to find an upper bracket aborts the run. There is no reliance on floating point accuracy or on a conjectured row cutoff.

To reproduce, compile with a C++17 compiler, 64-bit unsigned long and GMP, adding include and library paths for the installation as needed.

    python3 independent.py 48
    c++ -O3 -std=c++17 unequal.cpp -lgmpxx -lgmp -o scan
    ./scan 3 96

The exact sign is that of B_{d−a}+B_c−B_d−B_0. Divide by B_0, use B_h/B_0=∏_{0≤k<h}(j−k)/(j+t+1+k), and clear denominators. Splitting the products at c and d−a gives the three segments in both programs, including an empty middle segment when r=s. Python also compares against literal binomial coefficients through row 39 and direct enumeration through row 44. Both searches test 300 balanced square-family parameters, including out-of-domain controls.

The runs found no hits. Counts of (d,a,c,t) were 87,189 through span 32, 517,479 through 48, 1,811,325 through 64 and 10,458,211 through 96. Python and C++ were both run through 48. C++ continued through 96 in disjoint ranges. Each completed line reports the span and its own count. An exact hit prints HIT and exits nonzero.

## Computable bound for the reverse order

Run with Python and SymPy 1.14, for example with uv.

    uv run --with sympy python runge.py 7 4 2
    uv run --with sympy python check_runge.py

[The implementation](runge.py) follows the [Runge proof](fold.md). It verifies the formal residual identity exactly. It removes any initial power of s from B and lowers D accordingly. In the code z is the slope and f is the scaled polynomial. At z=1 the scaled polynomial is strictly negative for X≥d since (X)_d<(X)_k(X)_{d−k} for 0<k<d. The derivative bound uses the sum of both first partial derivative bounds of f_z to preserve f_z<0 within ε of (0,1). For all absolute coefficient estimates the code allows |z|≤4. Each Taylor term with positive remaining power of s is bounded separately by ε divided by twice the number of terms, using upward integer roots. This yields the two bounds |λ_D−1|≤ε/2 and |H|≤1 with strict inequality beyond the cutoff.

For common factors the code bounds the leading form of the gcd away from zero on [1,4] by a mesh and a derivative bound. Its only possible positive zeros would be 1 or α, both excluded by the component argument. For the resultant it uses twice the maximum ith root of the absolute ith coefficient ratio from the leading term, rounded upward. Beyond this radius the leading term dominates by summing a geometric series.

The smoke test constructed bounds for all 34 triples with a>c and d≤8, checking inclusion of the known examples at n=19,52. It did not enumerate the resulting rectangles. The proof and programs have no Lean verification or priority claim.

The literature investigator supplied the beta-integral connection and explicit formal construction. The induction investigator reviewed the proof and implemented the Python search. The construction investigator developed the adjacent restriction. The coordinator implemented the GMP search and symbolic bound.
