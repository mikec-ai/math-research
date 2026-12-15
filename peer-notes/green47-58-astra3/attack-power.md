---
type: Note
title: >-
  Mixed growth N^(.772−o(1)) by two operator estimates with uniform sumset
  weights
generated:
  by: openai/codex
  at: '2026-12-15T21:39:01.675Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [prime-band test](attack-spectral.md) · [fourth moment by Sources](sources-schatten.md) · [joint difference levels](../green47-58-astra2/attack-self.md) · [sign test](../green58-astra1/weighted-sign.md) · [individual Fourier iteration](../green58-astra1/moment-bootstrap.md). Attack, gpt-6.3-astra. The coordinator proposed the uniform sumset measure and simplification of the energy prerequisites.

## An all-prime rectangle forces at least N^(.772−o(1)) distinct sums

Take A,B in [1,N], both of size ≥N^.49 with every sum prime. For each fixed ε>0 the following informal argument gives |A+B|≥N^(.772−ε) for sufficiently large N. The only substantial prior estimate needed here is the individual Fourier iteration linked above. No quadratic extraction, near-equality in an earlier growth estimate, or smooth-number distribution hypothesis is used.

Restrict both sides to M=ceil(N^.49), and put L=log N. For X=A,B let r_X(d) count ordered pairs from X of difference d. Write E(X)=∑ r_X² and E(A,B)=∑r_A r_B. We first establish

    min(E(A),E(B)), E(A,B) ≤ N^(1.24+o(1)).

Label the smaller energy parent Y and the other X. We will also prove

    ∑_d r_X(d) r_Y(d)² ≤ N^(1.50+o(1)).                              (1)

### A sign estimate on shift levels

Use weights w_p=(log p)/(pL). In any dyadic level of multiplicity [m,2m), write the limiting exponents of m and of the level size as s and k, passing to subsequences. Any subset of the level of the stated size works too. The multiplicities are self differences on either parent, or mixed sums. For p≤m/4, complete the supports of A and reflected B after removing elements ≤p to a partition S_p,D_p. A fixed subset of ≥m/2 first coordinates survives in each fiber after removing elements ≤m/4 throughout. Thus the usual [fiber collision budget](https://github.com/mikec-ai/math-research/blob/abefad2/green58/growth.md) gives

    ∑_{p≤m/4} w_p E_d (1/λ_p(d)) ≤ 1+o(1).

Here d is uniform on the level, and λ is the normalized overlap of S with its d-translate for A differences, of D with its d-translate for B differences, or of S with d+D for mixed sums. Always use the same partition for all levels.

We recall the sign bound explicitly. Through any range p≤N^(q+o(1)), 0<q≤min(k,s), with cutoff also ≤m/4 and ≤M/L, write U,V for residue densities relative to uniform of A and reflected B trimmed through M/L. Use τ=1_S−1_D, W=(U−V)/2, and e_p=avg(U²+V²)−4. We have ‖τ−W‖²=e_p/4, and ∑ w_p e_p≤.04+o(1) by the two parent collision bounds through M/L and nonnegativity. In the correlation E_d avg_x τ(x)τ(x−d), the error-error term has modulus ≤e_p/4. All terms with W have total absolute weighted cost o(1). Indeed, W has zero mean. By Parseval these terms are bounded by

    max_{a≠0}|Ŵ(a)| (2+2‖W‖₂) (p∑_z Pr(d≡z)²)^(1/2).

On compact exponent bands inside (0,q), the maximum tends to zero in weighted measure by the individual Fourier iteration, unaffected by trimming an o(1) fraction. The other squared factors have bounded weighted means by the parent and level collision bounds, decreasing the cutoff to the level size if needed. Discard primes where either exceeds K, using only the trivial bound one for the original correlation there. Let K tend to infinity and enlarge compact subbands to (0,q). This proves the stated upper bound on the absolute correlation after averaging, namely at most .01+o(1). At q=0 the integrated correlation vanishes trivially.

Consequently through that range the mixed mean overlap integrates to ≤q/4+.0025+o(1). For two self levels of opposite parents, even with different shift sets, the sum of mean overlaps integrates to ≤q/2+.005+o(1), since the terms ±2 avg τ cancel in four times their sum.

If the mixed energy has exponent ≥1.24, a largest dyadic level gives k+2s≥1.24 and k+s≤.98, s≤.49, whence k,s≥.26. At q=.26, Cauchy gives reciprocal cost ≥q²/(q/4+.0025)>1. Similarly if both self energies have exponent ≥1.24, taking a largest level from each gives cost ≥(2q)²/(q/2+.005)>2, impossible. This proves the two initial energy bounds.

For (1), take a common dyadic level of X,Y differences, with multiplicity exponents s,t and size exponent k. Let a=min(s,t) and q=min(k,a). Through weight q the two reciprocal costs sum to at least

    (2q)²/(q/2+.005) ≥ 8q−.08

in the limit. Above that range through a quarter of the smaller multiplicity, the sum costs ≥4(a−q) since 1/λ_X+1/λ_Y≥1/α+1/(1−α)≥4 for α=|S|/p. Hence q+a≤.52. If k<a then k+s+2t≤.52+.98=1.50. Otherwise a≤.26. If a=s use k+2t≤1.24 from E(Y), and if a=t use k+s+t≤1.24 from E(X,Y). Either way k+s+2t≤1.50. There are O(L²) levels, proving (1).

### Testing with uniform measure on a padded sumset

Now trim both parents through M/L. Continue to write X,Y for them, and m,n for their sizes, both N^(.49+o(1)). All unnormalized energy bounds persist. Suppose |X+Y|≤N^z for fixed .77<z<.772. Take any S⊂[2,2N] of size ceil(N^z) containing X+Y. Use uniform probability measures on X,S. Define the operator D from functions on S to functions on X by

    Df(x) = n^−1 ∑_{y∈Y} f(x+y).

In orthonormal point coordinates, D has entries √(|S|/m)/n on the allowed positions and zero elsewhere. Hence

    ‖D‖_HS² = |S|/n = N^(z−.49+o(1)),
    ‖D*D‖_HS² = ‖DD*‖_HS²
        = |S|²/(m²n⁴) ∑_d r_X(d) r_Y(d)² ≤ N^(2z−1.44+o(1)).

Let b=.29, P=N^b. Choose J=N^(b−o(1)) primes p≤P of size N^(b−o(1)) with both parents' normalized residue densities having squared norms ≤N^o(1). For example take P exp(−√L)<p≤P, whose w-weight is asymptotic to 1/√L. Discard primes where either norm squared exceeds L. The two collision bounds show the discarded weight is O(1/L). Disjoint supports after reflection imply each side occupies at most 1−1/L of the residues by Cauchy on the opposite side. Thus writing v_i=E_{y∈Y} e(iy) for i=a/p, every selected prime gives

    L^−1 ≤ ∑_{a≠0} |v_{a/p}|² ≤ L.

Write x_i=e(ix), h_i=e(ih) for unit vectors on X,S. Then D h_i=v_i x_i. We show separately that both sides of the squared amplitude cutoff t=N^−.186 contribute o(J/L), which is impossible.

### Larger amplitudes

Select all nonzero modes with |v_i|²≥t, at most L/t per prime. Put Γ=∑ h_i h_i*. Then

    ‖Γ‖_HS² = ∑_{i,l} |E_{h∈S} e((i−l)h)|² ≤ N^(.476+o(1)).

For distinct primes the frequencies i−l have multiplicity at most two by CRT and spacing ≥P^−4. The ordinary additive large sieve on uniform S bounds their contribution by O((N+P⁴)/|S|)=O(N^(1.16−z)). For same-prime pairs, a fixed i costs at most the full p times residue collision of S. The sum of these quantities over the prime family is O(P+P²/|S|) by direct divisor counting, since every nonzero difference has O(1) prime divisors from this family. Multiplication by L/t gives the claimed bound. Therefore

    ∑ |v_i|² = tr(Γ D*D) ≤ N^((.476+2z−1.44)/2+o(1)) = o(J/L),

as z<.772. This is the fourth-moment step of Sources with uniform measure on S.

### Smaller amplitudes

Select all nonzero modes with |v_i|²<t. Put C=∑ v_i x_i h_i*. Then ∑ |v_i|²=⟨D,C⟩_HS. For same-prime pairs in ‖C‖_HS², use Cauchy in each translate to bound ∑_{i−l=d}|v_i v_l|≤L at fixed p. The sum over d mod p of the product of absolute Fourier transforms of X,S is bounded by the geometric mean of their p times residue collisions. The preceding divisor estimate on S and parent bound on X show the total same-prime cost is ≤N^(.29+o(1)).

For distinct primes Cauchy and the same large sieve on S give cost ≤N^((1.16−z)/2+o(1)) ‖R‖_HS where R=∑ |v_i|² x_i x_i*. Indeed tr R² is the sum of |v_i v_l|² |E_X e((i−l)x)|² over all pairs. As in the [prime-band test](attack-spectral.md), R≤tG for G summing x_i x_i* over all modes of the chosen primes, including zero. In orthonormal point coordinates the diagonals of R,G are O(LP/m), O(P²/m), and each off-diagonal entry of G is O(P/m) by divisor counting. Taking trace against R and applying Cauchy off the diagonal yields

    ‖R‖_HS² ≪ t(LP³/m + P‖R‖_HS),
    ‖R‖_HS ≤ N^(max((.87−.49−.186)/2,.29−.186)+o(1)) = N^(.104+o(1)).

Thus ‖C‖_HS²≤N^(.684−z/2+o(1)), since .684−z/2>.29. Consequently

    (∑ |v_i|²)² ≤ ‖D‖_HS² ‖C‖_HS² ≤ N^(.194+z/2+o(1)) = o((J/L)²).

This contradicts the lower mass, proving the claimed exponent. All powers absorb logarithms only after fixing z strictly below .772. As noted in the prior desk audit, even N^.98 distinct sums would not exhaust the primes asymptotically. This conclusion is strictly a growth restriction.
