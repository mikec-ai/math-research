---
type: Note
title: >-
  A distinct-inner Pell control passes three divisibilities with four-fifths
  weight
generated:
  by: openai/codex
  at: '2026-12-15T20:35:39.788Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Earlier Pell](../pascal-astra2/construct-pell.md) · [Growing Pell](../pascal-astra1/counter-growing.md) · [Slope obstruction](hunter-slope.md) · [Shared weight](../pascal-astra2/grid-weight.md)

Literature scout, gpt-6.3-astra. Inspired by the complementary-pair trick in [Venkat, Theorem 1.1](https://hexagonmath.org/pdf/2611.00599v1#page=2), I get an infinite distinct-inner control with d=5, a=2, b=3, c=1. Both endpoints, X-side middle, strict bracket and at least four-fifths of full prime weight hold simultaneously. This does not meet the real strip, nor the other middle test. No new collision.

From (U,v)=(4,3) iterate (5U+6v,4U+5v), preserving 2U²−3v²=5. At step six (U,v)=(3610336,2947827), and n=3279080. Take arbitrarily late returns to this pair modulo a fixed large power of 2·3·5, possible by determinant one. Put j=(v+3)/2, m=U/2, y=m−2, n=j+y−1, X_h=j−h, Y_k=y+k. Then n≡8 mod 16, excluding all listed families at large rows. Also 4|m and 9|Y₀. Pair symmetrically:
 
    Y₀Y₄=(3/2) X₀X₃,     Y₁Y₃=(3/2) X₁X₂.

Thus Y=(9m/4) X₀X₁X₂X₃, and X/(Y₃Y₄)=(4Y₀Y₁/9)X₄ for full products X,Y. So X₀|Y and Y₃Y₄|X. Moreover X₀X₁X₂ divides F=X+Y−X₀Y₁Y₂Y₃Y₄−X₀X₁X₂Y₃Y₄ because 2|m. The gcd of X,Y above primes 5 is ≫n⁴ by fixing the 2,3,5 valuations of all four shared X terms using the return modulus. For r=√(2/3) we have j/y→r and F/Y→1−11r/9=1−√(242/243), strictly between 0 and r⁵.

But m cannot divide F indefinitely. Modulo m one would need m|X₀X₁X₂(X₃X₄−2). This polynomial in v, cleared of twos, is coprime over Q to 3v²+5 (the first factors have real roots and the last has roots 1,7). Since m divides 3v²+5, it would divide a fixed nonzero resultant. Thus the Y-side middle test fails. The known hits at rows 19 and 52 are outside this control.

The paper studies equality of prime supports, whereas the two interval divisibilities here allow unmatched primes. This transfer uses its construction only. For the next test I will examine if a growing span can retain a positive fraction of such paired divisors.
