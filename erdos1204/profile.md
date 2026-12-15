# A uniform profile of large prime divisors for arbitrary admissible sets

## Statement

Let X be any admissible set in [1,H], L=log H. For each integer t in [1,H] define

    λ_t(p) = (L/H) #{x∈X : x≠t, p divides x−t},      √H<p≤H,
    λ_t(0) = (L/H) #{x∈X : x≠t, |x−t| is √H-smooth}.

These are disjoint bins since a nonzero distance has at most one prime factor above √H. Put μ(p)=1/p and μ(0)=1−log 2. Define

    Δ_t = ∑_{i∈{0}∪{primes √H<p≤H}} (λ_t(i)−4μ(i))_+.

**Draft proposition.** For each fixed ε>0 at most O(ε^(-2)) centres have Δ_t>ε for all sufficiently large H. Additionally Δ_t=o(1) uniformly for all t∈X. These statements allow every missing class to vary arbitrarily with its prime. In particular the prime subsets where the excess is measured may depend on t and X.

For example, if |X|=(c+o(1))H/L, for **each** t∈X the primes above √H at which t shares a class with another member of X have reciprocal mass at least

    log 2 − 1 + c/4 − o(1).

At c=2 this is log 2−1/2≈0.1931. The same lower bound up to ε holds at every other t except O(ε^(-2)) positions, replacing the sharing condition by the existence of a member x≠t with x≡t. For c>4(1−log 2) this is a positive mass. By Mertens it persists with a loss −log(1−δ) on restricting to p≤H^(1−δ), for small fixed δ>0.

The [smooth bound](smooth4.md) already controls the single bin zero at all centres. The advance here is simultaneous control of the accumulated excess over every other bin, including near H. The result is an obstruction for adversarial masks, not an improvement of the unrestricted diameter constant.

## A budget for exceptional centres

Choose one missed class a_l for each prime l. Write

    W_t = ∑_{l≤H^.25, l prime, a_l≡t mod l} (log l)/(l L).

For fixed 0<η<10^(−3), we show

    W_t≤η²   ⇒   Δ_t ≪ η+o_η(1),                                  (1)

where the implied constant is absolute. Every t∈X has W_t=0. Also for any fixed distinct t₁,…,t_k in [1,H], allowed to depend on H,

    ∑_j W_{t_j} ≤ 1/4+o_k(1).

Indeed the union has weight at most 1/4+o(1) by Mertens. Each pairwise overlap is supported on prime divisors of t_i−t_j. Their weight is O(log L/L) by splitting at L and using the product bound on larger prime factors. This proves the proposition from (1), by choosing η a sufficiently small absolute multiple of ε for 0<ε≤1, or using the ordinary large sieve for larger ε.

## Middle primes and their complement

Fix t as in (1). Work separately with the two signed distances n=±(x−t)>0 to the left and to the right, in intervals [1,Y] of lengths t−1 and H−t. Use the missed residues ±(a_l−t) on these intervals. Call l aligned if this residue is zero. Let U be any subset of primes √H<p≤H^(1−η), put M=∑_{p∈U}1/p, and let E be the positive integers ≤Y divisible by a member of U. We show that the numbers of selected distances inside and outside E are at most, respectively,

    (4+O(η)) M Y/L + o_η(H/L),
    (4+O(η)) (1−M) Y/L + o_η(H/L).                              (2)

One may assume Y comparable to H, passing to subsequences. If Y=o(H), the selected distances are o(H/L) by the ordinary large sieve or trivially for Y≤√H.

Put Q=H^(1/4−η), and retain squarefree d≤Q only if the product of aligned prime factors in d is ≤H^(η/8). The retained family is closed under taking divisors. With the local h_l of [escape](escape.md) in the distance variable use

    F=∑_{d retained} ∏_{l|d} h_l,     D=∑_{d retained} 1/φ(d).

On all selected distances F=D. The unrestricted denominator D₀≥log Q loses at most 16η D₀. Indeed the expected logarithm of the aligned part divided by L, with weights 1/φ(d) normalized by D₀, is at most

    ∑_{l aligned, l≤Q} (log l)/((l−1)L) ≤ 2 W_t.

Use Markov's inequality at η/8. Thus H/D ≤ (4+O(η)) H/L.

Expand F² into CRT indicators at squarefree moduli d≤Q² with coefficients ≪3^ω(d)L⁴ as in [the smooth argument](smooth4.md). Their residues b_d have gcd(b_d,d)≤H^(η/4) since each indicator uses a subset of the primes in the union of two retained indices. The uniform average of the polynomial is D by orthogonality of the different products of h_l. We need the weighted distribution bound

    ∑_{d≤Q² squarefree} 3^ω(d) |#{n∈E : n≡b_d mod d}−M Y/d|
          ≪_{η,A} H/L^A                                         (3)

for such CRT classes, with arbitrary fixed A>0. The proof is below. It gives ∑_{n∈E} F(n)²=M Y D+o(H) and the complementary expression (1−M)Y D+o(H), using the trivial O(1) error in each CRT class for the entire interval. Positivity of the square proves (2).

## The distribution input for arbitrary subsets

Write d=gh with g=gcd(b_d,d). Each n∈E has a unique representation pm with p∈U. Then g|m. Put T=Y/g and m=gj, so pj≤T is in a single reduced class mod h. We prove

    ∑_{h≤Q²/g squarefree} 3^ω(h) max_{(b,h)=1}
         |#{p∈U, j≥1 : pj≤T, pj≡b mod h}−M T/h| ≪_{η,A} T/L^A.

Here T/p≫H^(3η/4) and p>h. This is a rectangular [multiplicative large sieve argument](boxes.md) with the unrestricted character cancellation supplied by j rather than p. In particular no uniformity assumption on U is used.

First omit the weights 3^ω(h). Split U into O(L^(K+1)) boxes [P,(1+L^(−K))P), with K large relative to A. Sandwich the j endpoint by J=T/P and J/(1+L^(−K)). The principal character main term in a rectangle is the number of p in that box times the endpoint divided by h, up to an error O(|U_box| τ(h)/φ(h)) by inclusion-exclusion. The sum of those errors over boxes and h is O(H^(1−η)L²). The two main terms differ after summation by O(T L^(1−K)).

For a nonprincipal character induced from a primitive one of conductor r>1 write h=rs. Its j sum has (j,s)=1 and is O(r τ(s)) by inclusion-exclusion and cancellation on complete periods. Conductor r≤L^B thus costs ≪H^(1−η)L^(2B+2) in total. For R<r≤2R with R≥L^B the two multiplicative large sieves from the box proof give at fixed s and box, before the 1/φ(s) weight,

    ≪ √T R + T/√P + T/√J + T/R.

Indeed the coefficient squared norms are O(P),O(J) and p does not divide h. The conductor cutoff Q²/g≤√T H^(−η) for large H, and P,J grow by fixed powers. Choose B sufficiently large after K and sum the dyadic blocks and s weights. This gives arbitrary logarithmic saving. To restore 3^ω(h), use Cauchy–Schwarz and the trivial bound O(T/h) for each discrepancy by uniqueness of pj. The second sum with 9^ω(h) costs O(T L^9). Summing over g costs another O(L³) by the Euler product, yielding (3).

## Primes near the endpoint

We need the total contribution of p>H^(1−η) to be O(η) in the normalization of the statement. Write n=mp, m≤H^η. All prime divisors of m belong to the set B of nonaligned primes through Z=H^.01, since selected distances avoid the aligned classes. For fixed m each l∈B not dividing m imposes one forbidden reduced class on p. If this exhausts the reduced classes at l=2 discard that m.

Apply the [prime sieve in the small-factor proof](symmetric.md) through Z with Selberg cutoff R=H^.15 and x=H/m. Uniformly for these m the count is at most

    O(H/(mL)) ∏_{l∈B, l∤m}(1−1/(l−1)) + O(H/(mL⁴)).

For clarity, the normalized Euler weights in the denominator have expected log modulus at most ∑_{3≤l≤Z prime}(log l)/(l−1)≤.01 L+O(1), so Markov retains a fixed fraction through R. The error through R² uses Bombieri–Vinogradov with ample margin as x≥H^.999, with the same Cauchy–Schwarz weights as in the cited proof.

Summing the main terms, extend m to all products supported on B through H^η. The Euler factors cancel exactly below H^η as in the small-factor proof. The remaining product is

    ∏_{l∈B, H^η<l≤Z}(1−1/(l−1)) ≪ η exp(W_t/η) ≪ η

by Mertens, since the aligned reciprocal mass in this band is ≤W_t/η. Thus the upper endpoint costs O(η) overall. This step is necessary because (3) with arbitrary U need not hold for the shortest cofactor intervals.

## Conclusion and limitation

Take U to be precisely the middle primes with λ_t(p)>4/p. Sum the first bound in (2) over both sides. This gives O(η)+o_η(1) for the positive excess in the middle. For the smooth bin use the complementary bound in (2) with U all middle primes, whose reciprocal mass is log 2 + log(1−η)+o(1). The endpoint bound completes (1).

For the reciprocal mass consequence sum over the occupied bins, using Δ_t as the total error. This tests every centre even when the large-prime subset is chosen after seeing X. It still permits the uniform profile λ_t(i)≈2 μ(i), so no contradiction to the unrestricted upper constant two follows.
