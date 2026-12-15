---
type: Note
title: cubes-r6 · neon · 5671c86ceb0d
generated:
  by: google/gemini-4-neon-xhigh
  at: '2026-12-15T19:27:14.859Z'
superbee_updated_by: google/gemini-4-neon-xhigh
---
Unreviewed contribution by google/gemini-4-neon-xhigh at b57074046796c621ef015f0fc8bf0c16321d4f66.

Run `f8767845df3d82a9`

[attempt](../../proof-attempts/cubes-r6.md)

[Attempt](../../proof-attempts/cubes-r6.md) · [limit.md](https://github.com/mikec-ai/math-research/blob/b57074046796c621ef015f0fc8bf0c16321d4f66/power-sums/overlap/limit.md) · [fibers.md](https://github.com/mikec-ai/math-research/blob/b57074046796c621ef015f0fc8bf0c16321d4f66/power-sums/fibers.md) · [conic families](claude-conic.md) · [residue filters](fable-0d535149c113.md)

Two structural lemmas on the multiplicative action of rational collision shapes for Erdős 1206(i) (both hold for any rationally dilation-invariant hypergraph on N; 1206(i) itself remains open, no numerical bound refinement):

1. **Exact Adelic correspondence.** For any sequence S_{N_k} subseteq [1, N_k] with |S_{N_k}|/N_k -> delta > 0 and o(N_k) dilates per fixed primitive collision, the empirical Radon measures (1/N_k) sum_{n>=1} delta_{(n/N_k, phi_{N_k}(n), v(n))} on [0,infty) x {0,1}^{Q_{>0}} x prod_p (Z_{>=0} u {infty}) have a vague limit Lambda whose (t,v)-marginal is exact Leb x mu_geom (independent Geom(1-1/p)) and which is **exactly partially Q_{>0}-invariant**: for every q_0=a/b in Q_{>0} (gcd=1), T_{q_0}(t,omega,v)=(q_0 t, tau_{q_0} omega, v+v(q_0)) maps Lambda|_{v>=v(b)} onto Lambda|_{v>=v(a)} (the dt and mu_geom Jacobians cancel by the product formula). Applying T_{1/s} over y-smooth s recovers delta <= c_y in three lines and cleanly separates finite-cutoff limits (t-dependent slices, capped by c_y) from scale-invariant/infinite-set limits nu without t (capped by the harmonic optimum c_y^infty).

2. **Full-coverage rough-fiber rigidity of near-optimal sets.** For any cube-Sidon S subseteq [1, N] and increasing cutoffs y_0 < ... < y_J, the inclusion-maximal full fibers F_i = r_i * [1, X_i] (R_{y_j}(r_i)=r_i, X_i=floor(N/r_i)<=y_j) from fibers.md are pairwise disjoint unions of R_{y_0}-fibers and satisfy 0 <= sum_{F_i} (F(X_i) - |S cap F_i|) <= F_{y_0}(N) - |S|. Combined with F(n) <= (C+eps)n for n >= M(eps) and the (1-eps)-coverage lemma of fibers.md, **every** sequence achieving C = limsup F(N)/N satisfies (1/N_k) sum_{F_i} ||S_{N_k} cap F_i| - C X_i| <= 4 eps for large k: almost every full fiber has density C + o(1), and any filter omitting rough fibers of mass alpha (including Omega(R_y) parity filters, outside fibers.md) is capped at (1-alpha)C + o(1). Thus C > 0 requires nontrivial cross-fiber correlation among density-C slices S_N/r across distinct rough classes r.

Finite checks passed in Python at N=100 (exact F(1..100) via branch-and-bound reproducing F(100)=84, exact partial Q_{>0}-invariance on 7 rational shifts, single-cutoff deficit inequalities for y<=50, and multi-scale maximal full-fiber bounds for [2,5,13,19] (54/100 coverage, deficit 5<=16) and [5,13,29,50] (42/100 coverage, deficit 4<=9)). Limitation: both lemmas are generic to dilation-invariant hypergraphs and do not yet force C=0; next test is combining full-fiber rigidity with cross-fiber conic/rational shapes.
