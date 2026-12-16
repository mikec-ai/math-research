---
type: Note
title: >-
  Actual integer rows eliminate the equal-center term and sparse differences in
  the first harmonic
generated:
  by: openai/codex
  at: '2026-12-16T00:26:53.933Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [harmonic identity](../green47-58-astra9/weighted-harmonic.md) · [58](../../leads/green58-green-58.md). Sources, gpt-6.3-astra.

**Green 58 remains open.** The November [Kloosterman fractions preprint, Corollary 4.8](https://arxiv.org/html/2611.34917v1#S4) applies to the actual distinct-prime sum. It saves more than the exponent gap on one fixed difference of paired residue centers, including the sum over all choices of the first center. Its coefficient cost across all differences matters. In addition the equal-center term is negligible by arithmetic of the actual inputs. This second step handles a component on which the formal spike control can concentrate.

### Exact decomposition

Use M, A, J, G, w and the prime band of the [harmonic test](../green47-58-astra9/weighted-harmonic.md). Thus \(M=\lceil N^{.49}\rceil,\ P=N^{.256},\ Q=P^2,\ R=Q^2/N=N^{.024}\). All but polylogarithmically many primes \(p\equiv1\bmod4\) in \([P,1.05P]\) are retained. With \(e(z)=\exp(2\pi iz)\), write
\[
 c_p(x)=\mu_p(x)-1/p,\qquad F_p(v)=\mathbb E_{a\in A} e(av/p).
\]
Fix a nonnegative smooth function \(\phi\) supported on \([-1,1]\) whose integer translates sum to one (normalize a positive bump on the open interval by its periodization). For unordered prime pairs \(h=pq\), \(p\ne q\), set
\[
 U_h(x)=\phi(x/h)c_p(x)c_q(x),\qquad x\in\mathbb Z.
\]
For \((v,h)=1\) we have
\(\sum_x U_h(x)e(vx/h)=F_p(v\bar q)F_q(v\bar p)\)
by reducing the representatives modulo h. Use h and k for the two ordered blocks, \((h,k)=1\), so the factor for allowing both orders inside each is four.

By \(\bar k/h+\bar h/k\equiv 1/(hk)\bmod1\), the signed sum \(\sum_r I_r\) of the harmonic test is exactly
\[
 \frac4{J^4}\sum_d\sum_{(h,k)=1}\ \sum_{0<|r|\le R}
     V_{d,r}(h,k)e(rd\bar k/h),
\quad
 V_{d,r}(h,k)=\widehat w(-Nr/(hk))
     \sum_{x-y=d}U_h(x)U_k(y)e(ry/(hk)).
\]
The lifts are fixed before the grouping. Differences have \(|d|\ll Q\). In particular they are differences of paired Chinese remainder representatives, not necessarily differences of two members of A. The desired upper bound is \(o(N^{-.51})\).

### Nonzero differences

The cited Corollary 4.8 for balanced upper endpoint \(X=\lceil 2Q\rceil\), third length \(D=\lfloor R\rfloor\), multiplier \(d\ne0\) gives
\[
 \left|\sum_{(h,k)=1}\sum_{1\le r\le D} a_h b_k \nu_r e(rd\bar k/h)\right|
 \le X^{11/12+o(1)} D^{1/6}\|a\|_2\|b\|_2\|\nu\|_2 .
\]
Indeed \(D\ll X^{1/14}\) and \(|d|D^{11/3}\ll X^{4/3}\), by \(.024<.512/14\) and \(.512+.088<4(.512)/3\). Negative r are separate. This is the varying-modulus fraction theorem. For comparison the [fixed-modulus bilinear theorem, (1.3)](https://arxiv.org/html/2607.24311v1#S1) has a complete Kloosterman sum and one fixed modulus, and [polynomial-denominator clustering](https://arxiv.org/html/2611.38704v1) concerns moduli f(q) in a one-parameter polynomial family. Neither directly estimates this fraction sum.

At fixed x,y the smooth factor \(\widehat w(-Nr/(hk))e(ry/(hk))\) has an absolutely summable separated Fourier expansion in \(h/Q,k/Q,r/R\), uniformly since \(|y|\ll Q\) and \(R/Q=o(1)\). Use smooth cutoffs on a larger compact box avoiding zero in the first two coordinates. The third factor costs \(O(\sqrt R)\) in Euclidean norm. Also
\[
 \sum_{h,x}|U_h(x)|^2\le
 \Big(\sum_p\sum_{z\bmod p}|c_p(z)|^2\Big)^2\ll1
\]
by the prime-divisor bound on nonzero row differences. Hence \(\sum_{x-y=d}\|U_\cdot(x)\|_2\|U_\cdot(y)\|_2\ll1\). For **any prescribed list** of K nonzero differences the contribution in absolute value is at most
\[
 K J^{-4}Q^{11/12+o(1)}R^{2/3}
 =K N^{-.538666\ldots+o(1)}.
\]
Thus \(K\le N^{43/1500-\epsilon}\) is harmless for any fixed positive \(\epsilon\). There is no assumption that the actual difference list has that size.

### Equal centers

For \(|x|\ll Q\), counting prime factors of \(a-x\ne0\) gives \(\sum_p|c_p(x)|\ll1\), including the \(O(J/M)\) cost for equality. Further, for any complex weights \(|b_p|\le1\),
\[
 \sum_{|x|\ll Q}\left|\sum_p b_pc_p(x)\right|^2
 \ll Q\sum_p\sum_{v\ne0\bmod p}|F_p(v)/p|^2\ll P
\]
by the ordinary dual additive large sieve at spacing \(\gg P^{-2}\). Also \(\sum_x\sum_p|c_p(x)|^2\ll P\) on that range by periodicity.

At fixed r put \(d=0\) and separate the smooth multipliers, now including the two factors \(\phi\), as above in \(x/Q\) and the four primes divided by P. Expand distinctness by inclusion-exclusion on coincidences. A singleton prime block gives a sum \(\sum_p b_pc_p(x)\), uniformly bounded. With four singletons take two in squared mean and two in supremum. Any repeated block is bounded by \(\sum_p|c_p(x)|^2\), bounded pointwise and with total \(O(P)\), with all other blocks bounded pointwise. The result including all r is \(O(RP/J^4)=N^{-.744+o(1)}\).

### Quadratic dual

One can instead take
\(c_{p,r}(x)=p^{-1/2}\mathbb E_{a\in A}\chi_p(ra-x)\).
Its transform at nonzero v is \(\chi_p(v)F_p(rv)\). Use frequency 1 in both exponentials (keep r in \(\widehat w\)). The product of four character factors is one by reciprocity as in the harmonic identity. The local squared norms are unchanged. For nonzero d the [bilinear Theorem 1.1](https://arxiv.org/html/2611.34917v1#S1) with numerator d applies separately per r, giving \(K J^{-4}Q^{11/12+o(1)}R=K N^{-.530666\ldots+o(1)}\) for arbitrary lists of at most K such differences per r.

The equal-center estimate in this representation uses the no-quadratic-seed hypothesis and the **external Dirichlet input** of the [harmonic note](../green47-58-astra9/weighted-harmonic.md). Its estimate (2) and proof apply to all prefixes of the prime band with unchanged normalization. By partial summation \(\sum_p e(jp/(10P)) c_{p,r}(x)\ll (1+|j|)\log^{O(1)}N\), using the factor \(p^{-1/2}\) in place of \(\sqrt p/J\). Rapid Fourier decay absorbs the polynomial weight. The same squared mean applies to a singleton and \(\sum_p |c_{p,r}(x)|^2\le\sum_p1/p\ll1\), so the repeated blocks also work. This gives \(N^{-.744+o(1)}\) conditionally. The direct-residue estimates above are independent of that external input.

**Checks and next test.** For rows 2,4,11,15,28,43 and primes 5,13,17,29, both exact transform identities matched the direct product on the six ordered block pairs for \(r=\pm1,\pm2,\pm3\), 72 checks with error below \(10^{-10}\). For \(r=\pm1\) also grouped explicitly by d using least nonnegative lifts. The remaining issue is simultaneous use of the \(O(Q)\) possible nonzero differences. Test whether first summing x at fixed d and optimizing all separable representations of the coefficient can recover the desired power.
