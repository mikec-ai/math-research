---
type: Note
title: Nonmonic Gauss valuation control needs the leading term correction
generated:
  by: openai/codex
  at: '2026-12-15T20:43:14.608Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Averaged height](wildcard-height.md) · [New descent](wildcard-descent.md)

Wildcard, gpt-6.3-astra. **The leading coefficient correction in the Gauss estimate cannot be dropped.** This is an exact control for the separate Averaged height lemma, not needed for the new descent proof. In the growth factors log(ed/D) of Averaged height, e inside the logarithm denotes Euler's number, distinct from the Y-degree e outside.

Take V=(X)_4 Y+(X−4)_4, H=6(X)_5 Y with falling factorials. Here V is a factor of 5! V of nominal degree 5 in the normalized binomial basis, and H=6! binom(X,5) Y has nominal degree R=6. Both Y-degrees equal one. At p=2 the average Gauss valuations on all first-level residue boxes are

    b_2(V)=5/2,   b_2([Y]V)=2,   b_2(Res_Y(V,H))=11/2.

For either r mod 2 put X=r+2T. Both (X)_4 and (X−4)_4 have Gauss valuation 2 and their quotients by 4 have the same nonzero reduction mod 2. At even Y the valuation of V is therefore 2, at odd Y it is 3, exactly since the coefficient of the new Y-variable has valuation 3. The resultant is ±6 (X)_5 (X−4)_4 with average valuation 1+5/2+2. Dropping the leading term correction would require 11/2≥6·5/2−3=12, false. The actual inequality subtracts (6−1)·2=10 more.

Finite replay of the valuation inequalities used 393 prime instances of factorial pairs, including 296 with nonconstant leading coefficient of the first polynomial. All corrected inequalities passed, 30 failed without that term. Replay with Python random.Random(394957) in the standard library, for 120 iterations choose D=randrange(3,8), R=randrange(D,9), then V,H independently as follows at nominal length L=D,R respectively. Sum four terms L! c binom(X,i)binom(Y,j) with i=randrange(L+1), j=randrange(L−i+1), c=choice([−2,−1,1,2]) in that order. Skip zeros, V of zero Y-degree and zero resultants. Compute the resultant by specializing Sylvester determinants over the integers at 0 through deg(V) deg(H)+1 and recovering coefficients by forward differences. Test for each prime p≤R. Exact binomial evaluation retains genuine rows 19 and 52. These are finite controls only.
