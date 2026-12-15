import OddRow
import Bounds
import PlusFour

/-! Two unconditional tests for maximality in the formulation of OEIS A394957.
No hypothesis about prime distribution appears in either test. -/
namespace PascalWidth
open PascalCount PascalShort

private theorem maximal {n : ℕ}
    (h : ∀ d b c j, 0 < c → c ≤ b → b < d → Collision d b c (n,j) → False) :
    (sumset n).card = (n/2+2).choose 2 := by
  have hle : (sumset n).card ≤ (n/2+2).choose 2 :=
    Finset.card_image_le.trans_eq (pair_count (n/2))
  apply hle.eq_or_lt.resolve_right
  intro hu
  obtain ⟨d,b,c,j,hc,hcb,hb,he⟩ := witness hu
  exact h d b c j hc hcb hb he

/-- All spans on rows two below twice a prime. -/
theorem twice_prime {n p q : ℕ} (hp : p.Prime) (hn : n=2*p-2) (hl : 65536 ≤ n)
    (hq : q.Prime) (hdvd : q ∣ n+3 ∨ q ∣ n+4) (hsize : 25*scale n < q^2) :
    (sumset n).card = (n/2+2).choose 2 := by
  subst n
  apply maximal
  intro d b c j hc hcb hb h
  obtain ⟨hd,hb',hc'⟩ := even_gaps hp hl hc hcb hb h
  have hw := (balanced_radius hc hcb hd h).trans_lt hsize
  have hx : 2*p-2-2*j+2*d < q := by
    by_contra! hu
    exact (not_le_of_gt hw) (Nat.pow_le_pow_left hu _)
  rcases hdvd with h₃|h₄
  · exact plus_three_any hq h₃ hx hd hb' hc' hc hcb h
  · exact plus_four hq h₄ hx hd hb' hc' hc hcb h

/-- All spans on rows two below a prime. The branch n < q also covers twin primes. -/
theorem below_prime {n p q : ℕ} (hp : p.Prime) (hn : n=p-2)
    (hq : q.Prime) (hdvd : q ∣ n+4)
    (hsize : n < q ∨ (25*scale n < q^2 ∧ 54*(scale n)^2 < q^3)) :
    (sumset n).card = (n/2+2).choose 2 := by
  subst n
  apply maximal
  intro d b c j hc hcb hb h
  have hj : d ≤ j := h.1
  have hj' : 2*j ≤ p-2 := h.2.1
  rcases odd_row_shapes hp hc hcb hb h with ⟨hd,hb',hc'⟩ | ⟨ht,hd,ho,hb',hc'⟩
  · refine plus_four hq hdvd ?_ hd hb' hc' hc hcb h
    rcases hsize with hn'|⟨hs,_⟩
    · omega
    by_contra! hle
    exact (not_le_of_gt ((balanced_radius hc hcb hd h).trans_lt hs)) (Nat.pow_le_pow_left hle _)
  · refine plus_four_odd hq hdvd ?_ ht hd ho hb' hc' hc hcb h
    rcases hsize with hn'|⟨_,hs⟩
    · omega
    by_contra! hle
    exact (not_le_of_gt ((odd_radius hc hcb ht hd h).trans_lt hs)) (Nat.pow_le_pow_left hle _)

#print axioms twice_prime
#print axioms below_prime
end PascalWidth
