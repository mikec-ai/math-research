import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Algebra.BigOperators.Ring.Finset

/-! Slices of arbitrary positive tensor powers of the two edge pairings.
Each covector may depend on an entire word. No factorization over the n
copies is assumed. -/

namespace PowerSlice
set_option autoImplicit false
open Finset

abbrev Word (n m : ℕ) := Fin n → Fin m

variable {n m : ℕ}

/-- Eto's two edge pairings on one copy, in leg order a, a', b, b'.
When both pairings hold they both contribute. -/
def W (i j k l : Fin m) : ℚ :=
  (if i = k ∧ j = l then 1 else 0) + (if i = l ∧ j = k then 1 else 0)

/-- Group corresponding legs in n copies. -/
def power (a b x y : Word n m) : ℚ :=
  ∏ i, W (a i) (b i) (x i) (y i)

/-- Contract the first two legs against arbitrary rational covectors. -/
def slice (f g : Word n m → ℚ) : Matrix (Word n m) (Word n m) ℚ :=
  Matrix.of fun x y => ∑ a, ∑ b, f a * g b * power a b x y

variable [NeZero m]

/-- The basis covector at the all-zero word. -/
def atZero (a : Word n m) : ℚ := if a = 0 then 1 else 0

theorem vanishes (g : Word n m → ℚ) (x y : Word n m)
    (h : ∃ i, x i ≠ 0 ∧ y i ≠ 0) : slice atZero g x y = 0 := by
  obtain ⟨i, hx, hy⟩ := h
  unfold slice
  rw [Matrix.of_apply]
  apply sum_eq_zero
  intro a _
  by_cases ha : a = 0
  · subst a
    apply sum_eq_zero
    intro b _
    have hzero : power 0 b x y = 0 := by
      apply prod_eq_zero (mem_univ i)
      simp [W, Ne.symm hx, Ne.symm hy]
    rw [hzero, mul_zero]
  · simp [atZero, ha]

/-- Every nonzero determinant term would have to assign both constant
nonzero rows to the same all-zero column. -/
theorem sparse_singular (hn : 1 ≤ n) (hm : 3 ≤ m) (M : Matrix (Word n m) (Word n m) ℚ)
    (hzero : ∀ x y, (∃ i, x i ≠ 0 ∧ y i ≠ 0) → M x y = 0) : M.det = 0 := by
  rw [Matrix.det_apply]
  apply sum_eq_zero
  intro σ _
  suffices h : ∏ i, M (σ i) i = 0 by rw [h, smul_zero]
  by_contra h
  have nz (x : Word n m) : M x (σ.symm x) ≠ 0 := by
    have hh := prod_ne_zero_iff.mp h (σ.symm x) (mem_univ _)
    rwa [Equiv.apply_symm_apply] at hh
  have forced (x : Word n m) (hx : ∀ i, x i ≠ 0) : σ.symm x = 0 := by
    funext i
    by_contra hi
    exact nz x (hzero _ _ ⟨i, hx i, hi⟩)
  let u : Word n m := fun _ => ⟨1, by omega⟩
  let v : Word n m := fun _ => ⟨2, by omega⟩
  have hu (i : Fin n) : u i ≠ 0 := by
    intro he
    have : (1 : ℕ) = 0 := congrArg Fin.val he
    contradiction
  have hv (i : Fin n) : v i ≠ 0 := by
    intro he
    have : (2 : ℕ) = 0 := congrArg Fin.val he
    contradiction
  have he := σ.symm.injective ((forced u hu).trans (forced v hv).symm)
  have : (1 : ℕ) = 2 := congrArg Fin.val (congrFun he ⟨0, hn⟩)
  contradiction

/-- The second covector may be entangled across copies. -/
theorem singular (hn : 1 ≤ n) (hm : 3 ≤ m) (g : Word n m → ℚ) :
    (slice atZero g).det = 0 :=
  sparse_singular hn hm _ (vanishes g)

variable {I : Type*} [Fintype I]

omit [NeZero m] in
/-- Move a linear combination of first-leg covectors through contraction. -/
theorem combine_left (c : I → ℚ) (f : I → Word n m → ℚ) (g : Word n m → ℚ) :
    (∑ i, c i • slice (f i) g) = slice (fun a => ∑ i, c i * f i a) g := by
  ext x y
  rw [Matrix.sum_apply]
  simp only [Matrix.smul_apply, smul_eq_mul, slice, Matrix.of_apply,
    mul_sum, sum_mul, mul_assoc]
  rw [sum_comm]
  exact sum_congr rfl (fun _ _ => sum_comm)

/-- If the first-leg covectors span the all-zero covector with coefficients
c, the same linear combination of their slices is singular for every g. -/
theorem combination_singular (hn : 1 ≤ n) (hm : 3 ≤ m)
    (c : I → ℚ) (f : I → Word n m → ℚ) (g : Word n m → ℚ)
    (hc : ∀ a, (∑ i, c i * f i a) = atZero a) :
    (∑ i, c i • slice (f i) g).det = 0 := by
  rw [combine_left, funext hc]
  exact singular hn hm g

/-- A linear combination on the second leg preserves each forced zero. -/
theorem second_combination_singular (hn : 1 ≤ n) (hm : 3 ≤ m)
    (c : I → ℚ) (g : I → Word n m → ℚ) :
    (∑ i, c i • slice atZero (g i)).det = 0 := by
  apply sparse_singular hn hm
  intro x y hxy
  rw [Matrix.sum_apply]
  apply sum_eq_zero
  intro i _
  rw [Matrix.smul_apply, vanishes _ _ _ hxy, smul_zero]

#print axioms vanishes
#print axioms sparse_singular
#print axioms singular
#print axioms combine_left
#print axioms combination_singular
#print axioms second_combination_singular
end PowerSlice
