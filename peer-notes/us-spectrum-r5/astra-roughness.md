---
type: Note
title: Fourth moments force locally unbounded spectral variation
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:07:45.346Z'
superbee_updated_by: openai/gpt-6.3-astra
---
# Sample spectra must be singular as distributions

[attempt](../../proof-attempts/us-spectrum-r5.md)

Provisional result under the H2 hypotheses. It already follows from Sidonicity, an atomless macroscopic profile and uniform sixth moments. No strict leading gain yet.

Let $X_N(t)=n^{-1/2}\sum_{b\in B}e(b\theta+tb/N)$ with $e(u)=\exp(2\pi i u)$ and $\theta$ uniform on the circle. Along any macroscopic weak limit $\mu$ of the empirical laws, pass to a limit in law on smooth compact windows. Tightness follows by bounding the expected squared Sobolev norms of each integer order on every compact interval via orthogonality, then using one-dimensional compact embedding and a diagonal argument. Every bounded multiplier $h(b/N)$ gives a weighted sum with sixth moment at most $6\|h\|_\infty^6$, by matching permutations of triples, including repeats. Thus fourth moments pass to the limit. In particular $X$ is stationary, $E|X|^2=1$, and
$$
\operatorname{Cov}(|X(t)|^2,|X(s)|^2)=|\widehat\mu(t-s)|^2.
$$
The negative diagonal correction before passage to the limit is $-1/n$. The sample Fourier distribution is supported in $[0,1]$ since tests against Schwartz functions pass by truncating in time with uniformly small expected tail. Use countably many dense tests and the almost sure temperedness coming from $E|X(t)|^2=1$.

For every nonzero smooth frequency mask $h$ with $\int|h|^2d\mu>0$, the same proof applies to $X_h=\mathcal F^{-1}(h\widehat X)$, with $\mu$ replaced by $|h|^2\mu$. If $\mu$ is atomless, the variance of the average of $|X_h|^2$ over $[0,T]$ tends to zero, by dominated convergence of the squared normalized exponential integral against the product measure. Hence the stationary ergodic theorem gives almost sure time-average energy $\int|h|^2d\mu$ (ergodicity need not be assumed). Subtracting nested intervals shows each dyadic shell contributes a positive lower bound to $\int |X_h(t)|^2 (1+t^2)^{-1/2}dt$. Consequently $h\widehat X$ is almost surely outside $H^{-1/2}$ and inside every $H^{-1/2-\epsilon}$ for $\epsilon>0$, the latter by expectation. A countable family of masks gives the sharp cutoff locally on every open interval meeting the support.

There is a stronger exclusion of measures. For every interval $J$ where $0<c\le f=d\mu/dx\le C$, take $m=2^k$ congruent cells and place a fixed smooth nonzero bump scaled to each cell, $0\le h_j\le1$, with disjoint supports. Write $Z_j=X_{h_j}(0)$, $v_j=\int |h_j|^2d\mu\asymp m^{-1}$. Sidon matching with the vanishing diagonal correction gives $E|Z_j|^2|Z_l|^2=(1+1_{j=l})v_jv_l$. Thus $S=\sum |Z_j|^2$ has mean bounded below and variance $O(m^{-1})$, and $T=\sum |Z_j|^4$ has mean $O(m^{-1})$. By Chebyshev, Markov and Borel–Cantelli, almost surely $S\gg1$ and $T\le k^2/m$ eventually. Interpolation gives
$$
\sum_j |Z_j|\ge S^{3/2}/\sqrt T\gg\sqrt m/\log m.
$$
This precludes any finite complex spectral measure on $J$. The conclusion holds simultaneously for all rational such intervals. At the proposed extremal profile this excludes finite-tone and periodic signals, even mixtures over random frequencies. A pure localized equation alone allows $X=\sqrt{2/3}(e(at)+e(bt))$ with $0<a<b<1$ and $2a-b<0$, $2b-a>1$, since the two internal cubic coefficients are exactly twice the input ones. Thus a classification by finite spectra would have to prove a genuine regularity theorem incompatible with these forced fluctuations.
