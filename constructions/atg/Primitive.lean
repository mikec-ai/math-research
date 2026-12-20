import FirstLetter
import Mathlib.Algebra.Field.ZMod

/-! A direct modular obstruction via one covector. Scale the rational
covector to a primitive integral vector before reduction. Only the
output tensor and the scaled covector are reduced modulo a prime. -/

namespace PowerSlice
set_option autoImplicit false
open Finset

variable {I J : Type*} [Fintype I]

private theorem clear (z : I → ℚ) :
    ∃ (r : ℚ) (v : I → ℤ), r ≠ 0 ∧ ∀ i, (v i : ℚ) = r * z i := by
  let d := ∏ i, (z i).den
  have hd : d ≠ 0 := prod_ne_zero_iff.mpr fun i _ => Rat.den_ne_zero (z i)
  have hv (i : I) : ∃ a : ℤ, (a : ℚ) = (d : ℚ) * z i := by
    obtain ⟨k, hk⟩ : (z i).den ∣ d :=
      dvd_prod_of_mem (fun j => (z j).den) (mem_univ i)
    refine ⟨(z i).num * k, ?_⟩
    rw [Int.cast_mul, Int.cast_natCast, hk, Nat.cast_mul, ← Rat.mul_den_eq_num]
    ring
  exact ⟨d, fun i => (hv i).choose, Nat.cast_ne_zero.mpr hd, fun i => (hv i).choose_spec⟩

/-- Minimize the absolute value of one fixed nonzero coordinate among
integral representatives of the rational line. Any common divisor greater
than one would give an integral representative with a smaller coordinate. -/
theorem primitive_scale (z : I → ℚ) (hz : z ≠ 0) :
    ∃ (r : ℚ) (v : I → ℤ), r ≠ 0 ∧ (∀ i, (v i : ℚ) = r * z i) ∧
      ∀ d : ℕ, 1 < d → ∃ i, (v i : ZMod d) ≠ 0 := by
  classical
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hz
  let good (k : ℕ) := ∃ (r : ℚ) (v : I → ℤ), r ≠ 0 ∧
    (∀ i, (v i : ℚ) = r * z i) ∧ (v j).natAbs = k
  have hex : ∃ k, good k := by
    obtain ⟨r, v, hr, hv⟩ := clear z
    exact ⟨_, r, v, hr, hv, rfl⟩
  obtain ⟨r, v, hr, hv, he⟩ := Nat.find_spec hex
  refine ⟨r, v, hr, hv, ?_⟩
  intro d hd
  by_contra hall
  have hdiv (i : I) : (d : ℤ) ∣ v i :=
    (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp
      (by_contra fun h => hall ⟨i, h⟩)
  let w (i : I) := (hdiv i).choose
  have hw (i : I) : v i = (d : ℤ) * w i := (hdiv i).choose_spec
  have hdq : (d : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hrat (i : I) : (w i : ℚ) = (r / d) * z i := by
    apply mul_left_cancel₀ hdq
    rw [← Int.cast_natCast d, ← Int.cast_mul, ← hw, hv, Int.cast_natCast,
      ← mul_assoc, mul_div_cancel₀ _ hdq]
  have hmin : Nat.find hex ≤ (w j).natAbs :=
    Nat.find_min' hex ⟨r / d, w, div_ne_zero hr hdq, hrat, rfl⟩
  have hn : 0 < (w j).natAbs := by
    apply Int.natAbs_pos.mpr
    intro hwj
    have heq := hrat j
    rw [hwj, Int.cast_zero] at heq
    exact mul_ne_zero (div_ne_zero hr hdq) hj heq.symm
  rw [hw, Int.natAbs_mul, Int.natAbs_natCast] at he
  have hlt := Nat.mul_lt_mul_of_pos_right hd hn
  rw [one_mul, he] at hlt
  exact (not_lt_of_ge hmin) hlt

variable [DecidableEq I] [Fintype J] [DecidableEq J]

/-- For each nonzero rational first-leg covector, one can select a coordinate
on the second leg giving a nonsingular matrix on the last two legs.
The two pairs of opposite legs may have different alphabet sizes. -/
theorem nonsingular_slice (p : ℕ) (hp : p.Prime) (U : I → I → J → J → ℤ)
    (hu : ∀ a b x y, (U a b x y : ZMod p) = if a = b ∧ x = y then 1 else 0)
    (z : I → ℚ) (hz : z ≠ 0) :
    ∃ b, (Matrix.of fun x y => ∑ a, z a * (U a b x y : ℚ)).det ≠ 0 := by
  letI : Fact p.Prime := ⟨hp⟩
  obtain ⟨r, v, _, hv, hprim⟩ := primitive_scale z hz
  obtain ⟨b, hb⟩ := hprim p hp.one_lt
  let S : Matrix J J ℤ := Matrix.of fun x y => ∑ a, v a * U a b x y
  have hmod : S.map (Int.cast : ℤ → ZMod p) = (v b : ZMod p) • (1 : Matrix J J (ZMod p)) := by
    ext x y
    by_cases hxy : x = y <;>
      simp [S, Matrix.smul_apply, Matrix.one_apply, hu, hxy, mul_ite]
  have hs : S.det ≠ 0 := by
    intro hs₀
    have he : (S.det : ZMod p) = 0 := by rw [hs₀, Int.cast_zero]
    rw [Int.cast_det, hmod, Matrix.det_smul, Matrix.det_one, mul_one] at he
    exact pow_ne_zero _ hb he
  have hrat : S.map (Int.cast : ℤ → ℚ) =
      r • (Matrix.of fun x y => ∑ a, z a * (U a b x y : ℚ)) := by
    ext x y
    simp only [S, Matrix.map_apply, Matrix.of_apply, Int.cast_sum, Int.cast_mul, hv,
      Matrix.smul_apply, smul_eq_mul, mul_sum, mul_assoc]
  refine ⟨b, ?_⟩
  intro hzero
  have hnz : (S.det : ℚ) ≠ 0 := Int.cast_ne_zero.mpr hs
  rw [Int.cast_det, hrat, Matrix.det_smul, hzero, mul_zero] at hnz
  exact hnz rfl

/-- Direct obstruction for arbitrary rational maps on the grouped words
of a positive tensor power. The modulus can be composite. -/
theorem primitive_obstruction {n m d : ℕ} (hn : 1 ≤ n) (hm : 3 ≤ m) (hd : 1 < d)
    (A B C D : Matrix (Word n m) (Word n m) ℚ)
    (U : Word n m → Word n m → Word n m → Word n m → ℤ)
    (hU : ∀ a b x y, output A B C D a b x y = (U a b x y : ℚ))
    (hu : ∀ a b x y, (U a b x y : ZMod d) = if a = b ∧ x = y then 1 else 0) :
    False := by
  cases n with
  | zero => omega
  | succ n =>
    letI : NeZero m := ⟨by omega⟩
    obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd hd.ne'
    have hpU (a b x y : Word (n+1) m) :
        (U a b x y : ZMod p) = if a = b ∧ x = y then 1 else 0 := by
      have he := congrArg (ZMod.castHom hpd (ZMod p)) (hu a b x y)
      simpa only [map_intCast, apply_ite (ZMod.castHom hpd (ZMod p)), map_one, map_zero] using he
    obtain ⟨z, hz, hr⟩ := common_rank A B C D
    obtain ⟨b, hb⟩ := nonsingular_slice p hp U hpU z hz
    simp only [← hU] at hb
    have hf := Matrix.rank_of_isUnit _ ((Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hb))
    have he := hr b
    rw [hf, Fintype.card_fun, Fintype.card_fin, Fintype.card_fin, pow_succ, Nat.mul_comm] at he
    exact (not_le_of_gt (Nat.mul_lt_mul_of_pos_right (show 2 < m by omega) (pow_pos (by omega) n))) he

#print axioms primitive_scale
#print axioms nonsingular_slice
#print axioms primitive_obstruction
end PowerSlice
