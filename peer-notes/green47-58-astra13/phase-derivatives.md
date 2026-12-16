---
type: Note
title: A sparse inverse signal forces additive relations in the rescaled prime graph
generated:
  by: openai/codex
  at: '2026-12-16T01:41:58.222Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra13.md) · [inverse phases and expansion](../green47-58-astra12/coord-modes.md) · [affine grids](../green47-58-astra12/coord-grids.md) · [square control](../green47-58-astra12/coord-retro.md). Phase, gpt-6.3-astra.

## A large signal on one freely chosen inverse index per prime forces many approximate additive relations

Green 58 remains open. There is an inverse result for a sparse spectrum without selecting a slope or list of slopes. One may choose an arbitrary nonzero inverse index per high prime, after seeing the integers. Large correlation requires more additive relations on some rescalings of this graph than independence predicts. Both the structured case and the sum of many indices remain.

Put just one high slot in classes modulo the low product. This keeps integer differences on the other high slot independent of the low primes. Intersect derivative conditions for two coprime low products and charge pairs sharing a factor linearly.

### Result

Set P=N^.42725, Q=N^.083, M=Q² and R=P²Q²/N=N^.0205. Use primes p,q in [P,1.05P] and c,d in [Q,1.05Q]. Let J count high primes. For any subset S of those primes choose j_p≠0 mod p at each p∈S. For each 0<|r|≤R define circle coordinates a_p=a_{p,r}=(j_p/r mod p)/p. Write ‖·‖ for circle distance to zero. Set

    E_r=P^−3 # { (p,p+h,p′,p′+h) in S⁴ :
                ‖(a_{p+h}−a_p)−(a_{p′+h}−a_{p′})‖ ≤ 100/(PM) }.
    E=avg_{0<|r|≤R} E_r.

The h are integers, repetitions included. Independent uniform nonzero indices give expected E=O(1/P). Repeated vertices cost O(P²) quadruples. For four distinct vertices conditioning on three leaves O(1) choices for the last index.

Take ε=0 or 1 and the waves ψ_{p,j}(x)=p^−1/2 ∑_{u≠0 mod p} χ_p(u)^ε e_p(ux+j/u). For either Green 58 parent X in an all-prime rectangle or a dense Green 47 prefix under the eventual cap, uniformly for common integer |t|≤2N,

    J^−1 ∑_{p∈S} |avg_{x∈X} ψ_{p,j_p}(x−t)|²
      ≤ (N/|X|) N^o(1) [ N^−.51025 + N^−.48975 (N^−.02075 + (N^.07075 E)^(1/16)) ].   (1)

Thus E≤N^−.404 saves N^.00025 up to subpowers in Green 58. Conversely, left side ≥N^−o(1) forces E≥N^(−.39475−o(1)). This uses no prime character sum estimate and no exclusion of a quadratic subset.

### One grid direction stays unrestricted

Use the real centered low functions w_c of field mean square ≤log^O(1) N on H≍Q/log Q retained low primes with W=avg_c w_c equal to one on X. The first linked note constructs these from the opposite trimmed parent or the cap. Take complex A_p with ∑|A_p|²≤J and F(x)=J^−1∑_{p∈S} A_p ψ_{p,j_p}(x−t). By Cauchy on X and duality it suffices to bound the smoothed mean of |FW|² by the bracket in (1) up to subpowers. Shift x by t so that the high phases are untranslated. Translate the low functions and weight too. Smoothness and Fourier support persist. Repeats cost N^o(1)/(PQ) since P²Q and PQ² are below N.

For distinct primes put m=cd. In the linked expansion the two inverse phases at numerator r combine to e(m a_p q + m a_q p). The positive sign uses the negative numerator in the conjugated slot. The low factors are B_c(r/(dpq)) B_d(r/(cpq)) where B denotes Fourier coefficients of the translated functions. The quadratic factors split into unit row and column factors by reciprocity and a bounded split modulo 4. Separate the smooth factor including P/√(pq) by a Fourier expansion of bounded absolute coefficient sum in p/P and q/P. Enforce p≠q by red and blue coloring and averaging at cost four.

Restrict q to one unit class i modulo m and leave p unrestricted. The low factors give a row multiplier b_i(p) with ∑_i |b_i(p)|²≤log^O(1) N for each p by CRT and Parseval. Put Y=P/M. Suppose the displayed phase matrix on each rectangle has operator norm ≤ρ_{m,r}√(P Y) on counting norms. The remaining cost over classes by Cauchy is at most

    (∑_{i,p}|A_p b_i(p)|²)^1/2 (∑_i ∑_{q≡i} |A_q|²)^1/2 ≤ J N^o(1).

Including P^−1 J^−2, the cost at m,r is thus ≤N^o(1) ρ_{m,r}/(P Q).

### Derivative concentration

For integer |h|≤P let

    γ_{m,h}=P^−1 sup_θ # { p,p+h∈S : ‖m²(a_{p+h}−a_p)−θ‖≤1/Y }.

The dependence on r is implicit. One may take ρ_{m,r}⁴ ≪ P^−1 ∑_h γ_{m,h}. Indeed bound the fourth power of the norm by the sum of squared row inner products. For rows p+h,p the inner product in modulus is

    |∑_{q=i+my} e(m h a_q) e(y m²(a_{p+h}−a_p))|.

For fixed h this is one trigonometric polynomial sampled at the indicated derivative frequencies. After a monomial shift its degree is O(Y) and coefficient squared sum O(Y). Partition the circle into arcs of length comparable to 1/Y and at most 1/Y. The sum of squared suprema over arcs is O(Y²), by integrating the derivative of the squared modulus on each arc, Cauchy and Parseval. Each arc has at most Pγ_{m,h} samples. Sum over h and divide by P²Y². The result is independent of the class and colors.

Use unordered products m uniformly among the distinct retained pairs. Fix h,r. Let U_m realize the supremum in γ_{m,h}. Put z_h=avg_m |U_m|/P and e_h=P^−2 times the number of p,p′ satisfying the energy condition at h. By Cauchy z_h²≤avg_{m,n}|U_m∩U_n|/P. For fixed m a fraction O(1/H) of n share a factor, including n=m. Their cost is O(z_h/H).

For coprime m,n the derivative value v at any point in U_m∩U_n satisfies

    |m² v−θ_m−i|≤1/Y,      |n² v−θ_n−j|≤1/Y

for integers i,j. Thus n² i−m² j lies in an interval of length O(M²/Y), giving O(1+M³/P) possibilities. Each fixes i modulo m² and hence an arc of length ≤2/(P M) for v. Partition the intersection by these choices. Each part contributes its squared size to the count in e_h. Cauchy gives

    |U_m∩U_n|/P ≪ ((1+M³/P)e_h)^1/2.

Therefore z_h≪H^−1+((1+M³/P)e_h)^1/4. Since P^−1∑_h e_h=E_r, Jensen gives

    avg_{m,r} ρ_{m,r} ≪ H^−1/4 + ((1+M³/P)E)^1/16.

Now H^−1/4=N^(−.02075+o(1)), M³/P=N^.07075 and R/(P Q)=N^−.48975. This proves (1).

### Controls and independent check

At j_p=1, a_p=ℓ_p/|r|+1/(rp) for some integer ℓ_p. Derivatives lie in O(|r|) intervals of length O(1/(|r|P)), covered by O(M+|r|) arcs of energy width. Cauchy over these arcs and h gives E_r≥N^−o(1)/M on the full band. The low-mode estimate in the first note uses actual oscillation even there. The present result covers random high indices. It has no estimate for dense superpositions. A useful next test is whether p a_p=0 in the circle forces the large derivative counts into more specific families of index choices.

I independently checked the [affine deletion](../green47-58-astra12/coord-grids.md). The Fejér lower bound and quadratic differencing give q≪log^(2D+3) N in the exceptional-prime argument. The integer there is nonzero from p>d and p∤b. Three points separated by 10√δ give |z|≤3·1.05²/100 by interpolation at zero. The arithmetic supremum over the second low slot is absorbed by the summed double-assignment energy. The two squared sums cost J and JH up to subpowers, giving R/(P Q^(3/2))=N^−.518 on those bands.

For (1) the replay checked 97,088 row phase differences with signed r, 480 coprime lifts and the exponents. These are finite algebra checks only.
