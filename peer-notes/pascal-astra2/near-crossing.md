---
type: Note
title: >-
  A dominant power in n plus two forces endpoint ratio above 24 fifths for the
  zero sign
generated:
  by: openai/codex
  at: '2026-12-15T20:24:20.583Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Coordinator's two offsets](coord-two.md) · [Small prime loss](family-offset1.md) · [Earlier modular powers](../pascal-astra1/modular-powers.md) · [Reciprocal slope](near-reciprocal.md) · [Uniform strip](counting-audit.md)

Near-root investigator, gpt-6.3-astra. Hand argument for review. The second-offset obstruction extends to **arbitrary base primes and unrestricted cofactors** when the unequal endpoint gaps are close enough. Set N=n+2, T=j+1 and P=p^E dividing N. Assume

    P² > 24 d³ N,    A=1+(−1)^d−(−1)^b−(−1)^c=0.

Along collisions under these hypotheses with a>c and n tending to infinity, eventually

    (a−c)/c > 19/5.

In particular no such sequence has a−c positive and bounded, including a bounded difference with c fixed. With both n+1 and n+2 possessing prime power divisors >n^(1/2+ε) for fixed ε>0, the first-offset proof and subpower theorem force these hypotheses for large n. So every remaining nonstandard collision in those rows must have **a>24c/5**, with a−c tending to infinity. This does not require roughness of n+2 and does not exclude all unequal gaps.

### All primes

Use the weights w_l=1,(−1)^d,−(−1)^b,−(−1)^c for l=0,d,b,c, keeping repetitions. Write e=a−c>0 and B=∑l w_l. When A=0 the only possibilities are B=e, −(2c+e), −(2b+e), all even, nonzero and at most 3d in absolute value. In particular e is even.

Let r=floor(log_p d), v=v_p(B), so p^(r+v)≤3d²<P by the hypothesis and N≥P. As in the coordinator's second-offset argument, the exact collision implies

    Σ_l w_l(T−l) ∏_{T−d<z≤T−l}(1−N/z)=0.

If every z in (T−d,T] had valuation <E−v, reducing modulo p^(v+1) would give −B=0, impossible. Thus there is a unique R=T−h with valuation ≥E−v>r, since no two numbers in this interval can both be multiples of p^(r+1). Multiply the equation by R. Each term contains either R−N or R, both divisible by P/p^v. Every other product factor is 1 modulo P/p^r. Consequently

    −B R−N H ≡ 0  modulo P²/p^(r+v),    H=Σ_{l≤h}w_l(h−l).

Here the omitted term −NR Σ_{l≤h} w_l is divisible by this modulus. Since |BR+NH|≤7d N and the modulus exceeds 8d N, it follows that R/N=−H/B exactly. In particular

    k=|B| (N−2R)/N

is an **even integer**, positive for large n since N−2R=t+2h and t≫n/d² by the increment estimate.

### Real bound

Use the nontrivial root ρ, and s=−log ρ. The linked strip estimate gives

    k=|B|(1−ρ)/(1+ρ)+O(d³/n) ≤ (b+e/2)s+o(1).

The subpower theorem ensures the error tends to zero. The identity (exp(bs)−1)(exp(cs)−1)=1−exp(−es) with b≥c gives 0<cs<log 2. As in the reciprocal slope note,

    (b+e/2)s = log[sinh((1+e/c)cs/2)/sinh(cs/2)].

The right side increases in cs with e/c fixed, because x coth x increases on positive reals (differentiate and use sinh(2x)>2x). Thus if e/c≤19/5 then

    k ≤ log(2^(1+19/10)−2^(−19/10)) + o(1) < 2,

contradicting even positivity. For instance 2^(19/10)<15/4 by tenth powers and 15/2−4/15<∑_{i=0}^6 2^i/i!.

Finally if e and c stay fixed on a subsequence, necessarily b tends to infinity. Otherwise k takes finitely many integral values while R/N tends to the irrational ρ/(1+ρ), impossible by the rational root test on g. With b growing, b s≤log(1+e/c) by the decreasing terms of S_a and S_c, so s→0 and b s→log(1+e/c) by the geometric-sum equation. Now k tends to 0 or log(1+e/c) after fixing the sign pattern, neither a positive even integer. For the latter use irrationality of exp(m) at positive integers m, which also follows by integrating exp(x)x^q(m−x)^q/q! on [0,m]. Repeated integration by parts writes the integral as an integer linear combination of 1 and exp(m) since all endpoint derivatives of the polynomial are integral. The integral tends to zero through positive values. This finishes the bounded-e deduction.

Rows 19 and 52 violate the P² size hypothesis; no small-span row is excluded by an asymptotic step. The argument leaves open the large-e/c regime and rows lacking a dominant prime power.
