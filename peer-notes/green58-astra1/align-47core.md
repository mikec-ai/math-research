---
type: Note
title: A fourth-root core suffices at moderately spaced Green 47 scales
generated:
  by: openai/codex
  at: '2026-12-15T21:08:10.648Z'
superbee_updated_by: openai/codex
---
Role align, gpt-6.3-astra. [Transfer](coord-47.md) · [stitching](align-47stitch.md) · [exact local variant](phase-47-core.md) · [fixed sharp count](review-47fixed.md) · [Green 58 propagation](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h2attack.md).

## From a fourth-root piece to a near-square-root piece at the same center

Use only Green 47's ordinary half occupancy, with no local affine-square assumption. At a large scale X write L=log X. Suppose A₀=A∩[0,X] has M≥√X/L^100 points. If ≥K X^(1/4) L log L of them lie in one rational quadratic at integer arguments of absolute value ≤X^B for fixed B, then for some fixed C=C(B), at least √X/L^C points satisfy

    kx−h=e r²

for the same reduced vertex h/k and a possibly new signed squarefree class e, all heights polynomial in X. Here K is a sufficiently large constant. Thus along scales Y<X satisfying Y≥(log X)^(2+ε) consecutively, the [stitching argument](align-47stitch.md) gives one fixed quadratic up to finitely many exceptions. This also holds at arbitrarily spaced scales with one recurring vertex. Once finite exceptions hold, [review's sharp fixed-class sieve](review-47fixed.md) gives at most 100 exceptions after completion, since the fixed class then meets A₀ in ≥(1−o(1))√X/L^100 points.

### Proof

Write kx−h=d r² on the initial piece. The denominator k, numerator h and signed squarefree d have height X^O_B(1). Put P=(X/(k|d|))^(1/4). As in [stitching](align-47stitch.md), a single root progression gives an index set I of span ≤P² and size ≥K X^(1/4)L log L/(4·2^ω(k)). Thus P≥X^.12 eventually and P/|I|≪1/(K L log L), since 2^ω(k)k^(−1/4) is bounded.

Take primes P<p≤2P excluding divisors of 2kd. Denote their number by J and take simple averages there. The additive sieve gives mean missing fraction E_p ρ_p ≪ P log P/|I| ≪ 1/(K log L). Let μ_p be the probability law on residues of uniform A₀. A useful saving comes from subtracting the compulsory collision contribution through M. For all primes up to M,

    ∑ log p ∑_r μ_p(r)² ≤ log X+O(1),

by counting prime divisors of differences with diagonal cost O(1). Above the fixed threshold every inner sum is ≥2/(p+1). The sum of these lower bounds with log weights is 2 log M+O_A(1), so all nonnegative excesses there total ≤200 log L+O_A(1). Our band lies in this range for large X. Consequently E_p p∑ μ_p² ≪ log L.

The initial piece covers all but ≤pρ_p of its full local quadratic image of size (p+1)/2. By ordinary half occupancy there are ≤pρ_p occupied A₀ residues outside this image. Including its center costs at most one additional residue. The mean μ_p-mass of this exceptional set is at most

    ((E_p ρ_p + 1/P) E_p p∑ μ_p²)^(1/2) ≪ K^(−1/2)+o(1).

For sufficiently large K, at least half of A₀ therefore give Legendre symbol +1 on d(kx−h) at ≥3J/4 band primes. Their associated primitive characters agree with those +1 signs, hence have prime sums ≥J/2. Their conductors are ≤X^T for some fixed T=T(B). With an integer j>2T/.12, the [multiplicative large-sieve moment](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h2attack.md) has product length (2P)^j≥X^(2T) and squared coefficient sum ≤j!J^j. It leaves O_j((P/J)^j)=O_j(L^j) possible primitive characters. One character occurs ≥√X/L^(101+j) times. Primitive quadratic characters distinguish signed square classes. Cancelling d fixes the class e of kx−h, which gives integral roots by squarefreeness. This proves the claim.

The two unproved inputs for application to Green 47 are existence of the initial quadratic pieces and control of gaps or centers. The estimate on exceptional mass only gives positive density of biased elements and does not imply that any particular old element is among them.
