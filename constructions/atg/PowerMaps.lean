import PowerSlice
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Tactic.Ring

/-! One nonzero covector on the first output leg of any full-size rational
image of W_m^{⊗n} makes all second-leg coordinate slices singular.
The same covector works simultaneously for all second-leg letters. -/

namespace PowerSlice
set_option autoImplicit false
open Finset
open scoped Matrix

variable {n m : ℕ}

/-- Independent rational maps on the four legs of the grouped tensor power.
The output letters index the rows of the four matrices. -/
def output (A B C D : Matrix (Word n m) (Word n m) ℚ) (a b x y : Word n m) : ℚ :=
  ∑ i, ∑ j, ∑ k, ∑ l,
    A a i * B b j * C x k * D y l * power i j k l

private theorem reorder {Q : Type*} [Fintype Q] (f : Q → Q → Q → Q → ℚ) :
    (∑ i, ∑ j, ∑ k, ∑ l, f i j k l) = ∑ l, ∑ k, ∑ i, ∑ j, f i j k l := by
  calc
    _ = ∑ p : Q × Q, ∑ r : Q × Q, f p.1 p.2 r.2 r.1 := by
      simp_rw [Fintype.sum_prod_type]
      exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => sum_comm
    _ = _ := by
      rw [sum_comm]
      simp_rw [Fintype.sum_prod_type]

/-- The last two maps act on the remaining matrix by multiplication. -/
theorem output_eq_slice (A B C D : Matrix (Word n m) (Word n m) ℚ)
    (a b x y : Word n m) :
    output A B C D a b x y = (C * slice (A a) (B b) * Dᵀ) x y := by
  rw [output, reorder]
  simp only [Matrix.mul_apply, Matrix.transpose_apply, slice, Matrix.of_apply,
    Finset.sum_mul, Finset.mul_sum]
  apply sum_congr rfl
  intro l _
  apply sum_congr rfl
  intro k _
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  ring

/-- Contracting the first output leg by z pulls z back to the covector zA
on the first input leg. -/
theorem contraction (A B C D : Matrix (Word n m) (Word n m) ℚ)
    (z : Word n m → ℚ) (b : Word n m) :
    (Matrix.of fun x y => ∑ a, z a * output A B C D a b x y) =
      C * slice (z ᵥ* A) (B b) * Dᵀ := by
  have hc : slice (z ᵥ* A) (B b) = ∑ a, z a • slice (A a) (B b) :=
    (combine_left z A (B b)).symm
  rw [hc, Matrix.mul_sum, Matrix.sum_mul]
  ext x y
  rw [Matrix.of_apply, Matrix.sum_apply]
  apply sum_congr rfl
  intro a _
  rw [output_eq_slice, Matrix.mul_smul, Matrix.smul_mul, Matrix.smul_apply, smul_eq_mul]

/-- For invertible A use the preimage of the specified covector.
Otherwise take a nonzero vector in its left kernel. -/
private theorem preimage_or_kernel {Q : Type*} [Fintype Q] [DecidableEq Q]
    (A : Matrix Q Q ℚ) (v : Q → ℚ) (hv : v ≠ 0) :
    ∃ z : Q → ℚ, z ≠ 0 ∧ (z ᵥ* A = v ∨ z ᵥ* A = 0) := by
  by_cases hA : IsUnit A
  · obtain ⟨z, hz⟩ := Matrix.vecMul_surjective_iff_isUnit.mpr hA v
    refine ⟨z, ?_, Or.inl hz⟩
    intro h
    subst z
    exact hv (hz.symm.trans (Matrix.zero_vecMul A))
  · have hi : ¬ Function.Injective (fun w => w ᵥ* A) :=
      fun h => hA (Matrix.vecMul_injective_iff_isUnit.mp h)
    obtain ⟨u, w, he, hne⟩ := Function.not_injective_iff.mp hi
    refine ⟨u - w, sub_ne_zero.mpr hne, Or.inr ?_⟩
    rw [Matrix.sub_vecMul, he, sub_self]

/-- No invertibility assumptions on any of the four maps. -/
theorem common_singular (hn : 1 ≤ n) (hm : 3 ≤ m)
    (A B C D : Matrix (Word n m) (Word n m) ℚ) :
    ∃ z : Word n m → ℚ, z ≠ 0 ∧ ∀ b : Word n m,
      (Matrix.of fun x y => ∑ a, z a * output A B C D a b x y).det = 0 := by
  letI : NeZero m := ⟨by omega⟩
  have hnz : (atZero : Word n m → ℚ) ≠ 0 := by
    intro h
    have he := congrFun h 0
    simp [atZero] at he
  obtain ⟨z, hz, hA⟩ := preimage_or_kernel A atZero hnz
  refine ⟨z, hz, fun b => ?_⟩
  have hs : (slice (z ᵥ* A) (B b)).det = 0 := by
    rcases hA with h | h
    · rw [h]
      exact singular hn hm _
    · rw [h]
      exact Matrix.det_eq_zero_of_row_eq_zero 0 (fun _ => by simp [slice])
  rw [contraction, Matrix.det_mul, Matrix.det_mul, hs, mul_zero, zero_mul]

#print axioms output_eq_slice
#print axioms contraction
#print axioms common_singular
end PowerSlice
