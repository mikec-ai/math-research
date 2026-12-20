import Mathlib.Data.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
open Matrix Module
open scoped Matrix
/-! Equality in Eto C.3 forces a weighted partition on each side.
All four local maps in the hypothesis are arbitrary rational matrices. -/

namespace CZ
set_option autoImplicit false
variable {X I J : Type} [Fintype X] [Fintype I] [Fintype J]

/-- Pair two leg maps on equal input letters. -/
def pairMap (A B : Matrix I X ℚ) : Matrix (I × I) X ℚ :=
  of fun ij x => A ij.1 x * B ij.2 x

def wire (I : Type) [DecidableEq I] (p : I × I) : ℚ :=
  if p.1 = p.2 then 1 else 0

/-- Each side of the map outputs two equal labels. -/
def Sends [DecidableEq I] [DecidableEq J] (H : Matrix X X ℚ)
    (A B : Matrix I X ℚ) (C D : Matrix J X ℚ) : Prop :=
  pairMap A B * H * (pairMap C D)ᵀ = vecMulVec (wire I) (wire J)

private theorem extra_col (P : Matrix I X ℚ) (Q : Matrix I (Option X) ℚ)
    (h : ∀ i x, Q i (some x) = P i x) : P.rank ≤ Q.rank := by
  rw [rank_eq_finrank_span_cols, rank_eq_finrank_span_cols]
  apply Submodule.finrank_mono
  apply Submodule.span_mono
  rintro _ ⟨x, rfl⟩
  exact ⟨some x, funext fun i => h i x⟩

/-- Append one coordinate so the product is zero, then use rank-nullity. -/
theorem rank_bound [DecidableEq X] (P : Matrix I X ℚ) (R : Matrix J X ℚ)
    (H L : Matrix X X ℚ) (hL : L * H = 1)
    (e : I → ℚ) (f : J → ℚ) (he : P * H * Rᵀ = vecMulVec e f) :
    P.rank + R.rank ≤ Fintype.card X + 1 := by
  let S := H * Rᵀ
  let U : Matrix I (Option X) ℚ := of fun i x => x.elim (-e i) (P i)
  let V : Matrix (Option X) J ℚ := of fun x j => x.elim (f j) (fun y => S y j)
  rw [Matrix.mul_assoc] at he
  have hzero : U * V = 0 := by
    ext i j
    rw [Matrix.mul_apply, Fintype.sum_option]
    change -e i * f j + (P * S) i j = 0
    dsimp only [S]
    rw [he, vecMulVec_apply]
    ring
  have hu : P.rank ≤ U.rank := extra_col P U (fun _ _ => rfl)
  have hv : Sᵀ.rank ≤ Vᵀ.rank := extra_col Sᵀ Vᵀ (fun _ _ => rfl)
  rw [rank_transpose, rank_transpose] at hv
  have hr := Matrix.rank_mul_le_right L S
  rw [show L * S = Rᵀ from by
    dsimp only [S]
    rw [← Matrix.mul_assoc, hL, Matrix.one_mul], rank_transpose] at hr
  have hle := Matrix.rank_add_rank_le_card_of_mul_eq_zero hzero
  rw [Fintype.card_option] at hle
  exact (Nat.add_le_add hu (hr.trans hv)).trans hle

variable [DecidableEq I] [DecidableEq J]

omit [Fintype I] [Fintype J] in
private theorem has_wire [Nonempty J] (P : Matrix (I × I) X ℚ)
    (S : Matrix X (J × J) ℚ)
    (h : P * S = vecMulVec (wire I) (wire J)) :
    wire I ∈ Submodule.span ℚ (Set.range P.col) := by
  obtain ⟨j⟩ := ‹Nonempty J›
  rw [← Matrix.range_mulVecLin]
  refine ⟨S.col (j,j), ?_⟩
  funext u
  change (P * S) u (j,j) = wire I u
  rw [h, vecMulVec_apply]
  simp [wire]

omit [Fintype I] in
/-- A spanning subfamily of the paired columns gives an identity factorization. -/
private theorem column_basis (A B : Matrix I X ℚ)
    (hid : wire I ∈ Submodule.span ℚ (Set.range (pairMap A B).col)) :
    ∃ (K : Type) (_ : Fintype K) (s : K → X) (c : K → ℚ),
      Fintype.card K = (pairMap A B).rank ∧
      Submodule.span ℚ (Set.range ((pairMap A B).col ∘ s)) =
        Submodule.span ℚ (Set.range (pairMap A B).col) ∧
      (of fun i k => A i (s k)) * (of fun k j => c k * B j (s k)) =
        (1 : Matrix I I ℚ) := by
  classical
  obtain ⟨K, s, hi, hs, hli⟩ := exists_linearIndependent' ℚ (pairMap A B).col
  letI : Fintype K := Fintype.ofInjective s hi
  rw [← hs, Submodule.mem_span_range_iff_exists_fun] at hid
  obtain ⟨c, hc⟩ := hid
  refine ⟨K, inferInstance, s, c, ?_, hs, ?_⟩
  · rw [rank_eq_finrank_span_cols, ← hs, finrank_span_eq_card hli]
  · ext i j
    have hh := congrFun hc (i,j)
    rw [Finset.sum_apply] at hh
    simp only [Pi.smul_apply, smul_eq_mul, Function.comp_apply, Matrix.col,
      pairMap, Matrix.transpose_apply, Matrix.of_apply, wire] at hh
    rw [Matrix.mul_apply, Matrix.one_apply]
    refine Eq.trans ?_ hh
    apply Finset.sum_congr rfl
    intro k _
    simp only [of_apply]
    ring

theorem rank_lower (A B : Matrix I X ℚ)
    (hid : wire I ∈ Submodule.span ℚ (Set.range (pairMap A B).col)) :
    Fintype.card I ≤ (pairMap A B).rank := by
  obtain ⟨K, inst, s, c, hc, _, hid'⟩ := column_basis A B hid
  rw [← hc, ← Matrix.rank_one (R := ℚ) (n := I), ← hid']
  exact (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_le_card_width _)

def conjugateMap {K : Type} (W : Matrix K I ℚ) (V : Matrix I K ℚ) :
    Matrix (K × K) (I × I) ℚ :=
  of fun kl ij => W kl.1 ij.1 * V ij.2 kl.2

omit [Fintype X] [DecidableEq I] in
private theorem conjugated {K : Type} (W : Matrix K I ℚ) (V : Matrix I K ℚ)
    (A B : Matrix I X ℚ) (k l : K) (x : X) :
    (conjugateMap W V * pairMap A B) (k,l) x = (W * A) k x * (Bᵀ * V) x l := by
  simp only [Matrix.mul_apply, Fintype.sum_prod_type, conjugateMap, pairMap, of_apply,
    transpose_apply, Finset.sum_mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

private theorem act_wire {K : Type} (W : Matrix K I ℚ) (V : Matrix I K ℚ)
    (k l : K) :
    (conjugateMap W V *ᵥ wire I) (k,l) = (W * V) k l := by
  simp [mulVec, dotProduct, Fintype.sum_prod_type, conjugateMap, wire, Matrix.mul_apply]

/-- At equality the basis columns are conjugate, after rescaling, to distinct
diagonal units. All columns lie in their span and have rank at most one. -/
theorem diagonalize (A B : Matrix I X ℚ)
    (hid : wire I ∈ Submodule.span ℚ (Set.range (pairMap A B).col))
    (heq : (pairMap A B).rank = Fintype.card I) :
    ∃ L : Matrix I (I × I) ℚ,
      (∀ i, (L *ᵥ wire I) i = 1) ∧
      ∀ i j x, (L * pairMap A B) i x ≠ 0 → (L * pairMap A B) j x ≠ 0 → i = j := by
  classical
  obtain ⟨K, inst, s, c, hc, hs, hv⟩ := column_basis A B hid
  let V : Matrix I K ℚ := of fun i k => A i (s k)
  let W : Matrix K I ℚ := of fun k j => c k * B j (s k)
  let e : I ≃ K := Fintype.equivOfCardEq (heq.symm.trans hc.symm)
  have hinv : W * V = 1 := (Matrix.mul_eq_one_comm_of_equiv e).mp hv
  have ba (k t : K) : (W * A) k (s t) = if k = t then 1 else 0 := by
    change (W * V) k t = _
    rw [hinv, one_apply]
  have bb (t l : K) : c t * (Bᵀ * V) (s t) l = if t = l then 1 else 0 := by
    have h := congrFun (congrFun hinv t) l
    simpa only [Matrix.mul_apply, W, transpose_apply, of_apply, one_apply,
      Finset.mul_sum, mul_assoc] using h
  have hc0 (t : K) : c t ≠ 0 := by
    intro h
    have := bb t t
    simp [h] at this
  let T := conjugateMap W V
  have hk (k l : K) (hkl : k ≠ l) (t : K) :
      (T * pairMap A B) (k,l) (s t) = 0 := by
    rw [show T = conjugateMap W V from rfl, conjugated, ba]
    by_cases hkt : k = t
    · subst t
      have h := bb k l
      rw [if_neg hkl] at h
      rw [(mul_eq_zero.mp h).resolve_left (hc0 k), mul_zero]
    · rw [if_neg hkt, zero_mul]
  have hoff (k l : K) (hkl : k ≠ l) (x : X) :
      (T * pairMap A B) (k,l) x = 0 := by
    have hx : (pairMap A B).col x ∈ Submodule.span ℚ (Set.range (pairMap A B).col) :=
      Submodule.subset_span ⟨x,rfl⟩
    rw [← hs, Submodule.mem_span_range_iff_exists_fun] at hx
    obtain ⟨a, ha⟩ := hx
    change T.mulVecLin ((pairMap A B).col x) (k,l) = 0
    rw [← ha, map_sum, Finset.sum_apply]
    refine Finset.sum_eq_zero (fun t _ => ?_)
    rw [map_smul, Pi.smul_apply, smul_eq_mul]
    exact mul_eq_zero_of_right _ (hk k l hkl t)
  let L : Matrix I (I × I) ℚ := of fun i => T (e i,e i)
  refine ⟨L, ?_, ?_⟩
  · intro i
    change (conjugateMap W V *ᵥ wire I) (e i, e i) = 1
    rw [act_wire, hinv, one_apply, if_pos rfl]
  · intro i j x hi hj
    by_contra h
    have h0 := hoff (e i) (e j) (e.injective.ne h) x
    change (conjugateMap W V * pairMap A B) (e i, e i) x ≠ 0 at hi
    change (conjugateMap W V * pairMap A B) (e j, e j) x ≠ 0 at hj
    change (conjugateMap W V * pairMap A B) (e i, e j) x = 0 at h0
    rw [conjugated] at hi hj h0
    exact mul_ne_zero (left_ne_zero_of_mul hi) (right_ne_zero_of_mul hj) h0

variable [DecidableEq X] [Nonempty I] [Nonempty J]

omit [DecidableEq X] [Fintype I] [Fintype J] in
private theorem wires (H : Matrix X X ℚ) (A B : Matrix I X ℚ) (C D : Matrix J X ℚ)
    (h : Sends H A B C D) :
    wire I ∈ Submodule.span ℚ (Set.range (pairMap A B).col) ∧
    wire J ∈ Submodule.span ℚ (Set.range (pairMap C D).col) := by
  unfold Sends at h
  constructor
  · apply has_wire (pairMap A B) (H * (pairMap C D)ᵀ)
    rwa [← Matrix.mul_assoc]
  · apply has_wire (pairMap C D) (pairMap A B * H)ᵀ
    have ht := congrArg Matrix.transpose h
    rw [transpose_mul, transpose_transpose] at ht
    rw [ht]
    ext i j
    simp only [transpose_apply, vecMulVec_apply, mul_comm]

theorem bound (H L : Matrix X X ℚ) (hl : L * H = 1)
    (A B : Matrix I X ℚ) (C D : Matrix J X ℚ) (h : Sends H A B C D) :
    Fintype.card I + Fintype.card J ≤ Fintype.card X + 1 := by
  obtain ⟨hu, hv⟩ := wires H A B C D h
  exact (Nat.add_le_add (rank_lower A B hu) (rank_lower C D hv)).trans
    (rank_bound (pairMap A B) (pairMap C D) H L hl (wire I) (wire J) h)

theorem reduction (H L : Matrix X X ℚ) (hl : L * H = 1)
    (A B : Matrix I X ℚ) (C D : Matrix J X ℚ) (h : Sends H A B C D)
    (saturates : Fintype.card I + Fintype.card J = Fintype.card X + 1) :
    ∃ (p : I → X → ℚ) (q : J → X → ℚ),
      (∀ i j x, p i x ≠ 0 → p j x ≠ 0 → i = j) ∧
      (∀ i j y, q i y ≠ 0 → q j y ≠ 0 → i = j) ∧
      ∀ i j, ∑ x, ∑ y, p i x * H x y * q j y = 1 := by
  obtain ⟨hu, hv⟩ := wires H A B C D h
  have hh := rank_bound (pairMap A B) (pairMap C D) H L hl (wire I) (wire J) h
  have hp := rank_lower A B hu
  have hq := rank_lower C D hv
  obtain ⟨E, he, hep⟩ := diagonalize A B hu (by omega)
  obtain ⟨F, hf, hfq⟩ := diagonalize C D hv (by omega)
  refine ⟨(E * pairMap A B), (F * pairMap C D), hep, hfq, ?_⟩
  intro i j
  have himg : E * pairMap A B * H * (F * pairMap C D)ᵀ =
      E * vecMulVec (wire I) (wire J) * Fᵀ := by
    unfold Sends at h
    rw [← h]
    simp only [transpose_mul, Matrix.mul_assoc]
  have hij := congrFun (congrFun himg i) j
  rw [Matrix.mul_apply, Matrix.mul_apply] at hij
  simp only [transpose_apply, Matrix.mul_apply, Finset.sum_mul, vecMulVec_apply] at hij
  rw [Finset.sum_comm] at hij
  simp only [Matrix.mul_apply, Finset.sum_mul]
  rw [hij]
  refine Eq.trans (b := (E *ᵥ wire I) i * (F *ᵥ wire J) j) ?_ (by rw [he, hf, one_mul])
  simp only [mulVec, dotProduct, Finset.sum_mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => by ring))

#print axioms bound
#print axioms reduction

end CZ
