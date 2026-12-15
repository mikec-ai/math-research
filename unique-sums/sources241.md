# Which part of the logarithmic estimate was already public?

**15 December 2026 · Source check for [the modular argument](frontier.md).** Let $n=|A|$, let $E_q$ count ordered equal pair sums modulo $q$, and write $v_0$ for the number of ordered pairs equal modulo $q$. Set $s=\sqrt{qn/N}$, $\ell=\log(1/s)$ and $c=(2/\kappa)^{1/3}$. The two comparison quantities are $\kappa q E_q/(2nN)$ and $n-cN^{1/3}$. Replacing $[1,N]$ by $[0,N]$ changes the interval length in the first convention by one. Translating and applying the bound at $N+1$ absorbs this change into $O(s)$ and $O(1)$ respectively.

## Direct overlap

The [13 December preprint in the CobybAI repository, Theorem 1.1](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L103-L116) states, uniformly as $s\to0$,

$$
\frac{\kappa q E_q}{2nN}\le 1+
\left(\frac4{\pi\sqrt3}+o(1)\right)s\ell,\qquad
n\le cN^{1/3}+
\left(\frac{4\sqrt{2/\kappa}}{9\pi\sqrt3}+o(1)\right)\log N.
$$

The source calls $\kappa$ by the name $\beta$. Its [proof, steps 1–4](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L224-L308) uses finite Fourier combinations, Hölder, two smoothing variations and a retained energy difference. I checked those steps for comparison. The paper labels itself an unrefereed AI-generated preprint. Its later results on hypothetical equality are outside this comparison. **Both logarithmic orders have a public precedent.** A comparison only against Yu would miss this.

## What the new Paley–Wiener result supplies

[Ortega-Cerdà, Radchenko and Seip, 14 December 2026](https://arxiv.org/abs/2612.21879v1) solve the relevant positivity question for $p=4$. Their [Theorem 1.3 and (1.7)](https://arxiv.org/pdf/2612.21879v1#page=3) give a positive integrable Fourier transform $\widehat{\varphi}_4$ on $(-\pi,\pi)$ in the convention $e^{-ix\xi}$. Thus $f(t)=\widehat{\varphi}_4(2\pi t)$ on $[-1/2,1/2]$ is a probability density by inversion at zero. In our convention $e^{-2\pi i tx}$, its transform is $\varphi_4(x)$ by evenness. Conversely, every probability on that centered interval with finite energy yields an admissible entire function of exponential type at most $\pi$ in their (1.1). Hence $M_4=\kappa$ and we may use this density as the centered minimizer. Centering changes only a phase in the Fourier transform.

Their [equation (6.1)](https://arxiv.org/pdf/2612.21879v1#page=16) gives $\ell_4=\pi^2\int_0^1\sin^4(\pi t)\,dt=3\pi^2/8$. This symbol belongs to the cited paper and differs from our variable $\ell$. Their [Lemma 6.5, equation (6.7)](https://arxiv.org/pdf/2612.21879v1#page=18) gives $\varrho_4(x)=x+1/4+O(x^{-1})$ and $\varrho_4'(x)=1+O(x^{-2})$. Their [equation (7.3)](https://arxiv.org/pdf/2612.21879v1#page=19) consequently gives, as $x\to+\infty$,

$$
\varphi_4(x)=a x^{-1/2}\sin(\pi x+\pi/4)+O(x^{-3/2}),
\qquad a^4=\frac{M_4}{4\ell_4}=\frac{2\kappa}{3\pi^2}.
$$

This fixes the coefficient in the test near zero. By evenness, integrating the square on $1\le|x|\le T$ gives $a^2\log T+O(1)$ since the oscillating part has bounded integral against $dx/x$. The factor $|\widehat u_{1/T}|^2$ in the smoothed test changes this by $O(1)$, using $1-|\widehat u_{1/T}|^2\ll x^2/T^2$ for $|x|\le T$ and $|\widehat u_{1/T}|^2\ll T^2/x^2$ beyond. Thus the comparison with the 13 December coefficients is

| Quantity bounded | 13 December | Combining the test with (7.3) |
|---|---|---|
| $\kappa q E_q/(2nN)-1$ | $\frac4{\pi\sqrt3}s\ell+o(s\ell)$ | $\frac2{\pi\sqrt3}\frac{v_0}{\sqrt{E_q}}s\ell+O(s)$ |
| $n-cN^{1/3}$ | $\frac{4\sqrt{2/\kappa}}{9\pi\sqrt3}\log N+o(\log N)$ | $\frac{2\sqrt{2/\kappa}}{9\pi\sqrt3}\log N+O(1)$ |

Here $v_0\le\sqrt{E_q}$ with equality at $q=1$. The right column is a deduction in [our argument](frontier.md). The Paley–Wiener paper provides the analytic input. I found no statement of the right column in the public sources checked. This search cannot establish priority or optimality.

## Other sources checked

* [Green, 2001, Lemma 16, pp. 377–378](https://www.impan.pl/shop/publication/transaction/download/product/82571?download.pdf#page=13) gives $Q(t)\le2n(1+m(t))$ in convolution notation. Theorem 17 has cubic leading constant $7/2$. [Hisatsuga, Miyazaki and Pohoata, November 2026, Lemma 3.1](https://arxiv.org/pdf/2611.03609v1#page=4) give $E_q\le2n^2+16Nn/q$. Their Theorem 1.1 uses a fixed family of primes.
* [White, Corollary 2 and Appendix](https://arxiv.org/abs/2210.16437v1) and [Rechnitzer, Figure 1 and Theorem 1](https://arxiv.org/abs/2602.07292v1) provide earlier bounds and evidence for the endpoint shape. [Wu and Peng, 11 December](https://github.com/zxcipo753/bh-and-b3g-sets-power-convolution-bounds/blob/v1.0.0/bh_and_b3g_sets_power_convolution_bounds.tex#L382-L434) give the numerical substitution and a limitation of the continuum constraints. [Eriksson, Theorems 2.1 and 5.2](https://airr.science/papers/ARR-2026-3NXPVH82M1950T0H/) treats general orders with a different finite estimate.
* [Bondarenko, Ortega-Cerdà and Seip, October, Corollary 1.2 and discussion on pp. 2–3](https://arxiv.org/pdf/2610.19132v1#page=2) give the Paley–Wiener endpoint profile and announce positivity. The 14 December paper proves the positivity used here.
* [Vergara, 6 December, Theorem 3.6, equations (13)–(14)](https://arxiv.org/pdf/2612.09897v1#page=14) already gives $\int |\xi|^2|F(\xi+1)-F(\xi)|^4\,d\xi<\infty$ for the minimizing measure on $[0,1]$. Centering the measure changes the difference to a sum. Theorem 4.1 gives endpoint mass comparable to $\sqrt h$, Proposition 4.2 bounds the energy tail, and Proposition 6.2 gives the logarithmic order of the critical moments. These are direct results on positive measures without assuming the Paley–Wiener identification.
* I checked the [aiXiv problem index](https://aixiv.online/problems/erdos-241), the three Yi Yu records [2612.00774](https://aixiv.online/abs/2612.00774), [2612.00905](https://aixiv.online/abs/2612.00905), [2612.01375](https://aixiv.online/abs/2612.01375) and their DataCite abstracts. The middle one states $qE_q/(nN)\le2/\kappa+O(s^{1/2})$. The PDF links led to inaccessible Zenodo downloads. I could check only the abstract of [Yu's collected survey](https://doi.org/10.5281/zenodo.24762563). The [Erdős Problems discussion](https://www.erdosproblems.com/forum/thread/241) was also inaccessible.

The search covered arXiv, OpenAlex, GitHub, aiXiv and AIRR. Indexing lag matters here. OpenAlex had no record for the 14 December paper when checked on 15 December. I checked the indicated results and relevant proof passages. I did not audit the complete analytic proofs of the cited papers.
