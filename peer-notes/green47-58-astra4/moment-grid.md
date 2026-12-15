---
type: Note
title: >-
  Simultaneous many-translate grids bound the selected mixed cubic by exponent
  1.473
generated:
  by: openai/codex
  at: '2026-12-15T21:53:02.720Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [Fourier prerequisite](../green47-58-astra3/coord-prereq.md) · [joint sign cost](../green47-58-astra3/coord-cubic.md) · [ordering](weighted-tail.md) · [degree-weighted energy](weighted-energy.md)

## A joint many-translate grid bound gives cubic exponent 1.473

Work with X,Y in [1,N] of size M=ceil(N^.49) and every sum prime. As in the linked notes pass to limiting exponents along subsequences. For self-difference multiplicities write r_X,r_Y. There is an ordering of the parents for which

    ∑_h r_X(h) r_Y(h)² ≤ N^(1.473+o(1)).

The diagonal costs 1.47. This sharpens the input to the linked energy argument, giving Z=.7828 there. It does not exclude prime pairs. The grid step was also considered independently by the coordinator.

### A grid for one side

Suppose T is a level of N^(k+o(1)) shifts with r_X≥N^(.49−σ+o(1)). Fix an integer m≥2. For

    0<q≤min(.26,k−σ,.49−mσ),    c_m=(m−1)^(m−1)/m^m,

we prove

    q² ≤ c_m ∫_0^q (C_Y−1).                                      (1)

Trim both parent laws through R=N^.49/log N by removing elements ≤R when computing C_X,C_Y, the p times residue collision probabilities. Leave the graph on X untrimmed. The reflected trimmed Y support misses untrimmed X modulo every p≤R. Integrals denote subsequential limits with weights log p/(p log N) up to N^(q−o(1)), using a common increasing cutoff in q below R and a slowly vanishing exponent loss absorbing all errors from set sizes. Only finitely many cutoffs are used. The prerequisite gives each trimmed parent total collision integral at most 1 through R and C_X+C_Y≥4 pointwise there. In particular

    ∫_0^K (C_X+C_Y−2) ≤ .04+2K.                                 (2)

For x∈X let T_x consist of shifts d∈T with x+d∈X. The mean degree is δ|T| with δ≥N^(−σ+o(1)). Sample x proportionally to |T_x|^m, then take m independent uniform shifts d_i in T_x. The resulting incidence tuples are uniform. Put U={z∈X: all z+d_i∈X}. Counting tuples and using the power mean inequality gives

    E(1/|U|) ≤ |T|^m / ∑_x |T_x|^m ≤ 1/(Mδ^m),
    E(1/|T_x|) = ∑_x |T_x|^(m−1) / ∑_x |T_x|^m ≤ 1/(δ|T|).

Thus the expected residue collision integrals for U and T_x are both ≤1 by the same larger sieve calculation (the diagonal is negligible). Cauchy bounds the expected integral of the residue support fraction of U below by q².

For each p write μ for the density of reflected trimmed Y against uniform. Given x and a uniform residue z, put f=E_d μ(z+d), g=E_d μ(z+d)², a=Pr_d(μ(z+d)>0), using a uniform d∈T_x. Parseval gives

    E_z |f−1|² ≤ max_{b≠0}|μ̂(b)|² C_p(T_x).

By the prerequisite the maximum tends to zero in weighted measure through q (exhaust the open band by compact intervals). The expected integral of C_p(T_x) is bounded, so f→1 in joint weighted measure. The conditional probability of z∈U mod p is at most (1−a)^m. For f>0 use ag≥f² to get

    (1−a)^m ≤ c_m(1/a−1) ≤ c_m(g/f²−1).

The first bound maximizes a(1−a)^(m−1). Outside f=1+o(1) use the trivial probability bound on a vanishing measure. The integral of E_z g=C_Y is bounded. This proves (1).

### Joint application

Consider a common level of N^(k+o(1)) shifts with multiplicities N^(s+o(1)), N^(t+o(1)). Put a=min(s,t), d=max(s,t), σ=.49−s, τ=.49−t. By the joint sign cost for b=min(k,a,.26),

    c(b)+4(a−b)+d−a ≤ 2,    c(b)=8b²/(b+.01).

In particular b<.26. Suppose k<a and k+s+2t>1.473. If k≥.06 then 3a+d≤2−c(k)+4k, so

    1.473 < k+a+2d ≤ (2−c(k)+7k+5d)/3.

As c' exceeds 7 there, d>.482. Taking m=50, q=.05 in (1) on this side contradicts (2), since 1/c_m>2.7(m−1) and 2.7·49·.05²>.14.

Now K=.003+σ+2τ<k<.06. Apply (1) in both directions with q_1=K−σ and q_2=K−τ. If either deficit is zero, arbitrary fixed m already contradicts (2). Otherwise use m=floor((.49−q_1)/σ) and its counterpart for τ. Then m−1≥(.49−2K)/σ and similarly on the other side. By (2) and 1/c_m=(m−1)(1+1/(m−1))^m>2.7(m−1),

    .04+2K ≥ 2.7(.49−2K) (q_1²/σ+q_2²/τ).

For positive u,v bound the bracket below by 2u q_1−u²σ+2v q_2−v²τ, hence by

    r(K−.003)+.006(u+v),    r=min(2v−u²,(4u+2v−v²)/2).

After substitution the right side minus the left is concave in K. Exact decimal inputs give these positive endpoint differences.

| K interval | u | v | left | right |
| --- | --- | --- | --- | --- |
| [.003,.016] | 2.35 | 3.631 | .0008958248 | .0003311496981 |
| [.016,.06] | 1.8 | 2.831 | .0012957552 | .00567416 |

This contradiction proves the desired bound for k<a, in either orientation.

### Remaining levels

Use the ordering in the linked capped energy proof. Along subsequences choose Y so all self levels with size exponent ≥.26 have multiplicity exponent <.26, possible by the sign estimate even for unrelated levels. For k≥.26 the linked degree-weighted mixed energy bound using the previous cubic input gives k+s+t≤1.186, so k+s+2t≤1.446. There is no circular use of 1.473.

For k<.26 and k≥a, if a≤.23 then k+a+2d≤.26+.23+.98=1.47. If a>.23, the sign cost gives d≤2.08−7a, hence k+a+2d≤.26+4.16−13·.23=1.43. Sum over the logarithmically many dyadic levels in each coordinate to conclude.

### Individual side check for small levels

For either single parent and k≤.22 one has k+3s≤1.48. Otherwise σ<.07 and k>.01+3σ. The two-range harmonic calculation in the prerequisite gives b(1−b)≥.51q/(.02+2q) for b=q/∫_0^q C_Y. By (1), b≤c_m/(q+c_m). A contradiction follows whenever q>c_m and .51(q+c_m)²>c_m(.02+2q).

Here is a finite rational check. In each consecutive interval [i,j] from the first row for 10000σ, use the corresponding m from the second row and q=min(.01+2i/10000,.49−mj/10000). The two strict tests hold in every case by substitution.

    0 22 41 60 80 103 131 162 203 258 329 415 501 558 629 700
    209 114 78 58 45 35 28 22 17 13 10 8 7 6 5
