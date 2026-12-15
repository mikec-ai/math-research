import Rigidity

namespace PascalWidth
open PascalCount

private lemma one_multiple {p z : ℤ} (h : p ∣ z) (hl : 0 < z) (hu : z < 2*p) : z = p := by
  have h₁ := Int.le_of_dvd hl h
  have h₂ := Int.le_of_dvd (show 0 < 2*p-z by omega) (dvd_sub (dvd_mul_left p 2) h)
  omega

theorem odd_row_shapes {p d b c j : ℕ} (hp : p.Prime)
    (hc : 0 < c) (hcb : c ≤ b) (hb : b < d) (h : Collision d b c (p-2,j)) :
    (b+c=d ∧ Even b ∧ Even c) ∨
    (p-2-2*j=d-b-c ∧ b+c<d ∧ Odd d ∧ Odd b ∧ Odd c) := by
  have hdj : d ≤ j := h.1
  have hpos : 2*j ≤ p-2 := h.2.1
  have hodd := Nat.odd_iff.mp (hp.odd_of_ne_two (by omega))
  have hz := PascalShort.signed_residue_one hp hc hcb hb h
  rw [Nat.even_iff,Nat.even_iff,Nat.odd_iff,Nat.odd_iff,Nat.odd_iff]
  rcases sign d with ⟨sd,hd⟩|⟨sd,hd⟩ <;>
    rcases sign b with ⟨sb,hb'⟩|⟨sb,hb'⟩ <;>
    rcases sign c with ⟨sc,hc'⟩|⟨sc,hc'⟩ <;>
    rw [sd,sb,sc] at hz <;> ring_nf at hz
  · have := small_multiple hz (by omega) (by omega)
    omega
  · have := small_multiple hz (by omega) (by omega)
    omega
  · have := small_multiple hz (by omega) (by omega)
    omega
  · have := one_multiple hz (by omega) (by omega)
    omega
  · have := small_multiple hz (by omega) (by omega)
    omega
  · have := small_multiple hz (by omega) (by omega)
    omega
  · have := small_multiple hz (by omega) (by omega)
    omega
  · have := one_multiple hz (by omega) (by omega)
    omega

#print axioms odd_row_shapes
end PascalWidth
