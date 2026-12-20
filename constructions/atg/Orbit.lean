import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-! Rational images of the two edge pairings in Eto, Remarks 7.14 and C.16.
The argument uses only one 3 by 3 minor. The obstruction allows arbitrary maps.
The final equivalence asks for a two-sided inverse on every leg. -/

namespace EdgePairs
set_option autoImplicit false

/-- Local maps on W, expanded using its two independent summation indices.
Leg order is a, a', b, b'. Rows of each matrix are output coordinates. -/
def image {m n : ℕ} (A B C D : Fin n → Fin m → ℚ) (a b c d : Fin n) : ℚ :=
  ∑ i, ∑ j, (A a i * B b j * C c i * D d j + A a i * B b j * C c j * D d i)

def paired {n : ℕ} (U : Fin n → Fin n → Fin n → Fin n → ℤ) : Prop :=
  ∀ a b c d, (U a b c d : ZMod 2) = if a = b ∧ c = d then 1 else 0

theorem slice {m n : ℕ} (A B C D : Fin n → Fin m → ℚ) (a b c d : Fin n) :
    image A B C D a b c d =
      (∑ i, A a i * C c i) * (∑ j, B b j * D d j) +
      (∑ i, A a i * D d i) * (∑ j, B b j * C c j) := by
  rw [image, Finset.sum_mul_sum, Finset.sum_mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  ring

def minor {R : Type} [CommRing R] (M : Fin 3 → Fin 3 → R) : R :=
  M 0 0 * (M 1 1 * M 2 2 - M 1 2 * M 2 1) -
  M 0 1 * (M 1 0 * M 2 2 - M 1 2 * M 2 0) +
  M 0 2 * (M 1 0 * M 2 1 - M 1 1 * M 2 0)

theorem two_products (x y z t : Fin 3 → ℚ) :
    minor (fun i j => x i * y j + z j * t i) = 0 := by
  unfold minor
  ring

/-- No local image, even from a different input size m, gives an integral
lift of the two diagonal wires on n ≥ 3 letters. -/
theorem obstruction {m n : ℕ} (hn : 3 ≤ n) (A B C D : Fin n → Fin m → ℚ)
    (U : Fin n → Fin n → Fin n → Fin n → ℤ)
    (h : ∀ a b c d, image A B C D a b c d = (U a b c d : ℚ)) :
    ¬ paired U := by
  intro parity
  unfold paired at parity
  let k : Fin 3 → Fin n := fun i => ⟨i.val, lt_of_lt_of_le i.isLt hn⟩
  let a := k 0
  let M := fun i j => U a a (k i) (k j)
  have hr : minor (fun i j => (M i j : ℚ)) = 0 := by
    simp only [M, ← h, slice]
    exact two_products (fun i => ∑ l, A a l * C (k i) l)
      (fun j => ∑ l, B a l * D (k j) l)
      (fun j => ∑ l, A a l * D (k j) l)
      (fun i => ∑ l, B a l * C (k i) l)
  have hi : minor M = 0 := by
    apply (Int.cast_injective (α := ℚ))
    simpa only [minor, Int.cast_add, Int.cast_mul, Int.cast_sub, Int.cast_zero] using hr
  have hm : minor (fun i j => (M i j : ZMod 2)) = 0 := by
    have hh := congrArg (fun v : ℤ => (v : ZMod 2)) hi
    simpa only [minor, Int.cast_add, Int.cast_mul, Int.cast_sub, Int.cast_zero] using hh
  have hk : ∀ i j, k i = k j ↔ i = j := fun i j =>
    ⟨fun e => Fin.ext (congrArg (@Fin.val n) e), congrArg k⟩
  simp only [minor, M, parity, hk, and_self, true_and, eq_self_iff_true] at hm
  revert hm
  decide

/-- The two binary permutation matrices are the identity and the transposition. -/
def keep (a i : Fin 2) : ℚ := if a = i then 1 else 0
def flip (a i : Fin 2) : ℚ := if a = i then 0 else 1

/-- Both binary changes of coordinates are their own inverses. -/
theorem permutations :
    ∀ a b, (∑ i, keep a i * keep i b) = (if a = b then 1 else 0) ∧
           (∑ i, flip a i * flip i b) = (if a = b then 1 else 0) := by
  intro a b
  have hu : (Finset.univ : Finset (Fin 2)) = {0, 1} := by decide
  fin_cases a <;> fin_cases b <;> simp [hu, keep, flip, Finset.sum_insert]

def binary (a b c d : Fin 2) : ℤ :=
  (if a = c ∧ b = d then 1 else 0) + (if a ≠ d ∧ b ≠ c then 1 else 0)

theorem sharp :
    (∀ a b c d, image keep flip keep flip a b c d = (binary a b c d : ℚ)) ∧
    paired binary := by
  constructor
  · intro a b c d
    have hu : (Finset.univ : Finset (Fin 2)) = {0, 1} := by decide
    fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
      simp [image, hu, keep, flip, binary, Finset.sum_insert] <;> norm_num
  · unfold paired
    decide

/-- Coefficients of W in the order a, a', b, b'. Both pairings count
on the fully diagonal entries. -/
def W {m : ℕ} (i j k l : Fin m) : ℚ :=
  (if k = i then (if l = j then 1 else 0) else 0) +
  (if k = j then (if l = i then 1 else 0) else 0)

/-- Apply one rational matrix to each leg of a four-index tensor. -/
def applyLegs {m n : ℕ} (A B C D : Fin n → Fin m → ℚ)
    (T : Fin m → Fin m → Fin m → Fin m → ℚ) (a b c d : Fin n) : ℚ :=
  ∑ i, ∑ j, ∑ k, ∑ l, A a i * B b j * C c k * D d l * T i j k l

theorem expansion {m n : ℕ} (A B C D : Fin n → Fin m → ℚ) (a b c d : Fin n) :
    applyLegs A B C D W a b c d = image A B C D a b c d := by
  unfold applyLegs image
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  simp [W, mul_add, mul_ite, Finset.sum_add_distrib, Finset.sum_ite_irrel]

/-- Membership in GL in coordinates. -/
def changeOfBasis {q : ℕ} (A : Fin q → Fin q → ℚ) : Prop :=
  ∃ B : Fin q → Fin q → ℚ, ∀ i j,
    (∑ k, A i k * B k j) = (if i = j then 1 else 0) ∧
    (∑ k, B i k * A k j) = (if i = j then 1 else 0)

/-- The rational orbit of W contains an integral tensor reducing to the
two diagonal wires. The integral tensor alone is reduced modulo two. -/
def hasLift (q : ℕ) : Prop :=
  ∃ (A B C D : Fin q → Fin q → ℚ) (U : Fin q → Fin q → Fin q → Fin q → ℤ),
    changeOfBasis A ∧ changeOfBasis B ∧ changeOfBasis C ∧ changeOfBasis D ∧
    (∀ a b c d, applyLegs A B C D W a b c d = (U a b c d : ℚ)) ∧ paired U

/-- Orbit statement for alphabets with at least two letters. -/
theorem classification (q : ℕ) (hq : 2 ≤ q) : hasLift q ↔ q = 2 := by
  constructor
  · rintro ⟨A, B, C, D, U, _, _, _, _, hu, hp⟩
    by_contra ne
    have hn : 3 ≤ q := by omega
    exact obstruction hn A B C D U
      (fun a b c d => (expansion A B C D a b c d).symm.trans (hu a b c d)) hp
  · rintro rfl
    have hi : changeOfBasis keep :=
      ⟨keep, fun a b => ⟨(permutations a b).1, (permutations a b).1⟩⟩
    have hf : changeOfBasis flip :=
      ⟨flip, fun a b => ⟨(permutations a b).2, (permutations a b).2⟩⟩
    exact ⟨keep, flip, keep, flip, binary, hi, hf, hi, hf,
      fun a b c d => (expansion keep flip keep flip a b c d).trans (sharp.1 a b c d),
      sharp.2⟩

#print axioms slice
#print axioms two_products
#print axioms obstruction
#print axioms permutations
#print axioms sharp
#print axioms expansion
#print axioms classification
end EdgePairs
