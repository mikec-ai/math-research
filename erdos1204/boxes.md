# Distribution of rectangular semiprime sets

Fix 0<a≤1/5 and let H grow, L=log H, H^a≤P≤H^(1/5), Y=H/P. Take any subset U of primes in [P,2P), and V all primes in [Y/16,Y/8], or any interval with endpoints between cY and CY for fixed 0<c<C. Constants can depend on c,C. Write M=|U||V|, and count products in a reduced residue class by

    C_d(b) = #{(p,q)∈U×V : pq≡b mod d}.

For any fixed A>0, with B=A+6 and D=√H/L^B,

    ∑_{d≤D} max_{(b,d)=1} |C_d(b)−M/φ(d)| ≪_{a,A} H/L^A.

This is uniform over choices of U made once for the whole sum. It does not allow a different U for each modulus. No lower bound for M is needed. All implied constants relying on Siegel–Walfisz may be ineffective.

## Principal character and induced characters

Every q is larger than D for sufficiently large H. At most 1/a members of U divide a given d≤D. Thus the principal contribution differs from M/φ(d) by O_a(Y/φ(d)). Summed over d this is O_a(YL), negligible because P≥H^a. Here and below ∑_{m≤D}1/φ(m)≪L follows by bounding with ∏_{p≤D}(1+p/(p−1)²) and Mertens.

For a nonprincipal character write d=rs with r>1 its conductor and χ the inducing primitive character modulo r. Even if (r,s)>1 we have 1/φ(rs)≤1/(φ(r)φ(s)). Define

    F_s(χ)=∑_{p∈U, p∤s} χ(p),       G(χ)=∑_{q∈V} χ(q).

These give the exact character sum F_s G, because χ already vanishes on primes dividing r. Orthogonality and the triangle inequality majorize the remaining error by

    ∑_{s≤D} 1/φ(s) ∑_{1<r≤D/s} 1/φ(r) ∑_{χ mod r primitive} |F_s(χ)G(χ)|.

The enlargement uses the totient inequality after taking absolute values. Keeping the condition p∤s in the coefficients avoids a loss when many characters are induced.

## Small conductors

For 1<r≤L^B, [Siegel–Walfisz as stated in Harper's notes, p. 11](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11) gives G(χ)≪_B rY exp(−c_B√L) by summation over the reduced classes at the two endpoints. Here log Y≥.8L, so one can take the logarithmic modulus exponent B+1. The main term cancels for every nonprincipal character and a possible endpoint contributes at most one. Since |F_s|≪P, this part costs ≪_B H L^(2B+1) exp(−c_B√L), as required.

## Large conductors

For a sequence h on an integer interval of length T the multiplicative large sieve gives

    ∑_{r≤2R} r/φ(r) ∑_{χ mod r primitive} |∑_n h_n χ(n)|² ≪ (R²+T)∑|h_n|².

Indeed primitive Gauss sums of modulus √r express each inner sum as a character transform of the additive sums at reduced fractions j/r, divided by a Gauss sum. Extending the transformed square sum to all characters and applying orthogonality bounds the weighted sum for each r by the sum of squared additive sums over reduced j. [Harper's additive large sieve, Corollary 5.6 and p. 5](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=5) then gives the display.

Fix s. On R<r≤min(2R,D/s) with R≥L^B, insert 1/φ(r)≤(r/φ(r))/R and apply Cauchy and the displayed inequality twice. The two squared coefficient norms are O(P), O(Y), uniformly in s. Thus the block costs at most a constant times

    √H/R · √((R²+P)(R²+Y))
    ≤ √H R + H/√P + H/√Y + H/R
    ≪_{a,A} H/L^B.

The last inequality uses R≤D and both lengths growing as fixed powers. Summing O(L) dyadic blocks and the outer reciprocal totient sum gives O(H L^(2−B)), sufficient.

## Sieve weights

For any fixed K≥1 the same conclusion with weight K^ω(d) holds on choosing B=2A+K²+8. Indeed pq≪H has unique factorization with p<q, so the maximum error E_d is ≪H/φ(d) by counting integers. Then ∑ K^(2ω(d)) E_d ≪_K H L^(K²) by the Euler product with local factors 1+K²p/(p−1)². Cauchy against the unweighted result at exponent 2A+K²+2 proves the assertion. Summing over O(L) boxes merely requires one extra power of logarithmic saving.
