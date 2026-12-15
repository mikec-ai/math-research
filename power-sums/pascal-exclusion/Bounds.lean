import Width
import Convex

/-! Logarithmic estimates with an effective cutoff expressed in integers. -/
namespace PascalWidth
open PascalCount Nat

def scale (n : ℕ) := n*(Nat.log 2 n+1)

private lemma radius {j t h n r : ℕ} (hj : 0 < j) (hh : 0 < h) (hhj : h ≤ j)
    (hn : n = 2*j+t) (hu : (j+t+h).descFactorial h ≤ j.descFactorial h * 2^r) :
    h*(t+h) ≤ n*r := by
  let C := j/(t+h)+1
  have hs : j < C*(t+h) := by
    rw [mul_comm]
    exact Nat.lt_mul_div_succ _ (by omega)
  have he : C*(t+h) ≤ n := by
    have := Nat.div_mul_le_self j (t+h)
    unfold C
    rw [add_mul, one_mul]
    omega
  have hw := short_block hj hhj hs.le hu
  exact (Nat.mul_le_mul_right (t+h) hw).trans (by
    rw [mul_right_comm]; exact Nat.mul_le_mul_right _ he)

theorem radii {n j d b c : ℕ} (hc : 0 < c) (hcb : c ≤ b) (hb : b < d)
    (h : Collision d b c (n,j)) :
    b*(n-2*j+b) ≤ scale n ∧ d*(n-2*j+d) ≤ scale n*b := by
  obtain ⟨⟨he,hu⟩,_⟩ := collision_controls hc hcb hb h
  have hd : d ≤ j := h.1
  have hj : 2*j ≤ n := h.2.1
  have hr := inner_ratio hj (hc.trans_le hcb) (hb.le.trans hd) he
  have hq := Nat.lt_pow_succ_log_self (by decide : 1 < 2) n
  rw [show n-j = j+(n-2*j) by omega] at hr hu
  unfold scale
  constructor
  · exact radius (by omega) (by omega) (by omega) (by omega) (hr.trans (Nat.mul_le_mul_left _ hq))
  · rw [mul_assoc n]
    refine radius (by omega) (by omega) hd (by omega) (hu.trans ?_)
    rw [pow_mul]
    exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hq.le _)

theorem balanced_radius {n j d b c : ℕ} (hc : 0 < c) (hcb : c ≤ b) (hd : b+c=d)
    (h : Collision d b c (n,j)) : (n-2*j+2*d)^2 ≤ 25*scale n := by
  have hi : d ≤ j := h.1
  have hn : 2*j ≤ n := h.2.1
  have hlog : 1 ≤ Nat.log 2 n := Nat.le_log_of_pow_le (by decide : 1 < 2) (by simp; omega)
  have hw := Nat.mul_le_mul_left n (show 2 ≤ Nat.log 2 n+1 by omega)
  have hs : n+2 ≤ scale n := by unfold scale; omega
  have ht := (PascalShort.balanced_central hd hc hcb h).trans hs
  have hsq : b^2 ≤ scale n := by
    rw [sq]
    exact (Nat.mul_le_mul_left _ (show b ≤ n-2*j+b by omega)).trans
      (radii hc hcb (by omega) h).1
  rcases le_total b (n-2*j) with hle|hle
  · refine (Nat.pow_le_pow_left (show n-2*j+2*d ≤ 5*(n-2*j) by omega) 2).trans ?_
    rw [mul_pow]; exact Nat.mul_le_mul_left _ ht
  · refine (Nat.pow_le_pow_left (show n-2*j+2*d ≤ 5*b by omega) 2).trans ?_
    rw [mul_pow]; exact Nat.mul_le_mul_left _ hsq

theorem odd_radius {n j d b c : ℕ} (hc : 0 < c) (hcb : c ≤ b)
    (ht : n-2*j=d-b-c) (hd : b+c<d) (h : Collision d b c (n,j)) :
    (n-2*j+2*d)^3 ≤ 54*(scale n)^2 := by
  obtain ⟨h₁,h₂⟩ := radii hc hcb (by omega) h
  have hbd : b*d ≤ 2*scale n := by
    calc
      _ ≤ b*(2*(n-2*j+b)) := Nat.mul_le_mul_left b (by omega)
      _ = 2*(b*(n-2*j+b)) := by ring
      _ ≤ _ := Nat.mul_le_mul_left _ h₁
  have hdd : d^2 ≤ scale n*b := by
    rw [sq]
    exact (Nat.mul_le_mul_left _ (show d ≤ n-2*j+d by omega)).trans h₂
  calc
    _ ≤ (3*d)^3 := Nat.pow_le_pow_left (by omega) _
    _ = 27*(d^2*d) := by ring
    _ ≤ 27*(scale n*b*d) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hdd)
    _ = (27*scale n)*(b*d) := by ring
    _ ≤ (27*scale n)*(2*scale n) := Nat.mul_le_mul_left _ hbd
    _ = _ := by ring

#print axioms balanced_radius
#print axioms odd_radius
end PascalWidth
