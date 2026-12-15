# An explicit pair test for Green 47

[Green 47 with finite exceptions](README.md) remains open. Here is one deterministic test equivalent to its structural conclusion when the counting bound fails. Unlike the [arbitrary label test](labels.md), this version needs no zero estimate for Dirichlet L-functions. It uses a single label per point computed from its rank and value. The open step is to get a positive proportion of the indicated pairs from half occupancy.

## Criterion

Fix the set A as in Green 47. Suppose it occupies at most (p+1)/2 classes at every sufficiently large prime p and fails the eventual bound O(√N/log^100 N). Write L=log N. On each dense prefix

    S=A∩[0,N]={x₁<⋯<x_m},       m≥√N/L^100,

set, for sufficiently large N,

    T=⌊√N/L^300⌋,       c_i=1+ord₂(i),       y_i=⌊T√(c_i x_i)⌋.

The valuation ord₂ counts factors of two. The labels are nonnegative integers and at most N/L^299. For a uniformly random ordered pair of different indices ask whether

    y_i ≠ y_j   and   gcd(x_i−x_j, y_i−y_j) has a prime factor >N^.05.      (1)

Then **one rational quadratic on integer inputs contains all but finitely many points of A if and only if (1) has positive limsup probability along the dense scales**. In the forward direction even the liminf is positive. The constant may depend on A.

## A quadratic gives successful pairs

Complete the square for a fixed covering polynomial, clearing denominators. Apart from finitely many exceptions,

    kx−h=e r²

for fixed integers k,e>0 and h, with r integral. Indeed take h/k to be the reduced vertex value and e the squarefree part of k times the leading coefficient in the rational square-class group. The leading coefficient must be positive by unboundedness. An integer equal to e times a rational square has integral root parameter. Use r≥0, which gives distinct parameters for distinct points.

A fraction 2^(−ke)+o(1) of the ranks have c_i=ke. On these ranks,

    c_i x_i = e²r_i²+e h.

Discard all r_i≤√N/L^200. This costs o(m) since the nonnegative r_i are distinct. For the remaining ones,

    |T√(c_i x_i)−Te r_i| ≪_A T/r_i = o(1).

Thus y_i=Te r_i+b where b is 0 for h≥0 and −1 otherwise. For every prime not dividing k, agreement of the r_i modulo p gives agreement of both x_i and y_i modulo p. These labels are distinct. On this sublist of size M≫_A m, summing over N^.05<p≤N^.4 gives at least

    ∑_p log p (M²/p−M) = (.35+o(1)) M² log N

in ordered distinct pair weight by Cauchy, Mertens and Chebyshev. No pair contributes more than log N, proving the positive lower bound.

## A positive proportion forces one quadratic at this scale

Apply the [sampling and crossing argument](labels.md#extracting-a-curve) with the prime weight in (1). Its determinant bound needs only labels ≤N. It yields a curve of bounded degree and polynomial height containing ≫m points of the pruned set, with negligible crossing weight. The curves can vary with N. Constant labels are again impossible. We give the details for the larger label range, since the fixed-power rectangular bound used in the other test would no longer suffice.

1. Degree at least three gives at most N^(1/3+o(1)) integer points by the uniform [Bombieri–Pila bound](https://people.maths.ox.ac.uk/pila/alcurves.pdf#page=1) on a fixed-degree absolutely irreducible curve.
2. A nonconstant line with varying x puts all its integer x-coordinates in a progression with O(N/L^299) terms. Such a progression contains O(√N/L^148.5) elements of A. Indeed, in the [ordered difference estimate](interpolation.md#even-on-a-discrete-grid), omitting primes dividing a step ≤N costs at most 2 log log N+O(1) in the lower bound for log length. Split at log N, use Mertens below it and bound the sum above it by 2 log N/log N. Hence the count is O(√(N/L^299) · L), which is o(m). A vertical line of constant x has at most one point.
3. A conic without an x² term is treated exactly as in [the label test](labels.md#which-curves-can-occur). Either it has N^o(1) points or it is x=Q(y) for a rational quadratic.
4. If the x² coefficient is nonzero, complete the square to get z²=a y²+b y+d where z is an integral linear form in x,y plus a constant with nonzero x coefficient. The coefficients are polynomially bounded. For a≠0 the equation (2a y+b)²−a(2z)²=b²−4ad has nonzero right side by irreducibility. The [uniform norm argument](affine.md#1-actual-prime-squares-arbitrary-distinct-affine-maps) gives N^o(1) possibilities, after absorbing the square part of a into 2z. Zero coordinates add only boundedly many points.

   For a=0 we have b≠0. The y-values belong to a rational quadratic image y=(z²−d)/b. In general nonnegative integer values ≤H of one rational quadratic of polynomial height lie in a class ky−h=e r² as above, allowing signed e and using the reduced vertex. There are at most 4·2^ω(k) classes for r modulo k by the unit square congruence, with k coprime to e. The nonnegative r span at most √(kH/|e|). This gives

       O(2^ω(k) (1+√(H/(k|e|)))) = O(√H)+N^o(1)

   distinct values, using 2^ω(k)≪√k and polynomial height. With H=N/L^299 this is o(m), even allowing two x per y.

Thus ≫m points satisfy x_i=Q(y_i). Here and below all positive fractions may depend on the fixed lower bound for the probability in (1).

## Why the vertex stays small

The high precision in y_i is useful now. There is a fixed bound C such that a positive fraction of the extracted points have **one** common c_i=c≤C because at most m/2^C ranks have c_i>C. The value of c can vary across scales.

From those points choose three whose x-coordinates have successive gaps ≫m². Indeed select ranks separated by ≫m inside S and use the [quadratic spacing estimate](interpolation.md#even-on-a-discrete-grid) for sets of half occupancy. Put u_i=y_i/(T√N). Then 0≤u_i≤√c, and the three u_i have pairwise distances ≫L^(−200), since

    u_i = √(c x_i/N)+O(1/(T√N)).

At all three arguments the rounding error gives

    |Q(T√N u_i) − N u_i²/c| ≪ √N/T ≪ L^300.

Interpolate the quadratic difference in u at these three points. Its coefficients have magnitude O(L^700), by the two factors of separation in each Lagrange denominator. Thus Q(T√N u) has leading coefficient N/c+O(L^700) and remaining coefficients O(L^700). Its vertex **value** is O(L^700), and rescaling the argument does not change it.

Let the reduced vertex value be h/k. By the count in step 4 with H=N and 2^ω(k)≪k^(1/4),

    √N/L^100 ≪ N^o(1) + √N k^(−1/4).

The coefficients of Q, hence k, have polynomial height by the bounded-degree curve extraction. Consequently k≪L^400 and |h|≪L^1100. The [moving quadratic theorem](transfer.md) now applies with, for example, α=1/2 since the logarithmic height is O(log L) and ≫m exceeds its N^(1/4)L² threshold. It gives one rational quadratic covering all but finitely many elements of A, even if the dense scales are arbitrarily far apart.

In fact we can enter [its exception argument](transfer.md#2-bounding-fixed-exceptions-uniformly-for-moving-centers) directly. The same count above gives k|e|≪L^400. Choosing the largest root class modulo k gives ≫√N/(2^ω(k)L^100) indices in an interval of length D=√(N/(k|e|)), hence ≫D/L^100. These satisfy the input estimates in that argument with the stronger exponent 100. For each fixed exceptional point the conductor there is at most a fixed power of L, so the proof can use α=1/2. Taking E=500 gives forbidden weight at least (249−o(1)) log L, contradictory to the index count. Thus among any 505 fixed points at least six lie on the same signed square class on a subsequence. [Faltings’ theorem applied to those points](transfer.md#3-freezing-the-center-and-the-signed-class) fixes the vertex on a further subsequence. This version avoids the prime amplification in section 1 of the moving quadratic theorem.

## What is missing

The ranks cycle through possible multipliers without fitting any polynomial or choosing a common vertex. That supplies the test on every genuine quadratic. Half occupancy gives information on x_i−x_j. We still need to link those divisors to the rounded square-root differences at the **same primes**. The implication from (1) uses only the rank cutoff and the formula for y_i, and is not a proof of that link.

## Replaying the arithmetic

Run `python3 -OB green47/check_labels.py`. The [checks](check_labels.py) use a small explicit scale T=23 to exercise both signs of rounding, including 6,708 selected ranks and 13,981 congruences for differences of roots. They also compare direct pair counts with counts by residue for repeated and distinct labels. They do not estimate the threshold at which the asymptotic T is positive.
