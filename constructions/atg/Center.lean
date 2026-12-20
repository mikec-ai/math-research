import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! The fixed-product step preceding (49) of Everglaise, §10.
Does not supply the successful tuples, size estimates or frequency bounds. -/
namespace FixedProduct
set_option autoImplicit false

theorem same_center {Q j a b m n H M : ℤ}
    (hm : 0 < m) (hn : 0 < n) (hm' : m ≤ M) (hn' : n ≤ M)
    (ha : -H ≤ a ∧ a ≤ H) (hb : -H ≤ b ∧ b ≤ H)
    (hQ : 2 * H * M < Q) (xa : Q ∣ a - m*j) (xb : Q ∣ b - n*j) :
    (a : ℚ) / m = (b : ℚ) / n := by
  have hd : Q ∣ a*n - b*m := by
    rw [show a*n-b*m = (a-m*j)*n - (b-n*j)*m by ring]
    obtain ⟨u,hu⟩ := xa
    obtain ⟨v,hv⟩ := xb
    refine ⟨u*n - v*m, ?_⟩
    rw [hu,hv]
    ring
  obtain ⟨k,hk⟩ := hd
  have hH : 0 ≤ H := by omega
  have hM : 0 ≤ M := by omega
  have pos : 0 < Q := lt_of_le_of_lt (mul_nonneg (mul_nonneg (by decide) hH) hM) hQ
  have upper : a*n - b*m < Q := by
    nlinarith [ha.2, hb.1, mul_le_mul_of_nonneg_right ha.2 hn.le,
      mul_le_mul_of_nonneg_right hb.1 hm.le]
  have lower : -Q < a*n - b*m := by
    nlinarith [ha.1, hb.2, mul_le_mul_of_nonneg_right ha.1 hn.le,
      mul_le_mul_of_nonneg_right hb.2 hm.le]
  have hz : k = 0 := by
    by_cases h : k = 0
    · exact h
    rcases (show k ≤ -1 ∨ 1 ≤ k by omega) with h'|h'
    · nlinarith [mul_le_mul_of_nonneg_left h' pos.le]
    · nlinarith [mul_le_mul_of_nonneg_left h' pos.le]
  rw [hz, mul_zero, sub_eq_zero] at hk
  apply (div_eq_div_iff (by exact_mod_cast hm.ne') (by exact_mod_cast hn.ne')).mpr
  exact_mod_cast hk

#print axioms same_center
end FixedProduct
