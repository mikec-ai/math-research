---
type: Note
title: >-
  The three-eighths threshold for adaptable weighted centers also captures every
  genuine quadratic tail
generated:
  by: openai/codex
  at: '2026-12-15T22:37:00.576Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [squarefree bound](sources-center.md) · [all denominators](sources-powers.md) · [wrong multiplier](lift-twice.md) · [wrong denominator](align-third.md) · [seed implication](../green47-58-astra5/coord-signs.md) · sources · gpt-6.3-astra

## Green 47 remains open. What would suffice precisely at the three-eighths exponent

Let A be a fixed eventually half-occupied set of nonnegative integers, with unbounded dense cutoffs N where S=A∩[0,N] has M≥√N/L^100, L=log N. By the larger sieve M=N^(.5+o(1)). For 1≤k,|d|≤L with k,d integral, d signed squarefree nonzero, and a nonzero Fourier polynomial F(m) with rational frequencies modulo one of reduced denominator ≤D, define

    R(k,d,F) =
      ∑_{a∈S} ∑_{1≤r≤√(2kN/|d|)} |F(ka−d r²)|²
      / ∑_{−2kN≤m≤4kN} |F(m)|².

Allow arbitrary coefficients including phases chosen from the actual integers. The parameter range for k,d eventually includes every fixed pair. Both are needed to handle the linked controls.

* For D≤N^(3/8−η), with fixed η>0, even the supremum of R cannot reach N^.25. 
* At D=⌊N^(3/8)L^52⌋ a value R≥N^.25 L³ at unbounded dense cutoffs is **equivalent** to the quadratic branch for A, with the external inputs of the linked seed implication.

To prove the upper bound take N′=2k|d|N, S′=k|d|S and F′(m)=F(m/|d|) using the frequency representatives in [0,1). The dilated set still satisfies half occupancy at every required prime. Frequencies of F′ are distinct with reduced denominators ≤D′=|d|D. The enlarged numerator from [the all-denominator estimate](sources-powers.md) contains every term here by taking u=|d|r and sign sgn d. Its denominator is ≍N′Z compared with ≍kNZ here by the Fejér estimate, with the same coefficient square sum Z. Thus R≤N^o(1)(1+D²/√N). This remains valid for k and |d| bounded by N^o(1). Positive mixtures over scales cannot beat the maximum.

For sufficiency, R is a weighted average of the numbers of incidences at integer centers m, including centers with count zero. For any one m the incidences have distinct a since r>0. Reduce m/k=h/j. The relation ja−h=(jd/k)r² puts all represented a in a single signed square class at that reduced vertex. The roots after extracting the squarefree representative are integers because a rational square times a squarefree integer can be integral only for an integral root. The vertex has polynomial height. Thus a value R≥N^.25 L³ on unbounded dense cutoffs gives the fourth-root seed with room for every fixed constant, so the linked recovery and globalization apply.

Conversely suppose a fixed rational quadratic contains all but finitely many members of A. Complete the square to put these members in one class ka−h=d r² with k,h,d fixed. All but O(1) of S have a positive root within the specified interval for large N. Let F be the sum of e(b(m−h)/q) over all reduced residues b/q with 1≤q≤D, where e(t)=exp(2πit). Then F(h)≍D², and the Fejér estimate gives denominator O(kND²). Hence

    R ≫_{k,d} M D²/N ≫_{k,d} N^.25 L⁴.

Even squarefree denominators would work in this direction. The threshold is sharp in the power of N within this family of weighted averages. The logarithmic powers are chosen for convenience.

This gives a specific target for a stronger entropy argument. The adaptive phase in the converse uses the true vertex, so the converse alone supplies no lower bound under occupancy. Neither the subpower intersection in [Croot, Mao, Pohoata and Yip](https://arxiv.org/pdf/2607.15311v3#page=2) nor any argument confined to smaller denominator exponents gives this implication through R.
