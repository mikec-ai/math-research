import Pascal
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination

/-! Divisibility obstruction for a prime dividing n + 3. -/
namespace PascalShort
open PascalCount Nat Finset

private lemma reflect {q n j d a r : ℕ} (hq : q ∣ n+r+1)
    (hn : j ≤ n) (hd : d ≤ j) (ha : a ≤ d) :
    (((n-j+d).descFactorial (d-a) : ℕ) : ZMod q) =
      (-1)^(d-a) * (((j+r-a).descFactorial (d-a) : ℕ) : ZMod q) := by
  have hm := (ZMod.natCast_zmod_eq_zero_iff_dvd _ _).mpr hq
  push_cast at hm
  let g (i : ℕ) := ((j+r-a-i : ℕ) : ZMod q)
  rw [descFactorial_eq_prod_range,descFactorial_eq_prod_range,Nat.cast_prod,Nat.cast_prod]
  calc
    _ = ∏ i ∈ range (d-a), (-1:ZMod q) * g (d-a-1-i) := by
      apply prod_congr rfl
      intro i hi
      have := mem_range.mp hi
      unfold g
      rw [Nat.cast_sub (by omega : i ≤ n-j+d),Nat.cast_add,Nat.cast_sub hn,
        Nat.cast_sub (by omega : d-a-1-i ≤ j+r-a),
        Nat.cast_sub (by omega : a ≤ j+r),
        Nat.cast_sub (by omega : i ≤ d-a-1),Nat.cast_sub (by omega : 1 ≤ d-a),Nat.cast_sub ha]
      push_cast
      linear_combination hm
    _ = _ := by rw [prod_mul_distrib,prod_const,card_range,prod_range_reflect]

private lemma swap {j d a r : ℕ} (ha : a ≤ d) :
    (j+r).descFactorial r * j.descFactorial a * (j+r-a).descFactorial (d-a) =
      (j+r).descFactorial d * (j+r-a).descFactorial r := by
  have h₁ := descFactorial_mul_descFactorial (n:=j+r) (show r ≤ r+a by omega)
  have h₂ := descFactorial_mul_descFactorial (n:=j+r) (show a ≤ r+a by omega)
  have h₃ := descFactorial_mul_descFactorial (n:=j+r) ha
  rw [show j+r-r=j by omega,show r+a-r=a by omega] at h₁
  rw [show r+a-a=r by omega] at h₂
  rw [mul_comm _ (j.descFactorial a),h₁,←h₂,←h₃]
  ring

/-- First cancel ordinary positive integers, then reduce modulo q.
Cancelling in the opposite order would fail if q divides a cancelled factor. -/
private lemma trim {j d a r : ℕ} (ha : a ≤ d) (hr : r ≤ d) (hd : d ≤ j) :
    j.descFactorial a * (j+r-a).descFactorial (d-a) =
      j.descFactorial (d-r) * (j-a+r).descFactorial r := by
  have h₁ := descFactorial_mul_descFactorial (n:=j+r) hr
  rw [show j+r-r=j by omega] at h₁
  have hp : 0 < (j+r).descFactorial r :=
    Nat.pos_of_ne_zero (mt descFactorial_eq_zero_iff_lt.mp (by omega))
  have hs := swap (j:=j) (r:=r) ha
  rw [← h₁] at hs
  apply Nat.eq_of_mul_eq_mul_left hp
  rw [← mul_assoc,hs,show j-a+r=j+r-a by omega]
  ring

private lemma transform {q n j d a r : ℕ} (hq : q ∣ n+r+1) (hn : j ≤ n) (hd : d ≤ j)
    (hr : r ≤ d) (ha : a ≤ d) :
    (↑(j.descFactorial a) : ZMod q) * ↑((n-j+d).descFactorial (d-a)) =
    (-1)^(d-a) * (↑(j.descFactorial (d-r)) * ↑((j-a+r).descFactorial r)) := by
  rw [reflect hq hn hd ha,mul_left_comm,← Nat.cast_mul,← Nat.cast_mul,trim ha hr hd]

lemma folded {n j d b c q r : ℕ} (hq : q ∣ n+r+1) (hr : r ≤ d)
    (hcpos : 0<c) (hcb : c ≤ b) (hbd : b < d) (h : Collision d b c (n,j)) :
    (↑(j.descFactorial (d-r)) : ZMod q) *
      (↑((j-d+r).descFactorial r) + (-1)^d * ↑((j+r).descFactorial r) -
        (-1)^(d-b) * ↑((j-b+r).descFactorial r) -
        (-1)^(d-c) * ↑((j-c+r).descFactorial r)) = 0 := by
  have hj : d ≤ j := h.1
  have hn : 2*j ≤ n := h.2.1
  have hn' : j ≤ n := by omega
  have he := to_equation (show b < d by omega) (show c < d by omega) h
  simp only [point,equation,Int.cast_natCast] at he
  rw [falling_nat hj, falling_nat (show d ≤ n-j+d by omega),
      falling_nat (show b ≤ j by omega), falling_nat (show d-b ≤ n-j+d by omega),
      falling_nat (show c ≤ j by omega), falling_nat (show d-c ≤ n-j+d by omega)] at he
  have hh : j.descFactorial d + (n-j+d).descFactorial d =
      j.descFactorial b * (n-j+d).descFactorial (d-b) +
      j.descFactorial c * (n-j+d).descFactorial (d-c) := by exact_mod_cast he
  have eq := congrArg (fun m : ℕ => (m : ZMod q)) hh
  simp only [Nat.cast_add,Nat.cast_mul] at eq
  have hz := transform hq hn' hj hr (Nat.zero_le d)
  have hd := transform hq hn' hj hr (le_refl d)
  simp only [Nat.sub_zero,Nat.sub_self,descFactorial_zero,Nat.cast_one,one_mul,mul_one,pow_zero] at hz hd
  rw [hd,hz,transform hq hn' hj hr hbd.le,
    transform hq hn' hj hr (hcb.trans hbd.le)] at eq
  linear_combination eq

lemma no_factor {n j d q r : ℕ} (hq : q.Prime) (hdvd : q ∣ n+r+1)
    (hsize : n-2*j+2*d < q) (hd : d ≤ j) (hj : 2*j ≤ n) :
    ¬ q ∣ j.descFactorial (d-r) := by
  suffices h : ∀ k ≤ d-r, ¬ q ∣ j.descFactorial k from h _ le_rfl
  intro k
  induction k with
  | zero => simp [hq.not_dvd_one]
  | succ k ih =>
    intro hkd h
    rw [descFactorial_succ,hq.dvd_mul] at h
    rcases h with hf|hf
    · have hh := dvd_mul_of_dvd_right hf (2:ℕ)
      exact Nat.not_dvd_of_pos_of_lt (by omega) (by omega) (Nat.dvd_sub hdvd hh)
    · exact ih (by omega) hf

private lemma quadratic (q : ℕ) (j : ℕ) :
    (↑((j+2).descFactorial 2) : ZMod q) = ((j:ZMod q)+1)*((j:ZMod q)+2) := by
  rw [descFactorial_succ,descFactorial_succ,descFactorial_zero,mul_one,Nat.sub_zero,
    show j+2-1=j+1 by omega]
  push_cast
  ring

/-- An even balanced collision forces each divisor of n+3 to divide
the product of the short offsets or the descending factor at j. -/
theorem plus_three_trimmed {n j d b c q : ℕ} (hdvd : q ∣ n+3)
    (hbc : b+c=d) (hb : Even b) (hc : Even c) (hcpos : 0<c) (hcb : c≤b)
    (h : Collision d b c (n,j)) :
    q ∣ j.descFactorial (d-2) * (2*b*c) := by
  have hj : d ≤ j := h.1
  have h₀ := folded (r:=2) hdvd (by omega) hcpos hcb (by omega : b < d) h
  have hd : Even d := hbc ▸ hb.add hc
  rw [hd.neg_one_pow,show d-b=c by omega,show d-c=b by omega,hc.neg_one_pow,hb.neg_one_pow] at h₀
  rw [quadratic,quadratic,quadratic,quadratic,Nat.cast_sub hj,
    Nat.cast_sub (by omega : b ≤ j), Nat.cast_sub (by omega : c ≤ j)] at h₀
  rw [←ZMod.natCast_zmod_eq_zero_iff_dvd]
  subst d
  push_cast at h₀ ⊢
  linear_combination h₀

theorem plus_three_dvd {n j d b c q : ℕ} (hdvd : q ∣ n+3)
    (hbc : b+c=d) (hb : Even b) (hc : Even c) (hcpos : 0<c) (hcb : c≤b)
    (h : Collision d b c (n,j)) :
    q ∣ (j+2).descFactorial d * (2*b*c) := by
  have hu := plus_three_trimmed hdvd hbc hb hc hcpos hcb h
  have hm := descFactorial_mul_descFactorial (n:=j+2) (show 2 ≤ d by omega)
  rw [show j+2-2=j by omega] at hm
  rw [← hm, mul_right_comm]
  exact dvd_mul_of_dvd_left hu _

theorem plus_three_any {n j d b c q : ℕ} (hq : q.Prime) (hdvd : q ∣ n+3)
    (hsize : n-2*j+2*d < q) (hbc : b+c=d)
    (hb : Even b) (hc : Even c) (hcpos : 0<c) (hcb : c≤b)
    (h : Collision d b c (n,j)) : False := by
  have hu := plus_three_trimmed hdvd hbc hb hc hcpos hcb h
  rw [hq.dvd_mul, hq.dvd_mul,hq.dvd_mul] at hu
  rcases hu with h₁|((h₂|h₃)|h₄)
  · exact no_factor (r:=2) hq hdvd hsize h.1 h.2.1 h₁
  · exact Nat.not_dvd_of_pos_of_lt (by decide) (by omega) h₂
  · exact Nat.not_dvd_of_pos_of_lt (by omega) (by omega) h₃
  · exact Nat.not_dvd_of_pos_of_lt hcpos (by omega) h₄

theorem plus_three {n j d b c q : ℕ} (hq : q.Prime) (hdvd : q ∣ n+3)
    (hsize : n-2*j+2*d < q) (_he : Even n) (hbc : b+c=d)
    (hb : Even b) (hc : Even c) (hcpos : 0<c) (hcb : c≤b)
    (h : Collision d b c (n,j)) : False := by
  exact plus_three_any hq hdvd hsize hbc hb hc hcpos hcb h

#print axioms plus_three_dvd
#print axioms plus_three
end PascalShort
