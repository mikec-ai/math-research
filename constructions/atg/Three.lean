import Saturation
import Walsh
import CZFour
import Six

/-! Three copies in the original sign convention, arbitrary output dimensions.
The source and all four local maps appear in the definition of Extracts. -/

namespace CZ
open Matrix
open scoped Matrix
set_option autoImplicit false

def H8 : Matrix (Fin 8) (Fin 8) ℚ := of fun x y => (sign3 x y : ℚ)

def Extracts (r s : ℕ) : Prop :=
  ∃ (A B : Matrix (Fin r) (Fin 8) ℚ) (C D : Matrix (Fin s) (Fin 8) ℚ),
    ∀ a b c d,
      (∑ x, ∑ x', ∑ y, ∑ y', (A a x * B b x') * (C c y * D d y') * source x x' y y') =
        if a = b ∧ c = d then 1 else 0

private theorem compress {r s : ℕ} (h : Extracts r s) :
    ∃ (A B : Matrix (Fin r) (Fin 8) ℚ) (C D : Matrix (Fin s) (Fin 8) ℚ),
      Sends H8 A B C D := by
  obtain ⟨A,B,C,D,h⟩ := h
  refine ⟨A,B,C,D,?_⟩
  unfold Sends
  ext ⟨a,b⟩ ⟨c,d⟩
  change (_ : ℚ) = _
  have hh := h a b c d
  simp [source, mul_ite, Finset.sum_ite_irrel] at hh
  simp only [Matrix.mul_apply, Finset.sum_mul, pairMap, Matrix.of_apply,
    H8, transpose_apply, vecMulVec_apply, wire]
  rw [Finset.sum_comm]
  refine Eq.trans (b := if a = b ∧ c = d then 1 else 0) ?_ ?_
  · rw [← hh]
    exact Finset.sum_congr rfl (fun x _ => Finset.sum_congr rfl (fun y _ => by ring))
  · by_cases hab : a = b <;> by_cases hcd : c = d <;> simp [hab, hcd]

private theorem sign_entry : ∀ x y, H8 x y = 1 ∨ H8 x y = -1 := by
  have ht : ∀ x y, sign3 x y = 1 ∨ sign3 x y = -1 := by decide
  intro x y
  rcases ht x y with e | e <;> simp [H8, e]

theorem symmetric : H8ᵀ = H8 := by
  have ht : ∀ x y, sign3 y x = sign3 x y := by decide
  ext x y
  exact congrArg (fun n : ℤ => (n : ℚ)) (ht x y)

private theorem orthogonal (x y : Fin 8) :
    ∑ z, H8 x z * H8 y z = if x = y then 8 else 0 := by
  have ht : ∀ x y, ∑ z, sign3 x z * sign3 y z = if x = y then 8 else 0 := by
    decide
  simp only [H8, of_apply, ← Int.cast_mul, ← Int.cast_sum, ht, apply_ite]
  simp

private theorem inverse : ((8 : ℚ)⁻¹ • H8) * H8 = 1 := by
  rw [smul_mul_assoc]
  ext x y
  rw [smul_apply, smul_eq_mul]
  have he (z : Fin 8) : H8 z y = H8 y z := congrFun (congrFun symmetric y) z
  rw [Matrix.mul_apply]
  simp_rw [he, orthogonal, one_apply]
  split <;> norm_num

theorem no_four_five : ¬ Extracts 4 5 := by
  intro h
  obtain ⟨A,B,C,D,hh⟩ := compress h
  obtain ⟨p,q,hd,he,hp⟩ := reduction H8 _ inverse A B C D hh (by simp)
  have hr (x y : Fin 8) (hxy : x ≠ y) : ∑ z, H8 x z * H8 y z = 0 := by
    rw [orthogonal, if_neg hxy]
  have hc (x y : Fin 8) (hxy : x ≠ y) : ∑ z, H8 z x * H8 z y = 0 := by
    change ∑ z, H8ᵀ x z * H8ᵀ y z = 0
    rw [symmetric]
    exact hr x y hxy
  exact walsh_no H8 p q sign_entry hr hc hd he hp

theorem yes_four_four : Extracts 4 4 :=
  ⟨of (letter row), of (scaled row 2), of (letter col), of (scaled col 3), four⟩

#print axioms no_four_five
#print axioms yes_four_four

private theorem swap {r s : ℕ} (h : Extracts r s) : Extracts s r := by
  obtain ⟨A,B,C,D,h⟩ := h
  refine ⟨C,D,A,B,?_⟩
  intro c d a b
  have hh := h a b c d
  simp [source, mul_ite, Finset.sum_ite_irrel] at hh ⊢
  simp only [and_comm] at hh ⊢
  rw [Finset.sum_comm, ← hh]
  apply Finset.sum_congr rfl
  intro x _
  apply Finset.sum_congr rfl
  intro y _
  have he : (sign3 y x : ℚ) = sign3 x y := congrFun (congrFun symmetric x) y
  rw [he, mul_comm (C c y * D d y)]

private theorem arithmetic {r s : ℕ} (hr : 0 < r) (hle : r ≤ s) (hs : r + s ≤ 9)
    (h36 : r = 3 → s ≠ 6) (h45 : r = 4 → s ≠ 5) :
    r * s ≤ 16 ∧ (r * s = 16 → r = 4 ∧ s = 4) := by
  have hc : r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 := by omega
  rcases hc with rfl | rfl | rfl | rfl <;> simp at h36 h45 <;> omega

theorem no_three_six : ¬ Extracts 3 6 := by
  intro h
  obtain ⟨A,B,C,D,hh⟩ := compress h
  obtain ⟨p,q,hd,he,hp⟩ := reduction H8 _ inverse A B C D hh (by simp)
  exact six_no p q hd he hp

theorem optimal {r s : ℕ}
    (hr : 0 < r) (hs : 0 < s) (h : Extracts r s) :
    r * s ≤ 16 ∧ (r * s = 16 → r = 4 ∧ s = 4) := by
  letI : NeZero r := ⟨hr.ne'⟩
  letI : NeZero s := ⟨hs.ne'⟩
  obtain ⟨A,B,C,D,hh⟩ := compress h
  have hb := bound _ _ inverse A B C D hh
  simp only [Fintype.card_fin] at hb
  rcases le_total r s with hle | hle
  · apply arithmetic hr hle hb
    · rintro rfl rfl
      exact no_three_six h
    · rintro rfl rfl
      exact no_four_five h
  · rw [Nat.mul_comm, and_comm (a := r = 4)]
    apply arithmetic hs hle (by omega)
    · rintro rfl rfl
      exact no_three_six (swap h)
    · rintro rfl rfl
      exact no_four_five (swap h)

theorem maximum_product :
    Extracts 4 4 ∧ ∀ r s : ℕ, 0 < r → 0 < s → Extracts r s →
      r * s ≤ 16 ∧ (r * s = 16 → r = 4 ∧ s = 4) :=
  ⟨yes_four_four, fun _ _ => optimal⟩

#print axioms no_three_six
#print axioms maximum_product

end CZ
