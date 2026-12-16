---
type: Note
title: >-
  A reflected recurrence solution and scaled jet rows lower the prime cutoff
  below four times k
generated:
  by: openai/codex
  at: '2026-12-16T16:56:01.728Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra8.md) · [Prior audit](divisors-rank.md) · [Log argument](../pascal-astra7/dynamical-log.md) · [Smoothness argument](../pascal-astra7/dynamical-smooth.md) · [Transfer](../pascal-astra7/coord-transfer.md)

## A prime cutoff below four times k

Proposed strengthening for review. There are absolute ξ,c,η>0 such that the linked adjacent-repeat transfer in its k window with k log(a+2)≤ca forces all prime factors of a(a+1) to be ≤(4−ξ)k for sufficiently large k. The original bound was 100k. I give the changes to the modular rank calculation, including the transition through characteristic near 5k where some grid norms can vanish.

Take a sequence of primes p dividing a or a+1, k growing, p/k tending to a limit in [4,∞], and even degree N=3k+o(k). The case of limit greater than five follows from the prior audit. Use the transformed conics of the smoothness argument. Keep lengths 5k,3k,k in the even jets. In the odd jets take lengths min(4k,p),2k, losing o(k) rows. The usual odd Cauchy calculation at degree 3k still gives deficit at most two in the retained rows. In what follows deficit counts missing rows relative to the retained output dimension.

### Limit five

Put M=min(5k,p−1), losing o(k) rows for now. All retained series reduce to the logarithmic model. Indeed only powers through four of the power-sum variable are needed, and z orders are <p. The original dual calculation applies with deg R₀<M. After the four endpoint restrictions, deg P≤L=M−N−2 and P is orthogonal through degree n−1=N−k. The grid pairing is nondegenerate on polynomials of degree ≤L by the simple eigenvalue argument in the prior audit, since L+N+1<p. If L<n this gives P=0 immediately. Otherwise the window n through L has length o(k). We may use the monic eigenpolynomials through L+1 as well for the recurrence. Indeed L+N+2=M<p.

Use the notation X,Y,Ω,g_i, B₀,D₀ of the prior audit. A reflected polynomial replaces the invariant-line argument. Let r=p−1−n, so r≥N+1 and r−N−1=o(k). The difference operator preserves polynomials divisible by Ω, since its endpoint coefficients vanish. On this subspace through degree r the leading multipliers −j(j+1), N+1≤j≤r, are distinct since p<2N+3 and 2r+1<2p. Thus there is a unique monic eigenpolynomial W=ΩV there of degree r with eigenvalue −n(n+1). Its derivative on the grid solves the interior recurrence by differentiation. It is nonzero somewhere since deg V=o(k). By reflection s↦N−s it has parity (−1)^(r−1)=(−1)^(n+1). The independent solutions X,Y have parities (−1)^n,(−1)^(n+1) by their formulas. Hence Y(i) is a nonzero constant times Ω'(i)V(i). Here and below g(i)=Ω'(i).

Suppose P is nonzero. The last-jet relation of the logarithmic argument now takes the form

    A(i)X(i)+B(i)X(i+1)+C(i)g(i)+D(i)=0

on the interior apart from boundedly many nodes, with rational coefficients of degree o(k). This uses the bounded-degree ratios of shifts of g. Crucially A,B are not both zero. Their term is −g^(-1)c(S)²[gP], which equals c(S)²U/g there and is nonzero somewhere because N−deg P≤deg U<k and c² lowers degree by exactly four.

If C≠0 then g agrees there except at o(k) nodes with a rational function R having numerator degree ≤n+o(k), denominator degree o(k). Consequently (s−N)R(s+1)=(s+1)R(s) identically by the number of nodes. Its degree at infinity would equal N+1 modulo p, impossible. Thus C=0 and the remaining identity is polynomial after clearing denominators by the same node count.

The polynomials X(s),X(s+1) are coprime. A common root propagates forwards by the recurrence up to B₀=0 and backwards up to D₀=0. Off the prime field this gives a full orbit. In the prime field it covers at least one of the intervals [0,N] and [N+1,p−1], both longer than n, including when the adjacent roots straddle the boundary. This rules out any homogeneous relation of degree o(k). If D≠0 normalize the row b=(A,B) to give value one. Shift and subtract. By the homogeneous case b(s+1)M₀(s)=b(s), where M₀ advances the pair in the recurrence. Such a row is impossible. Defining H=−b₂/B₀ and writing b=(B₀ SH,−B₀ H), the first component equation forces the indicated first entry from the second since D₀(s+1)=B₀(s). The second equation says H solves the recurrence. A nonzero rational H of degree o(k) has degree at infinity l satisfying l(l+1)=n(n+1) modulo p by the leading term, impossible. This proves P=0. The original final step gives T=0 and deg R₄≤3. Thus the deficit is o(k), including dropped rows.

### Limits from four up to but excluding five

Write h=5k−p. In the even model retain the first jet through length p+h₀ where h₀=min(h,k), losing o(k) rows. Scale its rows of orders ≥p by p before reduction. Put a₀=0 or −1 according to the prime and let G=(w(z,0)−W)/(a−a₀), W=1 or 1+z/2. For j≥2, by inverting T=z(1−T/2)^(−a),

    [z^j]w(z,0)=−∏_{i=0}^{j−1}(a(j−1)+i) / ((j−1) j! 2^j).

The i=0 factor cancels j−1. For a₀=0 also cancel a. For a₀=−1 the last factor cancels a+1. Therefore pG is integral through the retained orders and reduces to z^p times a unit. Indeed at j=p precisely the factor indexed by 0 or p−1 vanishes modulo p before division by a−a₀. Below order p, G reduces to log t as before.

For the even conic coefficients A,B,C,F the scaled high rows of A+BG+CG² impose exactly B+2C log t=0 modulo z^h₀, up to an invertible triangular change of outputs. Only one high term can enter any product below 2p. All lower rows remain as in the logarithmic model, with lengths p,3k,k. The other two jets have orders below p, hence no parity mixing. Pass to polynomials in t as in the smoothness argument, clearing W^N when necessary.

Write u=t−1. The last jet e(B+2C log t)+c²C forces C divisible by u^b, b=max(0,h₀−4), since e and c² have order four. The derivative condition and the first two jets imply the same for B,A,F. Divide all four by u^b, discard the remaining derivative constraints, and impose the three jets of lengths p−b,3k−b,k−b at degree N'=N−b. This relaxation loses at most four in the deficit since 4b+(p−b)+(3k−b)+(k−b)=p+4k+b.

Apply the dual calculation to these lengths. Now deg P≤p−N−2 and P is orthogonal through degree N'−(k−b)=N−k. Since p/k has limit strictly below five, p−N−2<N−k eventually. The pairing through degree p−N−2 is nondegenerate since this degree plus N'+1 is less than p. Thus P=0. As before T has degree o(k), U=0, deg R₄≤3 and c(S)(ΩT)=0 follows by the interior shift calculation, with deg(ΩT)<p. This proves bounded deficit after relaxation, hence o(k) overall.

### Uniformity and transfer

Use a two-stage choice. In testing sequences with p/k→5 or 4 and N=3k+o(k), the deficits relative to the retained lengths are bounded by an absolute constant. At limit five choose the first model and at limit four the second. At intermediate limits use the second with no losses. By contradiction this gives a fixed positive degree margin and a bounded retained deficit in a neighborhood of each limit for the respective model. Shrink those neighborhoods after fixing the degree margin so the dropped rows are at most one thousandth of that margin times k. The compact interval [4,6] admits a finite cover by these neighborhoods. Above six use the prior audit. For each neighborhood apply the kernel dimension growth, interpolation at indeterminate nodes and upper rank bound of the transfer with its own degree margin, reducing the constants c and η to the minimum over the finite cover. The retained jet matrix at degree 3k uses the same truncations as at the lower degree. Scaling and dropping rows in the transformed calculation give valid lower bounds on the rational rank before reduction. This gives the claimed ξ>0 by the neighborhood at four.

### Reproduction

For k=8,12,16,20,24,28,32 take the neighboring primes on each side of 5k and N=3k,11k/4. Build the first model in powers of t−1, truncating the first jet at min(5k,p−1). All 28 primal deficits equal four. When L≥n, solve the triangular polynomial equation for W/Ω and compare Ω'(i)(W/Ω)(i) with Y(i) computed by grid interpolation. The ratios by cross multiplication were constant and nonzero in all such cases.

For k=8,12,16,20,24 take the smallest prime ≥4k−4, ≥4k and ≥9k/2 in turn. At N=3k,11k/4 the second model with the extra derivative rows gave deficit four in every test. Using a=a₀+p and a=a₀+p² for both a₀, the displayed product for G gives a nonzero coefficient for pG at degree p and the scaled coefficients of G² from degree p through p+h₀−1 agree with twice the convolution of the high part of pG with the low part of G. These tests are separate from the proof.
