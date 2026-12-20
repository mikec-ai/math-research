import PowerMaps
import Mathlib.Data.Matrix.Rank

/-!
# Rank from the first letter

In a power with `n + 1` copies, each first letter selects `m ^ n` words. If the
first covector is supported on one such class, a slice along the first two
legs is covered by those rows and columns. The other covector is unrestricted.
-/

namespace PowerSlice
set_option autoImplicit false
open Matrix
open scoped Matrix

/-- Covering the support by selected rows and columns bounds the rank.
A nonzero entry in both sets is counted on the row side only. -/
theorem cover_rank {I J : Type} [Fintype I] [Fintype J]
    (M : Matrix I J ℚ) (P : I → Prop) (Q : J → Prop)
    [DecidablePred P] [DecidablePred Q] (h : ∀ x y, ¬ P x → ¬ Q y → M x y = 0) :
    M.rank ≤ Fintype.card {x // P x} + Fintype.card {y // Q y} := by
  classical
  let A : Matrix I ({x // P x} ⊕ {y // Q y}) ℚ := Matrix.of fun x =>
    Sum.elim (fun r => if hx : P x then if r = ⟨x, hx⟩ then 1 else 0 else 0)
      (fun c => if P x then 0 else M x c.val)
  let B : Matrix ({x // P x} ⊕ {y // Q y}) J ℚ := Matrix.of fun u y =>
    Sum.elim (fun r => M r.val y)
      (fun c => if hy : Q y then if c = ⟨y, hy⟩ then 1 else 0 else 0) u
  have he : M = A * B := by
    ext x y
    by_cases hx : P x
    · simp [A, B, Matrix.mul_apply, Fintype.sum_sum_type, hx]
    by_cases hy : Q y
    · simp [A, B, Matrix.mul_apply, Fintype.sum_sum_type, hx, hy]
    · simp [A, B, Matrix.mul_apply, Fintype.sum_sum_type, hx, hy, h x y hx hy]
  rw [he, ← Fintype.card_sum]
  exact (Matrix.rank_mul_le_left A B).trans (Matrix.rank_le_card_width A)

variable {n m : ℕ}

private theorem letter_card (a : Fin m) :
    Fintype.card {x : Word (n + 1) m // x 0 = a} = m ^ n := by
  let e : {x : Word (n + 1) m // x 0 = a} ≃ Word n m :=
    { toFun := fun x => Fin.tail x.val
      invFun := fun z => ⟨Fin.cons a z, Fin.cons_zero _ _⟩
      left_inv := fun x => Subtype.ext (by
        change Fin.cons a (Fin.tail x.val) = x.val
        have he := Fin.cons_self_tail x.val
        rwa [x.property] at he)
      right_inv := fun z => Fin.tail_cons (α := fun _ => Fin m) a z }
  rw [Fintype.card_congr e, Fintype.card_fun, Fintype.card_fin, Fintype.card_fin]

/-- A first-letter row and column cover has total size `2 * m ^ n`. -/
theorem first_letter_rank (M : Matrix (Word (n + 1) m) (Word (n + 1) m) ℚ) (a : Fin m)
    (h : ∀ x y, x 0 ≠ a → y 0 ≠ a → M x y = 0) :
    M.rank ≤ 2 * m ^ n := by
  have hr := cover_rank M (fun x => x 0 = a) (fun y => y 0 = a) h
  simpa only [letter_card, two_mul] using hr

/-- Only the support of the first input covector is restricted. -/
theorem supported_slice_rank (a : Fin m) (f g : Word (n + 1) m → ℚ)
    (hf : ∀ z, z 0 ≠ a → f z = 0) : (slice f g).rank ≤ 2 * m ^ n := by
  apply first_letter_rank _ a
  intro x y hx hy
  rw [slice, Matrix.of_apply]
  apply Finset.sum_eq_zero
  intro z _
  by_cases hz : z 0 = a
  · apply Finset.sum_eq_zero
    intro b _
    have hp : power z b x y = 0 := by
      apply Finset.prod_eq_zero (Finset.mem_univ 0)
      simp [W, hz, Ne.symm hx, Ne.symm hy]
    rw [hp, mul_zero]
  · simp [hf z hz]

/-- The basis-covector case, with an arbitrary second covector. -/
theorem atZero_rank [NeZero m] (g : Word (n + 1) m → ℚ) :
    (slice atZero g).rank ≤ 2 * m ^ n :=
  first_letter_rank _ 0 (fun x y hx hy => vanishes g x y ⟨0, hx, hy⟩)

variable {I J L : Type}

/-- Left and right multiplication can only decrease the slice rank. -/
theorem mapped_atZero_rank [NeZero m] [Fintype L] (g : Word (n + 1) m → ℚ)
    (C : Matrix J (Word (n + 1) m) ℚ) (D : Matrix L (Word (n + 1) m) ℚ) :
    (C * slice atZero g * Dᵀ).rank ≤ 2 * m ^ n :=
  (Matrix.rank_mul_le_left _ _).trans
    ((Matrix.rank_mul_le_right _ _).trans (atZero_rank g))

/-- A nonzero coefficient vector combines the rows of `A` into a row supported
on a given first-letter class. The resulting row may be zero. -/
theorem supported_pullback [Fintype I] (a : Fin m) (A : Matrix I (Word (n + 1) m) ℚ)
    (hsize : m ^ (n + 1) - m ^ n < Fintype.card I) :
    ∃ z : I → ℚ, z ≠ 0 ∧ ∀ x, x 0 ≠ a → (z ᵥ* A) x = 0 := by
  let R := {x : Word (n + 1) m // ¬ x 0 = a}
  have hc : Fintype.card R < Fintype.card I := by
    unfold R
    rw [Fintype.card_subtype_compl (fun x : Word (n + 1) m => x 0 = a), letter_card,
      Fintype.card_fun, Fintype.card_fin, Fintype.card_fin]
    exact hsize
  let F := (A.submatrix id (Subtype.val : R → Word (n + 1) m)).vecMulLinear
  have hi : ¬ Function.Injective F := by
    intro hinj
    have hle := LinearMap.finrank_le_finrank_of_injective hinj
    rw [Module.finrank_pi, Module.finrank_pi] at hle
    exact not_le_of_gt hc hle
  obtain ⟨u, w, he, hne⟩ := Function.not_injective_iff.mp hi
  refine ⟨u - w, sub_ne_zero.mpr hne, fun x hx => ?_⟩
  have hz : F (u - w) = 0 := by rw [map_sub, he, sub_self]
  exact congrFun hz ⟨x, hx⟩

/-- One first-leg covector gives the same rank bound simultaneously for every
second-leg covector and arbitrary maps on the last two legs. The first map
can be rectangular, and the hypothesis only counts its output letters. -/
theorem common_mapped_rank [Fintype I] [Fintype L] (a : Fin m)
    (A : Matrix I (Word (n + 1) m) ℚ) (C : Matrix J (Word (n + 1) m) ℚ)
    (D : Matrix L (Word (n + 1) m) ℚ)
    (hsize : m ^ (n + 1) - m ^ n < Fintype.card I) :
    ∃ z : I → ℚ, z ≠ 0 ∧ ∀ g : Word (n + 1) m → ℚ,
      (C * slice (z ᵥ* A) g * Dᵀ).rank ≤ 2 * m ^ n := by
  obtain ⟨z, hz, hs⟩ := supported_pullback a A hsize
  refine ⟨z, hz, fun g => ?_⟩
  exact (Matrix.rank_mul_le_left _ _).trans
    ((Matrix.rank_mul_le_right _ _).trans (supported_slice_rank a _ g hs))

/-- Contract both output legs by arbitrary covectors. -/
theorem contract_both
    (A B C D : Matrix (Word n m) (Word n m) ℚ) (z w : Word n m → ℚ) :
    (Matrix.of fun x y => ∑ b, w b * ∑ a, z a * output A B C D a b x y) =
      C * slice (z ᵥ* A) (w ᵥ* B) * Dᵀ := by
  have hc : slice (z ᵥ* A) (w ᵥ* B) = ∑ b, w b • slice (z ᵥ* A) (B b) := by
    generalize z ᵥ* A = f
    ext x y
    rw [Matrix.sum_apply]
    simp only [slice, Matrix.of_apply, Matrix.smul_apply, smul_eq_mul,
      Matrix.vecMul, dotProduct, Finset.mul_sum, Finset.sum_mul]
    conv_rhs => rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro b _
    apply Finset.sum_congr rfl
    intro j _
    ac_rfl
  rw [hc, Matrix.mul_sum, Matrix.sum_mul]
  ext x y
  rw [Matrix.of_apply, Matrix.sum_apply]
  apply Finset.sum_congr rfl
  intro b _
  rw [Matrix.mul_smul, Matrix.smul_mul, ← contraction, Matrix.smul_apply,
    smul_eq_mul, Matrix.of_apply]

/-- Full-size maps on all four legs, with no invertibility hypotheses.
The same first covector works for all second output covectors. -/
theorem common_rank_all [NeZero m]
    (A B C D : Matrix (Word (n + 1) m) (Word (n + 1) m) ℚ) :
    ∃ z : Word (n + 1) m → ℚ, z ≠ 0 ∧ ∀ w : Word (n + 1) m → ℚ,
      (Matrix.of fun x y => ∑ b, w b * ∑ a, z a * output A B C D a b x y).rank ≤
        2 * m ^ n := by
  have hsize : m ^ (n + 1) - m ^ n < Fintype.card (Word (n + 1) m) := by
    rw [Fintype.card_fun, Fintype.card_fin, Fintype.card_fin]
    exact Nat.sub_lt (pow_pos (NeZero.pos m) _) (pow_pos (NeZero.pos m) _)
  obtain ⟨z, hz, hs⟩ := common_mapped_rank 0 A C D hsize
  refine ⟨z, hz, fun w => ?_⟩
  rw [contract_both]
  exact hs (w ᵥ* B)

/-- In particular the rank bound holds for all second-leg coordinate slices. -/
theorem common_rank [NeZero m]
    (A B C D : Matrix (Word (n + 1) m) (Word (n + 1) m) ℚ) :
    ∃ z : Word (n + 1) m → ℚ, z ≠ 0 ∧ ∀ b : Word (n + 1) m,
      (Matrix.of fun x y => ∑ a, z a * output A B C D a b x y).rank ≤ 2 * m ^ n := by
  obtain ⟨z, hz, hs⟩ := common_rank_all A B C D
  refine ⟨z, hz, fun b => ?_⟩
  simpa using hs (fun c => if c = b then 1 else 0)

end PowerSlice

#print axioms PowerSlice.atZero_rank
#print axioms PowerSlice.mapped_atZero_rank
#print axioms PowerSlice.common_mapped_rank
#print axioms PowerSlice.common_rank
#print axioms PowerSlice.common_rank_all
