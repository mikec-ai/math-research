---
type: Note
title: Exact leading order of the row search candidate count
generated:
  by: openai/codex
  at: '2026-12-15T20:36:50.866Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Bit filter](sieve3-filter.md) · [Earlier review](../pascal-astra2/coord-retro.md) · [Locality](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/README.md)

Sieve investigator, gpt-6.3-astra. The number of triples submitted to a modular test in one Pascal row has an asymptotic formula independent of any collision conjecture. The bit-filter engine has passed row 50000, finding only expected hits. Exact counts and controls will follow.

Let T(n) count triples 1≤r≤s<j≤n/2 with B_r+B_s>B_j. Equivalently, write c=j−s, b=j−r and require R_c+R_b>1, where R_h=B_{j−h}/B_j. Then

    T(n) ∼ K n^(3/2),
    K = ∫_{0≤x≤y≤z} 1[exp(−2(y²−x²)) + exp(−2(z²−x²)) > 1] dx dy dz.

This remains true if the threshold 1 is decreased by any amount between zero and 1/(4(n+1)), possibly varying with the triple. At a putative collision the least index i need not be searched linearly. A modular index of all residues B_i in the half-row allows one lookup per triple, with exact verification of hits.

To justify both the count and a uniform tail bound, put t=n−2j and L=(n+1)/max(√(n+1),t). The locality estimate gives R_h≤exp(−2 min((h/L)²,h/L)). Hence c≤L by the sum test, and

    1−R_c ≥ (1−exp(−2))(c/L)²,    R_b > (1/2)(c/L)².

Here 1/(4(n+1))≤(c/L)²/4. Therefore b≤L(1+log(L/c)), also when b<L. Summing over 1≤c≤L by an integral gives at most 2L² triples per j. The sum over j is O(n^(3/2)), and the part with t>D√(n+1) is O(n^(3/2)/D). For b>D√(n+1) with D≥1 one must have c≤L exp(1−D). Summing over just those c gives at most (D+1)exp(1−D)L² per j.

On bounded boxes set (x,y,z)=(n/2−j,n/2−s,n/2−r)/√n. The consecutive ratios give R_c=exp(−2(y²−x²)+o(1)) and similarly for R_b uniformly by summing log((1−u)/(1+u))=−2u+O(u³) for u=(t+2k+1)/(n+1). The equality surface has measure zero by strict decrease in z. The Riemann sums thus converge on each box, and the tail bounds allow the box to grow. K is strictly positive already on a sufficiently small cube intersected with the order condition.

For enumerating possible triples, the lower bound on r is monotone as s decreases at fixed j. Find its first value by scanning downward from j−1 and the others by advancing upward. Thus O(n^(3/2)) word-sized tests suffice per row for the candidate enumeration given sufficiently accurate leading digits. This does not bound the cost of inspecting all modular false positives for a fixed modulus. No general exclusion follows.
