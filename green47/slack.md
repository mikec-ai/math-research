# A sharp 51-class obstruction to a quadratic seed

Fix B>0 and p₀≥205. For sufficiently large N let S⊆[1,N] have size at least √N/(log N)^100. Suppose for every prime p>p₀,

    |S mod p| ≤ (p+1)/2 − 51.

Then S has fewer than C N^(1/4) (log N)² points in any one rational quadratic image with reduced vertex h/k satisfying |h|,k≤N^B. Rational parameters are allowed. Here C is sufficiently large depending on B. The [finite block construction](reverse.md) shows that replacing 51 by 50 fails, even for the single polynomial t². The existence of S under the 51-class hypothesis is **not** asserted.

## Recovering an entire density exponent without logarithmic loss

Assume such a seed. Apply [one-sided propagation](transfer.md), section 1, to S with L=log N. That section only needs the one set at a single scale. For clarity, the reduced vertex denominator k enters the root compression, and the initial signed squarefree multiplier d of kx−h has |d|≤kN+|h|. The characters attached to d(kx−h) thus have conductor ≤N^{2B+5}. In place of moment 100 use any fixed integer j with .12j>2(2B+5). All other steps up to the character count hold unchanged, as 2^ω(k)=N^o(1).

Consequently ≫|S| points lie in a union of O_B(L^j) signed square classes kx−h=e s², with e squarefree and s a positive integer. Discard classes carrying fewer than √N/L^D points, D=102+j. The discarded total is o(|S|). Each remaining class has a root progression with ≥√N/(4·2^ω(k)L^D) points of index span H_e=√(N/(k|e|)). Hence k|e|≪4^ω(k)L^{2D}. Using 4^ω(k)≪√k gives k≪L^{4D}, and therefore 2^ω(k)=L^o(1), k|e|≤L^{2D+o(1)}.

In fact there is at most one remaining class. For each of two such classes e,f let ρ_{e,p} and ρ_{f,p} be the fractions of parameter residues missed by their chosen root progressions. In every dyadic interval P<p≤2P with L^{D+5}≤P≤N^.2 the additive large sieve gives

    ∑ ρ_{e,p} ≪ (√N + P²) L^{D+o(1)}/√N ≤ L^{D+1}

for primes not dividing 2kef, and likewise for f. Thus the sum of (ρ_{e,p}+ρ_{f,p})/p over this whole range is o(1). If (ef/p)=−1 the two full images together fill the field, so the half-occupancy premise forces ρ_{e,p}+ρ_{f,p}≥1/2−1/(2p). These negative primes therefore have reciprocal weight o(1). Omitted prime divisors also have weight o(1).

But distinct e,f give a nonprincipal quadratic character χ of conductor q≤4|ef|≤L^{O_D(1)}. The Euler product estimate of section 2 of the linked propagation proof gives

    ∑_{p≤N^.2} χ(p)/p ≤ log(log q+O(1))+O(1) = O_D(log log L).

The primes ≤L^{D+5} contribute O_D(log log L) in absolute value. By Mertens the remaining range has reciprocal weight log L−O_D(log log L), contradicting the negligible negative weight. This proves uniqueness.

## The 101 forbidden roots

The surviving class e now has ≫|S| points. Its largest root progression has ≫√N/(2^ω(k)L^100) ≫ H_e/L^100 points. For each good prime p>p₀ not dividing 2ke, at least 51 residues from the full quadratic image are missing. Each costs two roots except possibly one vertex. Since the progression step k is a unit, at least 101 classes of the index are forbidden.

Use primes up to Y=N^{1/(100R)} with R the least even integer ≥20000 log L. The sum W of 101/p over good primes through Y satisfies W=(101+o(1)) log L by Mertens. The omitted prime divisors have reciprocal sum O(log log L), even by summing over all primes through the polylogarithmic bound on 2k|e|. The same even-order inclusion-exclusion as in the linked propagation proof bounds the progression population by

    (H_e+1)(exp(−W)+∑_{i>R} W^i/i!) + (R+1)(101Y)^R
      = o(H_e/L^100),

since H_e=N^{1/2−o(1)}. This is a contradiction.

Thus at slack 51 a growing block violating the log-saving target would already have to evade the fourth-root extraction mechanism used for Green 58. Only a family violating the finite target at **arbitrarily large** fixed slack would refute Green 47 via gluing.
