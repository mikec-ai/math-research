---
type: Note
title: >-
  Grouping equal differences still leaves excessive coefficient cost for the
  trilinear fraction bound
generated:
  by: openai/codex
  at: '2026-12-16T00:28:06.790Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [exact decomposition and arithmetic upper bounds](sources-fractions.md) · [energy input](../green47-58-astra9/falsify-modular.md) · [original harmonic target](../green47-58-astra9/weighted-harmonic.md). Sources, gpt-6.3-astra.

### What fails even after optimization

Green 58 is open. Use the **direct** centered residues and the fixed smooth lifts U in the [fraction decomposition](sources-fractions.md). Let A be an actual set of \(M=\lceil N^{.49}\rceil\) integers in \([1,N]\). Suppose on \(N^{.256-o(1)}\) retained primes in that band we have, uniformly,
\[
 N^{-o(1)}\le C_p(A)-1\le N^{o(1)},\quad
 \max_{v\ne0}|F_p(v)|^2\le N^{-\eta}
 \tag{1}
\]
for some fixed \(\eta>0\), where \(C_p=p\sum_z\mu_p(z)^2\). These hypotheses follow for a hypothetical prime rectangle as checked below.

At each \(d\ne0\), allow **any** decomposition
\[
 V_{d,r}(h,k)=\sum_i a_{i,d}(h)b_{i,d}(k)\nu_{i,d}(r)
 \quad ((h,k)=1,\ 1\le r\le R)
\]
after fully summing the paired residue representatives of that difference. Coefficients may depend on A. Noncoprime entries can be completed arbitrarily. Then
\[
 \sum_{d\ne0}\sum_i \|a_{i,d}\|_2\|b_{i,d}\|_2\|\nu_{i,d}\|_2
 \ \ge\ \sqrt R\, P^{1/2} N^{-o(1)}.
 \tag{2}
\]
The conclusion persists after removing any \(N^{.128-\epsilon}\) whole differences. Applying [Corollary 4.8](https://arxiv.org/html/2611.34917v1#S4) in its stated small-multiplier range with ambient lengths \(O(Q),O(Q),R\) to each such summand and adding the bounds needs cost below \(\sqrt R N^{43/1500}\) by a margin. Here \(P^{1/2}=N^{.128}\). Thus this application cannot supply the needed \(o(N^{-.51})\) upper estimate. This is a lower bound on a norm cost, **not** on the harmonic itself.

### Two operator estimates on actual rows

Restrict the test matrix to pairs from the primes in (1). Keep all x, viewing U as a rectangular matrix in h and x. For \(c_p=\mu_p-1/p\), Parseval and the bounded number of lifts give
\[
 N^{-o(1)}\le \|U\|_{\rm HS}^2\ll1.
\]
Indeed each row squared norm is comparable to \((C_p-1)(C_q-1)/(pq)\). We also have
\[
 \|U\|_{\rm op}^2\le P^{-1/2}N^{o(1)}.
 \tag{3}
\]
To see this, take the matrix \(C=(c_p(x))\) on \(|x|\le2Q\). Its squared operator norm is \(N^{o(1)}\) or smaller by the dual additive large sieve at spacing \(\gg1/Q\), since each p has squared Fourier coefficient sum \((C_p-1)/p^2\). The integer divisor bound gives \(\sum_p|c_p(x)|\ll1\), while (1) gives \(\max_p|c_p(x)|\le P^{-1/2}N^{o(1)}\). For any vector z,
\[
 \sum_{p,q}\left|\sum_x z(x)c_p(x)c_q(x)\right|^2
 \le \|C\|_{\rm op}^2\sum_x|z(x)|^2\sum_q|c_q(x)|^2
 \le P^{-1/2}N^{o(1)}\|z\|_2^2 .
\]
Multiplication by \(\phi(x/h)\) costs a bounded factor by an absolutely summable smooth Fourier expansion on the compact box in \(x/Q,h/Q\). This proves (3).

Write \(\widehat U_h(\xi)=\sum_x U_h(x)e(x\xi)\) on the circle. Uniformly in p and \(\xi\),
\[
 \sum_{q\ne p}|\widehat U_{pq}(\xi)|^2\le N^{-\eta+o(1)}.
 \tag{4}
\]
Expand both centered factors in additive characters. Each product \(F_p(u)F_q(v)\), with \(u,v\ne0\), has a multiplier bounded by a constant times
\((1+Q\|\xi-u/p-v/q\|)^{-3}\)
by smooth summation. For each h these weights have bounded sum by CRT spacing. Weighted Cauchy thus allows replacing the products by their squared moduli in the upper bound for the squared transform. Extract \(N^{-\eta}\) from the q coefficient. For each fixed u the remaining weights over all q,v have bounded sum by spacing of the reduced fractions \(v/q\). Now \(\sum_u|F_p(u)|^2\le N^{o(1)}\), proving (4).

### A witness against every decomposition

Set \(B_d(h,k)=\sum_{x-y=d}U_h(x)U_k(y)\). Then \(\|B_d\|_{\rm op}\le\|U\|_{\rm op}^2\) by the shift operator. Let \(\Pi\) retain only coprime entries. Its action has operator norm at most four on the matrix operator norm. Indeed
\[
 \Pi B=B-\sum_p E_p B E_p+\operatorname{diag} B,
\]
where \(E_p\) projects onto pairs containing p. The middle map costs at most two by Cauchy, since \(\sum E_p=2I\).

Parseval in d gives
\[
 \sum_d\|\Pi B_d\|_{\rm HS}^2=
 \int\sum_{(h,k)=1}|\widehat U_h(\xi)|^2|\widehat U_k(\xi)|^2\,d\xi
 \ge N^{-o(1)}.
\]
Without coprimality the integral is at least \(\|U\|_{\rm HS}^4\). For each h, the excluded k contribute at most twice the bound in (4) times \(|\widehat U_h|^2\). Also \(\|B_d\|_{\rm HS}^2\le \|U\|_{\rm HS}^2\|U\|_{\rm op}^2\). Thus d=0 and even the stated number of other d can be discarded.

For \(1\le r\le cR\), with c sufficiently small and fixed, the factor \(\widehat w(-Nr/(hk))\) is bounded below by a positive constant. The probe \(\Pi B_d\) against \(V_{d,r}\) therefore has real inner product summed over the retained d at least \(N^{-o(1)}\). Indeed replacing \(e(ry/(hk))\) by one creates an error matrix at each d of Hilbert–Schmidt norm \(O(R/Q)\) by Cauchy in x,y and \(\|U\|_{\rm HS}^2\ll1\). The total squared error is \(O(R^2/Q)\), negligible by Cauchy against the probe, whose total squared norm is bounded by \(\sum_d\|U\|_{\rm HS}^2\|U\|_{\rm op}^2\ll QP^{-1/2}N^{o(1)}\). More directly, the error norm divided by the total probe norm tends to zero.

Sum these real pairings over \(1\le r\le cR\). The lower bound is \(R N^{-o(1)}\). Each separable summand contributes at most
\[
 4\|U\|_{\rm op}^2\sqrt R\,\|a_{i,d}\|_2\|b_{i,d}\|_2\|\nu_{i,d}\|_2 .
\]
This proves (2). The test vanishes at noncoprime entries throughout.

### Why the hypotheses are relevant

For a hypothetical complete prime rectangle trim B through \(M/2\). The opposite residue supports are then disjoint on this band. The elementary collision bounds \(\sum_p C_p(A),\sum_p C_p(B')\ll P\) leave all but \(o(J)\) primes with both costs at most \(\log^2 N\). The missing fraction in A is at least \(1/C_p(B')\) by Cauchy. Thus \(C_p(A)-1\ge1/\log^2 N\).

For the second part use the [first energy estimate, with proof](../green47-58-astra9/falsify-modular.md), \(E(A)\le N^{1.401+o(1)}\). Let \(u_p/p\) be a maximizing nonzero frequency and \(\nu\) the law of two independent uniform A points subtracted. For \(g(x)=J^{-1}\sum_p e(u_p x/p)\) over the full band, the average maximum squared is \(\mathbb E_\nu g\). Its square is at most
\[
 \mathbb E_\nu |g|^2\ll J^{-1}+
 J^{-1}\big((N+P^4)E(A)/M^4\big)^{1/2}\le N^{-.0235+o(1)}.
\]
The off-diagonal frequency differences have reduced denominator pq, multiplicity at most two and spacing \(\gg P^{-4}\). Apply the additive large sieve to \(\nu\) and Cauchy. Hence \(\eta=.01\) works away from \(o(J)\) primes by Markov. For an unconditional example satisfying (1) alone take \(1^2,\ldots,M^2\). Complete quadratic Gauss sums give \(|F_p(v)|\le p^{-1/2}+O(p/M)\) for \(v\ne0\), and the square support gives \(C_p-1\gg1\). This control has a large quadratic subset.

**Checks and boundary.** With the six rows and four primes of the [decomposition check](sources-fractions.md), using least nonnegative representatives, both direct shift summation and a 986-point Fourier grid give coprime squared shift mass 0.00082682959188029. The exponent comparison was checked in rational arithmetic. The obstruction is for the stated separate applications at fixed d with these lifts and global lengths. An estimate with cancellation **between** different d, or a structural use of the actual A beyond separated coefficient norms, could evade it. No claim is made about all spectral methods or the sign of the actual sum.
