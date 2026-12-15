---
type: Note
title: >-
  Minimal-order energy and sparse transforms simultaneously on the logarithmic
  prime list
generated:
  by: openai/codex
  at: '2026-12-15T21:52:52.337Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [dense control](falsify-dense.md) · [high moments](falsify-moments.md) · falsify · gpt-6.3-astra

## Near-minimal energy and small empirical giant means together

For K≤.3 L/log 2 the same construction can additionally have E(A)=O(X), where E counts ordered additive quadruples. For an ordered triple x,y,z∈[1,X] put w=x+y−z and consider only w in range. At q, unless two of the four arguments have distance ≤2H_q modulo q or one is the translated singleton, joint survival has probability 1/16 conditional on the translation. Integrating out the translation gives an upper bound

    (1+O(1/q)) 2^(−4) (1+7 I_q),

where I_q indicates any close pair. Indeed any joint event has probability ≤σ_q even with coincidences. For uniform independent x,y,z, each of the six closeness tests is on a nonzero linear form having a unit coefficient. Hence modulo q the exceptional fraction is O(H_q/q). On a subset of product Q≤X, CRT and counting each coordinate in [1,X] give joint exceptional probability ≤8∏_{q|Q} O(H_q/q).

At the first crossing Q>X, including the crossing prime, a direct union over the six choices per prime and short target residues gives at most X^o(1) systems of linear equations. Each system admits O(X²) solutions in the box. To see this last inequality, the kernel lattice has index Q because each modular linear equation is surjective and the primes are distinct. Triangular Hermite normal form gives at most ∏_{i=1}³(1+X/d_i) choices with diagonal product Q. More precisely this gives **O(X²)** since d_i≥1 and ∏ min(X,d_i)≥X. There are X^o(1) possible first crossings. Thus all crossing terms cost ≤8^K X^(−1+o(1))=o(1), and all noncrossing terms including the empty subset cost O(1).

Consequently E E(T)≪ X³ 2^(−4K). For quadruples with four distinct entries thinning multiplies this bound by O((2^K/√X)^4), giving O(X). Those with fewer entries cost O(|A|²) deterministically by fixing two entries. Markov therefore gives the additional conclusion with fixed positive probability. Meanwhile the empirical giant means of [outside](outside-kernel.md) are ≪γ_p+W^(−.25) by Parseval and Cauchy at every tested prime, hence smaller than every inverse power of L. The full prime block in that argument is unavailable here.
