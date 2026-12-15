# Pascal-row pair sums

[All rows through span eight](spans.md) gives a complete classification for those spans. Run `python3 -B verify_spans.py` here using the standard library. [Unequal endpoint gaps](unequal.md) includes the wider one-sided exclusion through span 96. The unrestricted OEIS question remains open in this work.

## Balanced equal sums in Pascal rows

[OEIS A394957](https://oeis.org/A394957) asks which rows admit a repeated unordered pair sum among their distinct coefficients. This partial result concerns equal endpoint gaps. Neither the whole conjecture nor priority is claimed. The proofs are mathematical drafts with a reproducible computer-assisted exclusion, without Lean verification.

On the increasing half-row, write an equality with outer indices j−d,j and inner indices j−a,j−b, where 1≤a≤b and d=a+b. Thus the outer-to-inner gaps on both ends equal a. The total span is d. The equality is precisely vanishing of the coefficient below. When b≤2 only the r=2 term in the expansion survives, so the equation is exactly (n+d−2j)²=n+d, giving the familiar square offsets, including small rows subject to j≥d.

**Results.** For b≥3 the row satisfies n+d<10000d⁴. For every span d≤32 there are no such balanced collisions with b≥3. Unequal endpoint gaps and larger spans remain open here. A [prior reduction](https://github.com/lefttosolve2/open-math-agents/pull/265035) motivates the split into equal and unequal gaps. The proof below is independent of its bounds.

## Uniform cutoff
Suppose a,b>0, d=a+b≤j≤n/2, m=n+d, z=m−2j, u=z²−m, and the coefficient of x^j in (1+x)^n(1−x^a)(1−x^b) vanishes. If max(a,b)≥3 then **m<10000d⁴**.

Assume m≥10000d⁴, so d≥4. Split (1−x^a)(1−x^b) as (1−x)² times the two geometric sums. For 0≤h<a, 0≤k<b, the corresponding coefficient has sign given by (n+2−2(j−h−k))²−(n+2) by expanding the second difference. All quantities before squaring are positive. Therefore z−d+2≤√(n+2)≤z+d−2. This implies |z−√m|≤d and |u|≤3d√m≤0.0075m.

Put P_r=r![t^r](1+t)^{m−j}(1−t)^j, with (m)_r the falling factorial, and let W_r be the sum of choose(a,k)choose(b,l)/(ab) over odd k,l with k+l=r. Expanding 1−x^a via ((1+x)+(1−x))^a−((1+x)−(1−x))^a divided by 2^a, and likewise for b, gives the vanishing equation

    0=∑_{even r≥2} W_r m(m−1) P_r/(m)_r.

Indeed the normalized x^j coefficient of (1+x)^{m−r}(1−x)^r equals P_r/(m)_r, by symmetry of the hypergeometric counts when sampling r objects from a set with j marked ones, or vice versa. Here W₂=1, W₄=A, W₆=B, with

    A=A_a+A_b, B=B_a+B_b+A_a A_b,
    A_x=(x−1)(x−2)/6, B_x=(x−1)(x−2)(x−3)(x−4)/120.

By binomial convolution W_r≤d^{r−2}/(r−2)!, and A≤d²/6. The generating function gives P₀=1, P₁=z, P₂=u and P_{r+1}=zP_r−r(m−r+1)P_{r−1}. From |z|≤2√m and |P₂|≤m obtain |P₃|≤6m^{3/2}, then |P_r|≤r!m^{r/2} for r≥2 by induction (the next step costs at most 3r!). Since (m)_r≥m^r(1−d²/(2m))≥m^r/2 for r≤d, the contribution from r≥8 is at most

    (2d⁶/m²) ∑_{r≥8} r(r−1)(d/√m)^{r−8} ≤ 120d⁶/m².

The recurrence yields

    P₄ = −2m²+(2−4u)m+u²+8u,
    P₆ = 16m³+(18u−80)m²+(−12u²−130u+64)m+u³+40u²+184u.

With |u|/m≤0.0075 these have absolute value at most 3m² and 17m³. Write D_r=(m−2)⋯(m−r+1). Then D₄≥0.999m² and D₆≥0.999m⁴. Consequently |u|≤4A+18B/m+120d⁶/m²≤d². With this stronger bound,

    |P₄/D₄+2+(4u+8)/m| ≤ 5d⁴/m²,
    |P₆/D₆−16/m| ≤ 60d²/m².

For the first estimate the numerator after adding the correction is u²−12u−28+(24u+48)/m. For the second, use 0≤m⁴−D₆≤14m³ and the displayed P₆. Thus

    (1−4A/m)(u−2A)=8(A²+A−2B)/m+E,    |E|≤130d⁶/m².

The numerator 8(A²+A−2B) equals (8/90)∑_{x=a,b}(x²−1)(x²−4), counting each parameter separately. It lies between d⁴/400 and d⁴, since the larger x is at least d/2 and at least 3. The error relative to the main term is at most 52000d²/m≤0.325. Hence 0<u−2A<1/3, impossible because u is integral and 2A is a multiple of 1/3. This proves the cutoff for the balanced equation. We now treat the remaining range for balanced spans through 32.

## A small search region for u

Write M=n+2. The second-difference sum above is a weighted average of y²−M equal to zero, where y=z+2(h+k)−d+2, with weights choose(M,(M−y)/2). Each offset l=y−z occurs with the same multiplicity as −l by reflection. The smaller y has the larger weight, so M≤z²+d² by pairing. This gives u≥−2d². If z≤5d then u≤25d² immediately.

Otherwise M≥(z−d)² by the sign bracket. In a pair z±l with l>0, the log of the ratio of the larger to smaller weight is at most

    l log((M+z+d)/(M−z−d)) ≤ 2l(z+d)/(M−z−d) ≤ 6l/z,

by the l successive binomial ratios and z>5d≥20. The difference of the weights divided by their sum is at most half this log (tanh x≤x). Hence the pair's mean square is at least z²+l²−6l². This gives M≥z²−5d² and in particular u≤25d² in all cases.

## Exhaustive check

Run `python3 check.py` here with a C++17 compiler. For each d from 4 to 32 and each 1≤a≤b=d−a with b≥3, [the sieve](sieve.cpp) uses even u in [−2d²,25d²] and d≤z≤101d². Indeed m=z²−u, j=(m−z)/2, and the sign bracket gives z≤√m+d. The code requires j≥d and m<10000d⁴. After division by choose(m,j) and multiplication by (m)_d, the exact integer equation reads

    (m−j)_d + (j)_d − (j)_a (m−j)_b − (j)_b (m−j)_a = 0.

For each of twelve odd primes the table tests this polynomial using j=(m−z)/2 modulo the prime. No factorial division is performed modulo a prime. For each u the shortest list of allowed z residues for one prime seeds all its progressions, then every other modulus is tested. Zero survivors means every candidate was excluded by a necessary condition. Signed 64-bit integers hold z² and the row bound. Table products use residues below 158 and fit signed 32-bit integers.

The [control](check.py) runs the same sieve on (1,1), (1,2), (2,2) inside the same artificial cutoff and compares every returned quadruple with the exact square families. The run recovered all 2,890 expected controls and no extras. Zero candidates survived across the other balanced spans through 32.

The coordinator derived the expansion and sieve. The literature investigator independently checked the recurrence and supplied explicit error bounds.

## Unequal gaps

[Proofs and reproducible searches](unequal.md) cover the two possible orders of the endpoint gaps.
