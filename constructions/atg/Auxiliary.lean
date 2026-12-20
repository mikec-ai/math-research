import FirstLetter
import Primitive

/-!
# A first-letter obstruction with an arbitrary auxiliary tensor

The input alphabet on each leg is `Fin m × R`. Each of the four rational maps
acts on the whole pair. There is no factorization assumption on those maps or
nondegeneracy assumption on the auxiliary tensor.
-/

namespace PowerSlice
set_option autoImplicit false
open Matrix
open scoped Matrix

variable {m d : ℕ} {R I J : Type} [Fintype R]

/-- The number of inputs with one prescribed first letter. -/
private theorem pair_card (a : Fin m) :
    Fintype.card {x : Fin m × R // x.1 = a} = Fintype.card R := by
  let e : {x : Fin m × R // x.1 = a} ≃ R :=
    { toFun := fun x => x.val.2
      invFun := fun r => ⟨(a, r), rfl⟩
      left_inv := fun x => Subtype.ext (Prod.ext x.property.symm rfl)
      right_inv := fun _ => rfl }
  exact Fintype.card_congr e

/-- More output rows than columns outside the prescribed class give a nonzero
coefficient vector which kills all these columns simultaneously. -/
private theorem pair_pullback [Fintype I] (a : Fin m) (A : Matrix I (Fin m × R) ℚ)
    (hsize : m * Fintype.card R - Fintype.card R < Fintype.card I) :
    ∃ z : I → ℚ, z ≠ 0 ∧ ∀ x, x.1 ≠ a → (z ᵥ* A) x = 0 := by
  let K := {x : Fin m × R // ¬ x.1 = a}
  have hc : Fintype.card K < Fintype.card I := by
    unfold K
    rw [Fintype.card_subtype_compl (fun x : Fin m × R => x.1 = a), pair_card,
      Fintype.card_prod, Fintype.card_fin]
    exact hsize
  let F := (A.submatrix id (Subtype.val : K → Fin m × R)).vecMulLinear
  have hi : ¬ Function.Injective F := by
    intro hinj
    have hle := LinearMap.finrank_le_finrank_of_injective hinj
    rw [Module.finrank_pi, Module.finrank_pi] at hle
    exact not_le_of_gt hc hle
  obtain ⟨u, w, he, hne⟩ := Function.not_injective_iff.mp hi
  refine ⟨u - w, sub_ne_zero.mpr hne, fun x hx => ?_⟩
  have hz : F (u - w) = 0 := by rw [map_sub, he, sub_self]
  exact congrFun hz ⟨x, hx⟩

variable (H : Fin m → Fin m → Fin m → Fin m → ℚ) (S : R → R → R → R → ℚ)

/-- The first two legs of the grouped tensor product are evaluated on `f,g`. -/
def auxSlice (f g : Fin m × R → ℚ) : Matrix (Fin m × R) (Fin m × R) ℚ :=
  Matrix.of fun x y => ∑ i, ∑ j,
    f i * g j * (H i.1 j.1 x.1 y.1 * S i.2 j.2 x.2 y.2)

/-- Under a first-letter zero condition, an auxiliary alphabet of size `r`
leaves at most `r` selected rows and `r` selected columns. -/
theorem auxSlice_rank (a : Fin m)
    (hH : ∀ j x y, x ≠ a → y ≠ a → H a j x y = 0)
    (f g : Fin m × R → ℚ) (hf : ∀ i, i.1 ≠ a → f i = 0) :
    (auxSlice H S f g).rank ≤ 2 * Fintype.card R := by
  rw [two_mul, ← pair_card (R := R) a]
  apply cover_rank (auxSlice H S f g) (fun x => x.1 = a) (fun y => y.1 = a)
  intro x y hx hy
  rw [auxSlice, Matrix.of_apply]
  apply Finset.sum_eq_zero
  intro i _
  by_cases hi : i.1 = a
  · simp [hi, hH _ _ _ hx hy]
  · simp [hf i hi]

variable (A B : Matrix I (Fin m × R) ℚ) (C D : Matrix J (Fin m × R) ℚ)

/-- Four independent maps on the four grouped legs in order a, a', b, b'.
Each map is written with its output index first. -/
def auxOutput (i j : I) (x y : J) : ℚ :=
  (C * auxSlice H S (A i) (B j) * Dᵀ) x y

/-- Expansion in the four input letters, each ranging over the whole product. -/
theorem auxOutput_eq (a b : I) (x y : J) :
    auxOutput H S A B C D a b x y =
      ∑ i, ∑ j, ∑ k, ∑ l, A a i * B b j * C x k * D y l *
        (H i.1 j.1 k.1 l.1 * S i.2 j.2 k.2 l.2) := by
  let F (i j k l : Fin m × R) := A a i * B b j * C x k * D y l *
    (H i.1 j.1 k.1 l.1 * S i.2 j.2 k.2 l.2)
  have hr : (∑ i, ∑ j, ∑ k, ∑ l, F i j k l) = ∑ l, ∑ k, ∑ i, ∑ j, F i j k l := by
    calc
      _ = ∑ p : (Fin m × R) × (Fin m × R), ∑ q : (Fin m × R) × (Fin m × R),
          F p.1 p.2 q.2 q.1 := by
        simp_rw [Fintype.sum_prod_type (α₁ := Fin m × R)]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_comm
      _ = _ := by
        rw [Finset.sum_comm]
        simp_rw [Fintype.sum_prod_type (α₁ := Fin m × R)]
  change _ = ∑ i, ∑ j, ∑ k, ∑ l, F i j k l
  rw [hr]
  simp only [F, auxOutput, Matrix.mul_apply, Matrix.transpose_apply, auxSlice, Matrix.of_apply,
    Finset.sum_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro l _
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ac_rfl

variable [Fintype I] [Fintype J]

omit [Fintype J] in
/-- Pull an output covector back through the first grouped map. -/
theorem aux_contraction (z : I → ℚ) (b : I) :
    (Matrix.of fun x y => ∑ i, z i * auxOutput H S A B C D i b x y) =
      C * auxSlice H S (z ᵥ* A) (B b) * Dᵀ := by
  have hc : auxSlice H S (z ᵥ* A) (B b) = ∑ i, z i • auxSlice H S (A i) (B b) := by
    ext x y
    rw [Matrix.sum_apply]
    simp only [auxSlice, Matrix.of_apply, Matrix.smul_apply, smul_eq_mul,
      Matrix.vecMul, dotProduct, Finset.mul_sum, Finset.sum_mul, mul_assoc]
    symm
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.sum_comm]
  rw [hc, Matrix.mul_sum, Matrix.sum_mul]
  ext x y
  rw [Matrix.of_apply, Matrix.sum_apply]
  apply Finset.sum_congr rfl
  intro i _
  rw [Matrix.mul_smul, Matrix.smul_mul, Matrix.smul_apply, smul_eq_mul]
  rfl

/-- A single nonzero covector works simultaneously at every second-leg coordinate. -/
theorem aux_common_rank (a : Fin m)
    (hH : ∀ j x y, x ≠ a → y ≠ a → H a j x y = 0)
    (hsize : m * Fintype.card R - Fintype.card R < Fintype.card I) :
    ∃ z : I → ℚ, z ≠ 0 ∧ ∀ b : I,
      (Matrix.of fun x y => ∑ i, z i * auxOutput H S A B C D i b x y).rank ≤
        2 * Fintype.card R := by
  obtain ⟨z, hz, hs⟩ := pair_pullback a A hsize
  refine ⟨z, hz, fun b => ?_⟩
  rw [aux_contraction]
  exact (Matrix.rank_mul_le_left _ _).trans
    ((Matrix.rank_mul_le_right _ _).trans (auxSlice_rank H S a hH _ (B b) hs))

variable [DecidableEq I] [DecidableEq J]

/-- A rectangular obstruction for any base tensor with the indicated zero pattern.
Only the integral output is subject to the congruence. -/
theorem auxiliary_of_support (a : Fin m)
    (hH : ∀ j x y, x ≠ a → y ≠ a → H a j x y = 0)
    (hI : m * Fintype.card R - Fintype.card R < Fintype.card I)
    (hJ : 2 * Fintype.card R < Fintype.card J) (hd : 1 < d)
    (U : I → I → J → J → ℤ)
    (hU : ∀ i b x y, auxOutput H S A B C D i b x y = (U i b x y : ℚ))
    (hu : ∀ i b x y, (U i b x y : ZMod d) = if i = b ∧ x = y then 1 else 0) :
    False := by
  obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd hd.ne'
  have hpU (i b : I) (x y : J) :
      (U i b x y : ZMod p) = if i = b ∧ x = y then 1 else 0 := by
    have he := congrArg (ZMod.castHom hpd (ZMod p)) (hu i b x y)
    simpa only [map_intCast, apply_ite (ZMod.castHom hpd (ZMod p)), map_one, map_zero] using he
  obtain ⟨z, hz, hr⟩ := aux_common_rank H S A B C D a hH hI
  obtain ⟨b, hb⟩ := nonsingular_slice p hp U hpU z hz
  simp only [← hU] at hb
  have hf := Matrix.rank_of_isUnit _ ((Matrix.isUnit_iff_isUnit_det _).mpr
    (isUnit_iff_ne_zero.mpr hb))
  exact not_le_of_gt hJ (hf ▸ hr b)

/-- Full-size obstruction for the two edge pairings tensored with any auxiliary
tensor on a nonempty finite alphabet. All four maps may couple the two factors. -/
theorem auxiliary_obstruction [Nonempty R] [DecidableEq R] (hm : 3 ≤ m) (hd : 1 < d)
    (A B C D : Matrix (Fin m × R) (Fin m × R) ℚ)
    (U : Fin m × R → Fin m × R → Fin m × R → Fin m × R → ℤ)
    (hU : ∀ i b x y, auxOutput W S A B C D i b x y = (U i b x y : ℚ))
    (hu : ∀ i b x y, (U i b x y : ZMod d) = if i = b ∧ x = y then 1 else 0) :
    False := by
  letI : NeZero m := ⟨by omega⟩
  apply auxiliary_of_support W S A B C D 0 _ _ _ hd U hU hu
  · intro j x y hx hy
    simp [W, Ne.symm hx, Ne.symm hy]
  · rw [Fintype.card_prod, Fintype.card_fin]
    exact Nat.sub_lt (Nat.mul_pos (by omega) Fintype.card_pos) Fintype.card_pos
  · rw [Fintype.card_prod, Fintype.card_fin]
    exact Nat.mul_lt_mul_of_pos_right (show 2 < m by omega) Fintype.card_pos

end PowerSlice

#print axioms PowerSlice.auxOutput_eq
#print axioms PowerSlice.aux_common_rank
#print axioms PowerSlice.auxiliary_of_support
#print axioms PowerSlice.auxiliary_obstruction
