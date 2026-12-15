import Growth

/-! In polynomial ranges the centers are much farther out than their separation.
All estimates use integer arithmetic. -/
namespace PascalCount
open Nat

private lemma compare_blocks {j h : ℕ} (hh : h ≤ j) (u : ℕ) :
    j.descFactorial h * (j+u)^h ≤ (j+u).descFactorial h * j^h := by
  induction h with
  | zero => simp
  | succ i ih =>
    have h₁ : (j-i)*(j+u) ≤ (j+u-i)*j := by
      rw [show j+u-i=j-i+u by omega,mul_add,add_mul]
      exact Nat.add_le_add_left (by rw [mul_comm u]; exact Nat.mul_le_mul_right _ (Nat.sub_le _ _)) _
    rw [descFactorial_succ, descFactorial_succ, pow_succ, pow_succ,
      show (j-i)*j.descFactorial i*((j+u)^i*(j+u)) =
        ((j-i)*(j+u)) * (j.descFactorial i*(j+u)^i) by ring,
      show (j+u-i)*(j+u).descFactorial i*(j^i*j) =
        ((j+u-i)*j) * ((j+u).descFactorial i*j^i) by ring]
    exact Nat.mul_le_mul h₁ (ih (by omega))

private lemma doubling {j u C : ℕ} (hj : 0 < j) (hC : j ≤ C*u) :
    2*j^C ≤ (j+u)^C := by
  have bern (k : ℕ) : (j+k*u)*j^k ≤ j*(j+u)^k := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ,pow_succ]
      calc
        _ ≤ (j+k*u)*j^k*(j+u) := by
          rw [Nat.succ_mul]
          nlinarith only [Nat.zero_le (k*u^2*j^k)]
        _ ≤ _ := by rw [← mul_assoc j]; exact Nat.mul_le_mul_right _ ih
  apply Nat.le_of_mul_le_mul_left _ hj
  rw [← mul_assoc,show j*2 = j+j by omega]
  exact (Nat.mul_le_mul_right _ (Nat.add_le_add_left hC _)).trans (bern C)

private lemma short_block {j t h C r : ℕ} (hj : 0 < j) (hh : h ≤ j)
    (hC : j ≤ C*(t+h))
    (hu : (j+t+h).descFactorial h ≤ j.descFactorial h * 2^r) :
    h ≤ C*r := by
  have hp : 0 < j.descFactorial h :=
    Nat.pos_of_ne_zero (mt descFactorial_eq_zero_iff_lt.mp (not_lt_of_ge hh))
  have hi : (j+(t+h))^h ≤ 2^r*j^h := by
    apply Nat.le_of_mul_le_mul_left _ hp
    refine (compare_blocks hh _).trans ?_
    rw [← mul_assoc,← add_assoc]
    exact Nat.mul_le_mul_right _ hu
  by_contra! hgt
  have lo : 2^r*j^(C*r) ≤ (j+(t+h))^(C*r) := by
    rw [pow_mul,pow_mul,← mul_pow]
    exact Nat.pow_le_pow_left (doubling hj hC) _
  let a := h-C*r
  have ha : a ≠ 0 := by unfold a; omega
  have hs : j^a < (j+(t+h))^a := Nat.pow_lt_pow_left (by omega) ha
  have hs' := Nat.mul_lt_mul_of_pos_left hs (show 0 < 2^r*j^(C*r) by positivity)
  apply (not_lt_of_ge hi)
  calc
    _ = 2^r*j^(C*r)*j^a := by rw [mul_assoc,← pow_add,show C*r+a=h by unfold a; omega]
    _ < _ := hs'
    _ ≤ _ := by
      refine (Nat.mul_le_mul_right _ lo).trans_eq ?_
      rw [← pow_add,show C*r+a=h by unfold a; omega]

private lemma inner_ratio {n j b : ℕ} (hj : 2*j ≤ n) (hb : 0 < b) (h : b ≤ j)
    (he : n.choose j < n.choose (j-b) + n.choose (j-1)) :
    (n-j+b).descFactorial b ≤ j.descFactorial b * (n+1) := by
  have hr : n.choose j ≤ (n+1)*n.choose (j-b) := by
    have heq := choose_succ_right_eq n (j-1)
    rw [Nat.sub_add_cancel (by omega : 1 ≤ j)] at heq
    have hlt := Nat.mul_lt_mul_of_pos_right he (show 0 < n-(j-1) by omega)
    rw [add_mul,← heq] at hlt
    have hle : n.choose j * (j+1) ≤ n.choose j * (n-(j-1)) :=
      Nat.mul_le_mul_left _ (by omega)
    have := Nat.mul_le_mul_left (n.choose (j-b)) (show n-(j-1) ≤ n+1 by omega)
    rw [mul_add,mul_one] at hle
    rw [mul_comm (n+1)]
    omega
  have h₁ := clear_term h (show j ≤ n by omega) (Nat.zero_le b)
  have h₂ := clear_term h (show j ≤ n by omega) le_rfl
  simp only [Nat.sub_zero, descFactorial_zero, one_mul, Nat.sub_self, mul_one] at h₁ h₂
  apply Nat.le_of_mul_le_mul_left _ (factorial_pos n)
  rw [← h₁, ← mul_assoc (factorial n), ← h₂, mul_comm _ (n+1),← mul_assoc (n+1)]
  exact Nat.mul_le_mul_right _ hr

theorem wide_centers {n j d C q : ℕ} (h : eligible n j d) (hq : n < 2^q)
    (hd : (C*q)^3 < d) : C*(n-2*j+d) ≤ j := by
  obtain ⟨hpos,hj,hn,b,hb,hbd,he,hu⟩ := h
  let t := n-2*j
  have eq : n-j = j+t := by unfold t; omega
  have hr := inner_ratio hn hb (hbd.le.trans hj) he
  rw [eq] at hu hr
  by_contra! hsmall
  have h₁ : d ≤ C*(q*b) := by
    refine short_block (by omega) hj (show j ≤ C*(t+d) from hsmall.le) (hu.trans ?_)
    rw [pow_mul]
    exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hq.le _)
  rw [← mul_assoc] at h₁
  have hlarge : 0 < C*q := Nat.pos_of_mul_pos_left
    (show 0 < b*(C*q) by rw [mul_comm]; omega)
  have ht := Nat.mul_le_mul_right t (show 1 ≤ C*q from hlarge)
  have h₂ : j ≤ C*(C*q)*(t+b) := by
    rw [mul_assoc,mul_add (C*q)]
    exact hsmall.le.trans (Nat.mul_le_mul_left _ (Nat.add_le_add (by simpa only [one_mul] using ht) h₁))
  have h₃ : b ≤ C*(C*q)*q :=
    short_block (by omega) (hbd.le.trans hj) h₂ (hr.trans (Nat.mul_le_mul_left _ hq))
  have hf := h₁.trans (Nat.mul_le_mul_left (C*q) h₃)
  rw [show C*q*(C*(C*q)*q) = (C*q)^3 by ring] at hf
  omega

lemma log_control (i : ℕ) (hi : 32 ≤ i) : (i+1)^4 ≤ 2^i := by
  induction i, hi using Nat.le_induction with
  | base => decide
  | succ i hi ih =>
    rw [pow_succ]
    have ht : (i+1+1)^4 ≤ 2*(i+1)^4 := by
      obtain ⟨a,ha⟩ := Nat.exists_eq_add_of_le hi
      rw [ha]
      nlinarith only [Nat.zero_le a,Nat.zero_le (a^2),Nat.zero_le (a^3),Nat.zero_le (a^4)]
    exact ht.trans (by rw [mul_comm]; exact Nat.mul_le_mul_right _ ih)

theorem polynomial_centers (C w : ℕ) (hw : 0 < w) :
    ∃ d₀ : ℕ, ∀ n j d : ℕ, d₀ ≤ d → n ≤ d^w → eligible n j d →
    C*(n-2*j+d) ≤ j := by
  refine ⟨2^(max 32 ((C*w)^3)),?_⟩
  intro n j d hd hn h
  have hlog := Nat.le_log_of_pow_le (by decide : 1 < 2) hd
  let L := Nat.log 2 d + 1
  have hl : 0 < L := Nat.succ_pos _
  have hb : n < 2^(w*L) := by
    rw [mul_comm w,pow_mul]
    exact hn.trans_lt (Nat.pow_lt_pow_left (Nat.lt_pow_succ_log_self (by decide : 1 < 2) d) hw.ne')
  apply wide_centers h hb
  calc
    _ = (C*w)^3 * L^3 := by ring
    _ < L * L^3 := Nat.mul_lt_mul_of_pos_right
      (Nat.lt_succ_of_le ((le_max_right _ _).trans hlog)) (by positivity)
    _ = L^4 := by ring
    _ ≤ 2^(Nat.log 2 d) := log_control _ ((le_max_left _ _).trans hlog)
    _ ≤ d := Nat.pow_log_le_self 2 h.1.ne'

#print axioms polynomial_centers
end PascalCount
