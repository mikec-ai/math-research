import Blocks

/-! Uniform estimates on the unit square by finite products. -/
namespace PascalCount
noncomputable section
open Finset

def derivX (d b c : ℕ) (r : ℝ) := combine d b c (tilt d r)
def derivQ (d b c : ℕ) (r : ℝ) := combine d b c (shift d r)

structure Inside (d : ℕ) (x q : ℝ) : Prop where
  nonneg : 0 ≤ q
  left : d*q ≤ x
  right : x + d*q ≤ 1

lemma Inside.xlo {d : ℕ} {x q : ℝ} (H : Inside d x q) : 0 ≤ x :=
  (mul_nonneg (Nat.cast_nonneg _) H.nonneg).trans H.left

lemma Inside.xhi {d : ℕ} {x q : ℝ} (H : Inside d x q) : x ≤ 1 :=
  le_trans (le_add_of_nonneg_right (mul_nonneg (Nat.cast_nonneg _) H.nonneg)) H.right

lemma block_error {d h : ℕ} {x q r R : ℝ} (hh : h ≤ d) (H : Inside d x q)
    (hr : 0 ≤ r) (hr' : r ≤ 1) (hR : |x-r| + d*q ≤ R) :
    |block d x q h - r^h| ≤ d*R ∧
    |block d x q h - r^h - (tilt d r h*(x-r) - shift d r h*q)| ≤ (d*R)^2/2 := by
  have hq := H.nonneg
  have hZ : 0 ≤ R := le_trans (by positivity) hR
  have hp : ∀ i ∈ range d, |term h x q i| ≤ 1 ∧ |base h r i| ≤ 1 ∧
      |term h x q i - base h r i| ≤ R := by
    intro i hi
    obtain ⟨ho,ho',hi'⟩ := offset_bounds hi h
    have hl := mul_nonneg ho hq
    have hu := mul_le_mul_of_nonneg_right (ho'.trans hi') hq
    have hx := H.xhi
    have h₁ := le_abs_self (x-r)
    have h₂ := neg_le_abs (x-r)
    have hd := H.left
    simp only [term,base]
    split <;> constructor
    all_goals first | exact abs_le.mpr ⟨by linarith,by linarith⟩ |
      exact ⟨abs_le.mpr ⟨by linarith,by linarith⟩,abs_le.mpr ⟨by linarith,by linarith⟩⟩
  have hh' := (product_bounds_sharp _ _ _ hZ hp).2
  rw [linear_block,base_prod hh,card_range] at hh'
  exact hh'

private lemma abs_four {a b c d t : ℝ}
    (ha : |a| ≤ t) (hb : |b| ≤ t) (hc : |c| ≤ t) (hd : |d| ≤ t) :
    |a+b-c-d| ≤ 4*t := by
  have h₁ := abs_le.mp ha
  have h₂ := abs_le.mp hb
  have h₃ := abs_le.mp hc
  have h₄ := abs_le.mp hd
  exact abs_le.mpr ⟨by linarith,by linarith⟩

theorem expansion {d b c : ℕ} {x q r R : ℝ} (hb : b ≤ d) (hc : c ≤ d)
    (H : Inside d x q) (hr : 0 ≤ r) (hr' : r ≤ 1) (hR : |x-r| + d*q ≤ R) :
    |G d b c x q - leading d b c r| ≤ 4*d*R ∧
    |G d b c x q - leading d b c r -
      (derivX d b c r*(x-r) - derivQ d b c r*q)| ≤ 2*(d*R)^2 := by
  have hp := fun {h : ℕ} (hh : h ≤ d) => block_error hh H hr hr' hR
  obtain ⟨h₁,k₁⟩ := hp le_rfl
  obtain ⟨h₂,k₂⟩ := hp (Nat.zero_le d)
  obtain ⟨h₃,k₃⟩ := hp hb
  obtain ⟨h₄,k₄⟩ := hp hc
  rw [pow_zero] at h₂ k₂
  unfold G leading derivX derivQ combine
  constructor
  · convert abs_four h₁ h₂ h₃ h₄ using 1 <;> first | ring1 | (congr 1; ring)
  · convert abs_four k₁ k₂ k₃ k₄ using 1 <;> first | ring1 | (congr 1; ring)

/-- In the asymmetric regime the exact equation forces a macroscopic gap.
This is an expansion at x=1, independent of the choice of the limiting root. -/
theorem away {d b c : ℕ} {x q : ℝ} (ha : b+c < d) (H : Inside d x q)
    (hx : x < 1) (he : G d b c x q = 0) : 1 ≤ 8*(d:ℝ)^2*(1-x) := by
  have hb : b ≤ d := by omega
  have hc : c ≤ d := by omega
  have hR : |x-1|+(d:ℝ)*q ≤ 2*(1-x) := by
    rw [abs_of_nonpos (by linarith)]
    linarith [H.right]
  have hs := (expansion hb hc H zero_le_one le_rfl hR).2
  have hL : 1 ≤ derivX d b c 1 := by
    simp only [derivX, combine, tilt_one le_rfl, tilt_one (Nat.zero_le d),
      tilt_one hb, tilt_one hc, Nat.cast_zero]
    have : (b:ℝ)+c+1 ≤ d := by exact_mod_cast ha
    linarith
  have hQ : 0 ≤ derivQ d b c 1*q := mul_nonneg (shift_one _ _ _) H.nonneg
  have hg : leading d b c 1 = 0 := by simp [leading]
  rw [he,hg] at hs
  have hh := (abs_le.mp hs).2
  have hmul := mul_le_mul_of_nonneg_right hL (sub_nonneg.mpr hx.le)
  apply le_of_mul_le_mul_right _ (sub_pos.mpr hx)
  linarith

#print axioms away
end
end PascalCount
