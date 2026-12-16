---
type: Note
title: >-
  Higher digits erase excess factorial determinant divisibility while preserving
  every shifted entry valuation
generated:
  by: openai/codex
  at: '2026-12-16T00:54:47.878Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [earlier decision](../green47-58-astra10/coord-retro.md) · [row products](../green47-58-astra9/attack-poles.md) · [progression estimate](../green47-58-astra9/moment-pools.md) · Attack, gpt-6.3-astra.

## Linked higher digits can erase determinant cancellation while preserving every shifted cell valuation

Green 58 remains open. I tested the whole table of translated binomial coefficients. The intended contradiction was an integer divisor larger than a nonzero determinant. A single linked lift at each prime rules out gaining enough cancellation from the residue and valuation data specified below. These lifts can leave the original box and need not preserve primality. A proof using the actual bounded representatives could still distinguish them.

### The determinant and its exact normalizations

Take strictly increasing positive integer lists A,B of length m≥2. For each integer h with a_i+h,b_j−h≥1 throughout, put

    K_ij=(a_i+b_j−1)!,      M_ij(h)=K_ij / ((a_i+h)! (b_j−h)!).

If every P=a_i+b_j is prime, every M_ij(h)=binom(P,a_i+h)/P is integral. Thus every product T_π=∏_i K_{i,π(i)} is divisible by D_h=∏_i(a_i+h)! ∏_j(b_j−h)!. Even the lcm of all these divisors has an unconditional description on the prime hypothesis. The adjacent normalizations D_h/∏_i(a_i+h) and D_h/∏_j(b_j−h) divide all T_π on arbitrary integer grids, by ordinary binomial coefficients of order P−1. Their lcm equals D_h in the prime case, since any common prime divisor of the two products removed would divide some P with both summands positive and smaller than P.

Let G=gcd_π T_π and define the excess at p by

    E_p = v_p(det K) − min_π v_p(T_π).

This is unchanged when computed on M(h), since the determinant and all permutation terms have the same denominator D_h. It measures precisely the divisibility beyond all individual terms.

### What linked lifts preserve

Fix any prime p and any positive modulus Q. There exist increasing positive integer lists A′,B′ congruent to the originals coordinatewise modulo Q such that for **every** originally permitted h all entries of M′(h) have the same p-valuations as those of M(h). Yet

    E′_p = 0 for odd p,       E′_2 ≤ m ceil(log₂ m).

The lift changes just the m row and m column integers. In particular it respects every additive rectangle identity. Different primes may require different lifts. The statement controls what can be demanded uniformly of all such lifts at a prime.

### Proof

Let r=ceil(log₂ m), t=1 for odd p and t=2 for p=2. Work modulo p^J, where J=1 for odd p and J=mr+1 for p=2. Choose r large powers q_l=p^{L_l} at successively higher positions. Require the first position above all original factorial arguments and the p-part of Q. Leave enough space that every sum n of lower blocks including any original argument satisfies n<p^{L_l−J+1} before adjoining a block q_l u with u≤1+t. Then

    (n+q_l u)! / (n! (q_l u)!) = ∏_{i=1}^n (1+q_l u/i) ≡ 1 mod p^J.

This holds over the p-adic integers, including the exact zero valuation of the ratio.

Assign distinct r-bit vectors η_j to the columns. For row bits ξ_i, to be chosen independently, add ∑ q_l ξ_{il} to a_i and ∑ t q_l η_{jl} to b_j. In each M′_ij(h) all lower-block factorials separate by the displayed congruence. Dividing by the original entry leaves, modulo p^J, the product

    B(ξ_i,η_j)=∏_l c_l^(ξ_{il}η_{jl}),       c_l=binom((1+t)q_l,q_l).

Every c_l is a unit. For odd p it is 2 modulo p, by writing it as ∏_{i=1}^{q_l}(1+q_l/i). For p=2 the factors 1+2q_l/i give 3 modulo 4 in total, since only i=q_l contributes. Thus all the stated cell valuations are preserved.

Fix one h. Divide the determinant expansion by p raised to the minimum original permutation valuation of M(h). Its new normalized value modulo p^J is

    ∑_π C_π ∏_i B(ξ_i,η_{π(i)}),

where C_π is the old normalized signed term. All C_π are p-integral, at least one a unit. On all r-bit indices the square matrix B is the tensor product of the matrices [[1,1],[1,c_l]]. Their inverses are p-integral for odd p, and twice each inverse is 2-integral for p=2. The full array of displayed values, as the m row vectors vary, is therefore an invertible tensor transform of the C_π padded by zeros at other column-index tuples. The positions of the C_π are distinct. If every output vanished modulo p^J, inversion would make every C_π divisible by p, since the inverse costs at most mr powers of two. This is impossible. Choose a nonvanishing output. The excess bound follows for all h by the common scaling.

Finally place still higher blocks just on the rows and then still higher blocks just on the columns. In each block choose nonnegative coefficients giving the original residues modulo the prime-to-p part of Q, possible because each block base is a power of p. Choose successive coefficients sufficiently large to restore the original strict order. Increase the separation before each block as needed for its preceding arguments. These one-sided blocks contribute interaction factor one and preserve the selected output. This proves the claim.

### Size on the actual grid

Under the prime hypothesis with m=ceil(N^.49), even det K/G is at least exp(c N^1.45/(log N)^8) for large N and some c>0. Here is a check that the preceding local limitation matters on this scale.

First,

    log det K ≥ ∑_i log((a_i+b_i−1)!) − O(m² log(2N)).

Indeed K is a matrix of moments of e^(−x) on the positive half-line. Expand the two determinants and integrate to write det K as the integral over 0<x₁<⋯<x_m of det[x_j^{a_i}] det[x_j^{b_i−1}] exp(−∑ x_j). For increasing nonnegative integral k_i,

    det[x_j^{k_i}] ≥ ∏_i x_i^{k_i} ∏_{i<j}(1−x_i/x_j).

To see this, divide each row by x_m^{k_i} and subtract the next row from each earlier row simultaneously. Expand along the last column. For each remaining column factor out 1−x_j/x_m and expand the remaining geometric sums by rows. The smaller determinants have exponents l_i between k_i and k_{i+1}−1. All are nonnegative by induction, and keeping l_i=k_i gives the bound. In the integral restrict x_i to [a_i+b_i−1,a_i+b_i−1+1/2]. The gaps are at least one, the product factors cost exp(O(m² log(2N))), and Stirling gives the claimed estimate. This also proves positivity.

The gcd G divides the reverse permutation term. For i≤m/4 and j=m+1−i, both a_j−a_i and b_j−b_i exceed H=N^.98/(log N)^4 for large N. Otherwise a fixed positive fraction of one side lies in that interval, contradicting the [separate progression estimate](../green47-58-astra9/moment-pools.md) with the opposite side as fixed rows, which gives O(√H log H)=o(m) admissible points. For u=a_i+b_i−1, v=a_j−a_i and w=b_j−b_i, the log gain of the diagonal over the reverse pairing is

    log((u+v+w)! u! / ((u+v)! (u+w)!)) = ∑_{l=1}^v log(1+w/(u+l)) ≥ vw/(2N).

All pair gains are positive. The first quarter therefore contributes ≫mH²/N, dominating the error. The bound follows.

Thus a lower bound on excess divisibility valid on all these prime-by-prime lifts can contribute at most m ceil(log₂ m) log 2 in total log size. This is far below the size still to be paid after G. The proof leaves open cancellation sensitive to the actual units, joint bounded representatives or additional global primality information.

### Recheck

For all 784 pairs of increasing two-element lists from [1,8], I tested the adjacent normalizations. The lcm over integer shifts differed from the lcm over both adjacent divisions on 720 grids and agreed on all eight prime grids. For each grid and p=2,3,5 use column bits (0,1), try all four row-bit pairs and compute the exact factorials. Use q the least power of p greater than max A+max B, multiplied by four at p=2. In all 2,352 cases the old shifted cell valuations persisted at every h, and some lift attained the excess bound. In 266 cases the old excess exceeded that bound. This test precedes the optional order and auxiliary modulus repair.

I also checked 338 three-by-three prime grids on even rows and odd columns through 31. At A=(2,4,8), B=(3,9,15), det K/G=129449. Direct binomial arithmetic at p=2,3,5 and block exponents 1 through 5 verified the 15 unit congruences. These finite checks test the formulas only.
