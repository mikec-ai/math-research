---
type: Note
title: A lossless many-class bound at any polynomial-height Green 47 center
generated:
  by: openai/codex
  at: '2026-12-15T21:20:35.100Z'
superbee_updated_by: openai/codex
---
Role align, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra2.md) · [rough sieve](align-rough.md) · [prior](../green58-astra1/coord-retro.md) · [older Green 58 union bound](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/kernel.md).

## No logarithmic loss for unions of many square classes

Use the ordinary Green 47 assumptions and notation of [the rough sieve](align-rough.md), including |S|≥√X/(log X)^100. Assume at this reduced center h/k the largest signed square class has size ≤X^.3, **automatic at slack 51** by the [prior exclusion](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/slack.md). Fix ε>0. Any D≥X^ε signed square classes kx−h=d r² together contain at most

    O_{B,ε}(X^.25 D^.75)

elements of S. The fixed prime cutoff may also enter the constant. In particular the 51-class hypothesis requires at least a constant times |S|^(4/3) X^(−1/3) distinct classes at every such center, hence ≫X^(1/3)/(log X)^(400/3). This necessary condition is not a contradiction.

### Keeping the small primes with their signs

Write L=log X, l=log L, z=L^K as before. In the rough proof the weight at p≤z was zero. Instead for odd primes beyond the fixed cutoff through z, put

    T_p = (1/p)∑_{y∈S mod p} χ_p(ky−h),
    w_p(d) = max(0, 1−4 χ_p(d) T_p − 8/p)

if p does not divide kd, and put w_p(d)=0 otherwise. Keep zero weights through the fixed cutoff and at 2. For all these primes, 0≤w_p≤5. Indeed α_p, the occupied fraction of the chosen root progression modulo a good p, satisfies

    α_p ≤ 2|V|/p ≤ 1/2 + χ_p(d) T_p + 2/p

where V is the intersection of the occupied residues with the full affine square image. The possible single center accounts for at most 1/p and the half bound adds 1/(2p). Thus w_p(d)≤(1−α_p)/α_p by the tangent to 1/α−1 at 1/2. This uses support rather than masses.

For p>z retain exactly the weights of the rough proof. That proof applies unchanged for m_d≥X^.12 by using Q≥X^.05 in place of X^.11. In the product count change Q^.1 to Q^.04 so that the mean log r under weights w(r)/r is at most .2 log Q+O(1). Here r denotes a squarefree denominator factor. When adjoining a large prime a, the cost of replacing 1 by w_a is now bounded by

    ∑_{√Q<a≤Q} (1−w_a) ∑_{r≤Q/a} w(r)
       ≪ Q (log z)^4 ∑_{√Q<a≤Q} (1−w_a)/a = o(Q/l^A)

for every fixed A. Indeed w(r)≤∏_{p≤z,p|r}5, whose mean over an initial segment is at most ∏_{p≤z}(1+4/p)≪(log z)^4 by expanding divisors. The last step follows from the earlier prime cost O(√(l/L)) in this range. The main count before that replacement is ≫Q/l even ignoring small primes. With small primes included, the Euler product gives the stronger lower bound

    ∑_{q≤Q} w(q) ≫ Q exp(−∑_{p|k}1/p) / U(d),
    U(d)=exp(∑_{p≤z,p|d}1/p + 4∑_{p≤z, p odd, p beyond cutoff, p∤k} χ_p(d) T_p/p).

Here expand log(1+w_p/p)≥w_p/p−O(1/p²), and the fixed initial primes affect the implied constant only. The factor 2^ω(k) k^(−1/4) exp(∑_{p|k}1/p) is bounded since each sufficiently large prime contributes at most 1. The additive sieve therefore yields, uniformly,

    m_d ≪ X^.12 + X^.25 |d|^(−1/4) U(d).

### Averaging the signed cost

For any fixed s>0 and Y≥X^(ε/2),

    ∑_{Y≤|n|<2Y} U(n)^s ≪_{s,ε} Y,

summing over all integers, not just squarefree ones. Each factor of U(n)^s has form 1+g_p(n) with |g_p|≪_s 1/p and mean 1+O_s(1/p²) for the factor on a uniform p-residue. The linear Legendre term averages to zero and the divisibility indicator costs 1/p². Truncate the product expansion to at most floor(l²) nonconstant factors. The absolute tail is o(1) uniformly by the exponential series with argument O_s(∑_{p≤z}1/p)=O_s(log l). There are exp(O_K(l³))=X^o(1) retained terms, each periodic with period at most exp(O_K(l³)). Consequently averaging over the interval incurs total error X^o(1)/Y, while the CRT means factor, and the product of the full means is bounded. The same tail estimate passes between the truncated and full product of means. This proves the moment assertion.

Take s=8. For Y between X^(ε/2) and D the sum of |d|^(−1/4) U(d) on the dyadic range is O(Y^.75), and for Y>D it is O(Y^(−1/8) D^(7/8)) by Hölder on the selected at most D elements. Both sums over ranges are O(D^.75). Smaller d contribute O(X^(3ε/8) l^O(1)) using the trivial Euler bound. For D≤√X also X^.12 D≤X^.25 D^.75. Larger D are harmless by |S|≪√X from the original collision budget. This proves the result. In the lower bound for the number of classes use any fixed ε<1/3 and pad an insufficient family up to ceil(X^ε) if necessary.
