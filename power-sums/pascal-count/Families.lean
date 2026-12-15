import Rows

/-! The three square families, including repetitions in the inner pair. -/
namespace PascalCount
open Finset

def defective (n : ℕ) := (sumset n).card < (n / 2 + 2).choose 2

theorem hit_defective {d b c n j : ℕ} (hc : 0 < c) (hcb : c ≤ b)
    (hb : b < d) (h : Collision d b c (n,j)) : defective n := by
  obtain ⟨hj,hn,he⟩ := h
  dsimp only at hj hn he
  unfold defective sumset
  rw [← pair_count]
  refine lt_of_le_of_ne card_image_le ?_
  intro hi
  have he' : value n (j-d,j) = value n (j-b,j-c) := he
  have hdiff := card_image_iff.mp hi
    (show (j-d,j) ∈ pairs (n/2) by rw [pair_mem]; omega)
    (show (j-b,j-c) ∈ pairs (n/2) by rw [pair_mem]; omega) he'
  have := (Prod.mk.inj hdiff).2
  omega

private lemma from_equation {n j d b c : ℕ} (hj : d ≤ j) (hn : 2*j ≤ n)
    (hb : b < d) (hc : c ≤ b) (he : equation d b c j (n-j+d : ℕ)) :
    Collision d b c (n,j) := by
  have hj' : j ≤ n := by omega
  rw [equation, falling_nat hj, falling_nat (show d ≤ n-j+d by omega),
    falling_nat (hb.le.trans hj),falling_nat (show d-b ≤ n-j+d by omega),
    falling_nat (hc.trans (hb.le.trans hj)),falling_nat (show d-c ≤ n-j+d by omega)] at he
  have he' : j.descFactorial d + (n-j+d).descFactorial d =
      j.descFactorial b * (n-j+d).descFactorial (d-b) +
      j.descFactorial c * (n-j+d).descFactorial (d-c) := by exact_mod_cast he
  have h₀ := clear_term hj hj' (Nat.zero_le d)
  simp only [Nat.sub_zero,Nat.descFactorial_zero,one_mul] at h₀
  refine ⟨hj,hn,?_⟩
  dsimp only
  apply Nat.eq_of_mul_eq_mul_right (Nat.mul_pos (Nat.factorial_pos j) (Nat.factorial_pos (n-j+d)))
  rw [add_mul, add_mul, clear_term hj hj' le_rfl, h₀, clear_term hj hj' hb.le,
    clear_term hj hj' (hc.trans hb.le), Nat.sub_self, Nat.descFactorial_zero, mul_one,
    ← mul_add,← mul_add,he']

private lemma family_equation {x y : ℕ} (h : ((y:ℚ)-x)^2=(x:ℚ)+y)
    {b c : ℕ} (hc : 0 < c) (hcb : c ≤ b) (hb : b ≤ 2) :
    equation (b+c) b c x y := by
  rcases (show (b=1 ∧ c=1) ∨ (b=2 ∧ c=1) ∨ (b=2 ∧ c=2) by omega)
    with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · norm_num [equation,falling,prod_range_succ]
    linear_combination h
  · norm_num [equation,falling,prod_range_succ]
    linear_combination ((x:ℚ)+y-2)*h
  · norm_num [equation,falling,prod_range_succ]
    linear_combination ((x:ℚ)+y-3)*((x:ℚ)+y-2)*h

theorem square_family {k d : ℕ} (hk : 4 ≤ k) (hd : 2 ≤ d) (hd' : d ≤ 4) :
    defective (k^2-d) := by
  obtain ⟨j,hj⟩ := Nat.even_mul_succ_self (k-1)
  rw [Nat.sub_add_cancel (show 1 ≤ k by omega), Nat.sub_mul,one_mul] at hj
  have he : k^2 = 2*j+k := by
    have h : k ≤ k*k := by nlinarith
    rw [sq]; omega
  have hj' : d ≤ j := by nlinarith
  have hn : 2*j ≤ k^2-d := by omega
  have hx : k^2-d-j+d = j+k := by omega
  have hpow : (((k^2-d-j+d:ℕ):ℚ)-j)^2 = (j:ℚ)+((k^2-d-j+d:ℕ):ℚ) := by
    rw [hx]
    push_cast
    have hk' : (k:ℚ)^2=2*j+k := by exact_mod_cast he
    rw [add_sub_cancel_left,hk']
    ring
  obtain ⟨b,c,hc,hcb,hb,hbc⟩ :
      ∃ b c : ℕ, 0 < c ∧ c ≤ b ∧ b ≤ 2 ∧ b+c=d := by
    interval_cases d
    · exact ⟨1,1,by decide⟩
    · exact ⟨2,1,by decide⟩
    · exact ⟨2,2,by decide⟩
  have hpoly := family_equation hpow hc hcb hb
  rw [hbc] at hpoly
  exact hit_defective hc hcb (by omega : b < d)
    (from_equation hj' hn (by omega) hcb hpoly)

#print axioms square_family
end PascalCount
