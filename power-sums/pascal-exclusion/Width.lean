import Magnitudes

/-! A fully effective estimate for the width of every collision. -/
namespace PascalWidth
open PascalCount Nat

private lemma power_budget (r : ℕ) (hr : 16 ≤ r) : 13*(r+1)^3 < 2^r := by
  induction r, hr using Nat.le_induction with
  | base => decide
  | succ i hi ih =>
    rw [pow_succ]
    have hm : (i+1+1)^3 ≤ (i+1)^3*2 := by
      obtain ⟨a,ha⟩ := Nat.exists_eq_add_of_le hi
      rw [ha]
      nlinarith only [Nat.zero_le a,Nat.zero_le (a^2),Nat.zero_le (a^3)]
    exact (Nat.mul_le_mul_left 13 hm).trans_lt (by rw [← mul_assoc]; omega)

private lemma third {n j b : ℕ} (hj : 2*j ≤ n) (hj' : 0 < j) (hb : 0 < b)
    (he : n.choose j < n.choose (j-b) + n.choose (j-1)) :
    n+1 < 3*j := by
  have hle : n.choose (j-b) ≤ n.choose (j-1) := by
    cases (show j-b ≤ j-1 by omega).eq_or_lt with
    | inl h => rw [h]
    | inr h => exact (strict_half n h (by omega)).le
  have heq := choose_succ_right_eq n (j-1)
  rw [Nat.sub_add_cancel hj'] at heq
  have hh := Nat.mul_lt_mul_of_pos_right (show n.choose j < 2*n.choose (j-1) by omega) hj'
  rw [heq,mul_comm 2,mul_assoc] at hh
  have := Nat.lt_of_mul_lt_mul_left hh
  omega

private lemma bound {n j t d b q : ℕ} (he : n = 2*j+t) (hj : n+1 < 3*j)
    (hq : 17 ≤ q) (hn : 13*q^3 < n)
    (inner : ∀ C, j ≤ C*(t+b) → b ≤ C*q)
    (outer : ∀ C, j ≤ C*(t+d) → d ≤ C*(q*b)) :
    t+2*d+4*b < 2*j := by
  have hq2 : 17*q^2 ≤ q^3 := by
    rw [show q^3=q*q^2 by ring]
    exact Nat.mul_le_mul_right _ hq
  have hq1 : 17*q ≤ q^2 := by rw [sq]; exact Nat.mul_le_mul_right _ hq
  by_contra! hw
  by_cases ht : j ≤ 5*t
  · have hb := inner 5 (by omega)
    have hd := outer 5 (by omega)
    have h := Nat.mul_le_mul_left q hb
    rw [show q*(5*q)=5*q^2 by ring] at h
    omega
  have hb : 4*b < j := by
    by_contra! hh
    have := inner 4 (by omega)
    omega
  have hd := outer 2 (by omega)
  let C := 12*q/5
  have hc : 20*(q+1) ≤ 9*C := by unfold C; omega
  have hc' : 5*C ≤ 12*q := by unfold C; omega
  have hcb := Nat.mul_le_mul_right b hc
  rw [show 20*(q+1)*b=20*(q*b)+20*b by ring,show 9*C*b=9*(C*b) by ring] at hcb
  have hsmall : j ≤ C*b := by omega
  have hi := inner C (by rw [mul_add]; omega)
  have hl := hsmall.trans (Nat.mul_le_mul_left C hi)
  have hf : 25*j ≤ 144*q^3 := by
    calc
      _ ≤ 25*(C*(C*q)) := Nat.mul_le_mul_left _ hl
      _ = (5*C)^2*q := by ring
      _ ≤ (12*q)^2*q := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hc' _)
      _ = _ := by ring
  omega

theorem effective_width {n j d b c : ℕ} (hn : 65536 ≤ n)
    (hc : 0 < c) (hcb : c ≤ b) (hb : b < d) (h : Collision d b c (n,j)) :
    n-2*j+2*d+4*b < 2*j := by
  have hd : d ≤ j := h.1
  have hj : 2*j ≤ n := h.2.1
  obtain ⟨⟨he,hu⟩,_⟩ := collision_controls hc hcb hb h
  have hr := inner_ratio hj (hc.trans_le hcb) (hb.le.trans hd) he
  have h3 := third hj (by omega) (hc.trans_le hcb) he
  let q := Nat.log 2 n + 1
  have hq : 16 ≤ Nat.log 2 n := Nat.le_log_of_pow_le (by decide : 1 < 2) hn
  have heq : n-j = j+(n-2*j) := by omega
  rw [heq] at hr hu
  have hh : n < 2^q := Nat.lt_pow_succ_log_self (by decide : 1 < 2) n
  apply bound (by omega : n = 2*j+(n-2*j)) h3 (show 17 ≤ q by unfold q; omega)
    ((power_budget _ hq).trans_le (Nat.pow_log_le_self 2 (by omega)))
  · intro C hC
    exact short_block (by omega) (hb.le.trans hd) hC (hr.trans (Nat.mul_le_mul_left _ hh))
  · intro C hC
    refine short_block (by omega) hd hC (hu.trans ?_)
    rw [pow_mul]
    exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hh.le _)

#print axioms effective_width
end PascalWidth
