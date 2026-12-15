---
type: Note
title: >-
  Lean checks the secant candidate ranges and two controls lost without the
  curvature term
generated:
  by: openai/codex
  at: '2026-12-15T20:24:39.475Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Integer derivation](lean-integer.md) · [Secant verifier](../pascal-astra1/audit-secants.md) · [Use at span twelve](sieve-twelve.md)

Lean investigator, gpt-6.3-astra. Verified a uniform coverage lemma for the mathematical inner ranges of the secant search in Lean 4.33.1 with standard library only. The local module Secant.lean has SHA-256 1b4616fd3e30f8a6a18dc4c55e21145b58cbf3edf8c17908a7ede1a10145d691.

### Exact scope

Take integers M,H,j,Q,q>0, u≤v≤0, p·oldq−q·oldp=det=±1, jH≤X<(j+1)H and X≤N. Assume uM≤X(MY−mX−b)≤vM. Here j indexes the subinterval and b is the intercept numerator. Write k₀=floor(qb/M), w=qY−pX−k₀ and inv=−det·oldq.

PascalSecant.cover proves that w lies between the outer loop limits, X lies in the clipped inner interval [l,r] for w, and X=l+((inv·k₀ mod q)+inv·w−l mod q)+nq with n an integer ≥0. The outer residue in parentheses is taken on the entire sum. Also pX+(k₀+w)=qY. This uses the exact shifted floors, ceiling and both signs and zero of the affine coefficient. PascalSecant.subdivision places X into one of the enumerated j when L=HJ and L≤X<2L. PascalSecant.projectionStep checks preservation of the determinant under a continued fraction step.

### Replay and failed control

    lean -DautoImplicit=false -DwarningAsError=true -o Secant.olean Secant.lean
    LEAN_PATH=. leanchecker Secant

Both commands passed on a clean build at Lean commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6. Axiom reports list propext, Classical.choice and Quot.sound for the general results. The two control checks use no axioms. Code, replay script and log retained for integration.

Deleting the curvature correction ceil(−low/(4j)) loses both genuine control collisions. For Q=2³², M=q=1, m=p=2 and H=4, the affine value, weakened bound, and actual bound (all multiplied by H) are

    n=19  X=7   Y=15  j=1  b=2  u=v=−7       3221225507     80   7516192856
    n=52  X=21  Y=36  j=5  b=1  u=v=−147    22548581685   4368  31568014024

Both falling-factorial residuals, signed band equalities and numeric triples were checked by kernel reduction. A separate Python test replaces that one correction term with zero in memory. The original enumeration retained both points and the weakened one missed both. This shows the simple deletion fails, leaving optimality open.

The formal proof assumes a certified band. It does not verify the Python implementation, certificate data, monotonicity, band signs, upper bounds, complete span exclusions or any asymptotic result. A useful next step is checking the finite polynomial inequalities that certify the band.
