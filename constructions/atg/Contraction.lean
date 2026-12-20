import Mathlib.Data.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Rat.Cast.Order

/-!
# Rank witnesses for contractions

Only the final matrix is required to be integral. The contraction coefficients and
all local maps can have arbitrary rational denominators. We reduce the determinant
of an integral minor, so no denominators need to be invertible modulo the witness.
-/

open Matrix Module
open scoped Matrix

namespace Contraction
set_option autoImplicit false

variable {I J K T : Type} [Fintype K] [Fintype T] [DecidableEq T]

/-- Read integral entries in the field of the proposed factorization. -/
def rational (U : Matrix I J ℤ) : Matrix I J ℚ := U.map Int.cast

/-- Reduce the output entrywise. -/
def reduce (d : ℕ) (U : Matrix I J ℤ) : Matrix I J (ZMod d) := U.map Int.cast

/-- A determinant witness works even for a composite modulus and a nonunit determinant.
The row and column maps need no separate injectivity certificates. -/
theorem minor_rank (d : ℕ) (U : Matrix I J ℤ) (rows : T → I) (cols : T → J)
    (hdet : ((reduce d U).submatrix rows cols).det ≠ 0) :
    ((rational U).submatrix rows cols).rank = Fintype.card T := by
  have hi : (U.submatrix rows cols).det ≠ 0 := by
    intro hz
    apply hdet
    change ((U.submatrix rows cols).map (Int.cast : ℤ → ZMod d)).det = 0
    rw [← Int.cast_det, hz, Int.cast_zero]
  apply Matrix.rank_of_isUnit
  rw [Matrix.isUnit_iff_isUnit_det, isUnit_iff_ne_zero]
  change ((U.submatrix rows cols).map (Int.cast : ℤ → ℚ)).det ≠ 0
  rw [← Int.cast_det]
  exact Int.cast_ne_zero.mpr hi

/-- A single oversized nonzero minor rules out the proposed factorization. -/
theorem minor_obstruction (d : ℕ) (U : Matrix I J ℤ) (A : Matrix I K ℚ)
    (B : Matrix K J ℚ) (hf : rational U = A * B) (rows : T → I) (cols : T → J)
    (hk : Fintype.card K < Fintype.card T)
    (hdet : ((reduce d U).submatrix rows cols).det ≠ 0) : False := by
  have hr := minor_rank d U rows cols hdet
  rw [hf, Matrix.submatrix_mul A B rows id cols Function.bijective_id] at hr
  apply not_le_of_gt hk
  rw [← hr]
  exact (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_le_card_width _)

section Field
variable {F : Type} [Field F] [Fintype J]

private theorem select_columns (M : Matrix I J F) :
    ∃ (L : Type) (_ : Fintype L) (cols : L → J),
      Fintype.card L = M.rank ∧ (M.submatrix id cols).rank = M.rank := by
  classical
  obtain ⟨L, cols, hi, hs, hli⟩ := exists_linearIndependent' F M.col
  letI : Fintype L := Fintype.ofInjective cols hi
  refine ⟨L, inferInstance, cols, ?_, ?_⟩
  · rw [Matrix.rank_eq_finrank_span_cols, ← hs, finrank_span_eq_card hli]
  · rw [Matrix.rank_eq_finrank_span_cols, Matrix.rank_eq_finrank_span_cols]
    exact congrArg (fun S : Submodule F (I → F) => finrank F S) hs

/-- Independent columns followed by independent rows give a square full-rank minor. -/
theorem exists_rank_minor [Fintype I] (M : Matrix I J F) :
    ∃ (T : Type) (_ : Fintype T) (_ : DecidableEq T) (rows : T → I) (cols : T → J),
      Fintype.card T = M.rank ∧ (M.submatrix rows cols).det ≠ 0 := by
  classical
  obtain ⟨L, il, cols, hc, hcol⟩ := select_columns M
  obtain ⟨R, ir, rows, hr, hrow⟩ := select_columns (M.submatrix id cols)ᵀ
  rw [Matrix.rank_transpose, hcol] at hr hrow
  let e : L ≃ R := Fintype.equivOfCardEq (hc.trans hr.symm)
  let N := M.submatrix (rows ∘ e) cols
  have hfull : N.rank = Fintype.card L := by
    rw [← Matrix.rank_transpose]
    exact (Matrix.rank_submatrix ((M.submatrix id cols)ᵀ.submatrix id rows)
      (Equiv.refl L) e).trans (hrow.trans hc.symm)
  refine ⟨L, il, inferInstance, rows ∘ e, cols, hc, ?_⟩
  change N.det ≠ 0
  rw [← isUnit_iff_ne_zero, ← Matrix.isUnit_iff_isUnit_det,
    ← Matrix.mulVec_surjective_iff_isUnit]
  change Function.Surjective N.mulVecLin
  apply LinearMap.range_eq_top.mp
  apply Submodule.eq_top_of_finrank_eq
  rw [Module.finrank_pi]
  exact hfull

end Field

section Prime
variable [Fintype I] [Fintype J]

/-- Reducing integral entries modulo a prime cannot increase rational rank. -/
theorem rank_reduce_le (p : ℕ) [Fact p.Prime] (U : Matrix I J ℤ) :
    (reduce p U).rank ≤ (rational U).rank := by
  obtain ⟨T, it, dt, r, c, hsize, hdet⟩ := exists_rank_minor (reduce p U)
  rw [← hsize, ← minor_rank p U r c hdet, ← Matrix.eRank_toNat_eq_rank,
    ← Matrix.eRank_toNat_eq_rank]
  apply ENat.toNat_le_toNat (Matrix.eRank_submatrix_le _ r c)
  exact (lt_of_le_of_lt (Matrix.eRank_le_card_width _) (by simp)).ne

/-- A rational factorization through `K` bounds modular rank by the size of `K`. -/
theorem rank_le (p : ℕ) [Fact p.Prime] (U : Matrix I J ℤ) (A : Matrix I K ℚ)
    (B : Matrix K J ℚ) (hf : rational U = A * B) :
    (reduce p U).rank ≤ Fintype.card K := by
  apply (rank_reduce_le p U).trans
  rw [hf]
  exact (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_le_card_width _)

/-- A prime-field rank witness excludes the proposed rational factorization. -/
theorem rank_obstruction (p : ℕ) [Fact p.Prime] (U : Matrix I J ℤ) (A : Matrix I K ℚ)
    (B : Matrix K J ℚ) (hf : rational U = A * B)
    (hmod : Fintype.card K < (reduce p U).rank) : False :=
  not_le_of_gt hmod (rank_le p U A B hf)

end Prime

section Legs

variable {X Y L : Type} {D : L → Type}

/-- Two legs are kept. For every summand `t`, the remaining legs are distributed
between the two factors by its own cut `S t`. The alphabets can vary with the leg. -/
def Split (H : X → Y → ((l : L) → D l) → ℚ) (S : K → Set L)
    (f : (t : K) → X → ((l : S t) → D l.val) → ℚ)
    (g : (t : K) → Y → ((l : {l // l ∉ S t}) → D l.val) → ℚ) : Prop :=
  ∀ x y w, H x y w = ∑ t, f t x (fun l => w l.val) * g t y (fun l => w l.val)

variable [Fintype L] [DecidableEq L] [∀ l, Fintype (D l)]

/-- Evaluate on the product of a family of covectors. The empty product is allowed. -/
def evaluate (a : ((l : L) → D l) → ℚ) (v : (l : L) → D l → ℚ) : ℚ :=
  ∑ w, a w * ∏ l, v l (w l)

/-- Product contraction on the legs in `L`, leaving the two index sets `X` and `Y`. -/
def contract (H : X → Y → ((l : L) → D l) → ℚ) (v : (l : L) → D l → ℚ) :
    Matrix X Y ℚ := Matrix.of fun x y => evaluate (H x y) v

/-- Splitting the assignments across one cut separates the two finite sums. -/
private theorem evaluate_split (S : Set L) [DecidablePred (· ∈ S)]
    (a : ((l : S) → D l.val) → ℚ) (b : ((l : {l // l ∉ S}) → D l.val) → ℚ)
    (v : (l : L) → D l → ℚ) :
    evaluate (fun w => a (fun l => w l.val) * b (fun l => w l.val)) v =
    evaluate a (fun l => v l.val) * evaluate b (fun l => v l.val) := by
  unfold evaluate
  rw [Finset.sum_mul_sum, ← Fintype.sum_prod_type']
  apply Fintype.sum_equiv (Equiv.piEquivPiSubtypeProd (· ∈ S) D)
  intro w
  rw [← Fintype.prod_subtype_mul_prod_subtype (· ∈ S) (fun l => v l (w l))]
  exact mul_mul_mul_comm _ _ _ _

variable (H : X → Y → ((l : L) → D l) → ℚ) (v : (l : L) → D l → ℚ)
    (S : K → Set L) (f : (t : K) → X → ((l : S t) → D l.val) → ℚ)
    (g : (t : K) → Y → ((l : {l // l ∉ S t}) → D l.val) → ℚ)

/-- Each separated summand contributes one outer product after contraction. -/
theorem contract_factors (hsplit : Split H S f g) :
    ∃ (A : Matrix X K ℚ) (B : Matrix K Y ℚ), contract H v = A * B := by
  classical
  refine ⟨Matrix.of (fun x t => evaluate (f t x) (fun l => v l.val)),
    Matrix.of (fun t y => evaluate (g t y) (fun l => v l.val)), ?_⟩
  ext x y
  simp only [contract, Matrix.of_apply, Matrix.mul_apply]
  conv_lhs => simp only [evaluate, hsplit x y, Finset.sum_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun t _ => evaluate_split (S t) (f t x) (g t y) v

variable [Fintype X] [Fintype Y]

/-- Arbitrary rational maps on the kept legs preserve the bound on the number
of outer products. Both maps are written with the output index first. -/
theorem local_factors (hsplit : Split H S f g) (C : Matrix I X ℚ) (E : Matrix J Y ℚ) :
    ∃ (A : Matrix I K ℚ) (B : Matrix K J ℚ), C * contract H v * Eᵀ = A * B := by
  obtain ⟨A, B, hAB⟩ := contract_factors H v S f g hsplit
  refine ⟨C * A, B * Eᵀ, ?_⟩
  rw [hAB, Matrix.mul_assoc, Matrix.mul_assoc, Matrix.mul_assoc]

/-- Obstruct a prescribed integral contraction by a minor modulo any modulus. -/
theorem local_minor_obstruction (hsplit : Split H S f g) (C : Matrix I X ℚ)
    (E : Matrix J Y ℚ) (U : Matrix I J ℤ) (hu : rational U = C * contract H v * Eᵀ)
    (d : ℕ) (rows : T → I) (cols : T → J) (hk : Fintype.card K < Fintype.card T)
    (hdet : ((reduce d U).submatrix rows cols).det ≠ 0) : False := by
  obtain ⟨A, B, hAB⟩ := local_factors H v S f g hsplit C E
  exact minor_obstruction d U A B (hu.trans hAB) rows cols hk hdet

/-- Obstruct a prescribed integral contraction by rank over a prime field. -/
theorem local_rank_obstruction [Fintype I] [Fintype J] (hsplit : Split H S f g)
    (C : Matrix I X ℚ) (E : Matrix J Y ℚ) (U : Matrix I J ℤ)
    (hu : rational U = C * contract H v * Eᵀ) (p : ℕ) [Fact p.Prime]
    (hmod : Fintype.card K < (reduce p U).rank) : False := by
  obtain ⟨A, B, hAB⟩ := local_factors H v S f g hsplit C E
  exact rank_obstruction p U A B (hu.trans hAB) hmod

variable {O : L → Type} (C : Matrix I X ℚ) (E : Matrix J Y ℚ)
    (P : (l : L) → Matrix (O l) (D l) ℚ)

/-- Independent maps on all legs. A fixed output word picks one row of each
contracted-leg map. All map entries are rational, with no invertibility conditions. -/
def applyLocal (i : I) (j : J) (z : (l : L) → O l) : ℚ :=
  (C * contract H (fun l => P l (z l)) * Eᵀ) i j

variable [∀ l, Fintype (O l)] (u : (l : L) → O l → ℚ)

/-- Pull a family of output covectors back through the local maps. -/
def pull (l : L) (a : D l) : ℚ := ∑ b, P l b a * u l b

omit [Fintype X] [Fintype Y] in
private theorem pull_evaluate (a : ((l : L) → D l) → ℚ) :
    evaluate (fun z => evaluate a (fun l => P l (z l))) u =
      evaluate a (pull P u) := by
  simp only [evaluate, pull, Fintype.prod_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro w _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro z _
  rw [Finset.prod_mul_distrib, mul_assoc]

/-- The contraction of the mapped tensor equals the image of the contraction
against the pulled-back covectors. -/
theorem contract_applyLocal :
    contract (applyLocal H C E P) u = C * contract H (pull P u) * Eᵀ := by
  ext i j
  simp only [contract, Matrix.of_apply, Matrix.mul_apply, Matrix.transpose_apply]
  conv_lhs =>
    unfold evaluate
    simp only [applyLocal, Matrix.mul_apply, Matrix.transpose_apply, contract,
      Matrix.of_apply, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro y _
  rw [Finset.sum_comm, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro x _
  rw [← pull_evaluate P u (H x y)]
  simp only [evaluate, Finset.mul_sum, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro z _
  apply Finset.sum_congr rfl
  intro w _
  ac_rfl

/-- A product contraction of any local image of a split tensor still factors
through its original summand set. -/
theorem mapped_factors (hsplit : Split H S f g) :
    ∃ (A : Matrix I K ℚ) (B : Matrix K J ℚ),
      contract (applyLocal H C E P) u = A * B := by
  rw [contract_applyLocal]
  exact local_factors H (pull P u) S f g hsplit C E

variable (target : I → J → ((l : L) → O l) → ℚ) (U : Matrix I J ℤ)

/-- A modular minor in one integral product contraction of the target excludes
all rational local maps from the given split source to the target. -/
theorem no_maps_of_minor (hsplit : Split H S f g) (hu : rational U = contract target u)
    (d : ℕ) (rows : T → I) (cols : T → J) (hk : Fintype.card K < Fintype.card T)
    (hdet : ((reduce d U).submatrix rows cols).det ≠ 0) :
    ¬ ∃ (C : Matrix I X ℚ) (E : Matrix J Y ℚ) (P : (l : L) → Matrix (O l) (D l) ℚ),
      target = applyLocal H C E P := by
  rintro ⟨C, E, P, rfl⟩
  obtain ⟨A, B, hAB⟩ := mapped_factors H S f g C E P u hsplit
  exact minor_obstruction d U A B (hu.trans hAB) rows cols hk hdet

/-- The corresponding prime-field rank certificate. -/
theorem no_maps_of_rank [Fintype I] [Fintype J] (hsplit : Split H S f g)
    (hu : rational U = contract target u) (p : ℕ) [Fact p.Prime]
    (hmod : Fintype.card K < (reduce p U).rank) :
    ¬ ∃ (C : Matrix I X ℚ) (E : Matrix J Y ℚ) (P : (l : L) → Matrix (O l) (D l) ℚ),
      target = applyLocal H C E P := by
  rintro ⟨C, E, P, rfl⟩
  obtain ⟨A, B, hAB⟩ := mapped_factors H S f g C E P u hsplit
  exact rank_obstruction p U A B (hu.trans hAB) hmod

end Legs
end Contraction

#print axioms Contraction.minor_obstruction
#print axioms Contraction.rank_obstruction
#print axioms Contraction.no_maps_of_minor
#print axioms Contraction.no_maps_of_rank
