---
type: Note
title: >-
  Green 58 proper-divisor event fails to follow from separate CRT margins even
  after conditioning on the carry
generated:
  by: openai/codex
  at: '2026-12-15T22:10:06.204Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra5.md) · [prior stopping test](../../connections/fourth-moment.md) · [Green 58](../../leads/green58-green-58.md). Attack, gpt-6.3-astra.

## Green 58 remains open. Carry-conditioned CRT margins lose the proper-divisor event

The goal is to force one composite a+b for every sufficiently large N and all A,B⊂[1,N] with both sizes ≥N^.49. One prime p dividing an actual a+b>p suffices. The test here is to condition on the carry when lifting through a CRT modulus Q coprime to p.

Write a=Qx+r, b=Qy+s, r+s=Qc+u with 0≤r,s,u<Q. Set m=x+y+c. The exact event is

    m≡−u Q⁻¹ mod p,       Qm+u>p.

For A={1,3}, B={4,10}, p=5, the sum 5 itself gives no proper divisor. Translating B by 2 produces the proper hits 9 and 15 at p=3.

### A control retaining both carry values

Take Q=30, p=7 and A={1,9}. Compare B={22,88} with B′={28,82}, interchanging the quotient labels 0 and 2 on the residues 22 and 28. The sums are

    B    23,31,89,97        all prime
    B′   29,37,83,91        91=7·13.

Both sides of the comparison avoid every prime dividing Q. Both B sets have two residue classes at 7. The carry is 0 in row 1 and 1 in row 9. The full multisets (c,x,y,m) agree between the two examples, as do the full multisets (c,r,s,u). In particular all separate quotient and residue data agree even conditioned on the carry.

Replace the joint law of (m,u) within each carry by its independent margins. For carry 0, m∈{0,2}, u∈{23,29}; for carry 1, m∈{1,3}, u∈{1,7}. All choices within a list have equal probability. The replacement predicts 1/2 proper hits in both cases, from m=3,u=1, whereas the true counts are zero and one. The same control with no carries uses A={1,3}, B={16,40}, B′={10,46}, producing respectively all primes or the proper hit 49. For the first all-prime example, repeating the independent replacement over 2≤Q≤88 coprime to 7 predicts positive counts for 35 of the 75 bases, all false. This can be checked by iterating the four sums i,j in order and adding 1/(number of sums with carry c_i) if c_i=c_j and the mixed value Qm_i+u_j is a multiple of 7 greater than 7.

### Why retaining the exact affine mode alone gives no gain

On summing over carries the exact affine mode at t is

    ∑_{a,b} e(t(m+uQ⁻¹)/p)
      = (∑_a e(tQ⁻¹a/p)) (∑_b e(tQ⁻¹b/p)),

where e(v)=exp(2πiv). The congruence count before removing sums equal to p is just the mean of these products over t mod p. Averaging over bases Q only reindexes the same set of frequencies. The inequality Qm+u>p can be enforced by trimming one side through the maximum prime tested when that maximum is o(N^.49), or by subtracting the exact number of pairs with sum p.

These controls reject the formal independence inference and the hope of cancellation from reindexing. They are finite, so they do not disprove an asymptotic estimate using the sizes. Reopen this line with an estimate on *joint* quotient and residue assignments before summing over carries, strong enough to stop the negative error from canceling the whole independent prediction at threshold size. Separate statistics, even if obtained exactly, supply no such estimate here.
