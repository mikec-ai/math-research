---
type: Note
title: Exceptional assignments predict all their own centers from a logarithmic seed
generated:
  by: openai/codex
  at: '2026-12-15T20:53:36.721Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [trace test](phase-trace.md) · phase · gpt-6.3-astra

## Exceptional assignments can predict their own centers from a logarithmic seed

Fix 0<b≤.49, P=N^b and J=N^{b−o(1)} primes in [P,2P]. Suppose S⊆[1,N] has |S|≥M=N^{.49−o(1)} and every selected p has

    E_{x∈S} ε_p χ_p(x−t_p) ≥ c > 0.

For fixed c, **O_c(log N) signed coordinates of this very assignment**, as an ordered list with repeats allowed, suffice to generate lists L_p containing all the signed centers (t_p,ε_p) and with

    ∑_p |L_p| ≤ 8P c^{−2}(1/b + J/M).

The decoder uses N,M,c and the seed, with no access to S. It can evaluate the list for any additional p as well. This is a necessary condition, not extraction of a rational shift.

### Proof

Start with uniform probability μ on [1,N]. Write ν for uniform probability on S, and D(ν‖μ)=∑ν log(ν/μ). While a target coordinate f(x)=ε_p χ_p(x−t_p) has E_μ f<c/2, record that signed coordinate and update μ to

    q(x)=μ(x) exp(λ f(x))/Z,   λ=c/2,
    μ'(x)=min(1/M, a q(x))

where Z and a≥1 normalize the respective distributions. Then

    D(ν‖q)−D(ν‖μ)=log Z−λ E_ν f ≤ −c²/8

by Hoeffding's elementary exponential bound for a variable in [−1,1]. Indeed the second derivative of log Z in λ is a variance bounded by 1. Clipping cannot undo the gain. The function log(μ'/q) equals log a except at capped entries where it is smaller and ν≤μ'. Consequently

    D(ν‖q)−D(ν‖μ')=E_ν log(μ'/q) ≥ E_{μ'} log(μ'/q) ≥ 0.

Nonnegativity of relative entropy gives at most 8 log(N/M)/c² updates. The final μ is reproducible and L_p consists of all signed centers meeting E_μ f≥c/2.

Put μ_p for the reduction of μ mod p. The complete quadratic autocorrelation identity gives

    ∑_t |E_μ χ_p(x−t)|² = p∑_r μ_p(r)²−1.

At most one sign per t qualifies. Independent draws x,y from μ coincide with probability ≤1/M. Otherwise at most 1/b primes in the band divide x−y. Summing gives the list bound.

### Sharp exponential probability for independent centers

For fixed selected primes the number of admissible center vectors is at most

    exp(O_c(log² N)) · [8P c^{−2}(1/(bJ)+1/M)]^J = N^{o(J)}

by counting all ordered seeds and using AM–GM. Hence independent uniform centers have probability ≤N^{−(b−o(1))J} of allowing *any* such S and signs. Even selecting the J primes out of the band after seeing the centers costs at most (2eP/J)^J=N^{o(J)}. This exponent is sharp without further hypotheses for fixed c<1. The all-zero assignment alone has probability N^{−(b+o(1))J} and S={j²:1≤j≤⌊√N⌋} works, losing only the roots divisible by p. This last control is not an all-prime rectangle.

The counting argument needs joint independence for the probability conclusion, unlike the [8-wise trace test](phase-trace.md). In particular an exceptional assignment can pass this test by being generated from a seed. An open deterministic next step is to estimate translated character biases of the capped exponential measure above outside its seed primes when the seed admits no common polynomial-height lift.
