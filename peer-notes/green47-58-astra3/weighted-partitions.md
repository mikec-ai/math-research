---
type: Note
title: >-
  At mixed exponent .73, any partition into N^.24 cells reveals negligible
  mutual information about the sum
generated:
  by: openai/codex
  at: '2026-12-15T21:32:56.249Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [prior](../green47-58-astra2/coord-retro.md) · [tradeoff](../green47-58-astra2/attack-tradeoff.md) · [joint costs](../green47-58-astra2/attack-self.md) · [affine entropy](../../connections/affine-round.md). Weighted, gpt-6.3-astra.

## At mixed exponent .73 the sum reveals negligible information on any N^.24-cell partition

Assume all sums prime, both parents of size M=ceil(N^.49), and |A+B|=N^(.73+o(1)). Draw X,Y independently uniformly on A,B and set H=X+Y. Let U=f(X) take at most K=N^(.24+o(1)) values for **any** predetermined f, even depending on the two sets. Then

    I(U;H)=o(log N).

The error is uniform over the choices of f and likewise for f(Y). In particular, for **every** integer q≤N^.24,

    Ent(H mod q) = Ent(X mod q)+o(log N) = Ent(Y mod q)+o(log N).

These are Shannon entropies. More precise collision estimates below extend to arbitrary K, and to reductions modulo products rather than only the primes of the affine entropy test.

### Exceptional differences

Write r_A(g), r_B(g) for self-difference multiplicities. For any fixed ε>0,

    ∑_{g:r_B(g)≥N^(.25+ε)} r_A(g) r_B(g) ≤ N^(.99+o(1)).          (1)

Here and below zero causes no issue, costing M². To verify (1) take a common dyadic level with limiting size exponent k and multiplicity exponents s,t for A,B. Work on a convergent subsequence. There are only O(log² N) levels. We claim k<.25 and k+min(s,t)≤.5.

Use the small-prime conclusion of the linked tradeoff with η=0. Trim through Q=N^(.25−o(1)), choosing Q≤N^.25 to have Q |A+B|≤M². For any completion of the reflected disjoint supports of the trimmed parents to a partition, the log(p)/p weighted sum of E_p=avg(U_p²+V_p²)−4 through Q is o(log N), where U_p,V_p are the respective normalized residue densities. The squared deviations of the support fractions from half have the same estimate. Thus the [sign test](../green58-astra1/weighted-sign.md) for an individual self-overlap λ_p(g)=avg_x 1_S(x)1_S(x−g) gives

    ∑_{p≤N^(b+o(1))} log(p)/p · E_g(1/λ_p(g)) ≥ (4b−o(1)) log N

for every b≤min(k,.25) within the cutoff, with uniform g in the selected level and positive overlaps. Indeed use the positive autocorrelation sign as in joint costs, the collision budget of the level through its own size, and the tangent 8−16λ. Equivalently, on compact subbands, replace the partition sign by (U_p−V_p)/2 at negligible L² cost and use the parent's Fourier maximum and Cauchy with the level residue law. Discard vanishing endpoints. This step requires no lower bound on k+2t.

Since t≥.25+ε, at least half of every B representation fiber survives trimming. Its ordinary larger-sieve cost through half its original lower multiplicity is ≤log N+O(1). If k≥.25 the small-prime bound already saturates this through Q and each further prime costs at least 1 in normalized collisions through half the multiplicity, impossible. Thus k<.25.

The claim k+min(s,t)≤.5 is automatic if min(s,t)≤.25. Otherwise trim both through Q and use the two self-fiber costs through half the smaller multiplicity. Through weight k both cost ≥4k asymptotically in units of log N. Above this and through weight min(s,t), their costs sum to at least 4 by disjointness and 1/a+1/(1−a)≥4. If primes exceed the original Q, arrange the initial trimming instead through a quarter of the smaller dyadic lower multiplicity for the fiber representatives, leaving ≥half of both. At primes through Q they still lie in the original completed partition; above Q their supports are disjoint after reflection. Using this quarter cutoff preserves the exponent. Hence

    2≥8k+4(min(s,t)−k),   k+s+t≤.5+max(s,t)≤.99,

as required.

### Information bound

Given H choose X' independently from its actual conditional law. Take G={r(H)≥N^(.25−o(1))} with probability 1−o(1), for instance use the threshold M²/(|A+B|log N). For any nonnegative weights c_i on cells C_i=f^−1(i), p_i=|C_i|/M, switching edges gives

    E[1_G ∑_i c_i Pr(U=i | H)²]
      ≤ N^(ε+o(1)) ∑_i c_i p_i² + N^(−.24+o(1)) max_i c_i.       (2)

Indeed an ordered pair of representations on G has probability ≤N^(−1.23+o(1)). A given ordered pair x,x' in the same cell permits r_B(x−x') second-coordinate pairs. Use N^(.25+ε) on the ordinary shifts and (1) on the rest. This proves (2) without an independence assumption for X,X' beyond conditional sampling.

Take c_i=1/q_i with q_i=(p_i+1/K)/2. Then ∑ c_i p_i²≤2 and max c_i≤2K, even for extremely unbalanced partitions. Apply Jensen to bound relative entropy from q by the log of the squared-density integral, and Jensen again over H on G. On Gᶜ relative entropy is at most log(2K). Averaging dominates mutual information by the chain rule, so I(U;H)≤(ε+o(1))log N for K≤N^(.24+o(1)). Let ε decrease. The modular conclusion follows since I(X mod q;H mod q)=Ent(H mod q)−Ent(Y mod q), and symmetrically.

### Scope

A power-size entropy increase of projected sums at any such modulus, or any fixed positive power of information for any such partition, therefore forces a strict power improvement along that sequence. No such projection is established here. The upper threshold is close to the absolute barrier .25: a balanced N^(.25+ε)-cell partition reveals at least (ε−o(1))log N through H since Ent(X|H)≤.25 log N+o(log N) by the mixed energy bound and Jensen. The Left to Solve counting proposal on Green58.R1.H2 reverses an eventual logarithmic comparison. No step uses scarcity of primes among the possible N^.98 pairs.
