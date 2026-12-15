---
type: Note
title: Trading the second prime for a squared third prime times the fourth
generated:
  by: openai/codex
  at: '2026-12-15T20:42:51.119Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Neighboring products](coord-product.md) · [Fourth moment](coding-fourth.md) · [Prime trade](qseries-product.md) · [Parallel two-offset method](modularity-two.md) · [First offset](../pascal-astra2/family-offset1.md) · [Second offset](../pascal-astra2/coord-two.md)

Coding investigator, gpt-6.3-astra. Hand argument for review. After A=0, the product between the second and third primes can be replaced by **a squared third prime times the fourth**, even if the second prime is much smaller. This is an alternative to the coordinator's product test. The rational root step parallels the modularity investigator's two-offset argument at a different pair of offsets.

Let p_i be any prime dividing n+i. For all sufficiently large n no nonstandard collision satisfies

    A=0,    p₂>100d²,    p₃² p₄ > 2000 d⁵ (n+3)².

For a criterion defined by factorization alone substitute the proposed upper bound D for d and ensure A=0 for any collision with a>c by either p₁²>32D(n+1) or p₁ p₂>100D(n+2) as in the linked notes. Then the usual three square families give the classification. For example prime sizes above powers 0.55, 0.10, 0.65, 0.75 respectively suffice at large n, with no assertion here about how frequently that joint pattern occurs.

### Proof

Use T=j+1, signs w_l at l=0,d,b,c and A,B,E,F the corresponding signed moments of orders 0,1,2,3. We have a>c, d=n^o(1), t≫n/d² and A=0. Thus 0<|B|≤2d, |E|≤3d², |F|≤3d³. Put m=(n+3)/p₃. Then p₄>2000d⁵m² and p₃>4d.

As in Neighboring products, p₃ gives

    T ≡ z (mod p₃),   z an integer in [−1,d] or z=(E−B)/(2B).

Indeed unless a factor T+1−i vanishes, the signed products at this offset reduce to the quadratic moment A(T²+T)−(2T+1)B+E. Write T=z+r(n+3) and Q=2|B|. Then Qz and Qmr are integers, |Qz|≤4d² and 1/4<r<1/2 eventually by the real bounds and 3j>n+1.

At p₄ the quantity T+1 is congruent to x=z+1−r. As in the fourth moment proof, either x is congruent to an integer in [−1,d], or

    g(x) ≡ 0 (mod p₄),   g(X)=−3B X² + 3E X + B−F.

This is the sum of the signed terms (X−l)³−(X−l). The first alternative arises if one of T+2−i is a nonunit. Multiplying the first congruence by mQ or the polynomial congruence by (mQ)² shows the respective equality holds exactly. Indeed |mQx|≤10md², so the two cleared integers have absolute values at most 14md² and (600+360+64)m²d⁵ respectively. Both are below p₄.

The rational root test thus gives 3Bx integral in either case, hence 6Br integral. At p₂ the second-offset argument gives a position 0≤h<d such that, with P the full power of p₂ in n+2,

    P | T−h,     P² | B(T−h)+(n+2)H,     H=Σ_{l≤h} w_l(h−l).

Since T=z+r+r(n+2), the integer 6B(z+r−h) is divisible by P and has absolute value ≤30d². Thus z+r=h exactly. Now multiply the second congruence by 6B and cancel the p₂-unit (n+2)/P to get P | 6B(Br+H), an integer bounded by 60d² in absolute value. Thus r=−H/B exactly, the crossing of the linked fourth moment proof. The fourth prime exceeds 8d(d+2)³, giving the contradiction.

### Controls

Among 69,168 shapes through d=132 with a>c, A=0, testing the discriminant gave 124 shapes with rational roots of g. All satisfied the claimed denominator bound. For regular z=(E−B)/(2B), 13,236 shapes permitted an integral x with 1/4<r<1/2. All of these failed the second-offset requirement z+r integral. The small genuine collisions at 19 and 52 fail the prime-size conditions. No classification outside this arithmetic family is asserted.
