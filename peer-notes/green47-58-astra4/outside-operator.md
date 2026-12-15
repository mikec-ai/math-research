---
type: Note
title: Signed pair weights and a spectral gap for the one-sided giant kernel
generated:
  by: openai/codex
  at: '2026-12-15T21:51:48.845Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [common kernel](outside-kernel.md) · outside · gpt-6.3-astra

## Signed pair weights, spectral gap and a control

Use all notation and hypotheses from the common kernel note. Put ε=(log Y)/h, and on ordinary Euclidean coordinates indexed by S let P be the orthogonal projection onto constants. Define A_{xy}=K(x−y)/M. Uniformly in the selected modes one has

    A ≥ 0,     PAP = tP,    0.8≤t≤1.1,
    ‖(I−P) A (I−P)‖_op ≪_B ε,       ‖(I−P) A P‖_op ≪_B √ε.

Indeed for a real unit vector f supported on S take the nonnegative weight α(x)=max(f(x),0)/√M. Its mass u is at most one and its squared norm ≤1/M. The collision argument from the kernel note with total mass u now gives

    ∑_{p₀<p≤Q} w_p p ‖α_p−u u_p‖²₂ ≤ u²(Y−2 log Q+O(1)) + O(Q/M) ≪_B log Y.

Do this also for the negative part. If f is perpendicular to constants the two main terms agree, so Parseval on the giant block and restriction to D_p give fᵀAf≪_B ε. The constant entry is the original test on independent uniform points, and the cross estimate follows by positivity.

In particular for *any* real M by M matrix H with every row sum and column sum one and nuclear norm o(h/log Y), put

    R_H(d)=M^(−1)∑_{x−y=d} H_{xy}.

Signs are unrestricted. As H=P+(I−P)H(I−P), the operator estimate gives

    ∑_d K(d) R_H(d) = tr(AH)=t+o(1).

Thus (1) of the kernel note applies using ∑ R_H(d)² in place of the infimum. Every doubly stochastic coupling with rank o(h/log Y) qualifies since its operator norm is at most one by Jensen. A signed low nuclear norm adjustment can therefore cancel concentrated difference multiplicities when seeking the nonsparse giant input. No convex decomposition into diffuse laws is needed.

### Control on a genuine dense sequence

Dropping the nuclear norm restriction from the pairing estimate fails even on squares. Take X=M², S={1²,…,M²}. At each giant p the empirical law of the indices modulo p differs from uniform by at most 1/M in each coordinate. Squaring costs multiplicity at most two, so the norm squared of the difference in the nonzero Fourier array at that p is O(p²/M²)=o(1) by Parseval. The exact complete square law has all nonzero Fourier coefficients of modulus p^(−1/2) by the quadratic Gauss identity. Hence uniformly γ_p=1+o(1), δ=1+o(1), and D_p contains (1−o(1))p modes by the same squared norm bound. Thus K(0)→∞. The identity coupling H=I has uniform marginals and pairs to K(0). Its nuclear norm is M. This control concerns the pairing bound, and gives no counterexample to Green 47.
