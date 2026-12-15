import PlusThree

/-! A cubic obstruction using n+4, including the middle of an even row. -/
namespace PascalShort
open PascalCount Nat

private def cubic {q : ℕ} (v : ZMod q) : ZMod q := v^3-4*v

private lemma cubic_term {n j a q : ℕ} (hq : q ∣ n+4) (hj : 2*j ≤ n) (ha : a ≤ j) :
    (-8:ZMod q) * (↑((j-a+3).descFactorial 3) : ZMod q) =
      cubic ((↑(n-2*j : ℕ) : ZMod q) + 2 * (a:ZMod q)) := by
  have hm := (ZMod.natCast_zmod_eq_zero_iff_dvd _ _).mpr hq
  push_cast at hm
  have hz : (↑(n-2*j : ℕ) + 2*(a:ZMod q)) = -2*(↑(j-a : ℕ)+2) := by
    rw [Nat.cast_sub hj, Nat.cast_sub ha]
    push_cast
    linear_combination hm
  rw [hz,descFactorial_succ,descFactorial_succ,descFactorial_succ,
    descFactorial_zero,mul_one,Nat.sub_zero,
    show j-a+3-2=j-a+1 by omega, show j-a+3-1=j-a+2 by omega]
  unfold cubic
  push_cast
  ring

private lemma cubic_equation {n j d b c q : ℕ} (hdvd : q ∣ n+4) (hd : 3 ≤ d)
    (hcpos : 0<c) (hcb : c ≤ b) (hbd : b < d) (h : Collision d b c (n,j)) :
    let t : ZMod q := ↑(n-2*j : ℕ)
    (↑(j.descFactorial (d-3)) : ZMod q) *
      (cubic (t+2*(d:ZMod q)) + (-1)^d * cubic t -
        (-1)^(d-b) * cubic (t+2*(b:ZMod q)) - (-1)^(d-c) * cubic (t+2*(c:ZMod q))) = 0 := by
  have hj : d ≤ j := h.1
  have hn : 2*j ≤ n := h.2.1
  have hs := folded (r:=3) hdvd hd hcpos hcb hbd h
  have hz := cubic_term hdvd hn (Nat.zero_le j)
  simp only [Nat.sub_zero,Nat.cast_zero,mul_zero,add_zero] at hz
  dsimp only
  rw [← cubic_term hdvd hn hj, ← hz, ← cubic_term hdvd hn (show b ≤ j by omega),
    ← cubic_term hdvd hn (show c ≤ j by omega)]
  linear_combination -8*hs

private lemma constant {q : ℕ} (hq : q.Prime) (hu : 3 < q) : ¬ q ∣ 24 := by
  have h₂ : ¬ q ∣ 2 := Nat.not_dvd_of_pos_of_lt (by decide) (by omega)
  have h₃ : ¬ q ∣ 3 := Nat.not_dvd_of_pos_of_lt (by decide) hu
  rw [show (24:ℕ)=2*(2*(2*3)) by decide,hq.dvd_mul,hq.dvd_mul,hq.dvd_mul]
  simp only [h₂,h₃,or_self,not_false_eq_true]

private lemma obstruction {n j d q u v w : ℕ} (hq : q.Prime) (hdvd : q ∣ n+4)
    (hsize : n-2*j+2*d < q) (hd : 3 ≤ d) (hj : d ≤ j) (hn : 2*j ≤ n)
    (hu : 0<u) (hv : 0<v) (hw : 0<w) (hu' : u < q) (hv' : v < q) (hw' : w < q)
    (he : (↑(j.descFactorial (d-3)) : ZMod q) * (24 * ↑u * ↑v * ↑w) = 0) : False := by
  have hdiv : q ∣ j.descFactorial (d-3) * (24*u*v*w) := by
    rw [← ZMod.natCast_zmod_eq_zero_iff_dvd]
    push_cast
    exact he
  rw [hq.dvd_mul, hq.dvd_mul,hq.dvd_mul,hq.dvd_mul] at hdiv
  rcases hdiv with h₁|(((h₂|h₃)|h₄)|h₅)
  · exact no_factor (r:=3) hq hdvd hsize hj hn h₁
  · exact constant hq (by omega) h₂
  · exact Nat.not_dvd_of_pos_of_lt hu hu' h₃
  · exact Nat.not_dvd_of_pos_of_lt hv hv' h₄
  · exact Nat.not_dvd_of_pos_of_lt hw hw' h₅

/-- Both inner offsets even and summing to the span. The cubic difference
after scaling is 24bc(t+d). -/
theorem plus_four {n j d b c q : ℕ} (hq : q.Prime) (hdvd : q ∣ n+4)
    (hsize : n-2*j+2*d < q) (hbc : b+c=d) (hb : Even b) (hc : Even c)
    (hcpos : 0<c) (hcb : c≤b) (h : Collision d b c (n,j)) : False := by
  have hd : 3 ≤ d := by obtain ⟨k,hk⟩ := hc; omega
  have eq := cubic_equation hdvd hd hcpos hcb (by omega : b < d) h
  have hev : Even d := hbc ▸ hb.add hc
  dsimp only at eq
  rw [hev.neg_one_pow,show d-b=c by omega,show d-c=b by omega,
    hc.neg_one_pow,hb.neg_one_pow] at eq
  apply obstruction (u:=b) (v:=c) (w:=n-2*j+d) hq hdvd hsize hd h.1 h.2.1
    (by omega) hcpos (by omega) (by omega) (by omega) (by omega)
  subst d
  simp only [Nat.cast_add] at eq ⊢
  unfold cubic at eq
  linear_combination eq

/-- The odd case with t = d−b−c. The scaled cubic difference becomes
24d(d−b)(d−c). -/
theorem plus_four_odd {n j d b c q : ℕ} (hq : q.Prime) (hdvd : q ∣ n+4)
    (hsize : n-2*j+2*d < q) (ht : n-2*j=d-b-c) (hd : b+c<d)
    (ho : Odd d) (hb : Odd b) (hc : Odd c)
    (hcpos : 0<c) (hcb : c≤b) (h : Collision d b c (n,j)) : False := by
  have hd' : 3 ≤ d := by omega
  have eq := cubic_equation hdvd hd' hcpos hcb (by omega : b < d) h
  have heb : Even (d-b) := by
    obtain ⟨u,hu⟩ := ho
    obtain ⟨v,hv⟩ := hb
    exact ⟨u-v,by omega⟩
  have hec : Even (d-c) := by
    obtain ⟨u,hu⟩ := ho
    obtain ⟨v,hv⟩ := hc
    exact ⟨u-v,by omega⟩
  dsimp only at eq
  rw [ho.neg_one_pow,heb.neg_one_pow,hec.neg_one_pow,ht] at eq
  apply obstruction (u:=d) (v:=d-b) (w:=d-c) hq hdvd hsize hd' h.1 h.2.1
    (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
  rw [Nat.cast_sub (by omega : c ≤ d-b),Nat.cast_sub (by omega : b ≤ d)] at eq
  rw [Nat.cast_sub (by omega : b ≤ d),Nat.cast_sub (by omega : c ≤ d)]
  unfold cubic at eq
  linear_combination eq

#print axioms plus_four
#print axioms plus_four_odd
end PascalShort
