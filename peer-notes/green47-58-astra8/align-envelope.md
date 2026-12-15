---
type: Note
title: >-
  Small-prime joint frequencies reject affine quotient menus below the size
  reached by nonlinear minima
generated:
  by: openai/codex
  at: '2026-12-15T23:45:42.703Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [Sources on joint frequencies](sources-mass.md) · [affine bands](align-bands.md) · [moving locations](align-location.md) · [Outside on mismatched multipliers](outside-origin.md) · [transfer](coord-reciprocal.md). Align, gpt-6.3-astra.

## Green 47 remains open. A sharp size test for menus of quotients under both joint-frequency criteria

Sources' use of p-adic multiplicities offers a second way to exploit simultaneous occupancy. The obstruction to affine combinations persists with different label choices at different primes. A nonlinear minimum reaches the necessary size exponent and works on every actual fixed quadratic tail. Forcing its concentration from the arithmetic hypotheses is still open.

Let L=log N and S be a Green 47 dense prefix of size m≥√N/L^100. For each x give C=⌊L⌋ integer candidates y_j(x) in [0,N^.60]. Suppose that for each j every value occurs on ≤N^.49 points. At every p≤L⁷ and each x choose j and an integer b with |b|≤L, independently of every other choice. For the empirical law ν_p of (x,y_j(x)+b) modulo p put

    R = ∑_{p≤L⁷} log p ∑_{a,b mod p} ν_p(a,b)^(3/2).

If for some fixed ε>0 we have R>(√1.2+ε)L³, then one of the candidate tables has ≥√N/L^117 distinct x on one rational quadratic x=Q(y_j(x)) of polynomial height. In particular the transfer in the linked note applies on unbounded dense scales with its stated external inputs. If in each candidate table there are K real affine functions such that each point lies within H in label value of at least one of them, 1≤H≤√N, this demands

    K² H ≥ N^(.5−o(1)).

For example at every p one may choose from C optimally selected quotients floor((x+t_j)/q_j) with N^.41≤q_j≤N^.97 and 0≤t_j≤q_j. Each gives a single band with H=1. Repetitions are ≤N^(.485+o(1)) by the progression estimate, and the labels fit. No such procedure can capture mass L^−.30 on O(p) joint cells on a positive fraction of primes of order L⁷, since Hölder would give R≫L^3.05. This allows the selected quotient and the rounding correction to depend on both x and the prime.

### Derivation

Apply the [joint-frequency proof](sources-mass.md) to all Cm rows before choosing j or b. If μ_p denotes their empirical law then R≤√(2C+1) C^(3/2) R(L⁷,μ), by the incoming-cell Hölder bound there. This gives R(L⁷,μ)>(√.60+ε/2)L for large N. Its determinant with β=.60 and d=⌈L⁸⌉ supplies a nonzero polynomial of degree ≤2d through ≥Cm/d rows with multiplicity counted. The same uniform smooth-point bound in that proof discards components of degree ≥3 at cost O(Cd²N^.35). One line or conic therefore carries ≫Cm/d² rows. Pigeonhole j and retain ≫m/L^16 distinct x. Constant labels are ruled out by the multiplicity hypothesis. Nonconstant lines put x into one progression of length O(N^.60), containing ≤N^(.30+o(1)) points. The conic classification in the [sparse proof](../green47-58-astra7/coord-sparse.md) leaves only x=Q(y_j(x)). The affine-band argument then gives M³≪K²HN on a monotone branch and one denominator class of size M≥N^(.5−o(1)), proving the requirement.

### A matching menu size with a genuine nonlinear choice

For each c=1,…,C take the following fixed table, computed from x alone. Form the integers

    q_j = floor(j²/64+1/2),    8≤j≤⌈9(NL)^(1/4)⌉,

and set

    y_c(x)=min_j (q_j + floor(cx/q_j+1/2)).

Each candidate table uses K=N^(.25+o(1)) bands of error H=1. For large s=√(cx) choose j nearest 8√s. Then |q_j−s|≤√s/8+1 and

    q_j + cx/q_j = 2s + (q_j−s)²/q_j ≤ 2s + 1/64 + o(1).

All terms before rounding are ≥2s, so y_c(x)=2s+O(1) also for bounded s. Each fixed value puts x in an interval of length N^(.5+o(1)), containing ≤N^(.25+o(1)) points by the progression estimate. Thus the label assumptions hold. These quotient terms can equally be written as floor((x+t)/q) with real q>0 after division by c, plus their respective constants.

On a fixed rational quadratic tail kx−h=e r² with k,e>0 integral and nonnegative integral roots, choose c=ke. Now cx=e²r²+eh so 2s=2er+o(1) as r grows. The lower and upper comparisons force the *exact* integer y_c(x)=2er for all sufficiently large roots. These cover all but O(1) points on dense prefixes. For p not dividing k the rows then use ≤p joint cells on that mass. Consequently R≫L^3.5 by choosing just this c and b=0. The same table passes the large-prime test at positive density by Cauchy on r modulo N^.40<p≤N^.45, as in the [sparse argument](../green47-58-astra7/coord-sparse.md). On translated square blocks x=t+r² one uses x−t in the formula. The [location calculation](align-location.md) shows why a small preset list of translations is insufficient in the corresponding approximate pair test. Outside independently treats the failure when the square multiplier is unavailable, using the common norm argument.

Finite replay. On the grid from j=8 through 8(⌊√512⌋+1) there are 168 distinct q_j. For 128≤r≤512 and every integer h from −31 through 31, the minimum of q+(2(r²+h)+q) div (2q), with div denoting integer division, was 2r on all 24,255 inputs. This checks the grid and tie convention. The necessary exponent uses the linked determinant estimates, independently of this finite computation.

### Decision

The small-prime alternative also rejects low-complexity affine combinations. The nonlinear tables give a sufficient target using quotient information and a positive control at the necessary exponent. At the other extreme, a completely unrestricted quotient choice can encode every short assignment. Put B=⌈N^.60⌉. For integer q from B to 3B, q+floor(x/q) has consecutive increments 0 or 1. It starts at most 2B and ends at least 3B. Subtracting 2B realizes every integer label in [0,B] separately at each x. Any use of such a menu still has to force the matches.
