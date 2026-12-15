import Width
import Residue

/-! Signed residues at n+2 and the effective width force equal even gaps. -/
namespace PascalWidth
open PascalCount

private lemma odd_multiple {p z : ℤ} (hp : p % 2 = 1) (h : p ∣ z)
    (hlo : p < z) (hhi : z < 3*p) (hodd : z%2 = 1) : False := by
  have h₁ := Int.le_of_dvd (show 0 < z-p by omega) (dvd_sub h (dvd_refl p))
  have h₂ := Int.le_of_dvd (show 0 < 3*p-z by omega) (dvd_sub (dvd_mul_left p 3) h)
  omega

private lemma even_multiple {p z : ℤ} (hp : p % 2 = 1) (h : p ∣ z)
    (hlo : 2*p < z) (hhi : z < 4*p) (he : z%2 = 0) : False := by
  exact odd_multiple hp (dvd_sub h (dvd_refl p)) (by omega) (by omega) (by omega)

lemma small_multiple {p z : ℤ} (h : p ∣ z) (hlo : -p < z) (hhi : z < p) : z = 0 := by
  rcases lt_trichotomy z 0 with hn|he|hp
  · have := Int.le_of_dvd (show 0 < -z by omega) (dvd_neg.mpr h)
    omega
  · exact he
  · have := Int.le_of_dvd hp h
    omega

lemma sign (k : ℕ) : ((-1:ℤ)^k = 1 ∧ k%2 = 0) ∨
    ((-1:ℤ)^k = -1 ∧ k%2 = 1) := by
  by_cases h : Even k
  · exact .inl ⟨h.neg_one_pow,Nat.even_iff.mp h⟩
  · have ho := Nat.not_even_iff_odd.mp h
    exact .inr ⟨ho.neg_one_pow,Nat.odd_iff.mp ho⟩

theorem even_gaps {p d b c j : ℕ} (hp : p.Prime) (hn : 65536 ≤ 2*p-2)
    (hc : 0 < c) (hcb : c ≤ b) (hb : b < d) (h : Collision d b c (2*p-2,j)) :
    b+c = d ∧ Even b ∧ Even c := by
  have hw := effective_width hn hc hcb hb h
  have hpos : 2*j ≤ 2*p-2 := h.2.1
  have hp' : (p:ℤ)%2 = 1 := by
    have := Nat.odd_iff.mp (hp.odd_of_ne_two (by omega))
    omega
  have hz := PascalShort.signed_residue hp hc hcb hb h
  rw [Nat.even_iff,Nat.even_iff]
  rcases sign d with ⟨sd,hd⟩|⟨sd,hd⟩ <;>
    rcases sign b with ⟨sb,hb'⟩|⟨sb,hb'⟩ <;>
    rcases sign c with ⟨sc,hc'⟩|⟨sc,hc'⟩ <;>
    rw [sd,sb,sc] at hz <;> ring_nf at hz
  · have := small_multiple hz (by omega) (by omega)
    omega
  · exact (odd_multiple hp' hz (by omega) (by omega) (by omega)).elim
  · exact (odd_multiple hp' hz (by omega) (by omega) (by omega)).elim
  · exact (even_multiple hp' hz (by omega) (by omega) (by omega)).elim
  · exact (odd_multiple hp' (dvd_neg.mpr hz) (by omega) (by omega) (by omega)).elim
  · have := small_multiple hz (by omega) (by omega)
    omega
  · have := small_multiple hz (by omega) (by omega)
    omega
  · exact (odd_multiple hp' hz (by omega) (by omega) (by omega)).elim

#print axioms even_gaps
end PascalWidth
