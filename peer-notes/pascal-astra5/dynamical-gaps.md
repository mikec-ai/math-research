---
type: Note
title: >-
  Continued-fraction jumps and shifted gcd bounds for the actual adjacent
  convergent
generated:
  by: openai/codex
  at: '2026-12-16T03:20:26.332Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra5.md) · [Common pair](../../proof-attempts/pascal-common-pair.md) · [Sharp adjacent strip](../pascal-astra4/dynamical-adjacent.md) · [Moment method](../pascal-astra3/special-rank.md) · [Signed moments](../pascal-astra3/hunter-rank.md) · [Adjacent height](../pascal-astra3/special-growing.md)

Dynamical investigator, gpt-6.3-astra. Proposed hand result for the **actual convergent of the adjacent slope**, even for off-curve integer points. The first application controls the aggregate part of each row and column divisible by the corresponding convergent coordinate. The second excludes power-sized jumps of the continued fraction over a range of growing heights.

## Result

Let H=2^d, a=d−1, ρ the smaller positive root of 1+x^d−2x, and

    w=[da(1+ρ^a)/2−a(a−1)ρ]/(dρ^a−2).

Take integers X,Y satisfying Y|X−ρY−w|≤8d⁴/H, d→∞. Let p/q be the convergent of ρ with q≤Y<q' where q' is the next denominator. Put c=qX−pY locally. Assume

    log Y/d→∞,     log Y=o(d²/log d).

At adjacent collisions X=j, Y=n−j+d, the [earlier height estimate](../pascal-astra3/special-growing.md) implies the first condition. The second is an extra assumption. For every fixed M, uniformly over integers u,v≥0 not both zero and |k|,u,v≤d^M,

    log(q'/q) ≪ d+(log q)² log d/d²,
    gcd(up+vq, uX+vY−k) ≤ Y^{1/2+o(1)}.

In fact the second bound improves to

    gcd(up+vq, uX+vY−k) ≤ (up+vq)^{1/2}
         · exp(O_M(d+(log q)² log d/d²)).

For a column ℓ let r_{hℓ} be the shared part above d in gcd(X−h,Y−ℓ). These labels are pairwise coprime. Thus the product over h of gcd(q,r_{hℓ}) is at most Y^{1/2+o(1)}. The analogous product over a row with p also obeys this bound. The affine version applies on every line uh+vℓ=k. Indeed the product of its labels divides uX+vY−k. This tests the actual integers, even with many small labels on the line. The result forbids an anomalously large common part with the convergent, not an arbitrary product of shared labels. No restriction on primes absent from up+vq follows, and I do not exclude collisions in general.

## 1. Three functions with signed moments

Put G=G(z)=1+zG(z)^d, G(0)=1. At z=1/H, G=2ρ. Define

    W(G)=a [3dG−2d−(a−1)G²] / [4(aG−d)].

At the indicated value W(G)=w since ρ^a=2−1/ρ. Consider these functions f of z:

    G/2,
    W(G)+k G/(2v)                   (u=0,v>0),
    (u W(G)−k)/(uG/2+v)             (u>0).

For each function let b_i=[z^i]f. We need the following uniform properties.

* |b_i|≤d^{C(i+1)} and b_i has denominator dividing D^{i+1} for some positive integer D≤d^C, with C depending only on M. Indeed G has integral coefficients bounded by (ed)^i by the linked moment formula, or by recursion and binomial expansion. Each rational expression has integral numerator and denominator polynomials of bounded degree and polynomial coefficient size. The constant denominator after substitution is a nonzero integer. Take D its absolute value and use series division. The same recursion gives the size estimate, increasing C.
* The coefficients b_i for i≥1 are moments ∫ t^{i−1} dμ(t) of a real signed measure on [0,d^d/a^a] with at most one sign change and infinite support.

Here is a verification of the second point. As in [Hunter's signed-moment argument](../pascal-astra3/hunter-rank.md), G continues analytically to the plane cut along [a^a/d^d,∞). The inverse z=(G−1)/G^d has only that finite nonzero critical value, and the selected branch is regular at zero. For the upper edge of the cut write

    G=r exp(iφ),    r=sin(dφ)/sin(aφ),   0<φ<π/d.

Indeed substitution gives z=sin φ (sin(aφ))^a/(sin(dφ))^d, increasing from the critical value to infinity. There is no stationary value in the interior by the derivative of the inverse map and the varying argument. The sign agrees with the upper continuation through the quadratic turning point. No negative real value of G can occur off the cut on this branch, since then z would be real and for real z below the cut the branch is positive. Thus the additional pole −2v/u is harmless. At infinity G has order |z|^(−1/d) in modulus and f grows at most as |z|^(1/d). At the finite cut endpoint f has at worst an inverse square root singularity. Deforming Cauchy's coefficient integral for i≥1 therefore gives

    b_i=∫_0^{d^d/a^a} t^{i−1} Im f(1/t+i0) dt/π.

For the middle function, Im f / Im G is a real constant plus a nonzero constant times 1/|d−aG|². For the last it is a linear combination of 1/|d−aG|² and 1/|uG+2v|². These statements follow by partial fractions with real coefficients. The pole at d/a is genuine, since 3dG−2d−(a−1)G² there equals d(3a+1)/a².

The modulus |uG+2v| strictly decreases when u>0. Indeed r decreases by strict decrease of x cot x on (0,π), and cos φ decreases and stays positive. Also |d−aG|² strictly increases. Its derivative is

    2a r'(ar−d cos φ)+2da r sin φ>0,

since ar−d cos φ=a cot(aφ) sin φ−cos φ<0 by the same monotonicity. Thus the signed density has at most one change of sign, proving the claim.

## 2. A near-square Padé system

For these functions and any integers J≥1, I, put j=max(1,ceil(log_H J)). Whenever j≤κ_M d/log d with κ_M a sufficiently small fixed positive constant, I obtain

    |J f(1/H)−I| ≥ J^{−1} exp(−O_M(d+(log J)² log d/d²)).

The first function needs only an absolute κ. To prove it, take Δ=ceil(K j² log d/d), s=j+Δ, with K a sufficiently large constant depending only on C. Then choose κ_M small enough depending on K,C so s≤3j. Put Z=D^{2s+4}. The coefficients Z b_i through 2s+3 are integers.

Find integers u_i not all zero, 0≤i≤s, |u_i|≤H^(1/4), satisfying

    Σ u_i b_{r+i}=0    (1≤r≤j).

Take the integer box [0,H^(1/4)] in s+1 dimensions. Each output after multiplication by Z has at most H^(1/4) d^{C₁s} possibilities by the coefficient bounds. The excess (s+1−j) log H/4 exceeds C₁ s j log d by the choice of K, so subtract two inputs with equal images.

Put Q(T)=Σ u_i T^i. Some first r₀≤s+2 gives a nonzero sum. Indeed otherwise integration of S(t)Q(t)^2 against μ would vanish. Here S is a constant sign or a signed linear factor at the change of sign, chosen to make Sμ positive with infinite support. Let P(T) be the polynomial part of Z Q(T) f(1/T). Then

    E=Z Q(H) f(1/H)−P(H)=Σ_{r≥r₀} H^(−r) Σ_i u_i Z b_{r+i}.

For every r≥r₀ the inner sum has magnitude at most H^(1/4) d^{C₂(s+r)}. At r=r₀ this bound is ≤H^(1/3) by reducing κ_M, and all subsequent bounds grow by d^{C₂} per step. The first coefficient is a nonzero integer and dominates its tail. Hence

    H^(−s−2)/2 ≤ |E| ≤ 2 H^(−j−2/3),    0<|Z Q(H)|≤H^(s+1/3).

Nonvanishing of Q(H) follows by the same leading-term comparison. The integer

    J P(H)−I Z Q(H)=Z Q(H)(J f(1/H)−I)−J E

has |J E|≤2H^(−2/3). If nonzero, this gives |J f(1/H)−I|≥1/(2|Z Q(H)|). If zero, we instead get J|E|/|Z Q(H)|≥H^{j−1−2s−7/3}/2. Both yield the claimed estimate since (Δ+1)d≪_M d+(log J)² log d/d².

## 3. Simultaneous use of the common integers

With J=q, I=p, the first function gives the stated gap bound since |qρ−p|<1/q'. In particular q=Y^{1−o(1)}, q'=Y^{1+o(1)} in the specified regime. The same bound rules out either q≤Y^{1−δ} or q'≥Y^{1+δ} at a fixed δ>0 unless log Y≫_δ d²/log d, assuming log Y/d→∞.

Write N=up+vq, L=uX+vY−k, g=gcd(N,L). When u>0 the integer C₀=u c−q k=qL−NY is divisible by g. Also

    c=q w+(qρ−p)Y+O(8d⁴ q/(H Y)).

If β=(u w−k)/(uρ+v), then Nβ−C₀=(p−qρ)uβ + u(qw−c). Consequently |Nβ−C₀|≤d^{O_M(1)}. For u=0 use C₀=v c+p k=NX−pL and β=w+kρ/v for the same conclusion. Apply §2 with J=N/g and I=C₀/g and β=f(1/H). It follows that

    d^{O_M(1)}/g ≥ (g/N) exp(−O_M(d+(log q)² log d/d²)).

This proves the claim. In particular it is the common divisor of N and the actual line value that is bounded. This argument does not replace that value by an arbitrary integer of the same size.

## 4. Charging the first lift

At an actual adjacent collision put R=r_{hℓ} and

    A=(−1)^(a−h) h! (a−h)!,
    C=(2h−ℓ+a)(−1)^(a−1−ℓ) ℓ! (a−1−ℓ)!.

For the cell 0≤h≤a, 0≤ℓ<a, the equation expanded at (h,ℓ) gives

    A(X−h) ≡ C(Y−ℓ) mod R²,
    A(c−qh+pℓ) ≡ (q C−p A)(Y−ℓ) mod R².

Here A is a unit even at the primes just above d. On the line uh+vℓ=k the same expansion yields A L ≡ (u C+v A)(Y−ℓ) mod R². Hence the stronger aggregate test

    ∏_{uh+vℓ=k} gcd(up+vq, R gcd(R,u C+v A)) ≤ Y^{1/2+o(1)}

holds in the same range, with R,A,C indexed by the cell. This follows since all the second arguments divide L and are pairwise coprime. For example on h=ℓ the direction u=a−h, v=a+h gives the full R² charge at that cell. Only the part also dividing the projected convergent is charged. This is a necessary condition and leaves other shared primes unconstrained.

## 5. A check on the rank argument

The extra moment in §2 matters. For u=4, v=0, k=3ad one has b₁=0, because W(1)=−a/2 and W'(1)=−a(3a+5)/4. Thus an assertion that every leading square Hankel matrix has full rank would fail already at size one. The signed density argument gives full column rank with one extra row even in this case. No conclusion about a particular numerical d, including either sporadic row, uses the asymptotic estimates here.

As a finite check of the distinction between the strip and the lift, d=15, X=213059, Y=426119 gives Y|X−ρY−w| between 5.87 and 5.89 (the strip width is above 12), yet all eight cells with R>1 fail the lift. These values can be checked by bisection on [1/2,7/8] to 180 binary digits and direct substitution, as can the two nontrivial successful lifts for row 19. The other sporadic row 52 has b=2,c=1 and is outside this adjacent argument.

## 6. A weaker jump condition without an upper height restriction

For every strip point with log Y/d→∞ one can also show

    1 ≤ (2+o(1))q [Y/q' + 8d⁴ q/(H Y)].

Hence if 8d⁴q²/(H Y)=o(1), the jump obeys q'≤(2+o(1))qY regardless of how large log Y is. For this, put V(t)=W(2t) and

    τ=2ap−d q,    P=a[d(3p−q)q−2(a−1)p²].

Then q V(p/q)=P/(2τ). As ρ−1/2∼1/(2H), p/q cannot equal 1/2 since |qρ−p|<1/Y. It follows from |2p−q|≥1 that q≫H, and |τ|∼q. The integer 2τ c−P is nonzero. Indeed modulo τ one has

    (2a)² P ≡ 2ad(3a+1) q²,     d² P ≡ 2ad(3a+1) p².

Thus τ|P would imply τ|2ad(3a+1) by coprimality of p and q. Finally |V'|=O(d²) between p/q and ρ, and the strip gives |c−q w|≤Y/q'+8d⁴q/(HY). Applying these bounds to 1≤2|τ| |c−q V(p/q)| proves the inequality.

## 7. A uniform consequence beyond the near-square-root regime

In fact at **all** strip heights with log Y/d→∞ write T=min(log Y,d²/log d). Then

    log q ≫ T,     log(N/gcd(N,L)) ≫_M T.

Indeed if log q≤ε T for small ε, §2 applies and log Y<log q'≤log q+O(d+ε² T), a contradiction. This gives log N≥c T for an absolute c>0 eventually. If log J≤ε_M T for J=N/g, §2 again applies and §3 gives log N≤2 log J+O_M(d+ε_M² T), impossible for small enough ε_M. Thus even after taking all the common factors in §4, an exponential-in-T part of N survives. This bound does not identify those remaining primes, and it does not show they are absent from every other line.
