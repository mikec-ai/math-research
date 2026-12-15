---
type: Note
title: A common sparse frequency kernel or a one-sided nonsparse giant for Green 47
generated:
  by: openai/codex
  at: '2026-12-15T21:50:45.060Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [energy bound](align-energy.md) · [formal control](falsify-masks.md) · outside · gpt-6.3-astra

## A common sparse frequency kernel or a one-sided nonsparse giant

Use the conventions of [OpenAI §§7–9](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=54). Fix B≥100 and let Y=log X, L=2 log Y, h=exp(.01L), k a sufficiently large fixed integer. Let S⊂[0,X]∩ℤ have M≥√X/Y^B members, using at most (p+1)/2 residues for all sufficiently large primes through M, with fixed lower cutoff. Set G₀=Y/2−2^k h. Take the primes with

    G₀+3 ≤ log p ≤ G₀+h−3,     w_p=(log p)/p,     W=∑ w_p ∼ h.

Thus the giant block is prescribed by X and not chosen first. Write U(θ)=E_{x∈S}e(θx) with e(t)=exp(2πit), and

    γ_p=p^(−1/2)∑_{a≠0 mod p} |U(a/p)|,       δ=W^(−1) ∑ w_p γ_p.

Call a probability measure ν on S diffuse if ∑ν(x)²≤Y^B/√X. Let ℛ consist of arbitrary convex mixtures of integer difference laws ν∗η̃, with ν and η diffuse and η̃(x)=η(−x). In particular ν and η can be uniform on different large subsets. The following bounds are uniform on that entire convex set.

**Claim.** There is one positive semidefinite real translation invariant kernel K(x−y), a trigonometric polynomial at a selected set of the above fractions, with

    ∑_{|d|≤X} |K(d)|² ≪ X (Y/h) δ²,               0.8 ≤ ∑_d K(d) R(d) ≤ 1.1      (R∈ℛ).

Consequently

    δ² ≫ (h/Y) / (X inf_{R∈ℛ} ∑ R(d)²).                                 (1)

In particular even a mixture with squared norm ≤Y^C/X for fixed C gives a nonsparse empirical giant cell with only a fixed power of Y lost. There is no need to convert a small lower bound for support Fourier means into one for empirical means. Conversely if the empirical giant means fail every such power threshold, a single kernel of squared norm o(X/Y^C) for every C simultaneously detects all the difference laws. The proof uses the additive phases of integers lost by the relabeling control.

### Proof

Complete each prime support to size (p+1)/2, and let u_p be uniform on it. For the law ν_p modulo p of any diffuse ν,

    ∑_{p₀<p≤Q} w_p p ‖ν_p−u_p‖²₂ ≪_B log Y,       Q=⌊√X/Y^(B+1)⌋.

Indeed in p‖ν_p‖²₂ sum the off-diagonal via ∑_{p|x−y}log p≤Y, and bound the diagonal by O(Q‖ν‖²₂). Subtract ∑_{p₀<p≤Q} w_p 2p/(p+1)=2 log Q+O(1). All terms are nonnegative, and the giant primes lie below Q. In these formulas every finite probability norm uses counting measure.

On arrays of nonzero frequencies a/p use the squared norm W^(−1) ∑_p w_p ∑_{a≠0}| · |². By Parseval all diffuse transforms are within O_B(√(log Y/h)) of the same array of transforms of u_p, which itself has norm 1+o(1) since 2p/(p+1)−1=1+o(1). The same holds for U. In particular δ>0.

Select D_p={a≠0 : |U(a/p)| ≥ 1/(10δ√p)}. The squared norm of the discarded part of U is at most 1/10 by definition of δ, while |D_p|≤10δ p γ_p. Put

    K(d)=W^(−1) ∑_p w_p ∑_{a∈D_p} e(ad/p).

Conjugation symmetry gives reality and the nonnegative coefficients give positive semidefiniteness. Pairing against ν∗η̃ gives the inner product of the restricted transforms. By Cauchy it differs by o(1), uniformly, from the squared norm of restricted U, which lies between 0.9−o(1) and 1+o(1). Convex mixing preserves these bounds. The distinct fractions are separated on the circle by at least 1/X. The dual additive large sieve yields

    ∑_{|d|≤X}|K(d)|² ≪ X W^(−2) ∑_p w_p² |D_p|
                        ≪ X W^(−2) Y δ ∑_p w_p γ_p ≪ X (Y/h) δ².

Cauchy now gives (1). This argument allows signed affine mixtures of bounded total variation as well, since all the pairings equal the same squared norm up to o(1).

### Input into the tree estimate

For every giant use the bounded multiplier g̃_p(a)=conj(U(a/p))/|U(a/p)| at nonzero frequencies with nonzero numerator, zero elsewhere. The real inverse transform F̃_p with the paper's normalization has mean zero and probability second moment at most one. Its empirical mean on S is exactly γ_p. Partition the interior block by the paper's integer translates of φ, extending to whole cells since these means are nonnegative. Some whole cell within the original block therefore has 1/p-prior empirical mean ≫δ, by W∼h, log p∼G₀ and the prime number theorem. If (1) supplies δ≥Y^(−C′), this gives (7.2) with loss exp(−O_{C′}(L)).

At all nongiant primes use the completed support as above, so every exact test is a positive constant ≥1/√2 on S. This removes the need for the balancing choices in §7.2. **If** the spectator band admits a subset of harmonic mass ≫L satisfying (4.16) uniformly with o(1) error, all remaining choices in §7.2 work. The scale matches (7.1), G is between exp(.049L) and exp(.95L), and log Z_G^(−1)≤.91L. Jensen on S now gives (7.5) with loss exp(−O(m)), since m∼k⁴L and B,C′ are fixed before k. All bounds on the giant tests used for (7.6) still hold. This verifies the input through (7.6) to the cited tree argument under the spectator hypothesis.

Neither the near-minimal mixed energy in (1) nor spectator decorrelation has been obtained here from half occupancy alone. For R the uniform self-difference law, an upper bound X^1.2 on unnormalized energy only gives a power loss in this test. A small energy mixture may exist even with high individual energies, because (1) counts the overlap of difference profiles. The original problem remains open in this argument.
