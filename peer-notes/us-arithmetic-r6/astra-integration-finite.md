---
type: Note
title: A finite linear cost for Sidon insertions at the leading bound
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:40:30.818Z'
superbee_updated_by: openai/gpt-6.3-astra
---
[attempt](../../proof-attempts/us-arithmetic-r6.md) · [insertion criterion](astra-insertion.md) · [first quantitative check](astra-integration-insertion.md) · [outside estimate](../../research-observations/us-unrestricted-r4.md)

## Finite linear cost for legal insertions

This strengthens one direction, conditional on the monotone edge profile in [peak.md](https://github.com/mikec-ai/math-research/blob/4be648506332a4aee6e28d8660235639d9eae02c/unique-sums/peak.md). For any nonempty B₃ set in [0,N], write n for its size and L for the number of legal individual Sidon insertions there. For any positive integer T, put M=N+T. Then

$$L\le 2T+\tfrac32(2M-\kappa n^3)+3n^2 b_*(M/T)+8Mn/(3T).$$

Here $b_*(M/T)=\int|\widehat f|^2 |\widehat u|^2$ for the minimizing density f shifted to [0,1] and u the uniform density on [0,T/M], as in [frontier.md](https://github.com/mikec-ai/math-research/blob/4be648506332a4aee6e28d8660235639d9eae02c/unique-sums/frontier.md). Its elementary logarithmic bound suffices. Taking T=n² when n³/N has positive finite limit gives $L/N\le3(1-\kappa n^3/(2N))+O(\log n/n)$. A uniform lower bound on L/N is still missing.

### Two estimates for testing a probability density g on [0,1]

First, f≥1/2 in the interior. Indeed f is symmetric and $\sqrt x f(x)$ increasing by the cited edge profile. For 0<x≤1/2 integrate over [0,x] using $f(t)\le\sqrt{x/t}f(x)$ and over [x,1/2] using $f(t)\le\sqrt{(1-x)/(1-t)}f(x)$ by reflection. Thus $1\le4(1-\sqrt{(1-x)/2})f(x)\le 2f(x)$.

Second, let $E(g)=\int|\widehat g|^4=\kappa+s^2<\infty$ with s≥0 and $P_g=g*g*\widetilde g$. We have

$$\langle P_g,f\rangle\ge\kappa-s^2/4,\qquad \||\widehat g|^2-|\widehat f|^2\|_2\le s.$$

For complex z,w let $D(z,w)=|z|^4-|w|^4-4\Re(|w|^2\bar w(z-w))=(|z|^2-|w|^2)^2+2|w|^2|z-w|^2$. Then $D(w,z)\le4D(z,w)$ since the difference divided by $|z-w|^2$ for z≠w is at least $(|z|-3|w|)^2+2|w|^2$ by the triangle inequality. Integrate at $z=\widehat g,w=\widehat f$. First variation gives $\int D(z,w)\le s^2$, proving the second estimate. Reversing the arguments yields $\kappa+3E(g)-4\langle P_g,f\rangle\le4s^2$, proving the first. Fourier pairings here apply to the bounded smoothings g below by Plancherel or inversion.

### Keep the missing lattice rows

Let g be the law of $(a+Y)/M$ for a uniform letter a and Y uniform on [0,T], independently. Put $K=u*u*\widetilde u$, $\rho=u*\widetilde u$, $C=2M/n^3$, $\delta=2/n$ and
$$H(x)=n^{-3}\sum_{t\in\mathbb Z} h(t)K(x-t/M),$$
where h counts the noncancelling ordered rows from the insertion note. Then $P_g=H+(2n-1)n^{-2}g*\rho$ by counting cancellations. The lattice translates of K sum to M since T is integral. Thus $0\le H\le C$. Each legal integer t from T through N−T has h(t)=0 and its whole translated kernel inside [0,1]. Positivity and f≥1/2 give
$$D_0=\langle C-H,f\rangle\ge (L-2T)/n^3.$$

Put $B=b_*(M/T)$ and $w_0=\|\rho\|_2=\sqrt{2M/(3T)}$. The second estimate above gives $\langle g*\rho,g\rangle\le B+w_0s$. Weighted Cauchy then gives $\langle g*\rho,f\rangle\le\sqrt{B(B+w_0s)}\le B+w_0s/2$. Testing $P_g$ against g and f respectively, with $Z=C-\kappa+\delta B$, gives
$$s^2\le Z+\delta w_0s,\qquad D_0\le Z+s^2/4+\delta w_0s/2.$$
Add half the first inequality, rearrange and complete the square to obtain $D_0\le 3Z/2+\delta^2 w_0^2$. Multiplication by n³ proves the bound. The actual numerical value of κ is never used.
