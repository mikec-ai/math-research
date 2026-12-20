import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! The two canonical sign matrices in the (3,6) obstruction of CZ.md.
No vector with four nonzero coordinates belongs to the span of each of
three disjoint sets of rows. A certificate consists of three linear forms
summing to four times a coordinate, each killing its own set of rows. -/

namespace CZ
set_option autoImplicit false

def signBit (b : Bool) : ℚ := if b then -1 else 1

def cube (x : Fin 8) (j : Fin 4) : ℚ :=
  if j = 0 then 1 else if j = 1 then signBit (x.val.testBit 0)
  else if j = 2 then signBit (x.val.testBit 1) else signBit (x.val.testBit 2)

def plane (x : Fin 8) (j : Fin 4) : ℚ :=
  if j = 0 then 1 else if j = 1 then signBit (x.val.testBit 0)
  else if j = 2 then signBit (x.val.testBit 1)
  else signBit (xor (x.val.testBit 0) (x.val.testBit 1))

private def rows (b : Bool) (x : Fin 8) (j : Fin 4) : ℤ :=
  if j = 0 then 1 else
  if (if j = 1 then x.val.testBit 0 else if j = 2 then x.val.testBit 1
      else if b then x.val.testBit 2 else xor (x.val.testBit 0) (x.val.testBit 1))
  then -1 else 1

private theorem cast_plane : ∀ x j, (rows false x j : ℚ) = plane x j := by decide
private theorem cast_cube : ∀ x j, (rows true x j : ℚ) = cube x j := by decide

/- Bit k represents the coloring given by the eight base-three digits of k.
At a new vertex, keep one block for each allowed color. -/
private def width (s : List (Fin 8)) := 3 ^ s.length

private def code (c : Fin 8 → Fin 3) : List (Fin 8) → ℕ
  | [] => 0
  | x :: xs => (c x).val * width xs + code c xs

private theorem code_lt (c : Fin 8 → Fin 3) (xs : List (Fin 8)) :
    code c xs < width xs := by
  induction xs with
  | nil => simp [width, code]
  | cons x xs ih =>
    have h : width (x :: xs) = width xs * 3 := by simp [width, pow_succ]
    rw [h, code]
    generalize c x = i
    fin_cases i <;> simp <;> omega

private def block (b : Bool) (n w z : ℕ) : ℕ :=
  if b then (z &&& ((1 <<< w) - 1)) <<< n else 0

private theorem block_test (b : Bool) (n w z r : ℕ) :
    (block b n w z).testBit r = true ↔
      b = true ∧ r ≥ n ∧ z.testBit (r - n) = true ∧ r - n < w := by
  cases b <;> simp [block, Nat.testBit_shiftLeft, Nat.testBit_and,
    Nat.one_shiftLeft, Nat.testBit_two_pow_sub_one, Nat.zero_testBit, and_comm]

private def step (a : Fin 3 → Bool) (w z : ℕ) : ℕ :=
  block (a 0) 0 w z ||| block (a 1) w w z ||| block (a 2) (2 * w) w z

private theorem step_test (a : Fin 3 → Bool) (w z r : ℕ) (i : Fin 3) (hr : r < w)
    (h : (step a w z).testBit (i.val * w + r) = true) :
    a i = true ∧ z.testBit r = true := by
  simp only [step, Nat.testBit_or, Bool.or_eq_true, block_test] at h
  fin_cases i <;> simp at h ⊢
  · rcases h with ((h | h) | h)
    · exact ⟨h.1, h.2.1⟩
    · omega
    · omega
  · rcases h with h | h
    · exact ⟨h.1, h.2.1⟩
    · omega
  · rcases h with ((h | h) | h)
    · omega
    · omega
    · exact ⟨h.1, h.2.1⟩

private def box (a : Fin 8 → Fin 3 → Bool) : List (Fin 8) → ℕ
  | [] => 1
  | x :: xs => step (a x) (width xs) (box a xs)

private theorem box_sound (a : Fin 8 → Fin 3 → Bool) (c : Fin 8 → Fin 3)
    (xs : List (Fin 8)) (h : (box a xs).testBit (code c xs) = true) :
    ∀ x ∈ xs, a x (c x) = true := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [box, code] at h
    obtain ⟨hx, hs⟩ := step_test _ _ _ _ _ (code_lt c xs) h
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact hx
    · exact ih hs y hy

private abbrev Form := ℤ × ℤ × ℤ × ℤ

private structure Cert where
  j : Fin 4
  a : Form
  b : Form

private def dotZ (f : Form) (v : Fin 4 → ℤ) : ℤ :=
  f.1 * v 0 + f.2.1 * v 1 + f.2.2.1 * v 2 + f.2.2.2 * v 3

private def evalZ (C : Cert) (i : Fin 3) (v : Fin 4 → ℤ) : ℤ :=
  if i = 0 then dotZ C.a v else if i = 1 then dotZ C.b v
  else 4 * v C.j - dotZ C.a v - dotZ C.b v

private def sites : List (Fin 8) := [0, 1, 2, 3, 4, 5, 6, 7]

private def cover (M : Fin 8 → Fin 4 → ℤ) : List Cert → ℕ
  | [] => 0
  | C :: cs => box (fun x i => decide (evalZ C i (M x) = 0)) sites ||| cover M cs

private theorem witness (M : Fin 8 → Fin 4 → ℤ) (L : List Cert) (c : Fin 8 → Fin 3)
    (h : (cover M L).testBit (code c sites) = true) :
    ∃ C : Cert, ∀ x, evalZ C (c x) (M x) = 0 := by
  induction L with
  | nil => simp [cover, Nat.zero_testBit] at h
  | cons C cs ih =>
    rw [cover, Nat.testBit_or, Bool.or_eq_true] at h
    rcases h with h | h
    · refine ⟨C, fun x => of_decide_eq_true ?_⟩
      exact box_sound _ _ _ h x ((show ∀ y : Fin 8, y ∈ sites from by decide) x)
    · exact ih h

/- List certificates up to permutation of the three colors.
The third form is determined by the first two and the chosen coordinate. -/
private def permutations (C : Cert) : List Cert :=
  let a := C.a
  let b := C.b
  let d (j : Fin 4) (x y : ℤ) := (if j = C.j then 4 else 0) - x - y
  let c := (d 0 a.1 b.1, d 1 a.2.1 b.2.1, d 2 a.2.2.1 b.2.2.1, d 3 a.2.2.2 b.2.2.2)
  [C, ⟨C.j, a, c⟩, ⟨C.j, b, a⟩, ⟨C.j, b, c⟩, ⟨C.j, c, a⟩, ⟨C.j, c, b⟩]

/- To find candidates, for each coloring solve the eight homogeneous
equations requiring the assigned forms to vanish on their rows, together
with four equations fixing the sum of the forms to 4eⱼ. Keep integral
solutions and greedily select those covering the most remaining colorings.
Only the two coverage identities below are needed for the proof. -/
private def planeData : List Cert := [
  ⟨0, (0, 0, 0, 0), (0, 0, 0, 0)⟩,
  ⟨0, (0, 0, 0, 0), (1, -1, -1, 1)⟩,
  ⟨0, (0, 0, 0, 0), (1, -1, 1, -1)⟩,
  ⟨0, (0, 0, 0, 0), (1, 1, -1, -1)⟩,
  ⟨0, (0, 0, 0, 0), (1, 1, 1, 1)⟩,
  ⟨0, (0, 0, 0, 0), (2, -2, 0, 0)⟩,
  ⟨0, (0, 0, 0, 0), (2, 0, -2, 0)⟩,
  ⟨0, (0, 0, 0, 0), (2, 0, 0, -2)⟩,
  ⟨0, (1, -1, -1, 1), (1, -1, 1, -1)⟩,
  ⟨0, (1, -1, -1, 1), (1, 1, -1, -1)⟩,
  ⟨0, (1, -1, -1, 1), (1, 1, 1, 1)⟩,
  ⟨0, (1, -1, 1, -1), (1, 1, -1, -1)⟩,
  ⟨0, (1, -1, 1, -1), (1, 1, 1, 1)⟩,
  ⟨0, (1, 1, -1, -1), (1, 1, 1, 1)⟩]

private def cubeData : List Cert := [
  ⟨0, (0, 0, 0, 0), (0, 0, 0, 0)⟩,
  ⟨0, (0, 0, 0, 0), (1, -1, -1, -1)⟩,
  ⟨0, (0, 0, 0, 0), (1, -1, -1, 1)⟩,
  ⟨0, (0, 0, 0, 0), (1, -1, 1, -1)⟩,
  ⟨0, (0, 0, 0, 0), (1, -1, 1, 1)⟩,
  ⟨0, (0, 0, 0, 0), (1, 1, -1, -1)⟩,
  ⟨0, (0, 0, 0, 0), (1, 1, -1, 1)⟩,
  ⟨0, (0, 0, 0, 0), (1, 1, 1, -1)⟩,
  ⟨0, (0, 0, 0, 0), (1, 1, 1, 1)⟩,
  ⟨0, (0, 0, 0, 0), (2, -2, -2, -2)⟩,
  ⟨0, (0, 0, 0, 0), (2, -2, -2, 2)⟩,
  ⟨0, (0, 0, 0, 0), (2, -2, 0, 0)⟩,
  ⟨0, (0, 0, 0, 0), (2, -2, 2, -2)⟩,
  ⟨0, (0, 0, 0, 0), (2, -2, 2, 2)⟩,
  ⟨0, (0, 0, 0, 0), (2, 0, -2, 0)⟩,
  ⟨0, (0, 0, 0, 0), (2, 0, 0, -2)⟩,
  ⟨1, (-2, 2, -2, -2), (0, 0, 0, 0)⟩,
  ⟨1, (-2, 2, -2, 2), (0, 0, 0, 0)⟩,
  ⟨1, (-2, 2, 2, -2), (0, 0, 0, 0)⟩,
  ⟨1, (-2, 2, 2, 2), (0, 0, 0, 0)⟩,
  ⟨1, (0, 0, 0, 0), (0, 2, -2, 0)⟩,
  ⟨1, (0, 0, 0, 0), (0, 2, 0, -2)⟩,
  ⟨2, (-2, -2, 2, -2), (0, 0, 0, 0)⟩,
  ⟨2, (-2, -2, 2, 2), (0, 0, 0, 0)⟩,
  ⟨2, (-2, 2, 2, -2), (0, 0, 0, 0)⟩,
  ⟨2, (-2, 2, 2, 2), (0, 0, 0, 0)⟩,
  ⟨2, (0, 0, 0, 0), (0, 0, 2, -2)⟩,
  ⟨3, (-2, -2, -2, 2), (0, 0, 0, 0)⟩,
  ⟨3, (-2, -2, 2, 2), (0, 0, 0, 0)⟩,
  ⟨3, (-2, 2, -2, 2), (0, 0, 0, 0)⟩,
  ⟨3, (-2, 2, 2, 2), (0, 0, 0, 0)⟩]

private theorem plane_ok :
    cover (rows false) (planeData.flatMap permutations) = (1 <<< width sites) - 1 := by
  decide +kernel

private theorem cube_ok :
    cover (rows true) (cubeData.flatMap permutations) = (1 <<< width sites) - 1 := by
  decide +kernel

private theorem complete (b : Bool) (c : Fin 8 → Fin 3) :
    ∃ C : Cert, ∀ x, evalZ C (c x) (rows b x) = 0 := by
  have h : ((1 <<< width sites : ℕ) - 1).testBit (code c sites) = true := by
    rw [Nat.one_shiftLeft, Nat.testBit_two_pow_sub_one]
    exact decide_eq_true (code_lt c sites)
  cases b
  · rw [← plane_ok] at h
    exact witness _ _ _ h
  · rw [← cube_ok] at h
    exact witness _ _ _ h

private def dotQ (f : Form) (v : Fin 4 → ℚ) : ℚ :=
  f.1 * v 0 + f.2.1 * v 1 + f.2.2.1 * v 2 + f.2.2.2 * v 3

private def evalQ (C : Cert) (i : Fin 3) (v : Fin 4 → ℚ) : ℚ :=
  if i = 0 then dotQ C.a v else if i = 1 then dotQ C.b v
  else 4 * v C.j - dotQ C.a v - dotQ C.b v

private theorem cast_eval (C : Cert) (i : Fin 3) (v : Fin 4 → ℤ) :
    evalQ C i (fun j => v j) = (evalZ C i v : ℚ) := by
  unfold evalQ evalZ
  split_ifs <;> simp [dotQ, dotZ]

private theorem linear (C : Cert) (i : Fin 3) (H : Fin 8 → Fin 4 → ℚ)
    (p : Fin 8 → ℚ) (u : Fin 4 → ℚ) (hsum : ∀ j, ∑ x, p x * H x j = u j) :
    evalQ C i u = ∑ x, p x * evalQ C i (H x) := by
  have hv : u = fun j => ∑ x, p x * H x j := funext fun j => (hsum j).symm
  rw [hv]
  unfold evalQ
  split_ifs <;>
    simp only [dotQ, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib] <;>
    apply Finset.sum_congr rfl <;> intro x _ <;> ring

/-- Three disjointly supported row combinations cannot all give the same
vector with every coordinate nonzero in either canonical matrix. -/
theorem cube_no (H : Fin 8 → Fin 4 → ℚ) (p : Fin 3 → Fin 8 → ℚ) (u : Fin 4 → ℚ)
    (hmat : H = plane ∨ H = cube)
    (hd : ∀ i j x, p i x ≠ 0 → p j x ≠ 0 → i = j)
    (hu : ∀ j, u j ≠ 0) (hsum : ∀ i j, ∑ x, p i x * H x j = u j) : False := by
  classical
  let c (x : Fin 8) := if h : ∃ i, p i x ≠ 0 then h.choose else (0 : Fin 3)
  have hc : ∀ i x, p i x ≠ 0 → c x = i := by
    intro i x hi
    have h : ∃ l, p l x ≠ 0 := ⟨i, hi⟩
    simp only [c, dif_pos h]
    exact hd _ _ _ h.choose_spec hi
  obtain ⟨b, hb⟩ : ∃ b, ∀ x j, (rows b x j : ℚ) = H x j := by
    rcases hmat with rfl | rfl
    · exact ⟨false, cast_plane⟩
    · exact ⟨true, cast_cube⟩
  obtain ⟨C, hC⟩ := complete b c
  have hz : ∀ i, evalQ C i u = 0 := by
    intro i
    rw [linear C i H (p i) u (hsum i)]
    apply Finset.sum_eq_zero
    intro x _
    by_cases hp : p i x = 0
    · rw [hp, zero_mul]
    have hx : H x = fun j => (rows b x j : ℚ) := funext fun j => (hb x j).symm
    rw [hx, cast_eval, ← hc _ _ hp, hC, Int.cast_zero, mul_zero]
  have h0 := hz 0
  have h1 := hz 1
  have h2 := hz 2
  simp [evalQ] at h0 h1 h2
  simp [h0, h1, hu] at h2

#print axioms cube_no
end CZ
