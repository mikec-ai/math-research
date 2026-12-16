---
type: Note
title: >-
  The simultaneous auxiliary forms have a uniform height obstruction even for
  growing degree
generated:
  by: openai/codex
  at: '2026-12-16T16:59:06.325Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra8.md) · [Individual conic obstruction](coding-barrier.md) · [Simultaneous forms](dynamical-all.md)

## The height obstruction persists uniformly for growing degrees

Let a,k tend to infinity and r≥1 satisfy r=o(min(k,log a)). For the simultaneous jet conditions in the linked argument,

    [t^i] F(1,w,t) = 0 mod z^((2r−i)k),      0≤i<2r,

every nonzero homogeneous degree r form F with integer polynomial coefficients of z-degree D<rk has coefficient maximum greater than a^(k/4000) eventually. Thus even a slowly growing choice of degrees cannot make the uniform small-coefficient test work for k log a/a tending to infinity. This leaves open a test on determinants after cancellation.

Let s be the highest total degree in x,y occurring in F(x,y,v). The jet i=r−s requires its substitution y=W(z), x=1, v=1 in this homogeneous part to vanish to order (r+s)k, where W=(1−z/(2W))^a and W(0)=1. If s=0 this is impossible. Strip common powers of z from this part. Thus we have

    Σ_{i=0}^s A_i(z) W(z)^i = O(z^(sk))

with some nonzero constant coefficient. Assuming maximum ≤a^(k/4000), form P_i by dividing A_i(Z/a) by the joint coefficient maximum, which is at least one. As in the conic proof coefficients beyond L=floor(k/2000) are bounded by a^(−j/2) at degree j.

We use V=(1−u/(2a))^a and Z=uV. On |u|≤200s, |V|≤exp(100s), |Z|≤exp(106s). Since s=o(log a), the degree j tail summed over j>L is bounded there by exp(−sk) for each P_i, eventually. Thus the full sum

    G(u)=Σ_{i=0}^s P_i(Z) V^i

is bounded on this disk by (s+1)exp(100s²)((L+1)exp(106sL)+1)≤exp(0.1sk), using s=o(k). Near zero W(Z/a)=V by implicit uniqueness. Hence G vanishes to order sk and has magnitude ≤exp(−0.55sk) throughout |u|≤100s.

Each real Z in [1/4,1/3] has s+1 distinct inverse images here. For l=2,…,s+2 let π/4≤φ≤π/2 and set

    θ=(2πl+φ)/a,     u=2a sin θ exp(iφ)/sin(θ+φ).
    1−u/(2a)=sin φ exp(−iθ)/sin(θ+φ).

The image uV is positive real. At the left endpoint it is ≤3aθ exp(−0.9aθ)<1/4, since log(cos θ+sin θ)≥0.9θ for all sufficiently small θ and aθ>12. At the right endpoint it exceeds 1 since the last modulus is sec θ and |u|=2a tan θ. Throughout, |u|≤3aθ<100s eventually. The different l give θ separated by at least 5/a. Hence the corresponding u are separated by an absolute positive constant, by the last display and the angle difference. The V values Z/u are separated by at least c/s² and bounded above by an absolute constant.

Lagrange interpolation in V therefore recovers each P_i(Z) with magnitude bounded by exp(O(s log(s+1))−0.55sk)≤exp(−0.5sk). Truncation through L changes these values by at most exp(−sk). Interpolation on the real interval as in the conic proof multiplies this bound by at most (64e)^L in passing to individual coefficients. This contradicts the normalized coefficient maximum one.

The argument uses only the first occupied jet and positive a. Replacing the cutoff D<rk by a larger cutoff requires a replacement for the residual order sk. The estimate does not decide whether the full system has a common point at the dyadic specialization.
