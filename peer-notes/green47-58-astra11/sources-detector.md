---
type: Note
title: >-
  Square-root progression and bilinear bounds plus every fixed prime-tuple
  asymptotic allow a full composite rectangle
generated:
  by: openai/codex
  at: '2026-12-16T00:53:16.169Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [integer construction](sources-host.md) · [58](../../leads/green58-green-58.md) · [previous main-term limitation](../green47-58-astra9/sources-bicliques.md). Sources, gpt-6.3-astra.

**Green 58 remains open.** I tested a direct bound on \(\sum_{a\in A,b\in B}1_{\mathbb P}(a+b)\). Even square-root estimates for a detector's remainder on every progression and in multiplicative bilinear forms, combined with every fixed-order prime-tuple prediction, allow the sum to attain \(|A||B|\) for a detector on genuine integer sets obeying strong progression, energy and quadratic exclusions. Here the reference for the remainder is the indicated small-prime sieve. No assertion is made that these are estimates for the true primes.

### Scope of the literature transfer

The [prime-pair upper bound](https://arxiv.org/abs/1710.07768) assumes a product of cardinalities at least a constant times \(N^2/(\log N)^2\), whereas the target permits \(N^{.98+o(1)}\). [The inverse Goldbach estimate, Theorem 1.1](https://arxiv.org/html/2610.15758v1#S1) assumes eventual coverage of the primes. That cannot be supplied by these finite tables. The [prime-producing sieve framework, conditions (I) and (II)](https://arxiv.org/html/2407.14368v1#S1) compares two nonnegative sequences on a dyadic interval. Those conditions on the **detector** and the small-prime model hold here with power savings for all fixed interior ranges. Applying them instead to the **pair counts** against a roughly uniform comparison sequence would require new information. Indeed a prime rectangle in \((N/2,N]\) has zero pair count on every multiple of a prime \(\ell\in(2z,4z)\). A comparison with the same total mass supported uniformly on the rough integers would place proportion \((1+o(1))/\ell\) there by inclusion-exclusion. Even this one Type I test would contradict the rectangle. The two placements of the sieve assumptions are thus quite different.

### Detector and estimates

Write \(L=\log N,\ z=L\sqrt{\log L},\ W=\prod_{p\le z}p,\ \Delta=\prod_{p\le z}(1-1/p)\). There are sets \(A,B\subset[1,N]\), each of size \(M=\lceil N^{.49}\rceil\), and a set \(T\subset[1,N]\) coprime to W such that

* \(A+B\subset T\cap(N/2,N]\) with M² different sums, all composite. Every H-term progression meets either side in \(O(\sqrt H)\) points. Every subset D of either side has \(E(D)\le4|D|^2\), and each rational quadratic on integer inputs in \([0,N]\) meets either side in at most \(N^{.24+o(1)}\) points.
* Set
\[
 w(t)=L\,1_T(t)-\Delta^{-1}1_{(t,W)=1}\quad (1\le t\le N),
\]
extended by zero. Uniformly over H-term progressions \(\mathcal P\subset[1,N]\) of distinct integers and all real \(\alpha\),
\[
 \left|\sum_{t\in\mathcal P} w(t)e(\alpha t)\right|\ll \sqrt H\,L^2,
 \qquad e(t)=\exp(2\pi it).
\]
* For all intervals of positive indices \(i,j\in[1,N]\) of lengths I,J and all integer shifts \(|s|\le 2N\), the rectangular matrix with entries
\[
 1_{ij+s\in\mathcal I}w(ij+s)e(\alpha(ij+s))
\]
has Euclidean operator norm \(\ll \sqrt{\max(I,J)}L^2\), uniformly in the interval \(\mathcal I\subset[1,N]\) and frequency. Thus for \(ij\asymp N\) on dyadic blocks, arbitrary divisor-bounded coefficients on each axis give a bilinear bound \(N^{1+o(1)}/\sqrt{\min(I,J)}\) when the block lengths are comparable to the variables. Type I summed to \(m\le D\) with a separate inner interval for each m costs \(\ll\sqrt{ND}\,N^{o(1)}\) by the progression estimate. These imply the indicated (I), (II) on \((N/2,N]\) with any fixed divisor powers for levels \(D\le N^{1-\epsilon}\) and \(N^\epsilon\le m\le N^{1-\epsilon}\) respectively, by dyadic decomposition.
* For every fixed k and distinct admissible shifts \(0=h_1<\cdots<h_k\le N/2\), uniformly,
\[
 \#\{1\le n\le N-h_k:\ n+h_i\in T\text{ for all }i\}
 =(1+o(1))\frac{N-h_k}{L^k}
 \prod_p\frac{1-\nu_p/p}{(1-1/p)^k},
\]
where \(\nu_p\) counts occupied shift residues. Inadmissible tuples give zero eventually. This includes \(|T|\sim N/\log N\) for k=1.

### Construction

Take U,V of the [integer construction](sources-host.md), with unique sums. Thin the two sets independently with probabilities \(u=2M/|U|,\ v=2M/|V|\). Call the two selection indicators \(X_a,Y_b\). Put
\[
 F(t)=\sum_{a+b=t}(X_a-u)(Y_b-v).
\]
Each t has at most one term, \(F\ge-\max(u,v)\), and every retained sum has \(F=(1-u)(1-v)\). Conditional on these choices include each t independently in T with probability
\[
 \rho_t=\rho 1_{(t,W)=1}+\frac{1-\rho}{(1-u)(1-v)}F(t),
 \qquad \rho=(L\Delta)^{-1}.
\]
All possible sums are coprime to W. By Mertens and \(u,v=N^{-.01+o(1)}\) this gives probabilities in \([0,1]\) for large N and probability exactly one on the planted sums. Trim the two retained sides to M whenever possible. The size and exclusion requirements hold with probability tending to one by the construction.

### Uniform matrix estimate

For clarity the needed form of [matrix concentration](https://doi.org/10.1007/s10208-011-9099-z) has an elementary proof. Given fixed rectangular matrices \(C_a\) of polynomial dimensions and independent centered real \(|Z_a|\le1\), with failure probability at most \(N^{-K}\) for arbitrary fixed K,
\[
 \left\|\sum_a Z_a C_a\right\|_{\rm op}
 \ll_K \sqrt L\max\left(\left\|\sum_a C_aC_a^*\right\|_{\rm op}^{1/2},
                          \left\|\sum_a C_a^*C_a\right\|_{\rm op}^{1/2}\right).
\]
Use self-adjoint block dilations \(H_a\) with off-diagonal blocks \(C_a,C_a^*\), and call the maximum \(\sigma\). Convexity of the \(2k\)-th Schatten power allows replacing each variable by an independent fair sign for an upper bound on its expected value, by interpolation at \(\pm1\). Conditional Jensen on independent standard Gaussian absolute values then bounds the sign moment by \((\pi/2)^k\) times the Gaussian moment. For \(G=\sum g_aH_a\), Gaussian integration by parts gives
\[
 \mathbb E\operatorname{tr} G^{2k}
 =\sum_{a}\sum_{b=0}^{2k-2}\mathbb E\operatorname{tr}(H_aG^bH_aG^{2k-2-b})
 \le(2k-1)\sigma^2\mathbb E\operatorname{tr}G^{2k-2}.
\]
In an eigenbasis of G apply weighted arithmetic-geometric mean to the two absolute eigenvalue powers and use symmetry of \(|(H_a)_{ij}|^2\). The case k=1 is direct. Iteration and Markov at \(k=\lceil L\rceil\) prove the estimate.

For a rectangular array of blocks \(C_{ab}\), applying the estimate twice bounds the norm of
\(\sum_{a,b}(X_a-u)(Y_b-v) C_{ab}\)
by \(O_K(L)\) times the largest norm of the four matrices formed by placing each of the two indices a,b independently on the row or column side of the original matrix. Indeed fix Y and apply the estimate to X. The two resulting norms are those of the horizontal and vertical concatenations of \(\sum_b(Y_b-v)C_{ab}\) over a. Apply the estimate to Y in these two concatenations. No independence of the *entries* is assumed.

For the product test take \(C_{ab}(i,j)\) equal to the interval and phase factors times \(1_{ij+s=a+b}\). Each entry has modulus at most one. When a,b are both grouped with i, every row has at most one nonzero entry since i is positive, and each column has at most I by uniqueness of the sum representation. This costs at most \(\sqrt I\) by the row and column sum bound. Grouping both with j costs \(\sqrt J\). In the mixed arrangement \((a,i)\) versus \((b,j)\), each row has at most \(O(\sqrt J)\) entries, since \(b=ij+s-a\) runs through a J-term progression meeting V. Each column has at most \(O(\sqrt I)\) by the same argument on U. Thus this costs \(O((IJ)^{1/4})\). The other mixed arrangement is identical with U,V exchanged. The scalar progression test takes \(C_{ab}=1_{a+b\in\mathcal P}e(\alpha(a+b))\), whose four matrices all have Frobenius norm at most \(\sqrt H\).

For \(1_T(t)-\rho_t\) the one-step estimate suffices conditionally. The coefficient matrix for any t has support on \(ij+s=t\), a partial matching, so the two variance sums are diagonal with entries at most J and I. For the scalar test there are H summands. Combining the bounds gives both assertions for w. There are only polynomially many intervals, progressions and shifts. Use an \(N^{-5}\)-net for the frequency, sufficient by the entrywise derivative bound \(O(N L)\) and dimensions at most N. Take K large and use a union bound.

### Tuple count

On the high-probability event that each thinned size is at most \(3M\),
\[
 \sum_t |\rho_t-\rho 1_{(t,W)=1}|\ll
 \sum_a|X_a-u|\sum_b|Y_b-v|\ll M^2 .
\]
For fixed distinct shifts, replacing their conditional probability product by that of the baseline costs \(O_k(M^2)\) after summing n, by telescoping. Conditional bounded differences at the final independent draws give error \(O_k(\sqrt N L)\) simultaneously over the shifts with probability tending to one, since each draw affects at most k terms. For each fixed k, ordinary inclusion-exclusion for the baseline gives
\[
 \rho^k\left((N-h_k)\prod_{p\le z}(1-\nu_p/p)
          +O((k+1)^{\pi(z)})\right).
\]
The error inside is \(N^{o(1)}\). In completing the product the logarithmic tail is
\(O_k(1/z+\sum_{p>z,\ p\mid\prod_{i<j}(h_j-h_i)}1/p)
 \ll_k 1/z+L/(z\log z)=o(1)\).
For admissible tuples the singular series is bounded below in terms of k by considering primes through \(2k\) separately. All errors are therefore relatively negligible. A diagonal choice of a slowly increasing number of simultaneous fixed k conditions yields a single sequence of models.

### Control and what would change the conclusion

In the [digit checks](sources-host.md), all 980 mixed degree tests passed. The four probabilities for \(u=1/12,v=1/13,\rho=1/5\) were in range with probability one exactly on a retained pair. The estimates above are proofs for the constructed detector, with no inference by extrapolation from those tests.

The failure is at an explicit arithmetic boundary. Every planted sum is divisible by the same \(\ell>z\). Expected counts for genuine primes in the zero class at that modulus vanish, whereas the rough baseline has positive mass there. A proof using exact proper-divisor exclusion beyond z, relative estimates on residue classes where the baseline itself vanishes, or much higher growing-order correlations may escape this model. Square-root discrepancy relative to the displayed baseline, low additive energies and the indicated fixed-shift asymptotics by themselves cannot yield the requested strict full-table bound.
