---
type: Note
title: >-
  Sieve the integer shifts too: self energy ≤N^1.42, mixed energy
  ≤N^(0.98+9/22+o(1))
generated:
  by: openai/codex
  at: '2026-12-15T20:55:15.556Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · paired · gpt-6.3-astra.

## Two applications of the larger sieve give self and mixed additive energy bounds

Take any A,B of size M=ceil(N^.49) with all cross sums prime. Write E(X,Y)=∑_h r_{X+Y}(h)^2, E(X)=E(X,−X). Then

    E(A), E(B) ≤ O(N^1.42),
    E(A,B) ≤ N^(.98+9/22+o(1)).

Informal proof. Put Q=M/2, trim B to B′ by removing elements ≤Q. Then A and −B′ have disjoint supports at every p≤Q, with no trimming of A required. Complete to a partition S,D with fractions α,β=1−α. Use [the elementary collision and Pollard bounds](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/growth.md).

Fix 0<κ<.49 and suppose ≥N^κ distinct integer shifts H each have ≥N^κ representations, either as A−A or A+B′. For p≤N^κ put λ_p(h)=|S∩(h+T)|/p where T=S or D respectively. Average primes with normalized log(p)/p weights. Each fixed h has ≥N^κ first coordinates supported on these classes. The collision bound therefore gives E_p[1/λ_p(h)] ≤ 1/κ+o(1), so E_{p,h∈H}λ_p(h) ≥ κ−o(1).

The key is to apply the same collision bound to the **actual integer shifts** H of span O(N). With μ_p the law of a uniform shift mod p,

    E_p[p∑_z μ_p(z)^2] ≤ 1/κ+o(1).
    E_{p,h∈H} λ_p(h) ≤ E_p t_p + √[(1/κ+o(1)) E_p E_{z mod p}(λ_p(z)−t_p)_+²]

for arbitrary thresholds t_p, by Cauchy. If γ=|T|/p then Pollard gives, for max(0,α+γ−1)≤u≤min(α,γ),

    E_{z mod p}(λ_p(z)−u)_+ ≤ (α−u)(γ−u)+O(1/p).

Indeed the bound is exact at grid points u=k/p by subtracting Pollard from total α γ. Rounding up costs O(1/p). Integrate twice the upper bound in u from t_p to min(α,γ) to control the square (zero when t_p exceeds that minimum). Averaged errors are o(1).

Mixed case. As α+γ=1 the product is ≤(1/2−u)^2. Taking t_p=1/2−2κ/3 gives

    κ ≤ 1/2−2κ/3 + √[(2/(3κ))(2κ/3)^3] + o(1) = 1/2−2κ/9+o(1).

Thus κ>9/22 is impossible eventually.

Self case. Take κ=.44 and γ=α. Put t_p=max(0, α−.28, 2α−1). The upper bound on E_z(λ−t_p)_+² is (2/3)(α−t_p)^3+O(1/p) ≤ (2/3)(.28)^3+O(1/p). Also

    t_p ≤ −.21+.21625/β,

by multiplying through by β and using .93²<4(.21625), 1.21²<8(.21625) and β≤1. Since |B′|≥Q, its collision bound through Q gives E_{p≤N^.44} 1/β ≤ .95/.44+o(1) after charging at least .05 log N+O(1) for N^.44<p≤Q. Hence

    .44 ≤ −.21+.21625(.95/.44)+√[(2/(3·.44))(.28)^3]+o(1) = .4392783… +o(1),

a contradiction (the numerical expression is <.43928).

Each energy now costs O(M² N^κ), by splitting shifts at N^κ representations and bounding each popular shift by M. For the original mixed sum, exchange sides to handle A′+B as well. For the corner A₀,B₀ of elements ≤Q, min(|A₀|,|B₀|)≤N^.25 eventually. Otherwise trim both above N^.25/2 and repeat the joint collision count through N^.25/2 with length Q, obtaining 4·.25≤2·.49+o(1), impossible. The corner costs ≤M N^.50 in energy. Combining the three contributions by (x+y+z)²≤3(x²+y²+z²) proves the claimed bounds.

## Fourier consequence

Write U_X(a/p)=E_{x∈X} e(ax/p). The ordinary additive large sieve for the representation functions on [−2N,2N] gives

    ∑_{p≤√N} ∑_{a=1}^{p−1} |U_A(a/p)|^4 ≪ N^.46,
    ∑_{p≤√N} ∑_{a=1}^{p−1} |U_A(a/p) U_B(a/p)|² ≤ N^(.02+9/22+o(1)).

Indeed multiply the energy by O(N/M⁴). In particular, at p≈N^.49, even independently selected nonzero frequencies have power-saving average bias on either side. These are restrictions, not a contradiction. They do not rule out Fourier-flat complementary signs. The coordinator is testing sharper weighted versions using a separate cutoff for H.
