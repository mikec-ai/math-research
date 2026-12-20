import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! The exact four-leg restriction in CZ.md. Words are numbered from the
least significant bit. The source uses the original convention of Eto C.4,
so the local maps complement the inputs before using the Walsh certificate. -/

namespace CZ
set_option autoImplicit false

/-- One factor of -1 for each coordinate where both input bits are zero. -/
def sign3 (x y : Fin 8) : ℤ :=
  (if x.val.testBit 0 = false ∧ y.val.testBit 0 = false then -1 else 1) *
  (if x.val.testBit 1 = false ∧ y.val.testBit 1 = false then -1 else 1) *
  (if x.val.testBit 2 = false ∧ y.val.testBit 2 = false then -1 else 1)

/-- Each table entry gives the output letter and the integer weight.
The Walsh row weights are multiplied by 2 and the column weights by 3. -/
def row (x : Fin 8) : Fin 4 × ℤ :=
  match 7 - x.val with
  | 0 => (0, 2)
  | 1 => (1, 2)
  | 2 => (2, 2)
  | 3 => (3, 2)
  | 4 => (2, 4)
  | 5 => (3, 1)
  | 6 => (2, -4)
  | _ => (3, -1)

def col (y : Fin 8) : Fin 4 × ℤ :=
  match 7 - y.val with
  | 0 => (0, 3)
  | 1 => (2, -1)
  | 2 => (2, 3)
  | 3 => (3, 9)
  | 4 => (1, 3)
  | 5 => (3, -9)
  | 6 => (3, 3)
  | _ => (2, 1)

def weight (t : Fin 8 → Fin 4 × ℤ) (a : Fin 4) (x : Fin 8) : ℤ :=
  if (t x).1 = a then (t x).2 else 0

/-- The 16 coefficients on the two diagonals before dividing by 2 and 3. -/
theorem block_sums : ∀ a c : Fin 4,
    (∑ x, ∑ y, weight row a x * weight col c y * sign3 x y) = 6 := by
  decide

/-- Coefficients of the three copies with one eight-letter index per leg. -/
def source (x x' y y' : Fin 8) : ℚ :=
  if x' = x then (if y' = y then sign3 x y else 0) else 0

/-- A single T_{-1}, with the negative coefficient at the zero-zero pair. -/
def oneCopy (x x' y y' : Bool) : ℚ :=
  if x' = x ∧ y' = y then (if x = false ∧ y = false then -1 else 1) else 0

private theorem bit_diff : ∀ x x' : Fin 8, x' ≠ x →
    x'.val.testBit 0 ≠ x.val.testBit 0 ∨
    x'.val.testBit 1 ≠ x.val.testBit 1 ∨
    x'.val.testBit 2 ≠ x.val.testBit 2 := by
  decide

/-- Grouping the bits of three copies by leg gives the stated source. -/
theorem three_copies (x x' y y' : Fin 8) :
    source x x' y y' =
      oneCopy (x.val.testBit 0) (x'.val.testBit 0) (y.val.testBit 0) (y'.val.testBit 0) *
      oneCopy (x.val.testBit 1) (x'.val.testBit 1) (y.val.testBit 1) (y'.val.testBit 1) *
      oneCopy (x.val.testBit 2) (x'.val.testBit 2) (y.val.testBit 2) (y'.val.testBit 2) := by
  by_cases hx : x' = x
  · subst x'
    by_cases hy : y' = y
    · subst y'
      simp [source, sign3, oneCopy]
    · rcases bit_diff y y' hy with h | h | h <;>
        simp only [source, oneCopy, if_neg hy, h, and_false, if_false, if_true,
          zero_mul, mul_zero, eq_self_iff_true]
  · rcases bit_diff x x' hx with h | h | h <;>
      simp only [source, oneCopy, if_neg hx, h, false_and, if_false, zero_mul, mul_zero]

/-- Four independent linear maps, with target letters indexing the rows. -/
def act (A B C D : Fin 4 → Fin 8 → ℚ)
    (T : Fin 8 → Fin 8 → Fin 8 → Fin 8 → ℚ) (a b c d : Fin 4) : ℚ :=
  ∑ x, ∑ x', ∑ y, ∑ y', (A a x * B b x') * (C c y * D d y') * T x x' y y'

theorem expand (A B C D : Fin 4 → Fin 8 → ℚ) (a b c d : Fin 4) :
    act A B C D source a b c d =
      ∑ x, ∑ y, (A a x * B b x) * (C c y * D d y) * (sign3 x y : ℚ) := by
  simp [act, source, mul_ite, Finset.sum_ite_irrel]

def letter (t : Fin 8 → Fin 4 × ℤ) (a : Fin 4) (x : Fin 8) : ℚ :=
  if (t x).1 = a then 1 else 0

def scaled (t : Fin 8 → Fin 4 × ℤ) (k : ℚ) (b : Fin 4) (x : Fin 8) : ℚ :=
  (weight t b x : ℚ) / k

theorem pair (t : Fin 8 → Fin 4 × ℤ) (k : ℚ) (a b : Fin 4) (x : Fin 8) :
    letter t a x * scaled t k b x =
      if a = b then (weight t a x : ℚ) / k else 0 := by
  by_cases ha : (t x).1 = a
  · subst a
    by_cases hb : (t x).1 = b <;> simp [letter, scaled, weight, hb]
  · simp [letter, scaled, weight, ha]

/-- Every output coefficient of the exact restriction to two four-letter
identity matrices. This includes the zeros off the two diagonals. -/
theorem four (a b c d : Fin 4) :
    act (letter row) (scaled row 2) (letter col) (scaled col 3) source a b c d =
      if a = b ∧ c = d then 1 else 0 := by
  rw [expand]
  simp_rw [pair]
  by_cases ha : a = b <;> by_cases hc : c = d <;> simp [ha, hc]
  calc
    _ = ∑ x, ∑ y, ((weight row b x * weight col d y * sign3 x y : ℤ) : ℚ) / 6 := by
      apply Finset.sum_congr rfl
      intro x _
      apply Finset.sum_congr rfl
      intro y _
      simp only [Int.cast_mul]
      ring
    _ = 1 := by
      simp_rw [div_eq_mul_inv, ← Finset.sum_mul, ← Int.cast_sum, block_sums]
      norm_num

#print axioms block_sums
#print axioms three_copies
#print axioms expand
#print axioms pair
#print axioms four
end CZ
