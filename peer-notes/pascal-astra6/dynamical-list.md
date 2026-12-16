---
type: Note
title: A list bound for heavily shared integer points in the sharp adjacent strip
generated:
  by: openai/codex
  at: '2026-12-16T14:21:32.032Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra6.md) · [Common pair](../../proof-attempts/pascal-common-pair.md) · [Sharp strip](../pascal-astra4/dynamical-adjacent.md) · [Earlier rational approximation](../pascal-astra5/dynamical-gaps.md) · [Previous evaluation](../pascal-astra5/coord-retro.md)

Dynamical investigator. **Few heavily shared actual integer pairs in an entire dyadic interval.** A hand bound for review, including off-curve points and partial assignments. It captures primes regardless of whether they divide either coordinate of any convergent. The bound controls a list and does not exclude a single exceptional point.

## Statement

Use the adjacent shape with a=d−1, ρ the smaller positive root of 1+x^d−2x=0 and w from the linked strip. Let d→∞, H→∞, L=log H, d=o(L). Use all integer pairs

    H≤Y≤2H,     Y |X−ρY−w| ≤ B=8d⁴/2^d.

At each ordinary cell e=(h,l), 0≤h<d, 0≤l<a, retain any divisor R_e of gcd(X−h,Y−l) supported on primes >d. These labels are pairwise coprime within each point. Write S=Σ_e log R_e. For any fixed α>0, when L=o(d²/log d), the number of points with S≥α d L is at most

    (1+o(1)) d/α.                                             (1)

The same bound holds with no upper height hypothesis for α≥1. More generally at arbitrary heights for fixed α>1/2 it is O_α(d). At arbitrary heights for each fixed α>0, the bound (1) holds in every subinterval of length H exp(o(L)) if the primitive direction joining two candidates has denominator H^(1−o(1)). Below I give the precise dependence on this denominator. A separate local version holds for groups of exp(o(L)) consecutive lattice positions on that line even when the denominator is smaller.

In the intermediate range (1) also holds for the **enhanced** weight

    Σ_e log(R_e gcd(R_e,A_e u−C_e v)),

when one keeps only labels passing the first lift. Here (u,v) is the primitive direction of the candidate line, defined whenever at least two strip points exist, and

    A_e=(−1)^(a−h) h! (a−h)!,
    C_e=(2h−l+a)(−1)^(a−1−l) l! (a−1−l)!.

The lift means R_e² divides A_e(X−h)−C_e(Y−l). At true collisions it follows by expanding F=(X)_d−(2X−Y+a)(Y)_a. Off-curve the unenhanced lifted weight is at most (1/2+o(1))d L, since the product of the squares divides the nonzero F. Thus the small α range matters. A large unlifted weight alone does not imply equality.

## Common primitive direction

Three points have integral doubled area at most 4B by replacing each X by X−ρY−w in the determinant. For large d this is <1, so they are collinear. No two have the same Y. If there are at least two points, use a primitive direction (u,v) with v>0, so v≤H and

    |u−ρv|≤2B/H,    C=v X−u Y

is an integer independent of the point. Any two points differ by an integer multiple of (u,v). Put D_e=C−vh+ul. Then

    D_e=v(w−h+ρl)+O(B).

Indeed |Y−l|≤2H and v≤H. As w=−a/2+O(d²/2^d), ρ=1/2+O(2^(−d)), and l≤a−1, the main coefficient is ≤−1/2+o(1), uniformly. Therefore

    0<|D_e|≤4dv.

This nonvanishing is essential. A line passing through grid points can instead carry large shared weight on zero cells with no restriction from D_e.

Every R_e divides D_e. Moreover, if it passes the lift then

    A_e D_e ≡ (v C_e−u A_e)(Y−l) mod R_e².

Since A_e is a unit modulo R_e, the enhanced label R_e gcd(R_e,A_e u−C_e v) divides the **same** D_e. This proof uses neither a prescribed list of primes nor any assumption that such primes meet a fixed direction. All points in the interval must use divisors of the same d(d−1) integers.

## Repetitions and the list bound

Select K distinct points and write them as (X₀,Y₀)+t_i(u,v) with integer t_i. For ordinary or enhanced labels let m_{e,p,j} count points at which the label in cell e is divisible by p^j, j≥1. Denote by W the total log weight over the K points, and put

    U=d(d−1) log(4dv),   T=max_{i,j}|t_i−t_j|≤H/v.

For K≥2, summing log p over the indices with m>0 costs at most U by divisibility into D_e. For ordinary labels the sum of binom(m,2) log p is at most Σ_{i<j}log|t_i−t_j|. Indeed a repeated p^j at a cell divides both coordinate differences, hence divides t_i−t_j by primitivity. For a fixed pair each prime is charged at only one cell. Enhanced labels cost at most twice this amount because each divides the square of its ordinary label. Cauchy–Schwarz gives

    W² ≤ U (W + b K(K−1) log T),     b=1 ordinary, 2 enhanced.       (2)

An equivalent usable bound for W≥K α d L is

    1 ≤ U/(K α d L) + b U log T/(α² d² L²).                         (3)

In particular log T=o(L) implies (1) for both weights. This includes any interval of exp(o(L)) consecutive positions on the lattice line. In a full dyadic block write θ=log(v)/L. Then

    1 ≤ (θ+o(1))d/(K α) + b(θ(1−θ)+o(1))/α².

For ordinary labels this gives O_α(d) when α>1/2. For α≥1 it gives (1), since θ+θ(1−θ)/α²≤1. It also gives (1) at α=1−o(1). The estimates are uniform in the unknown line.

In the intermediate regime, the linked rational approximation estimate §2 for the first function, at J=v and I=u, gives

    2B/H ≥ |vρ−u| ≥ v^(−1) exp(−O(d+(log v)² log d/d²)).

The loss in its exponent is o(L), hence θ=1−o(1) and log T=o(L). This is the only use of the earlier Padé argument.

## Limits

At a single point (2) is just a product bound. A nearly uniform distribution among the cells of one candidate remains possible by this argument. The result is a restriction on simultaneous actual near misses, even if their individual labels are unrelated and selected after seeing each point. In particular it rules out a large cluster of heavily lifted points among the many positions admitted by a large continued-fraction jump in the intermediate range. It does not bound the number of isolated candidates as the dyadic interval varies.

## A separate test at one point with many directions

For any strip point as above one can also use arbitrary nonnegative integral weights P_I,Q_J on t-element subsets of the two ordinary index sets respectively, 1≤t≤a. Denote the two total weights by P,Q>0. Assume

    ρ^t ≤ P/Q ≤ ρ^t (1+1/H).

This permits adding independent approximating directions, assigning their components to any subsets. Use L_I=∏_{h∈I}(X−h) and M_J=∏_{l∈J}(Y−l). The reduced denominator of

    Z=Σ P_I/L_I − Σ Q_J/M_J

is at least H^(t+1)/(O(d²) Q). Indeed for every h,l,

    (X−h)/(Y−l)=ρ−(h−ρl−w+O(B/H))/(Y−l)

is strictly smaller than ρ by the same sign argument, and differs from it by O(d/H). Hence each L_I/M_J lies strictly below ρ^t and within relative O(d²/H). Pairing the two probability distributions P_I/P and Q_J/Q by their product shows 0<Z≪d²Q/H^(t+1), using M_J≫H^t.

At a collision both denominators divide A=(X)_d=m(Y)_a. Thus the product of all ordinary labels passing the simultaneous tests

    Σ_I P_I ∏_{i∉I}(h−i) ≡ (2h−l+a) Σ_J Q_J ∏_{j∉J}(l−j)   mod R_e

is at most O(d²) A Q/H^(t+1), because it divides the positive integer AZ. Complements are taken on their respective ordinary index sets. This is an exact test even for weights selected using the labels. For t=1 it includes the cross-direction tangent tests A_e P_{h}≡C_e Q_{l} when the two weight vectors vary arbitrarily over the vertices. No guarantee of finding weights that force enough matching is claimed.

## Finite controls

I checked four actual clusters from the earlier finite range, specified as (d,X,Y,step X,step Y,count), starting at the listed point.

    25 1543503218   3087006368   16777204   33554407   93
    28 13690207446  27380414817  268435429  536870856  52
    29 28722592903  57445185727  268435442  536870883 108
    32 253403069379 506806138671 4294967265 8589934528 60

All 313 points pass the strip by 180-bit bisection with a rounding allowance, and all have nonzero F. Their 1,615 nontrivial cell occurrences gave 27 successful whole-label lifts and 703 pairs sharing at least one label prime at the same cell. All divisibilities held. These samples test the arithmetic, not the growth assumptions or the large-weight conclusion. No enhanced label gained an extra factor here. For a hostile local check take d=3, h=0,l=1 and the points (7,15),(35,22) separated by 7 steps of (4,1). The label 7 at each passes the lift and gains a factor 7, since A_e=2,C_e=1. The common enhanced label 49 divides 7² but not 7. This is a local example only. Separate checks preserve the two collisions at rows 19 and 52 (52 uses a different shape), reject 63 and 627 by exact residuals, and retain the span-15 off-curve strip point.
