import Crossed
import Closure

/-! A binary lift at every tensor power. Complement each of the two
column words. The row words and the order of the copies are unchanged. -/

namespace Detector
open Matrix PowerSlice
open scoped Kronecker
set_option autoImplicit false

private def bit : Fin 2 → Fin 2 := Equiv.swap 0 1

private def cell (a b c d : Fin 2) : ℤ :=
  (if a = b ∧ bit c = bit d then 1 else 0) +
  (if a = bit d ∧ bit c = b then 1 else 0)

private theorem cell_mod : ∀ a b c d : Fin 2,
    Int.castRingHom (ZMod 2) (cell a b c d) =
      if a = c ∧ b = d then (1 : ZMod 2) else 0 := by decide

private theorem cell_rat (a b c d : Fin 2) :
    Int.castRingHom ℚ (cell a b c d) = W a (bit c) b (bit d) := by
  simp only [cell, W, map_add, apply_ite (Int.castRingHom ℚ), map_zero, map_one]

def binaryWitness (n : ℕ) : Crossing (Word n 2) ℤ :=
  Matrix.of fun ab cd => ∏ i, cell (ab.1 i) (ab.2 i) (cd.1 i) (cd.2 i)

theorem binary_mod (n : ℕ) :
    (binaryWitness n).map (Int.castRingHom (ZMod 2)) = 1 := by
  ext ⟨a,b⟩ ⟨c,d⟩
  simp only [binaryWitness, Matrix.map_apply, of_apply, map_prod, cell_mod,
    Fintype.prod_ite_zero, Finset.prod_const_one, forall_and, ← funext_iff,
    Matrix.one_apply, Prod.mk.injEq]

private def flipWord {n : ℕ} (a : Word n 2) : Word n 2 := fun i => bit (a i)

private theorem flip_twice {n : ℕ} (a : Word n 2) : flipWord (flipWord a) = a := by
  funext i
  exact Equiv.swap_apply_self 0 1 (a i)

private def flipMatrix (n : ℕ) : Matrix (Word n 2) (Word n 2) ℚ :=
  Matrix.of fun a c => if a = flipWord c then 1 else 0

private theorem flip_unit (n : ℕ) : IsUnit (flipMatrix n) := by
  have hh : flipMatrix n * flipMatrix n = 1 := by
    ext a c
    rw [Matrix.mul_apply, Finset.sum_eq_single_of_mem (flipWord c) (Finset.mem_univ _)]
    · simp only [flipMatrix, of_apply, flip_twice, if_true, mul_one, Matrix.one_apply]
    · intro x _ hx
      simp only [flipMatrix, of_apply, if_neg hx, mul_zero]
  exact ⟨⟨flipMatrix n, flipMatrix n, hh, hh⟩, rfl⟩

private theorem flip_both {n : ℕ} (K : Crossing (Word n 2) ℚ)
    (a b c d : Word n 2) :
    act 1 1 (flipMatrix n) (flipMatrix n) K (a,b) (c,d) =
      K (a,b) (flipWord c,flipWord d) := by
  rw [act, one_kronecker_one, Matrix.one_mul, Matrix.mul_apply,
    Finset.sum_eq_single_of_mem (flipWord c,flipWord d) (Finset.mem_univ _)]
  · simp only [kronecker_apply, flipMatrix, of_apply, if_true, mul_one]
  · rintro ⟨x,y⟩ _ hxy
    rw [kronecker_apply]
    by_cases hx : x = flipWord c
    · have hy : y ≠ flipWord d := fun h => hxy (Prod.ext hx h)
      simp only [flipMatrix, of_apply, if_neg hy, mul_zero]
    · simp only [flipMatrix, of_apply, if_neg hx, zero_mul, mul_zero]

theorem binary_orbit (n : ℕ) :
    orbit (pairing n 2) ((binaryWitness n).map (Int.castRingHom ℚ)) := by
  refine ⟨1, 1, flipMatrix n, flipMatrix n, isUnit_one, isUnit_one, flip_unit n,
    flip_unit n, ?_⟩
  ext ⟨a,b⟩ ⟨c,d⟩
  rw [flip_both]
  simp only [pairing, of_apply, power, flipWord, binaryWitness, Matrix.map_apply,
    map_prod, cell_rat]

/-- Both column permutations are invertible and the resulting integral
crossing reduces to the identity. This includes the empty tensor power. -/
theorem binary_lift (n : ℕ) :
    ∃ U : Crossing (PowerSlice.Word n 2) ℤ,
      U.map (Int.castRingHom (ZMod 2)) = 1 ∧
      orbit (pairing n 2) (U.map (Int.castRingHom ℚ)) :=
  ⟨binaryWitness n, binary_mod n, binary_orbit n⟩

#print axioms binary_mod
#print axioms binary_orbit
#print axioms binary_lift

end Detector
