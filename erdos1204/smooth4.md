# An upper bound for smooth admissible tuples

**Draft theorem.** Suppose that X⊆[1,H] is admissible and every member has all prime divisors ≤√H. Then

    |X| ≤ (4(1−log 2)+o(1)) H/log H.

The constant is about 1.22742. No requirement on the classes missed through √H is imposed. This treats a specific extreme case of [adversarial lists](dispersion.md). It gives no general bound if primes above √H are allowed to miss varying nonzero residues. The proof uses a weighted harmonic distribution to preserve control even when many small primes also miss zero.

## Sieve weight

Fix 0<ε<1/20, L=log H, Q=H^(1/4−ε). Choose a missed class a_l for each prime l≤Q. Use F and D from [escape](escape.md) at level Q. Thus

    h_l(n)=(1−l 1_{n≡a_l})/(l−1),   F(n)=∑_{d≤Q squarefree} ∏_{l|d} h_l(n),
    D=∑_{d≤Q squarefree} 1/φ(d) ≥ log Q.

On X, F=D. The large sieve gives ∑_{n≤H} F(n)² ≤ (1+o(1)) HD. We prove

    ∑_{pm≤H, p prime >√H} F(pm)² ≥ (log 2−O(ε)−o(1)) HD.          (1)

The products are distinct and excluded from X. Subtracting and sending ε to zero proves the claim.

## Averaging over the large prime

Let U(m) be the average of F(rm)² when r has independent uniform nonzero residues modulo every prime through Q. Choose a smooth nonnegative function w(v) on [0,∞), equal to 1/(1−v) up to v=1/2−3ε/2 and decreasing smoothly to zero via a cutoff by v=1/2−ε, with w(v)≤1/(1−v) below 1/2. We claim a lower bound on the left of (1) of

    (1−O(ε)−o(1)) H/L ∑_{m≥1} U(m) w(log m/L)/m − o(H).

Use geometric boxes in m of ratio 1+ε through H^(1/2−ε). In a box M≤m<(1+ε)M use √H<p≤H/((1+ε)M). The prime count by the prime number theorem is at least (1−O(ε)−o(1)) H w(log m/L)/(mL) for each m. Thus it suffices to justify replacing F(pm)² in each box by U(m) with aggregate error o(H).

Expansion in residue indicators gives terms 1_{pm≡a_d mod d} at squarefree d≤Q² with coefficients O(3^ω(d)L^4). Indeed for F each subset d of the indicator factors has absolute coefficient at most (d/φ(d))∑_{j≤Q} μ²(j)/φ(j)≪L². For the square there are at most 3^ω(d) ways of realizing an lcm.

For d=gh with g=gcd(a_d,d), the congruence requires g|m and gives one reduced class for p(m/g) mod h. Its expected count is 1/φ(h) times the number of pairs with g|m and (m/g,h)=1. For each g≤(1+ε)M, the sum of absolute errors over h≤Q²/g, weighted by 3^ω(h), is ≪_{A,ε}(H/g)L^(−A) for any fixed A. Here are details.

* Put J=M/g, P=H/M. If J≤H^ε, use [Bombieri–Vinogradov](https://pub.math.leidenuniv.nl/~evertsejh/Chapter%2011.pdf) for p separately for each eligible j=m/g. The level Q²/g is ≤√P H^(−3ε/2), since M≤gH^ε. At the lower endpoint √H one may instead sum the elementary bound O(√H/h+1+√H/φ(h)) for the discrepancy, negligible compared with P/L^A since P≥H^(.5+ε). At the upper endpoint replacing Li by the actual count costs negligible error by the prime number theorem.
* For J>H^ε apply the character proof in [boxes](boxes.md) with lengths J,P and product H/g. The principal term is exactly the indicated expectation. The p factor is unrestricted by the modulus since p>√H. For conductor r≤L^B, the j character sum with (j,s)=1, s=h/r, is O(r τ(s)) by inclusion-exclusion and periodicity. The total small-conductor error is ≪P L^(2B+2). For larger conductors R<r≤2R the same two multiplicative large sieves as in boxes give ≪√(H/g) R+(H/g)(1/√J+1/√P+1/R) for fixed s. Here Q²/g≤√(H/g) H^(−2ε), and B can be chosen arbitrarily large. Both estimates give arbitrary logarithmic saving after dyadic and s summation.
* In either case insert the weights by Cauchy–Schwarz. The unweighted error for each h is ≪(H/g)/φ(h) by uniqueness of pj and the trivial count in a class. Summing with 9^ω(h) costs O((H/g)L^9).

Summing against 3^ω(g) costs only another O(L³) logarithmic factor relative to H. There are O_ε(L) boxes. This proves the replacement.

## Harmonic average without endpoint errors

Write u_l=log l/L. To average U(m) in the display above, start with the finite formal polynomial P in the variables z_l obtained by averaging F² with independent hit probabilities z_l/l at the chosen residues. Each variable enters at most linearly. Let G be the primes with a_l=0. Write

    P(1+e) = ∑_J c_J ∏_{l∈J} e_l,        c_empty=D.

For f(v)=∫_v^∞ w(y)dy and Δ_u f(v)=f(v+u)−f(v), we claim

    (1/L)∑_m U(m) w(log m/L)/m
        = ∑_{J⊆G} c_J (∏_{l∈J} Δ_{u_l}) f(0) + o(D).            (2)

This avoids applying a fixed-modulus density asymptotic in classes whose gcd with the modulus is large.

To verify (2), take s=1+it and write w(v) by Fourier inversion as a superposition of exp(−sv) with rapidly decreasing coefficients, extending exp(v)w(v) smoothly with compact support to the negative axis. For each such exponential the Dirichlet series divided by L equals

    ζ(1+s/L)/L · P(1+e),
    e_l=exp(−s u_l)−1 on G,    e_l=(1−exp(−s u_l))/(l−1) otherwise.

Indeed under the normalized multiplicative weights of m, the probability l|m is exp(−s u_l)/l. On the other residues multiplication by r is uniform on the units. This identity for complex s follows by absolute convergence.

For each fixed s, replace ζ(1+s/L)/L by 1/s with error o(1) and discard the e_l outside G at cost o(D) in the polynomial, since their absolute weighted sum ∑ |e_l|/(l−1) is O_s(1/L). To justify integration, expand the two divisor indices of F². Outside J they must agree since the unperturbed h_l has mean zero. Inside J each prime occurs on the left only, right only or both, with respective derivatives

    −1/(l−1),    −1/(l−1),    (l−2)/(l−1)².

Consequently ∑_J |c_J|∏|e_l|≤D exp(3∑ |e_l|/(l−1)), and the terms involving any discarded prime gain the additional factor 3∑_{l outside G}|e_l|/(l−1). The exponential bound grows at most polynomially in |s|, uniformly in H, by summing min(2,|s|u_l)/(l−1) on either side of u_l=1/|s| using Mertens. Also |ζ(1+s/L)|/L≪1. Dominated convergence thus justifies the replacements after normalization by D. Multiplication by exp(−s u_l)−1 now corresponds to a forward difference, and 1/s integrates the exponential from v to infinity. This gives (2).

## Sign and size of the corrections

If c_J≠0 then ∑_{J} u_l≤2 log Q/L ≤1/2−2ε. Throughout this range f(v)=f(0)+log(1−v), with f(0)≥log 2−O(ε). Every nonempty difference in (2) is negative. We show the sum of all corrections is nonnegative for sufficiently large H.

Group by the common squarefree divisor b outside J on the two sides. Its weight is 1/φ(b). Put y=log(Q/b)/L≤1/4 and E_b={l∈G:l∤b, u_l≤y}. For l∈J⊆E_b, factor out 1/(l−1) and assign l to left, right or both with respective weights −1,−1,r_l=(l−2)/(l−1). Keep only assignments with sum of u_l on each side ≤y. Put

    A_b = ∑_{l∈E_b} (2−r_l) u_l/(l−1).

* For j=|J|=1 the gain is at least A_b by −log(1−u)≥u.
* For j=2 the assignment sum is (2−r_l)(2−r_k) when both fit together, and 2 otherwise. The absolute second difference is log(1+u_l u_k/(1−u_l−u_k))≤2u_l u_k. The loss is at most 2A_b²≤(1/2+o(1))A_b, since A_b≤y+O(1/L) by Mertens.
* For j=3 the assignment sum is nonpositive. If all three fit together this follows by multiplication. Otherwise let m be the number of feasible unordered pairs. With no doubled prime there are 2m negative assignments. With one doubled prime there are at most m(m−1) positive assignments of weight ≤1. Two doubled primes would force all three onto one side. Since m≤3 the claim follows.

For j≥4 keep only positive assignments. The magnitude of the difference is at most

    (j−1)! (∏ u_l) B_j,     B_j=2(2^(j−1)−1)/(j−1).

Indeed the derivative integral averages (1−∑u_l t_l)^(−j) over independent t_l uniform on [0,1]. Jensen with weights proportional to u_l, then ∑u_l≤1/2, bounds this by ∫₀¹(1−t/2)^(−j)dt=B_j.

Sum over ordered tuples and divide by j!. Charge the first prime to A_b and relax its two capacity costs to zero. For each of the remaining n=j−1 slots assign left, right or both. If k slots are assigned to exactly one side, the first prime has one possible positive-sign completion when k is even and two when k is odd. For fixed j the weights u_l/(l−1) on the remaining slots are bounded for upper sums by Lebesgue measure on [0,1/4] up to o(1), by Mertens for all primes and enlargement allowing repetitions. The boundaries of the fixed polytopes have measure zero. The combined volume bound is

    (1/4)^n V_n,   V_n = ∑_{k=0}^n (1+(k mod 2)) binom(2k,k)/(k!(n−k)!).

In fact for a left-only, b' right-only and d doubled slots, integration over the doubled simplex gives volume (1/4)^n (a+b')!/(n! a! b'!). Multiply by n!/(a! b'! d!) and sum using the central binomial identity.

Thus the total j≥4 loss relative to A_b is bounded by

    ∑_{j≥4} B_j V_{j−1}/(j 4^(j−1)) + o(1) < 0.32.

Interchange with the limit is legitimate uniformly in b. Before using the simplex volumes, each term is bounded by B_j 3^j(1/4+O(1/L))^(j−1)/j, a summable majorant for all sufficiently large H. The numerical series has V_n≤2·5^n/n!, so its tail is elementary. See [rational check](check_smooth.py).

The first-order gain pays for all losses for every b, including A_b=0. This proves (1) and the theorem.

## Scope

The proof uses the product structure p times a free cofactor in the excluded set. In contrast to [smooth-number distribution results with a prescribed residue parameter](https://resolve.cambridge.org/core/services/aop-cambridge-core/content/view/D8E4EE07BDAA6D41CCD8C5455D81CD7A/S0010437X2500747Xa.pdf/smooth_numbers_in_arithmetic_progressions_to_large_moduli.pdf), the argument must allow varying CRT classes with arbitrary gcd. No priority or formal verification is claimed.

## A uniform consequence with no smoothness assumption

For every admissible set X in H consecutive integers and every integer t in this interval, at most

    (4(1−log 2)+o(1)) H/log H

members have nonzero √H-smooth distance |x−t|. Indeed split at t and consider positive distances on each side of length Y. For Y comparable to H, apply the theorem through √Y. Any residual distance is divisible by a prime √Y<p≤√H. The admissible distances divisible by p count ≪Y/(p log Y) by the ordinary large sieve on quotients missing a class at all primes away from p. Mertens makes their total o(H/log H). Sides Y=o(H) contribute o(H/log H) by the ordinary large sieve, or trivially when Y≤√H. These estimates are uniform by passing to subsequences with Y/H convergent.

Thus a family at the leading constant two would have at least (4 log 2−2+o(1)) H/log H members at distances with a prime factor exceeding √H from **each** integer t in the interval. This holds whether or not the chosen missing residues are aligned.
