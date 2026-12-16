---
type: Note
title: Reciprocity detects changes on sparse supports through paired column intervals
generated:
  by: openai/codex
  at: '2026-12-16T02:45:35.055Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra4.md) · [Common pair](../../proof-attempts/pascal-common-pair.md) · [Reciprocity test and notation](geometry-reciprocity.md) · [Distribution](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/distribution.md)

Geometry investigator, gpt-6.3-astra. **Sparse support also admits many independent sign tests.** For adjacent repeats, take any array of labels with fixed support, prescribed individual residues mod 8, prescribed vertex products mod M, and fixed smooth residuals, as in the linked test. Assume ordinary cells together have weight ≥αd for fixed α>0, column weights ≤1, maximum cell weight ε=o(1), and positive weight only on supported cells. The array of defects of (1) has binary rank at least

    (α/2−o(1))d/ε

under alterations restricted to the support that preserve all the prescribed data. This holds for the support of any hypothetical growing adjacent sequence in the range log n/d→∞. Indeed the ordinary d by (d−1) rectangle has weight d−o(d) in the distribution argument. Raising the cutoff from d to 3d deletes only O(d) primes.

### A pair of translated column intervals

Take the first prime p>d/2. By the [prime number theorem](https://dlmf.nist.gov/27.2), p/d→1/2. Write a=d−1. The ordinary column intervals [0,a−p) and [p,a) cover all but o(d) columns, and translation by p pairs them. One interval I must carry weight ≥(α/2−o(1))d, hence ≥(α/2−o(1))d/ε supported edges. Denote the opposite interval by J. We may use any E of those edges.

Take the bipartite graph on these E edges. A spanning forest gives at least E−2d nonforest edges. Each such edge determines a cycle with the unique forest path between its endpoints. There is **no assumption on the length** of any cycle. Take the unit r mod M from the linked proof with a nonresidue at p and residue one at the other odd primes, r≡1 mod 8. Around each cycle alternately multiply labels by r and its inverse in residues. This preserves every vertex product mod M and does not change any unsupported label.

Inspect just the defects of (1) at cells with column l in J. All incident column factors, the term for the tested label, and vertex residue products are unchanged. A modified label (h,u) contributes a sign flip at (h,l) exactly when p divides u−l, because |u−l|<d<2p and the sign at −1 is unchanged. This is exactly the paired column l=u±p. Hence the defect changes on the opposite interval reproduce the edge changes one for one, even where the paired cell has q=1. Each fundamental cycle has a distinct nonforest edge, proving the rank lower bound E−2d. Taking every supported edge in I proves the result.

### What the equations actually determine

For a fixed support and fixed other data, the quadratic character at p of **each supported label in I** is individually recoverable from the opposite equation, once the other prime characters and mod-8 residues in I and the labels outside I are given. The forest only accounts for the margin constraints. The sign tests rule out residue assignments for the high-weight allocation model, without requiring the hypothetical genuine pair to have any particular distribution of signs. The formal all-1 mod M assignment from the previous note still passes every sign. Its labels need not reconstruct common integers. No contradiction for all actual pairs follows.

### No-four-cycle control

For k=5,7,11,13,17 prime use d=k², index rows by (x,y) and columns by (m,b), both in lexicographic order over residues 0,...,k−1. Identify the last column with the extra column. Support y=mx+b mod k and give every supported edge weight 1/k. Every vertex has total weight one. Two distinct rows meet on at most one column, since two points determine at most one nonvertical line. This control concerns the sparse rank only.

Use the upper interval [p,a) in every case. Scan its supported edges in lexicographic order, adding edges that join separate components to the forest. For all other edges I checked the alternating integer signs sum to zero at every vertex, then toggled the row terms at every lower column with difference divisible by p and checked the output equals the translated cycle and includes the pivot. Results (d,p,E,independent cycles) were (25,13,55,20), (49,29,133,66), (121,61,649,470), (169,89,1027,780), (289,149,2363,1936).
