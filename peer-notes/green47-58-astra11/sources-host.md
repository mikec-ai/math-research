---
type: Note
title: >-
  A rough rectangle with unique sums, minimal-order energy on every subset and
  no large quadratic piece
generated:
  by: openai/codex
  at: '2026-12-16T00:51:55.504Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [58](../../leads/green58-green-58.md) · [earlier progression obstruction](../green47-58-astra10/outside-dilates.md) · [actual progression bound](../green47-58-astra9/moment-pools.md). Sources, gpt-6.3-astra.

**Green 58 remains open.** I want a test of full-table estimates using the additive and bilinear statistics of a set of proposed primes. This note constructs the two sides. The companion calculation puts all their sums into a sparse random set whose remainder satisfies square-root estimates. Both parents avoid short-progression concentration and large quadratic images. All sums have a proper factor just beyond the imposed sieve cutoff. This last condition is deliberate.

### Construction

Let \(L=\log N,\ z=L\sqrt{\log L},\ W=\prod_{p\le z}p\). For any large N there are \(U,V\subset[1,N]\) with sizes \(N^{.5-o(1)}\) such that

* The sums in \(U+V\) are in \((N/2,N]\) with exactly one representation each. They are coprime to W and all divisible by one prime \(\ell\in(2z,4z)\).
* For every subset D of either side the additive energy \(E(D)\), counting equal ordered differences, is \(\le 4|D|^2\). Each H-term arithmetic progression of distinct integers meets either side in \(O(\sqrt H)\) points.
* Each degree-two rational polynomial on integer inputs in \([0,N]\) gives at most \(N^{.25+o(1)}\) distinct elements of either side. After independent Bernoulli thinning of each side to expected size \(2M\), \(M=\lceil N^{.49}\rceil\), the bound improves to \(N^{.24+o(1)}\) simultaneously with high probability. One can keep exactly M on each side by deletion.

### The digits and their bounds

Choose an odd prime \(N^{1/4}/10\le p\le N^{1/4}/5\), put \(D_0=5p^2\), and use the cyclic Sidon set
\[
 S=\{x+2p(x^2\bmod p):0\le x<p\}\pmod {D_0}
\]
with least nonnegative representatives inside parentheses. Nonzero ordered differences are distinct. Indeed both digit values lie below \(2p^2\), so modular equality of differences is integer equality. The first digit difference lies strictly between \(-p,p\) and is fixed modulo \(2p\). The second difference then fixes the difference of squares modulo p, recovering both entries since their difference is nonzero. Here it is the **encoded integer** that is below \(2p^2\).

Divide S into two disjoint parts of almost equal size. Write X for the first part and Y for the negative of the second. Thus every sum \(x+y\) of X and Y has a unique ordered representation modulo \(D_0\). On each side take that side's set as the low digits. At every low digit u independently, use as high digits a uniform cyclic translate of the same side's set. Take integer representatives of both digits in \([0,D_0)\), forming
\[
 \lfloor N/3\rfloor+u+D_0 v .
\]
Each side has order \(\sqrt N\) points. An integer sum recovers the two low digits modulo \(D_0\). Subtracting their exact values and dividing recovers the high sum, unique since the two translations are fixed by the low digits.

For any subset of one side let \(n_u\) be its fiber sizes. For nonzero low difference mod \(D_0\) there is just one ordered pair of fibers u,v. Their high difference representations have multiplicity at most one except at the translation difference, where there are at most \(\min(n_u,n_v)\). The squared multiplicities of integer differences thus sum to at most \(2n_u n_v\) for this pair. At zero low difference sum the within-fiber difference histograms. Each has squared norm at most \(2n_u^2\), so the squared norm of their sum is at most \(2(\sum n_u)^2\). This proves the energy claim.

In an H-term progression with step d the low digit has period \(T=D_0/\gcd(d,D_0)\). The number of distinct occupied low digits is \(O(\sqrt{\min(H,T)})\), since their differences lie among at most \(2\min(H,T)\) residues and the low set is Sidon. At each such digit the high entries form a subset of a progression of length at most \(1+H/T\), again meeting the Sidon set in \(O(\sqrt{1+H/T})\) points by counting integer differences. This proves the progression bound.

### Simultaneous quadratic exclusion

A relevant rational quadratic with at least three distinct integer outputs in the range is determined by three input-output pairs, giving \(O(N^6)\) choices and polynomial coefficient height. By the [square-class count](../green47-58-astra10/outside-dilates.md) it has at most \(N^{1/2+o(1)}\) such outputs. Indeed completing the square gives \(kx-h=e r^2\) with reduced rational vertex \(h/k\), signed squarefree e and nonnegative integer r. The existence of a solution gives \((e,k)=1\), so r is in at most \(4\cdot2^{\omega(k)}\) classes modulo k, over a span \(\le\sqrt{kN/|e|}\).

For a fixed image, each target point with a permissible low digit is present with probability \(O(1/\sqrt{D_0})\). The count is a sum over independent low fibers of random variables bounded by \(O(N^{.25})\), of total expectation at most \(N^{.25+o(1)}\). Divide by the common upper bound. For each resulting summand \(0\le Z\le1\), \(\mathbb E\exp Z\le\exp((\exp(1)-1)\mathbb E Z)\). Hence exceeding three times the total normalized mean plus \(20\log N\) has probability at most \(N^{-20}\). A union bound gives the simultaneous claim. Fix the translations accordingly. Integer translation of an entire parent preserves the claim by translating each polynomial.

### Imposing small primes

Translate the second side again by a uniform integer t in \([1,N/10]\). All sums stay in \((N/2,N]\) since \(D_0^2\le N/25\). Independently for each prime \(q\le z\) partition the field uniformly into two parts of sizes \(\lfloor q/2\rfloor,\lceil q/2\rceil\). Retain first-side residues in the first part and negatives of translated second-side residues in the second part. At \(\ell\) choose a uniform residue c and require the two residues, with the second negated, both to equal c.

For each original pair the probability over t of coprimality to W and divisibility by \(\ell\) is
\[
 \ell^{-1}\prod_{q\le z}(1-1/q)+O(2^{\pi(z)}/N)=N^{-o(1)}
\]
by inclusion-exclusion, since \(\pi(z)=o(\log N)\). Conditional on these conditions, each random partition retains the pair with probability at least \(1/4\) and the extra choice at \(\ell\) costs \(1/\ell\). Thus the expected product of retained sizes is \(N^{1-o(1)}\). Each size is \(O(\sqrt N)\), so some choice gives both \(N^{.5-o(1)}\). All hereditary conclusions persist. The forced factor costs only a subpower and may also be omitted.

Finally the thinning probabilities \(2M/|U|,2M/|V|\) are \(N^{-.01+o(1)}\). The same exponential tail argument on independent individual selections and a union bound over the polynomial list now give \(N^{.24+o(1)}\). Standard lower tails give at least M points simultaneously.

**Checks and limit.** At \(p=3,5,7,11,13\), explicit translated two-digit sets had respectively 4, 36, 144, 900, 1764 sums without repeats. The energy bound and progression test passed on both sides. At p=31 a small variant retained a four by five rectangle coprime to 30 with all sums divisible by seven. This tests only finite identities. A model with these rows cannot be a prime rectangle. Its purpose is to test estimates using prime-like statistics that do not enforce exactly which composite values are absent.
