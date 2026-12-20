import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Algebra.GeomSum
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring

/-!
The two overlapping products in EXCITATION.md. The calculation takes
place over an arbitrary nontrivial commutative ring. In particular it
allows nilpotents. Cancellation of the missing factor is performed
with a fresh polynomial variable before specialization.
-/

namespace Excitation
open Polynomial Finset
set_option autoImplicit false

variable {R : Type*} [CommRing R] {d s t : ℕ} {ζ : R}

/-- Over a field these are the elementary primitive-root conditions.
The unit condition persists under passage to a coefficient algebra. -/
structure Root (ζ : R) (d : ℕ) : Prop where
  pos : 0 < d
  pow_eq : ζ ^ d = 1
  gap : ∀ j : ℕ, 0 < j → j < d → IsUnit (ζ ^ j - 1)

theorem Root.map {S : Type*} [CommRing S] (h : Root ζ d) (f : R →+* S) :
    Root (f ζ) d where
  pos := h.pos
  pow_eq := by rw [← map_pow, h.pow_eq, map_one]
  gap j hj hjd := by
    simpa only [map_sub, map_pow, map_one] using (h.gap j hj hjd).map f

def headProd (ζ u v : R) (s : ℕ) :=
  ∏ j ∈ range s, (u - ζ ^ j * v)

def tailProd (ζ u v : R) (d t : ℕ) :=
  ∏ j ∈ Ico (d - t) d, (u - ζ ^ j * v)

private theorem cycle_prod {M : Type*} [CommMonoid M] (f : ℕ → M)
    (hd : 0 < d) (h : f d = f 0) :
    (∏ j ∈ range d, f (j+1)) = ∏ j ∈ range d, f j := by
  cases d with
  | zero => omega
  | succ n => rw [prod_range_succ, prod_range_succ' f, h]

private noncomputable def whole (ζ v : R) (d : ℕ) : R[X] :=
  ∏ j ∈ range d, (X - C (ζ ^ j * v))

/-- Scaling the variable by ζ just cycles the linear factors. -/
private theorem rotate (h : Root ζ d) (v : R) :
    (whole ζ v d).comp (C ζ * X) = whole ζ v d := by
  let f (j : ℕ) := C ζ * X - C (ζ ^ j * v)
  have hd : f d = f 0 := by simp only [f, h.pow_eq, pow_zero]
  have hf (j : ℕ) : f (j+1) = C ζ * (X - C (ζ ^ j * v)) := by
    simp only [f, pow_succ', map_mul]
    ring
  unfold whole
  rw [Polynomial.prod_comp]
  simp only [sub_comp, C_comp, X_comp]
  change (∏ j ∈ range d, f j) = _
  rw [← cycle_prod f h.pos hd]
  simp_rw [hf]
  rw [prod_mul_distrib, prod_const, card_range, ← map_pow, h.pow_eq, map_one, one_mul]

variable [Nontrivial R]

/-- The complete product is forced by rotation, monicity, and the root v. -/
private theorem factor_poly (h : Root ζ d) (v : R) :
    whole ζ v d = X ^ d - C (v ^ d) := by
  let P := whole ζ v d
  have hm : P.Monic :=
    monic_prod_of_monic _ _ (fun j _ => monic_X_sub_C (ζ ^ j * v))
  have hn : P.natDegree = d := by
    unfold P whole
    rw [natDegree_finset_prod_X_sub_C_eq_card (range d) (fun j => ζ ^ j * v), card_range]
  have hl : P.coeff d = 1 := hn ▸ hm.coeff_natDegree
  have hz (j : ℕ) (hj : 0 < j) (hjd : j < d) : P.coeff j = 0 := by
    have he : (P.comp (C ζ * X)).coeff j = P.coeff j :=
      congrArg (fun Q : R[X] => Q.coeff j) (rotate h v)
    rw [comp_C_mul_X_coeff] at he
    apply (h.gap j hj hjd).mul_left_eq_zero.mp
    rw [mul_sub, he, mul_one, sub_self]
  have form : P = X ^ d + C (P.coeff 0) := by
    ext j
    rw [coeff_add, coeff_X_pow, coeff_C]
    by_cases h0 : j = 0
    · simp [h0, h.pos.ne]
    by_cases htop : j = d
    · rw [if_pos htop, if_neg h0, htop, hl, add_zero]
    rw [if_neg htop, if_neg h0, add_zero]
    by_cases hj : j < d
    · exact hz j (Nat.pos_of_ne_zero h0) hj
    exact coeff_eq_zero_of_natDegree_lt (by omega)
  have ev : P.eval v = 0 := by
    unfold P whole
    rw [eval_prod]
    apply prod_eq_zero (mem_range.mpr h.pos)
    simp
  rw [form, eval_add, eval_pow, eval_X, eval_C] at ev
  have hc := eq_neg_of_add_eq_zero_left (show P.coeff 0 + v ^ d = 0 by rw [add_comm, ev])
  change P = _
  rw [form, hc, map_neg, sub_eq_add_neg]

theorem all_factors (h : Root ζ d) (u v : R) :
    headProd ζ u v d = u ^ d - v ^ d := by
  have he := congrArg (eval u) (factor_poly h v)
  simpa only [whole, headProd, eval_prod, eval_sub, eval_pow, eval_X, eval_C] using he

/-- In a higher sector the overlap leaves the full product as a factor. -/
theorem overlap (h : Root ζ d) (u v : R) (hs : s < d) (hst : d ≤ s + t) :
    headProd ζ u v s * tailProd ζ u v d t =
      (u ^ d - v ^ d) * ∏ j ∈ Ico (d - t) s, (u - ζ ^ j * v) := by
  let f (j : ℕ) := u - ζ ^ j * v
  change (∏ j ∈ range s, f j) * (∏ j ∈ Ico (d-t) d, f j) = _
  rw [← prod_Ico_consecutive f (show d - t ≤ s by omega) hs.le,
    mul_comm (∏ j ∈ Ico (d-t) s, f j)]
  rw [← mul_assoc, prod_range_mul_prod_Ico f hs.le]
  exact congrArg (fun z => z * ∏ j ∈ Ico (d - t) s, f j) (all_factors h u v)

/-- Every sector with s+t at least d vanishes in the truncated algebra. -/
theorem join_higher (h : Root ζ d) {u v : R} (hu : u ^ d = 0) (hv : v ^ d = 0)
    (hs : s < d) (hst : d ≤ s + t) :
    headProd ζ u v s * tailProd ζ u v d t = 0 := by
  rw [overlap h u v hs hst, hu, hv, sub_self, zero_mul]

private theorem missing (h : Root ζ d) (v : R) (hst : s + t + 1 = d) :
    ((∏ j ∈ range s, (X - C (ζ ^ j * v))) *
      ∏ j ∈ Ico (d - t) d, (X - C (ζ ^ j * v))) * (X - C (ζ ^ s * v)) =
        X ^ d - C (v ^ d) := by
  let f (j : ℕ) := X - C (ζ ^ j * v)
  rw [show d - t = s + 1 by omega, mul_right_comm, ← prod_range_succ f s,
    prod_range_mul_prod_Ico f (show s+1 ≤ d by omega)]
  exact factor_poly h v

/-- In the top sector precisely one factor is missing. The geometric
sum is obtained in R[X], so the final identity holds even if u and v
are zero divisors. -/
theorem join_top (h : Root ζ d) (u v : R) (hst : s + t + 1 = d) :
    headProd ζ u v s * tailProd ζ u v d t =
      ∑ j ∈ range d, ζ ^ (s * j) * u ^ (d - 1 - j) * v ^ j := by
  let M := C (ζ ^ s * v)
  have hM : M ^ d = C (v ^ d) := by
    unfold M
    rw [← map_pow, mul_pow, ← pow_mul, Nat.mul_comm, pow_mul, h.pow_eq, one_pow, one_mul]
  have hgeom : (∑ j ∈ range d, M ^ j * X ^ (d - 1 - j)) * (X - M) =
      X ^ d - C (v ^ d) := by
    rw [← neg_sub M X, mul_neg, geom_sum₂_mul, hM, neg_sub]
  have he : (∏ j ∈ range s, (X - C (ζ ^ j * v))) *
      (∏ j ∈ Ico (d - t) d, (X - C (ζ ^ j * v))) =
      ∑ j ∈ range d, M ^ j * X ^ (d - 1 - j) := by
    by_contra hn
    apply (monic_X_sub_C (ζ ^ s * v)).mul_left_ne_zero (sub_ne_zero.mpr hn)
    rw [sub_mul, missing h v hst, hgeom, sub_self]
  have hev := congrArg (eval u) he
  simp only [M, eval_mul, eval_prod, eval_sub, eval_X, eval_C, eval_finset_sum,
    eval_pow, mul_pow] at hev
  unfold headProd tailProd
  rw [hev]
  apply sum_congr rfl
  intro j _
  rw [pow_mul, mul_right_comm]


/-! Use the outer polynomial variable for u and the inner one for v.
The input monomial is u^r v^ℓ, with r the total of the letters on A
and ℓ the single letter at z. -/
noncomputable def entry (ζ : R) (d s t r ℓ : ℕ) : R :=
  let u : R[X][X] := X
  let v : R[X][X] := C X
  let z : R[X][X] := C (C ζ)
  (((v ^ ℓ * u ^ r) * (headProd z u v s * tailProd z u v d t)).coeff (d-1)).coeff (d-1)

omit [Nontrivial R] in
private theorem one_term (ζ : R) (d j s r ℓ : ℕ) :
    ((((C (X : R[X])) ^ ℓ * X ^ r) *
        (C (C ζ) ^ (s * j) * X ^ (d - 1 - j) * C X ^ j)).coeff (d-1)).coeff (d-1) =
    if d-1 = ℓ+j ∧ d-1 = r+(d-1-j) then ζ ^ (s*j) else 0 := by
  have h : ((C (X : R[X])) ^ ℓ * X ^ r) *
        (C (C ζ) ^ (s * j) * X ^ (d - 1 - j) * C X ^ j) =
      C (C (ζ ^ (s * j)) * X ^ (ℓ+j)) * X ^ (r+(d-1-j)) := by
    simp only [map_mul, pow_add, C_pow]
    ring
  rw [h, coeff_C_mul_X_pow]
  by_cases hu : d - 1 = r + (d - 1 - j)
  · rw [if_pos hu, coeff_C_mul_X_pow]
    simp only [and_iff_left hu]
  · rw [if_neg hu, coeff_zero]
    rw [if_neg (fun h => hu h.2)]

/-- In the top sector the coefficient vanishes off total degree d-1.
On that degree the remaining phase needs only s and the letter at z. -/
theorem entry_top (h : Root ζ d) (hst : s + t + 1 = d)
    (r ℓ : ℕ) (hℓ : ℓ < d) :
    entry ζ d s t r ℓ =
      if r + ℓ = d - 1 then ζ ^ (s * (d - 1 - ℓ)) else 0 := by
  unfold entry
  dsimp only
  rw [join_top ((h.map C).map C) X (C X) hst, mul_sum, finset_sum_coeff, finset_sum_coeff]
  simp_rw [one_term]
  rw [sum_eq_single_of_mem (d-1-ℓ) (mem_range.mpr (by omega))]
  · have he : (d-1 = ℓ+(d-1-ℓ) ∧ d-1 = r+(d-1-(d-1-ℓ))) ↔ r+ℓ = d-1 := by omega
    simp only [he]
  · intro j _ hj
    rw [if_neg (by omega)]

/-- The coefficient of u^(d-1) v^(d-1) really vanishes in every higher
sector even if we compute the product before truncating the variables. -/
theorem entry_higher (h : Root ζ d) (hs : s < d) (hst : d ≤ s + t)
    (r ℓ : ℕ) : entry ζ d s t r ℓ = 0 := by
  have vanish (Q : R[X][X]) :
      (((X ^ d - (C X) ^ d) * Q).coeff (d-1)).coeff (d-1) = 0 := by
    have hlt : ¬ d ≤ d - 1 := by have := h.pos; omega
    rw [sub_mul, coeff_sub, coeff_X_pow_mul', if_neg hlt, ← C_pow, coeff_C_mul, coeff_sub,
      coeff_zero, coeff_X_pow_mul', if_neg hlt, sub_self]
  unfold entry
  dsimp only
  rw [overlap ((h.map C).map C) X (C X) hs hst, mul_left_comm, vanish]

theorem root_of_field {K : Type*} [Field K] {ξ : K}
    (hd : 0 < d) (hp : ξ ^ d = 1) (hj : ∀ j : ℕ, 0 < j → j < d → ξ ^ j ≠ 1) :
    Root ξ d :=
  ⟨hd, hp, fun j h1 h2 => IsUnit.mk0 _ (sub_ne_zero.mpr (hj j h1 h2))⟩

/-- In n copies, a total auxiliary degree at least n(d-1) either
overshoots in some copy or forces the top sector in every copy.
After phase correction, the latter yields exactly the indicators for
the two output constraints, one per word in each family. -/
theorem join_power {K : Type*} [Field K] {ξ : K} {n : ℕ}
    (h : Root ξ d) (s t r ℓ : Fin n → ℕ) (hs : ∀ i, s i < d) (hℓ : ∀ i, ℓ i < d)
    (hdeg : n * (d-1) ≤ ∑ i, (s i + t i)) :
    (ξ ^ (∑ i, s i * (d-1-ℓ i)))⁻¹ * (∏ i, entry ξ d (s i) (t i) (r i) (ℓ i)) =
      if (∀ i, s i + t i = d-1) ∧ (∀ i, r i + ℓ i = d-1) then 1 else 0 := by
  have hd := h.pos
  by_cases hover : ∃ i, d ≤ s i + t i
  · obtain ⟨i, hi⟩ := hover
    have hn : ¬ ((∀ j, s j + t j = d-1) ∧ (∀ j, r j + ℓ j = d-1)) := by
      intro he
      have := he.1 i
      omega
    have hz := entry_higher h (hs i) hi (r i) (ℓ i)
    rw [prod_eq_zero (mem_univ i) hz, mul_zero, if_neg hn]
  have hle (i : Fin n) (_ : i ∈ univ) : s i + t i ≤ d - 1 := by
    have hni : ¬ d ≤ s i + t i := fun hi => hover ⟨i, hi⟩
    omega
  have hsum : ∑ i, (s i + t i) = ∑ _ : Fin n, (d - 1) := by
    apply le_antisymm (sum_le_sum hle)
    simpa only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_id] using hdeg
  have he (i : Fin n) := (sum_eq_sum_iff_of_le hle).mp hsum i (mem_univ _)
  have hentry (i : Fin n) := entry_top h
    (show s i + t i + 1 = d by have := he i; omega) (r i) (ℓ i) (hℓ i)
  have hne : ξ ≠ 0 := by
    intro h0
    exact zero_ne_one ((zero_pow hd.ne').symm.trans (h0 ▸ h.pow_eq))
  simp_rw [hentry]
  rw [prod_ite_zero, prod_pow_eq_pow_sum]
  simp only [mem_univ, forall_const, and_iff_right he, mul_ite, inv_mul_cancel₀ (pow_ne_zero _ hne),
    mul_zero]

#print axioms join_top
#print axioms join_higher
#print axioms entry_top
#print axioms entry_higher
#print axioms join_power

end Excitation
