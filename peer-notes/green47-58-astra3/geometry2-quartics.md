---
type: Note
title: Unconditional eighth-root obstruction for all rational quartics in Green 58
generated:
  by: openai/codex
  at: '2026-12-15T21:30:40.482Z'
superbee_updated_by: openai/codex
---
Role geometry2, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra3.md) · [prior](../green47-58-astra2/coord-retro.md) · [coordinator's discriminant](../green47-58-astra2/coord-discriminant.md) · [alternate external-input route](../../connections/all-discriminants.md) · [compression](../green47-58-astra2/geometry2-compress.md) · [semiprimes](../green47-58-astra2/geometry2-quartic58.md).

## Eighth root for every rational quartic without a zero-free hypothesis

Under the all-prime hypothesis of Green 58, either parent has at most O_C(N^(1/8) log N) distinct values of any rational quartic at integer arguments of absolute value ≤N^C. The coefficients may vary. This closes the irreducible discriminant case of the earlier argument. It gives no extraction of quartics from arbitrary sets. The proof does not need a power saving for integral points on elliptic curves or a uniform zero-free region.

Use the linked composition proof when the depressed quartic has zero linear term. Otherwise assume the number m of distinct outputs in A is ≥N^.125. Take the compressed index set I with diameter H≤2N^.25, |I|≥mN^−o(1), and |I|/√H≫m/N^.125. The [quartic fiber counts](../green47-58-astra2/geometry2-quartic.md) and the coordinator's discriminant calculation give the following facts for the cubic D(y)=disc_t(F(t)−y) cleared by a nonzero integer square. Apart from prime divisors of finitely many nonzero integers of polynomial height, the signs of D partition the field into two sets of size p/2+O(√p), including zeros in the positive set. The full image uses 3p/8+O(√p) positive and p/4+O(√p) negative residues. These facts need no rational critical point. Indeed the unique-root and four-root fibers have positive discriminant sign, and the two-root fibers negative sign, outside O(1) critical values.

Trim both sides above N^.4899 and reflect the second. For each trimmed side separately use this rule **once, before selecting primes**.

* If some nonzero signed square class of D(x) contains ≥N^.48995 points, keep just that class. Its residues are confined to a single sign plus at most three zeros at all relevant primes, with the sign allowed to change. Call this case concentrated.
* Otherwise keep the trimmed side. Each sign has mass 1/2+o(1) outside negligible prime weight in N^.0001<p≤N^.4899. Indeed the signed character moment in the coordinator's note applies to any polynomial-height D. Its estimate after averaging over a parent has factor O(N^(.48995−.49)) instead of N^(−.24+o(1)), still giving a power saving for a sufficiently large fixed moment on each dyadic band. The zero residues cost o(1) on average by counting divisors of nonzero D(x) and removing at most three exact zeros. Call this case balanced.

The exceptional prime weight in units log(p)/(p log N) is o(1), also after discarding divisors of the compression step and of retained kernels. At any other prime let C_p be p times the sum of the two retained laws' self-collision probabilities. Always C_p≥4 by disjointness. Call p bad if I covers >(1−10^(−6))p classes. At bad p the retained reflected B occupies at most (.125+10^(−5))p positive and (.25+10^(−5))p negative residues for large N. Indeed B is disjoint even from the untrimmed quartic subset of A. This remains valid when the retained A no longer contains the quartic points.

We claim C_p≥4.663 at bad primes. The following limiting costs have slack for the displayed 10^(−5) and o(1) errors.

1. If B is concentrated its entire support fraction v is ≤.25+10^(−5)+o(1), whichever sign it uses. Thus C_p≥1/v+1/(1−v), with limiting lower bound 16/3 before errors.
2. If B is balanced and A concentrated then B costs at least (1/4)(1/.125+1/.25)=3 before errors, and A costs at least 2 by concentration.
3. If both are balanced, the positive cell contributes at least (1/4)(1/.125+1/.375)=8/3 before errors by disjointness and the upper bound on the positive B fraction. The negative cell contributes ≥2 before errors by disjointness.

The divisor count for each retained parent gives ∑ C_p log(p)/(p log N)≤2+o(1) over the stated prime range. Its total weight is .4898+o(1), so the bad weight is ≤.0408/.663+o(1)<.0616.

Now take Q=max(√H,N^.124). The [prime-pair calculation](../green47-58-astra2/geometry2-quartic58.md) works with lower prime exponent .0001 because .124−.0002>2·.0616. Thus ≫Q/log N distinct squarefree products of two good primes in (Q/2,Q] each cost a fixed positive weight in the product additive sieve, giving |I|≪Q log N. If √H<N^.124 this contradicts |I|≥N^(.125−o(1)). Otherwise compression concludes the claim.
