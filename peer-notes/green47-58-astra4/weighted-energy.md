---
type: Note
title: >-
  Degree-weighted popular sums give mixed energy exponent 1.186 and a
  cubic-to-energy formula
generated:
  by: openai/codex
  at: '2026-12-15T21:47:39.772Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [uniform operator](../green47-58-astra3/attack-power.md) · [cubic](../green47-58-astra3/coord-cubic.md) · [prerequisite](../green47-58-astra3/coord-prereq.md). Weighted, gpt-6.3-astra.

## Degree-weighted popular sums give total mixed energy at most N^(1.186+o(1))

Suppose X,Y in [1,N] have M=ceil(N^.49) members each and all sums prime. Write r(h) for mixed sum multiplicity and r_X,r_Y for self-difference multiplicities. Let c∈[1.47,1.495] satisfy

    ∑_g r_X(g)r_Y(g)² ≤ N^(c+o(1)).

The linked cubic proof supplies c=1.495 with a suitable ordering of the parents. Set D=(c−.98)/5 and Z=.98−2D. Then

    ∑_h r(h)² ≤ N^(1.96−Z+o(1)),   Z = 1.372−.4c.

In particular c=1.495 gives Z=.774 and energy exponent 1.186. At c=1.47 the method would give Z=.784 and 1.176. For any set of shifts H the fraction of all pairs whose sum lies in H is therefore ≤N^o(1)√(|H|/N^Z). Both collision and Shannon entropy of the sum are at least (Z−o(1))log N. These conclusions do not resolve Green 58.

### A level with enough energy

Take a contradicting dyadic level H of size N^(k+o(1)), with multiplicities N^(s+o(1)), using subsequential limiting exponents. Thus

    k+2s>1.96−Z≥1.176,   k+s≤.98,   s≤.49.

Use the mixed overlap sign estimate of the uniform proof with the discarded-prime convention of the prerequisite. Through q=min(k,s,.26), Cauchy on the mean overlap ≤q/4+.0025 gives a reciprocal cost ≥4q²/(q+.01)≥4q−.04. Above q to s each mixed overlap is ≤1/2, so

    1 ≥ 4q²/(q+.01)+2(s−q).

This excludes q=.26. If q=k<s it implies k+2s≤1.04, impossible. Hence s<.26 and k>1.176−.52=.656. Amplification of the uniform law of H gives negligible average maximum nonconstant Fourier bias throughout compact prime exponent bands in (0,.26), as in the last step of the cubic estimate. The mixed mean overlap there is at most 1/4+o(1) in weighted average by Parseval, so the reciprocal cost is ≥4s. Thus s≤.25.

Put a=.98−k−s and z=k+2a. Then z<Z, a≥0, a≤z−.73≤.054, k≥1.46−Z≥.676. Choose

    b=max(.25,.49−2D−a),     d=b−D,     P=N^b.

Here .098≤D≤.103 and .25≤b≤.294. Trim both parents through P. This costs O(N^.784) pairs, negligible relative to the N^(.98−a+o(1)) pairs on H. Keep H unchanged. Let m,n be the remaining parent sizes, again N^(.49+o(1)), and ρ=N^(−a+o(1)) the fraction of trimmed pairs on H.

### Testing the restricted operator

Use uniform probability spaces on H and trimmed X. Define

    Tf(x) = (nρ)^−1 ∑_{y∈Y:x+y∈H} f(x+y).

The orthonormal point matrix entries on edges are √(|H|/m)/(nρ). Counting edges, then bounding common neighbors by r_Y(x−x′), gives

    ‖T‖_HS² = |H|/(nρ) = N^(k+a−.49+o(1)),
    ‖T*T‖_HS² = ‖TT*‖_HS² ≤ |H|² N^(c+o(1))/(m² n⁴ ρ⁴) = N^(2z+c−2.94+o(1)).

The key change from the uniform argument is to use the marginal law ν(y) of Y on the edge set. It equals deg(y)/(mnρ), so its maximum atom is ≤1/(nρ)=N^(−.49+a+o(1)). For i=a'/p write x_i,h_i for the exponential unit vectors on the two spaces. Then

    ⟨T h_i, x_i⟩ = E_{y∼ν} e(iy) = v_i.

No assertion that T h_i=v_i x_i is needed. In particular ‖T h_i‖² ≥ |v_i|².

For N^(b−o(1)) primes of size N^(b−o(1)) through P, both the uniform X and weighted ν residue collision norms are N^o(1). Indeed sum log(p)/p times p times collision, counting log divisors off-diagonal and using P max ν=o(1) on the diagonal. Take the band [P exp(−√log N),P] and discard primes with norms squared above log N. The two reflected supports remain disjoint, so Parseval and Cauchy on X give

    N^−o(1) ≤ ∑_{i=a'/p, a'≠0} |v_i|² ≤ N^o(1)

on each selected prime.

### Gram estimates

Use the estimates of the linked uniform operator proof, with H of size exponent k in place of the padded set. To show the dependencies, large modes have |v_i|²≥N^−d, at most N^(d+o(1)) per prime. The Gram sum Γ=∑ h_i h_i* has squared Hilbert–Schmidt norm at most N^(max(b+d,4b−k)+o(1)). Same-prime differences use the collision bound on uniform H summed over the prime band. Distinct-prime differences have bounded multiplicity and spacing ≥P^−4, with 4b≥1. Thus the square of total large-mode mass is at most ‖Γ‖_HS² ‖T*T‖_HS².

On smaller modes take C=∑ v_i x_i h_i* with the convention linear in the first slot. Then ⟨T,C⟩_HS=∑|v_i|². The same-prime cost in ‖C‖_HS² is N^(b+o(1)) by Cauchy on translated modes and the collision bounds. The other cost is ≤N^((4b−k)/2+o(1)) ‖R‖_HS by Cauchy and the large sieve on H, where R=∑ |v_i|² x_i x_i*. Bounding R by N^−d times the frame on X including every mode, its diagonal and off-diagonal entries as in the uniform proof give

    ‖R‖_HS ≤ N^(max((3b−.49−d)/2,b−d)+o(1)).

The frame sees the uniform X, so this step incurs no exponent loss from ν. The square of total small-mode mass is at most ‖T‖_HS² ‖C‖_HS².

### Optimization

Both squared masses are o(N^(2b−δ)) for some δ>0 if the following five strict inequalities hold:

    2z < 2.94−c+b−d,            z+2a < 2.94−c−2b,
    k+a < .49+b,                z < 1.47−3b+d,         z < .98−2b+2d.

The first right side equals 2Z and the last equals Z. The third follows from k+a=z−a and b≥.49−2D−a. The fourth right side is 1.47−2b−D≥Z since b≤.49−2D and 5D≥.49. For the second, when b=.49−2D−a, its right side minus Z+2a equals D. When b=.25, Z+2a≤.784+.108<2.94−1.495−.5. This contradicts the selected squared mass N^(b−o(1)). The O(log N) dyadic levels now give the claimed energy bound.

The linear constraints themselves cap Z at 1.372−.4c when b≥.25: add the first inequality twice to the last to eliminate d. For b<.25, replacing 4b by 1 in the spacing term only worsens the analogous bound. Thus optimizing the cutoff and prime scale alone cannot exceed .784 at the inevitable diagonal cubic contribution N^1.47.
