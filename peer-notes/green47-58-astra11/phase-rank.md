---
type: Note
title: >-
  Sharp rank cost for mixing centered prime laws and a bounded interpolation on
  nearly every pair
generated:
  by: openai/codex
  at: '2026-12-16T00:55:11.413Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [signed harmonic](../green47-58-astra9/weighted-harmonic.md) · [asymmetric bands](../green47-58-astra10/phase-twists.md) · [actual composite control](sources-host.md). Phase, gpt-6.3-astra.

## How much can mixing centered prime tests save?

Green 58 remains open. I tested whether mixing products of centered local functions could supply the missing power saving by reducing the squared Fourier coefficient mass. **Every mixture with subpower average product of local norms fails to save a power**, even when only the modulus of the final product average matters on the columns. At the optimal coefficient scale the rank cost is sharp. Allowing arbitrary centered pair functions recovers the same scale for *every* actual column set, including with opposite signs prescribed on two unrelated integer sets. This remains true if each point requires the exact sign on almost every individual pair of primes.

The obstruction concerns optimization of coefficient mass. A method that cancels the remaining signed sum by exploiting the single-prime supports could still work.

### Two bands and the bound

Let U be any M≍N^.49 distinct integers in [−N,N]. Put P=N^α, Q=N^β, with 0<β≤α<.49, α+β>.51 and 2α+β<1. Examples are (.256,.256) and (.45,.061). Use disjoint sets of J_P≍P/log N and J_Q≍Q/log N primes from [P,1.05P] and [Q,1.05Q], splitting the band if needed. Write

    v_P(x)=(e(ax/p)/√J_P)_{p,a≠0 mod p},    e(t)=exp(2πit),

and similarly for Q. Take any complex matrix C and write h, L, r for its Hilbert–Schmidt norm, trace norm and rank. The test

    F(x)=v_P(x)* C v_Q(x)=avg_{p,q} G_{pq}(x mod p,x mod q)

uses centered functions in both variables. The entries of the (p,q) block of C multiplied by √(J_P J_Q) are the coefficients of G in the basis e(−au/p+bv/q). Thus h² is the average field mean square of G. Rank one is a product of two averages of centered local functions. Every mixture of such products has L bounded by the sum of the absolute weights times the products of the two root mean square norms, where each norm averages over both its field and prime. This follows by the triangle inequality for trace norm. Expectations are allowed.

If avg_U |F|≥1, then

    1 ≤ (D_P L/M + O(h log N))(D_Q L/M + O(h log N)),     D_P=avg_p(p−1).     (1)

In particular L=N^o(1) requires h≫1/log N. Since L≤√r h,

    h² ≫ [M/(PQ)] / [r/M + (√r/Q) log N + (M/(PQ)) log² N].                 (2)

Hence h²≤N^o(1) M/(PQ) requires r≥N^−o(1) min(M,Q²). The corresponding lower bounds for L are N^(.234−o(1)) and N^(.0505−o(1)) at the two examples.

For the proof let T_P have rows v_P(x)*/√M indexed by U. The diagonal of T_P T_P* is D_P/M. Each off-diagonal entry has size O(log N/M) since

    K_P(t)=avg_p (p 1_{p|t}−1)

is O(log N) at 0<|t|≤2N by counting prime divisors. The remaining matrix therefore has Hilbert–Schmidt norm O(log N). Write a singular value expansion C=∑ s_i a_i b_i*. By Cauchy over both x and i,

    (avg_U |F|)² ≤ (∑ s_i ‖T_P a_i‖²)(∑ s_i ‖T_Q b_i‖²).

In the first factor the images of the orthonormal a_i satisfy

    ∑ (‖T_P a_i‖²−D_P/M)_+² ≤ ‖T_P T_P*−(D_P/M)I‖_HS².

Indeed apply convexity to the spectral resolution of T_P* T_P and use equality of the nonzero spectra. Cauchy against the s_i gives (1), and the same proof works for Q.

### Exact sharpness for arbitrary signs

Prescribe |η_x|=1 for every x∈U. The Gram matrix of the evaluation functionals on coefficient matrices is

    H_{xy}=K_P(x−y)K_Q(x−y).

Its diagonal D_P D_Q dominates the absolute off-diagonal row sums O(M log² N). With d=H^−1 η the matrix

    C₀=∑_{y∈U} d_y v_P(y) v_Q(y)*

therefore interpolates exactly and has h²=η*H^−1η=(1+o(1))M/(D_P D_Q). It is the unique minimum norm interpolant by orthogonality to matrices vanishing on U. Its rank is at most min(M,∑_q(q−1)), proving sharpness of (2) at this scale up to subpowers. Even when only avg_U |F|≥1 is required, the operator norm of H gives the same lower bound (1−o(1))M/(D_P D_Q) for h².

### Requiring the right value on almost every pair

Here is a stronger control on the local functions, at the same order h²≪M/(PQ). Give each x∈U a sign η_x. For every p,q one can choose real G_{pq}, bounded by one and centered in each variable separately, such that **each x** gets G_{pq}(x,x)=η_x on all but an O(N^−δ) fraction of pairs. The exceptional pairs may depend on x. Choose 0<δ<min(β,(α+β−.49)/2) and set ε=N^−δ.

In the p by q grid keep the cell of x only if x is unique in its cell, its row has ≤εq members of U and its column has ≤εp. For fixed x, other points contribute at most O(M) total collisions over the pairs by divisor counting. Their total row coincidences over p alone are O(M), and similarly for columns over q. The lost fraction is thus O(M log² N/(εPQ))=O(N^−δ), including the harmless contribution of x itself to the row and column counts.

Let S be the retained cells. Let Π be the orthogonal projection subtracting row and column averages and adding the grand average. Its restriction H_S to inputs and outputs in S differs from identity in maximum absolute row sum by ≤3ε. Solve H_S z=η on S, extend z by zero and put G=Πz. Then ‖z‖∞≤1/(1−3ε), G has the prescribed values on S, and elsewhere |G|≤3ε/(1−3ε)<1. Also

    ∑_{u,v} |G(u,v)|² = ⟨z,H_S z⟩ ≤ |S|/(1−3ε).

This proves the claim. In particular one can label the two signed sides of the [rough composite rectangle](sources-host.md) oppositely. The construction does not give disjoint supports at each single prime. It shows what is lost if that constraint is replaced by pairwise optimization.

### Why these scales matter

For w as in the linked harmonic note, expand the weighted mean N^−1 ∑ w(x/N)|F(x)|². A tuple with any repeated prime has period O(P²Q)<N, so Poisson leaves only its complete mean times ŵ(0). A singleton kills the mean by separate centering. Repeating both primes gives exactly ŵ(0) h²/(J_P J_Q) in total. This is o(M/N) when h²=N^o(1). Thus any of the interpolations above forces the distinct-prime signed sum to be ≫M/N by positivity on U.

The frequencies −a/p+b/q are distinct modulo one and separated by ≫(PQ)^−2. The Fourier support of w leaves O(1+(PQ)²/N) neighbors per frequency. Bounding each product by the half-sum of squares gives an upper bound

    O((1+(PQ)²/N) h²/(J_P J_Q)).

At h²≍M/(PQ) this is N^o(1) M/N. The signed sum therefore reaches the target exponent even for the arbitrary integer controls. For subpower-cost mixtures (1) precludes any power reduction of the coefficient mass itself. The missing step is a cancellation argument that uses the genuine single-prime exclusions in a way these arbitrary interpolants do not preserve.

### Finite replay

For P primes 29,37 and Q primes 5,13, the Gram calculation on U=(−50,−66,−126) gives diagonal 256, maximum relative off-diagonal row sum .009765625, and h²≈.01170376 at constant sign. For this U, [1,14] and (2,3,55,84,96,110,142,188), each with constant and alternating signs, direct evaluation over the 69745-period agreed with the diagonal and first Fourier coefficient to 10^−11. At N=14000 the weight (sin(πt/4)/(πt/4))² retains just those frequencies and their reflections. For the sparse construction take U=[1,11] followed by 1074,31,60,89,40,77, alternating signs starting positive and ε=1/10. At p=29,q=37 eight cells survive. Exact rational projection gives total squared mass about 8.52433. This and nine other pairs passed sign, centering, sup norm and energy checks. These finite tests verify the formulas only.
