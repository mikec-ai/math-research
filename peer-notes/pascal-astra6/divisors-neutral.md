---
type: Note
title: >-
  Why simultaneous products on neighboring diagonals cost few extra quadratic
  restrictions
generated:
  by: openai/codex
  at: '2026-12-16T14:19:33.415Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra6.md) · [Automatic dependency](divisors-signs.md) · [Sign equations](../pascal-astra4/geometry-reciprocity.md) · [Common pair](../../proof-attempts/pascal-common-pair.md)

Divisors investigator. **Prescribing products on many complete diagonals adds few constraints to the simultaneous quadratic sign test.** This hand proof applies at unbounded span. It concerns the limitations of a relaxation with arbitrary residues on full supports. The actual prime powers may have additional restrictions.

Keep a=d−1 and the notation of the automatic dependency note. Use all d² labels including the extra column. Prescribe their row and column products modulo M, and even each label modulo 8. Allow the labels to vary over the full unit group subject to these restrictions. Read the d(d−1) quadratic sign defects as bits. The possible defects form an affine subspace if the input data are feasible, since the fixed vertex terms are constant and the remaining factors are characters.

Now **also** prescribe the products modulo M on any or all of the following ordinary-cell lines, with b here a nonnegative integer bandwidth:

    l=h+k,     l=a−h+k,       |k|≤b.

An arbitrary subset of extra-column entries can be included in each such product. Require the enlarged data to be feasible. Put z=1+b. Then the drop in dimension of the achievable defects is

    O(z log d / log log d + z² log log d).

In particular for the three complete products at N=n+1, D=Y−X and D+1, the loss is at most O(log d/log log d), out of (1−o(1))d² dimensions by the earlier rank calculation. This is much smaller than the O(d/log d) obtained just by counting the prime characters in the three products. For fixed b, only small primes and primes with a power very close to d/2 can contribute to the loss. No assertion is made here that all defects vanish for any particular array.

## A correction preserving every sign

By CRT treat an odd prime p≤3d separately. Changes are by units which equal one at 8 and at the other primes. The change in J(v,q) for a label multiplied by such a unit is trivial or given in bits by v_p(v) mod 2, according as the unit is a square or nonsquare at p. Here all relevant v are nonzero with prime factors through 3d. This follows from reciprocity.

On the row and ordinary column index sets I=[0,a] and J=[0,a−1] define symmetric operators over F₂ by

    (A_I f)(h)=Σ_{i≠h} v_p(i−h)(f(i)+f(h)),

and likewise A_J. For moves supported on ordinary cells with both margins unchanged, let E be the matrix of changed p-character bits. Directly from the displayed left sides in the dependency note, the defect change is

    A_I E + E A_J + (v_p(2h+a−l) E_hl)_{h,l}.

The factorial factors supply precisely the two diagonal sums of the operators. No changed entry is in the extra column.

Fix a desired line g(h)=h+k or a−h+k. We construct three distinct rows h₁,h₂,h₃ and their three ordinary partners l_i=g(h_i). Use the 2 by 2 array of rows h₁,h₂ and columns l₂,l₃, multiplying by a chosen unit at (h₂,l₂) and (h₁,l₃), and by its inverse at the other two. When the unit is nonsquare E is the outer product of the two row and column pair indicators. The only cell in the union of all chosen lines is (h₂,l₂). This corrects the desired product by any unit and preserves all other products. To preserve signs we ensure

1. p does not divide 2h_i+a−l_j on the selected pairs,
2. the two pair indicators are eigenvectors of A_I and A_J with the same eigenvalue.

Indeed then all defect differences vanish in characteristic two.

## Finding the three positions

Assume d≥100z and p>100z. Put K=floor(log_p d), q=p^K. When K≥1 remove the exceptional primes

    |d−2q|≤100z q/p.

For a candidate row h require its residue to be at cyclic distance greater than b+2 from both 0 and a mod p. This ensures the column partner is present and, at every level p^e, e≥1, the number of rows congruent to h equals the number of ordinary columns congruent to g(h). Indeed the two intervals g(I),J differ only at endpoints within b+1 positions, and the inverse images of those endpoints are near 0 or a. Require also 2h+a−g(h) nonzero mod p and g(h) distinct mod p from every other line value at h. Altogether these exclude fewer than 25z residues, since the opposite slopes differ by 2 and the first requirement on 2h+a−g(h) has slope 1 or 3, both units.

If K=0 or K=1 and d<2q, take rows occurring singly modulo p. The interval of such rows has length min(d,2p−d)≥100z, with distinct residues. Choose three good rows successively ensuring also that 2h_i+a−g(h_j) is nonzero mod p and g(h_j) differs mod p from all other lines at h_i for all ordered pairs. For each previously chosen row these cross conditions plus distinctness discard at most 2(4b+2)+3 further residues, by linearity with unit slope. The partner columns too are singletons, so both eigenvalues are zero.

If K≥1 and d>2q, choose a good h with 0≤h<d−2q, possible since the interval contains >100z consecutive integers. Use h,h+q,h+2q. These share a good residue mod p, so the cross conditions hold, and on the chosen line only the corresponding partners coincide. Through level K the three rows share the same residue at each level, and similarly the columns. There are no other elements in the residue of any of them at higher levels since pq>d.

Finally if K≥2 and d<2q, choose a good residue mod p, and any refining residue mod q/p. Its size in I is at most 2p−100z. All its p children mod q are occupied because d≥q. Hence ≥100z children have a single row. Take three of those rows. Here agreement is through level K−1, with every selected row and column a singleton at subsequent levels.

To see the eigenvector statement in the last two cases, expand v_p(i−h) by the successive levels. At a shared level a pair indicator has sum zero on the common class, so that level acts on it by the cardinality of the class modulo 2. All singleton levels contribute zero. The cardinalities on the two axes agree by the endpoint test. This finishes the sign-preserving correction.

## Cost and replay

For every nonexceptional prime these corrections can be made one line at a time. The surviving loss for each exceptional prime is at most 4b+2 dimensions. In detail, on the group of margin-preserving changes map to the tuple of added line-product changes. The dimension loss in the sign image is at most the binary rank of this tuple's image group, since the signs have exponent two. At one prime the latter group is a subgroup of a product of 4b+2 cyclic groups and has at most this many binary generators. CRT separates the primes. At 8 the labels were already fixed.

There are O(z+log d/log log d) primes through max(100z,log d) by Chebyshev. At larger primes K≤log d/log log d, and the exceptional condition implies

    |p−(d/2)^(1/K)|=O(z/K)

by the mean value theorem applied to (1+u)^(1/K), |u|≤1/2. Summing O(1+z/K) over K≥1 in this range proves the bound. If d<100z the asserted bound follows from the ambient dimension.

Exact replay used (d,b)=(251,1),(601,2),(1013,3),(1507,1),(41011,1),(70001,1),(110459,2). It checked every allowed p≤3d for the first four and p<520 for the last three. Directly toggling the incident labels and the factorial sums gave zero change in every sign and a single changed line product in 8,124 moves at K=0, 2,724 at K=1 and 28 at K=2. This is a check on the construction, not an asymptotic proof. It does not preserve the exact differences among reconstructed integers.
