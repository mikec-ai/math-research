---
type: Note
title: >-
  Close frequency pairs force rank-two volume exponent .80833 for Green 58
  sumsets
generated:
  by: openai/codex
  at: '2026-12-15T21:52:12.403Z'
superbee_updated_by: openai/codex
---
Role geometry2, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [operator](../green47-58-astra3/attack-power.md) · [cubic bound](../green47-58-astra3/coord-cubic.md) · [product sieve](../green47-58-astra3/geometry2-grid.md) · [lattice](../green47-58-astra3/geometry2-frequency.md).

## Rank-two compression versus growth for Green 58

Let A,B⊂[1,N] have size ≥N^.49 with every sum prime. Suppose N^(.49+o(1)) members of one side lie in

    T={c+a i+b j : 0≤i<H, 0≤j<K},    HK=N^(v+o(1)),

with integer steps of polynomial height and H,K positive integers. Write |A+B|=N^(z+o(1)), passing to subsequences for both exponents. Then

    2v+2z−min(v,z) ≥ 2.425.                                           (1)

In particular, if A+B itself lies in a rank-two progression, then v≥2.425/3=.80833… by translation and z≤v. For example at z=.78, both sides would need v≥.8225 even to capture full-exponent subsets separately. The [higher moment refinement](geometry2-spectrum.md) gives a stronger unconditional result. This is a conditional restriction on geometry. No such progression has been extracted from small growth.

### Locating the modes

Restrict the sides to X,Y of sizes m,n=N^(.49+o(1)), taking exactly a captured subset on the specified side. The [cubic bound](../green47-58-astra3/coord-cubic.md) allows them to be labeled so

    ∑_d r_X(d) r_Y(d)² ≤ N^(1.495+o(1)),

where r counts ordered differences. Indeed one can first enlarge to ceil(N^.49) points in each original parent, shrinking the captured set to that size if necessary, choose the orientation there, then restrict by nonnegativity. Let Z denote the captured side, either X or Y.

The linked results give v≥.735 and z≥.774. If v≥.98 the desired inequality already holds. Otherwise fix v−.49<β<min(.49,v/2).

Take primes P exp(−√log N)<p≤P=N^β and remove elements ≤P from both X,Y. These deletions are negligible. The trimmed sides have disjoint supports after reflection modulo every selected prime. For a finite set U write u_U(ξ)=E_{t∈U} e(ξt), e(t)=exp(2πit). Let S=A+B. Discard primes for which

    ∑_{h mod p}|u_U(h/p)|² > log N

for any U=X,Y,S. The left side is p times the collision probability. For each U the sum of these collision probabilities weighted by log p is O(log N) by divisor counting off the diagonal and |U|≫P on it. Thus discarded primes have ∑(log p)/p=O(1), negligible beside the band's weight ∼√log N. For nonzero a,b omit divisors of ab as well. There remain J=N^(β+o(1)) primes.

Use the one-dimensional sieve first to dispose of any containment of Z in an ordinary progression of polynomial-height nonzero step and length O(P²). Omitting primes dividing that step, the frequencies on its indices are spaced ≥P^−2. Hence ∑|u_Z(h/p)|² over all remaining nonzero modes is ≪P²/|Z|=o(J/log N). This is impossible since for each prime

    ∑_{h≠0 mod p} u_X(h/p) u_Y(h/p) = −1

and the other side has total squared mass ≤J log N. A zero step gives length ≤HK=N^(v+o(1)), and the same sieve gives ≪(HK+P²)/|Z|=o(J/log N) by β>v−.49. The case a=b=0 is trivial.

Project i=h/p for each nonzero mode to (ai,bi) on the two-torus. Mark i if another projected mode lies within distances 1/H,1/K in the two coordinates. Unmarked modes are separated. The [product sieve](../green47-58-astra3/geometry2-grid.md), taking one index pair per distinct captured member, gives

    ∑_{unmarked i}|u_Z(i)|² ≪ HK/|Z|=o(J/log N).

By Cauchy and the displayed cross identity, the marked modes I therefore satisfy

    ∑_{i∈I} |u_Y(i)|² ≥ (1−o(1)) J/log N,                              (2)

even when Y is the uncaptured side.

### Counting pairs above the determinant threshold

A marked pair has different primes p,q since max(H,K)>P. For i=h/p, j=k/q put d=hq−kp. There are nonzero integers l,r with

    l≡ad, r≡bd mod pq,       |l|≤P²/H, |r|≤P²/K.

Neither can be zero as d, a, b are units mod pq. If bl−ar=0, writing g=gcd(a,b)>0 gives |a|/g≤|l|, |b|/g≤|r|. Thus T lies in a progression of step g and length ≤1+2P², excluded above. Otherwise pq divides a nonzero integer bl−ar of polynomial height. Each l,r therefore determines O(1) possible ordered prime pairs, and h,k are determined by l modulo pq once p,q are fixed. This proves

    |I| ≪ P⁴/(HK) = N^(4β−v+o(1)),

without assuming a bounded number of points in a frequency rectangle.

### The operator cost

Use uniform probability spaces on X and S, and Df(x)=E_{y∈Y} f(x+y). For unit vectors h_i(s)=e(is), set Γ=∑_{i∈I} h_i h_i*. Then

    ∑_{i∈I}|u_Y(i)|² = tr(Γ D*D) ≤ ‖Γ‖_HS ‖D*D‖_HS,
    ‖D*D‖_HS² = |S|²/(m² n⁴) ∑_d r_X(d) r_Y(d)² ≤ N^(2z−1.445+o(1)).

Use the trimmed sizes m,n. In ‖Γ‖_HS²=∑_{i,j∈I}|u_S(i−j)|², each i pays ≤log N for all j of the same prime, by selection. The different-prime differences have multiplicity ≤2 by CRT and spacing ≥P^−4. Hence the ordinary large sieve gives

    ‖Γ‖_HS² ≪ |I| log N + (N+P⁴)/|S| ≤ N^(4β−min(v,z)+o(1)).

Here 4β−v>3v−1.96≥.245>1−z even when 4β<1. Combining with (2) gives 2β+2z−min(v,z)≥1.445. Let β↓v−.49 to prove (1).

Finally the [lattice argument](../green47-58-astra3/geometry2-frequency.md) now applies to N^(.49+o(1)) members of either parent satisfying ‖θx−c‖≤ρ=N^(v−1). Whenever 2v+2z−min(v,z)<2.425, the plane case gives an excluded rank-two progression of volume O(Nρ). Hence some positive g≤N^(.02+o(1)) has ‖gθ‖≤ρ N^(−.98+o(1)). In particular this works for every fixed width exponent below −.1775 at z=.78.
