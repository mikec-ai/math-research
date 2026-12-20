import Cycle
import Mathlib.Data.ZMod.Basic

/-! A singular integral matrix congruent to kI modulo d forces d ∣ k.
Apply this to the integral detector to retain prime-power information. -/

namespace Detector
set_option autoImplicit false

private theorem residual {T : Type*} [DecidableEq T]
    (S : Matrix T T ℤ) (d k : ℕ)
    (h : S.map (Int.castRingHom (ZMod d)) = (k : ZMod d) • (1 : Matrix T T (ZMod d))) :
    ∃ N : Matrix T T ℤ, S = (k : ℤ) • (1 : Matrix T T ℤ) + (d : ℤ) • N := by
  have hv (i j : T) : (d : ℤ) ∣ S i j - (k : ℤ) * (1 : Matrix T T ℤ) i j := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd, Int.cast_sub, sub_eq_zero]
    have h₀ := congrArg (fun M : Matrix T T (ZMod d) => M i j) h
    simpa [Matrix.smul_apply, Matrix.one_apply, Int.coe_castRingHom, apply_ite] using h₀
  refine ⟨Matrix.of fun i j => (hv i j).choose, ?_⟩
  ext i j
  simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.of_apply]
  rw [add_comm]
  exact sub_eq_iff_eq_add.mp (hv i j).choose_spec

/-- Divide out gcd(d,k) before reducing the determinant modulo d/gcd(d,k). -/
theorem dvd_scalar {T : Type*} [Fintype T] [DecidableEq T]
    (S : Matrix T T ℤ) (d k : ℕ) (hd : 0 < d) (hs : S.det = 0)
    (h : S.map (Int.castRingHom (ZMod d)) = (k : ZMod d) • (1 : Matrix T T (ZMod d))) :
    d ∣ k := by
  let g := Nat.gcd d k
  have hg : 0 < g := Nat.gcd_pos_of_pos_left k hd
  have hdg : g * (d / g) = d := Nat.mul_div_cancel' (Nat.gcd_dvd_left d k)
  have hkg : g * (k / g) = k := Nat.mul_div_cancel' (Nat.gcd_dvd_right d k)
  obtain ⟨N, hN⟩ := residual S d k h
  let V := ((k / g : ℕ) : ℤ) • (1 : Matrix T T ℤ) + ((d / g : ℕ) : ℤ) • N
  have hV : S = (g : ℤ) • V := by
    unfold V
    rw [smul_add, smul_smul, smul_smul, ← Nat.cast_mul, ← Nat.cast_mul, hdg, hkg, hN]
  have hz : V.det = 0 := by
    rw [hV, Matrix.det_smul] at hs
    exact (mul_eq_zero.mp hs).resolve_left (pow_ne_zero _ (Nat.cast_ne_zero.mpr hg.ne'))
  have hm : (Int.castRingHom (ZMod (d / g))).mapMatrix V =
      ((k / g : ℕ) : ZMod (d / g)) • (1 : Matrix T T (ZMod (d / g))) := by
    ext i j
    simp only [RingHom.mapMatrix_apply, V, Matrix.add_apply, Matrix.map_apply,
      Matrix.smul_apply, smul_eq_mul, Int.coe_castRingHom, Int.cast_add, Int.cast_mul,
      Int.cast_natCast, zero_mul, add_zero, Int.cast_one, Int.cast_zero,
      Matrix.one_apply, apply_ite, ZMod.natCast_self]
    by_cases hij : i = j <;> simp [hij]
  have hpow : d / g ∣ (k / g) ^ Fintype.card T := by
    rw [← ZMod.natCast_zmod_eq_zero_iff_dvd, Nat.cast_pow]
    have hh := congrArg (Int.castRingHom (ZMod (d / g))) hz
    rwa [RingHom.map_det, hm, Matrix.det_smul, Matrix.det_one, mul_one, map_zero] at hh
  have hcop : Nat.Coprime (d / g) (k / g) := Nat.coprime_div_gcd_div_gcd hg
  have he : d / g = 1 := (hcop.pow_right _).eq_one_of_dvd hpow
  rw [he, mul_one] at hdg
  exact hdg ▸ (show g ∣ k from Nat.gcd_dvd_right d k)

variable {I J G : Type*} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J] [Fintype G]

/-- A singular detector on an integral lift forces d to divide the
number of permutations in the family, counted with multiplicity. -/
theorem dvd_card (d : ℕ) (hd : 0 < d) (σ : G → Equiv.Perm J)
    (U : Matrix (I × I) (I × I) ℤ) (hs : (detector σ U).det = 0)
    (hu : U.map (Int.castRingHom (ZMod d)) = 1) : d ∣ Fintype.card G := by
  apply dvd_scalar _ _ _ hd hs
  rw [detector_map, hu, detector_one]

theorem dvd_card_lift (d : ℕ) (hd : 0 < d) (σ : G → Equiv.Perm J)
    (A B C D : Matrix I I ℚ) (K : Matrix (I × I) (I × I) ℚ)
    (U : Matrix (I × I) (I × I) ℤ) (hs : (detector σ K).det = 0)
    (hact : U.map (Int.castRingHom ℚ) = act A B C D K)
    (hu : U.map (Int.castRingHom (ZMod d)) = 1) : d ∣ Fintype.card G := by
  apply dvd_card _ hd σ U _ hu
  apply det_int_zero
  rw [hact]
  exact det_zero_preserved σ A B C D K hs

/-- Every integral lift on a positive power of W₂ has modulus dividing two.
All four rational maps may couple the letters within each leg. -/
theorem binary_dvd_two (n d : ℕ) (hd : 0 < d)
    (A B C D : Matrix (PowerSlice.Word (n + 1) 2) (PowerSlice.Word (n + 1) 2) ℚ)
    (U : Matrix (PowerSlice.Word (n + 1) 2 × PowerSlice.Word (n + 1) 2)
                (PowerSlice.Word (n + 1) 2 × PowerSlice.Word (n + 1) 2) ℤ)
    (hact : U.map (Int.castRingHom ℚ) = act A B C D (binaryK (n + 1)))
    (hu : U.map (Int.castRingHom (ZMod d)) = 1) : d ∣ 2 := by
  simpa using dvd_card_lift d hd binaryCycle A B C D _ U (binary_singular n) hact hu

#print axioms dvd_scalar
#print axioms dvd_card
#print axioms dvd_card_lift
#print axioms binary_dvd_two
end Detector
