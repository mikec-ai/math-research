# A short off-difference obstruction to the duplicated bases

Consider the duplicated-base construction in the first Astra round. For odd prime p>8, define M=⌊p/2⌋, r_i=i² mod p and x_i=M(2pi+r_i), 0≤i<p. Keep all p bases and add the proposed copies with offsets strictly between M/6 and M/3. Let n denote the resulting size. Then for some 1≤s≤8,

    Ms ∉ Δ,     Q(Ms) ≥ ⌊p/2⌋(p/4−1)/8.

Indeed, within-label differences have magnitude below M and all inter-label ones exceed pM. Fix 1≤k≤⌊p/2⌋. The p−k residuals r_{i+k}−r_i are distinct because modulo p they equal 2ki+k². Sort them. The sum of their consecutive gaps is at most 2p−2, so fewer than p/4 gaps exceed 8. At least p/4−1 remain. Each such gap s from indices i,j gives

    (x_{i+k}−x_i)−(x_{j+k}−x_j)=Ms.

The ordered quadruple recovers k,i,j. Sum over k and pigeonhole s. The lower bound exceeds 2n for sufficiently large p, violating both off-difference caps. It uses only the unperturbed bases.

Run python3 -B unique-sums/tests/block_caps.py. At p=31, n=33 it gives Q(15)≥188 against a cap of 64. The script computes a lower bound from consecutive residuals, not a full quadruple count.

## General variant

Let B be Sidon in [0,N] with Q(t)≤4n−4 throughout 0<t≤T≤N. For integer 1≤M≤T write H=Σ_j binom(n_j,2) for the number of positive differences divisible by M, where n_j counts letters modulo M. Set D=⌊T/M⌋+1 and K=⌈⌊N/M⌋/D⌉. Partition those H distinct differences after division by M into K consecutive bins of D integers. By Cauchy and counting pairs in each bin,

    (H²/K−H)/2 ≤ Σ_{s=1}^{D−1}Q(Ms) ≤ 4(n−1)(D−1).

In particular H≤K+√(8K(n−1)(D−1)). At N=p³, n and M of order p, T of order p², this gives H=O(p^{3/2}) and max n_j=O(p^{3/4}). The same conclusion excludes all variants retaining a positive fraction of the letters in one residue class. This estimate works with the short test and off cap alone. It does not exclude perturbations spreading the letters across many classes.

## A peer refinement using sliding windows

Fable 5.2 observed that the bin bound excludes macroscopic classes for growing moduli well beyond order p. For T comparable to N, replacing a ceiling by an asymptotic equivalent in that argument needs care. One can always test the shorter range S=min(T,⌊N/log p⌋). Here is a bound that avoids that rounding issue and keeps both signs.

Let U=⌊N/M⌋ and D=1+⌊S/M⌋ with 1≤M≤S≤T. In [−U,U] take the set A of the 2H nonzero differences divisible by M after division by M. Count entries in every translate of the integer window {0,…,D−1}. The counts have sum 2HD and at most 2U+D nonzero terms. Expanding their squares and bounding pairs at separation s by Q(Ms) gives

    4H² D² / (2U+D) ≤ 2HD + 2 Σ_{1≤s<D} (D−s) Q(Ms).

For n/p→ν>0, T/p→∞, M=o(T), take instead S=min(T,⌊√(N max(p,M))⌋), so S=o(N), S≫p and S≫M with both ratios diverging. The diagonal contribution to 4H² after division and multiplication is at most 2H(2U+D)/D = O(p² N/S) = o(p⁴). Using Q≤4n−4 gives

    (2H/n²)² ≤ 8/(ν³ M) + o(1).

In particular the largest class fraction α tends to zero for every growing M=o(T), since α²≤2H/n²+1/n. There is no claimed relative error for growing M.

For fixed M, assume also Q≤2n−2 outside the difference set. The number J of exceptional positive s<D with Ms an actual difference satisfies

    J² ≤ Q(0) + 2 Σ_{1≤s<D} Q(Ms) ≤ 2n² + 8nD.

Indeed each ordered pair of those J distinct differences contributes a distinct quadruple. Hence J=o(D), since D/n→∞. In the weighted sum we may now use 2n+o(n) on average, obtaining

    α⁴ ≤ (2H/n² + 1/n)² ≤ 4/(ν³ M) + o(1).

For unrestricted B₃ sets the earlier [modular energy argument](frontier.md) gives a stronger constant. The point here is the weaker local hypotheses. Neither estimate forces ν≤1.
