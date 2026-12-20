import Divisor
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-! Divisibility for the weighted three-replica obstruction. Multiplying by
the adjugate and determinant of L ⊗ L produces a nonnegative scalar modulo
d², to which the singular-matrix lemma applies. -/

namespace Detector
open Matrix
open scoped Kronecker
set_option autoImplicit false

/-- The factor three cannot hide even one missing prime in the square. -/
private theorem cancel_three (d a : ℕ) (hd : 0 < d) (h : d ^ 2 ∣ 3 * a ^ 2) :
    d ∣ a := by
  let g := Nat.gcd d a
  have hg : 0 < g := Nat.gcd_pos_of_pos_left a hd
  have hdg : g * (d / g) = d := Nat.mul_div_cancel' (Nat.gcd_dvd_left d a)
  have hag : g * (a / g) = a := Nat.mul_div_cancel' (Nat.gcd_dvd_right d a)
  have hcop : Nat.Coprime (d / g) (a / g) := Nat.coprime_div_gcd_div_gcd hg
  have hh : (d / g) ^ 2 ∣ 3 * (a / g) ^ 2 := by
    apply Nat.dvd_of_mul_dvd_mul_left (pow_pos hg 2)
    rw [← mul_pow, mul_left_comm _ 3, ← mul_pow, hdg, hag]
    exact h
  have h₃ : (d / g) ^ 2 ≤ 3 :=
    Nat.le_of_dvd (by decide) ((hcop.pow 2 2).dvd_of_dvd_mul_right hh)
  have he : d / g = 1 := by
    have hne : d / g ≠ 0 := fun hzero => by rw [hzero, mul_zero] at hdg; omega
    by_contra hne₁
    have hle : 2 ≤ d / g := lt_of_le_of_ne (Nat.one_le_iff_ne_zero.mpr hne) (Ne.symm hne₁)
    have hge := Nat.pow_le_pow_left hle 2
    omega
  rw [he, mul_one] at hdg
  exact hdg ▸ (show g ∣ a from Nat.gcd_dvd_right d a)

variable {I : Type*} [Fintype I] [DecidableEq I]

private theorem tensor_det_mod (L : Matrix I I ℤ) (d : ℕ)
    (hL : L.map (Int.castRingHom (ZMod d)) = 1) :
    Int.castRingHom (ZMod d) (L ⊗ₖ L).det = 1 := by
  rw [RingHom.map_det, RingHom.mapMatrix_apply]
  have hh : (L ⊗ₖ L).map (Int.castRingHom (ZMod d)) =
      L.map (Int.castRingHom (ZMod d)) ⊗ₖ L.map (Int.castRingHom (ZMod d)) := by
    ext ⟨a,b⟩ ⟨c,e⟩
    simp only [Matrix.map_apply, kronecker_apply, map_mul]
  rw [hh, hL, one_kronecker_one, det_one]

omit [Fintype I] in
private theorem tensor_sq_mod (L T : Matrix I I ℤ) (d : ℕ)
    (hL : L.map (Int.castRingHom (ZMod d)) = 1)
    (hT : T.map (Int.castRingHom (ZMod d)) = 1) :
    ((T - L) ⊗ₖ (T - L)).map (Int.castRingHom (ZMod (d ^ 2))) = 0 := by
  have hw (i j : I) : (d : ℤ) ∣ (T - L) i j := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd, Matrix.sub_apply, Int.cast_sub, sub_eq_zero]
    exact congrArg (fun M : Matrix I I (ZMod d) => M i j) (hT.trans hL.symm)
  ext ⟨a,b⟩ ⟨c,e⟩
  rw [Matrix.map_apply, Matrix.zero_apply, kronecker_apply, Int.coe_castRingHom,
    ZMod.intCast_zmod_eq_zero_iff_dvd, Nat.cast_pow, sq]
  exact mul_dvd_mul (hw _ _) (hw _ _)

private theorem adjusted (A B : Matrix I I ℤ) (d : ℕ) (h b : ℤ) (hd : 0 < d)
    (ha : A.map (Int.castRingHom (ZMod (d ^ 2))) = 0)
    (hz : (h • A + (3 * b ^ 2) • B).det = 0) :
    (d : ℤ) ∣ b * B.det := by
  let S := B.det • ((h • A + (3 * b ^ 2) • B) * B.adjugate)
  have hs : S.det = 0 := by
    unfold S
    rw [det_smul, det_mul, hz, zero_mul, mul_zero]
  have hform : S = B.det • ((h • A) * B.adjugate) +
      (3 * (b * B.det) ^ 2) • (1 : Matrix I I ℤ) := by
    unfold S
    rw [Matrix.add_mul, Matrix.smul_mul (3 * b ^ 2), mul_adjugate, smul_add,
      smul_smul, smul_smul]
    congr 2
    ring
  let f := Int.castRingHom (ZMod (d ^ 2))
  have h₀ : f.mapMatrix (h • A) = 0 := by
    ext i j
    have hh : f (A i j) = 0 := congrArg (fun M : Matrix I I (ZMod (d ^ 2)) => M i j) ha
    rw [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.smul_apply, smul_eq_mul,
      map_mul, hh, mul_zero, Matrix.zero_apply]
  have h₁ : f.mapMatrix ((h • A) * B.adjugate) = 0 := by rw [map_mul, h₀, zero_mul]
  let k := 3 * (b * B.det).natAbs ^ 2
  have hk : (k : ℤ) = 3 * (b * B.det) ^ 2 := by
    simp only [k, Nat.cast_mul, Nat.cast_ofNat, Nat.cast_pow, Int.natCast_natAbs, sq_abs]
  have hmod : S.map f = (k : ZMod (d ^ 2)) • (1 : Matrix I I (ZMod (d ^ 2))) := by
    rw [hform, ← hk]
    ext i j
    have hh : f (((h • A) * B.adjugate) i j) = 0 :=
      congrArg (fun M : Matrix I I (ZMod (d ^ 2)) => M i j) h₁
    simp only [Matrix.map_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, map_add,
      map_mul, hh, mul_zero, zero_add, map_natCast, Matrix.one_apply, apply_ite, map_zero, map_one]
    by_cases hij : i = j <;> simp [hij]
  exact Int.natCast_dvd.mpr (cancel_three d _ hd (dvd_scalar _ _ k (pow_pos hd _) hs hmod))

/-- The two replica matrices may have arbitrary common size. No coprimality
condition on the coefficient h or on the modulus is required. -/
theorem weighted_dvd (L T : Matrix I I ℤ) (d : ℕ) (h b : ℤ) (hd : 0 < d)
    (hL : L.map (Int.castRingHom (ZMod d)) = 1)
    (hT : T.map (Int.castRingHom (ZMod d)) = 1)
    (hz : (h • ((T - L) ⊗ₖ (T - L)) + (3 * b ^ 2) • (L ⊗ₖ L)).det = 0) :
    (d : ℤ) ∣ b := by
  have hh := adjusted _ _ d h b hd (tensor_sq_mod L T d hL hT) hz
  have he : (((L ⊗ₖ L).det : ℤ) : ZMod d) = 1 := tensor_det_mod L d hL
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd, Int.cast_mul, he, mul_one] at hh
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd b d).mp hh

section Blocks
variable {R : Type*} [CommRing R]

/-- The single-excitation block, omitting the common factor v².
Taking z = 1 gives the unshifted matching. -/
def weightedBlock (u v z : R) : Matrix (Fin 2) (Fin 2) R :=
  !![u, (u + v) * z ^ 2; (u + v) * z, u]

theorem weighted_block_dets (u v ω : R) (hω : ω ^ 2 + ω + 1 = 0) :
    (weightedBlock u v 1).det = -(v * (2 * u + v)) ∧
    (weightedBlock u v ω - weightedBlock u v 1).det = -(3 * (u + v) ^ 2) := by
  constructor
  · simp [Matrix.det_fin_two, weightedBlock]
    ring
  · simp [Matrix.det_fin_two, weightedBlock]
    have h₂ : ω ^ 2 = -ω - 1 := by
      rw [← sub_eq_zero]
      convert hω using 1
      ring
    rw [h₂]
    have h₃ : -(u + v) ^ 2 * (ω ^ 2 + ω + 1) = 0 := by rw [hω, mul_zero]
    rw [← sub_eq_zero]
    convert h₃ using 1
    ring

/-- The alternating tensor on two letters is multiplied by the determinant
under the tensor square, so the two indicated columns coincide. -/
private theorem two_by_two (A B : Matrix (Fin 2) (Fin 2) R) :
    (A.det • (B ⊗ₖ B) - B.det • (A ⊗ₖ A)).det = 0 := by
  apply det_zero_of_column_eq (show ((0,1) : Fin 2 × Fin 2) ≠ (1,0) by decide)
  rintro ⟨i,j⟩
  simp only [Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul, kronecker_apply,
    Matrix.det_fin_two]
  fin_cases i <;> fin_cases j <;> simp <;> ring

/-- The signed quadratic detector vanishes on this block over any
commutative ring, including degenerate choices of the two weights. -/
theorem weighted_block_zero (u v ω : R) (hω : ω ^ 2 + ω + 1 = 0) :
    let L := weightedBlock u v 1
    let T := weightedBlock u v ω
    ((-(v * (2 * u + v))) • ((T - L) ⊗ₖ (T - L)) +
      (3 * (u + v) ^ 2) • (L ⊗ₖ L)).det = 0 := by
  obtain ⟨hl, hd⟩ := weighted_block_dets u v ω hω
  have hh := two_by_two (weightedBlock u v 1) (weightedBlock u v ω - weightedBlock u v 1)
  rw [hl, hd, neg_smul (3 * (u + v) ^ 2), sub_neg_eq_add] at hh
  exact hh
end Blocks

#print axioms weighted_dvd
#print axioms weighted_block_dets
#print axioms weighted_block_zero
end Detector
