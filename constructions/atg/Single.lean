import Activation
import Mathlib.Tactic.FieldSimp

/-! The one-copy obstruction is for rational local maps. It does not apply
to rational points of the Zariski closure. -/
namespace Detector.Activation
open Matrix
open scoped Kronecker
set_option autoImplicit false

private abbrev Mat := Matrix (Fin 2) (Fin 2) ℚ

private theorem reduced (x : ℚ) :
    (x.num : ZMod 4)^2 = 1 ∨ (x.den : ZMod 4)^2 = 1 := by
  let f := ZMod.castHom (show 2 ∣ 4 by decide) (ZMod 2)
  have h : ∀ a : ZMod 4, a^2 ≠ 1 → f a = 0 := by unfold f; decide +kernel
  by_contra! hn
  have ha := h _ hn.1
  have hb := h _ hn.2
  rw [map_intCast, ZMod.intCast_zmod_eq_zero_iff_dvd] at ha
  rw [map_natCast, ZMod.natCast_zmod_eq_zero_iff_dvd] at hb
  have hd : 2 ∣ x.num.natAbs := Int.natAbs_dvd_natAbs.mpr ha
  have hg := Nat.dvd_gcd hd hb
  rw [x.reduced.gcd_eq_one] at hg
  exact (by decide : ¬ 2 ∣ 1) hg

/-- If both reduced numerators were even, then the numerator and denominator
of z would have squares summing to zero modulo four. -/
private theorem row_parity (x y z : ℚ) (h : x * y = 1 + z^2) :
    (x.num : ZMod 4)^2 = 1 ∨ (y.num : ZMod 4)^2 = 1 := by
  have hc : (x.num : ℤ) * y.num * (z.den : ℤ)^2 =
      ((z.den : ℤ)^2 + z.num^2) * x.den * y.den := by
    have h₁ := x.den_nz
    have h₂ := y.den_nz
    have h₃ := z.den_nz
    rw [← x.num_div_den, ← y.num_div_den, ← z.num_div_den] at h
    field_simp at h
    rw [mul_assoc (_ + _)]
    exact_mod_cast h
  have hm := congrArg (Int.castRingHom (ZMod 4)) hc
  simp only [map_mul, map_add, map_pow, Int.coe_castRingHom, Int.cast_natCast] at hm
  apply Classical.byContradiction
  intro hn
  rw [not_or] at hn
  have hxy : ∀ a b : ZMod 4, a^2 ≠ 1 → b^2 ≠ 1 → a * b = 0 := by decide
  rw [hxy _ _ hn.1 hn.2, zero_mul] at hm
  have bad : ∀ a b c d : ZMod 4, a^2 = 1 → b^2 = 1 → (c^2 = 1 ∨ d^2 = 1) →
      0 ≠ (d^2 + c^2) * a * b := by decide
  exact bad _ _ _ _ ((reduced x).resolve_left hn.1) ((reduced y).resolve_left hn.2)
    (reduced z) hm

private def normRow (A : Mat) (i : Fin 2) := (A i 0)^2 + (A i 1)^2

/-- Apply Lagrange's identity to the rows of A, dividing by det(A)².
One squared row norm divided by det(A) has odd reduced numerator. -/
private theorem choose_row (A : Mat) (h : A.det ≠ 0) :
    ∃ (i : Fin 2) (p : ℕ) (q : ℤ), (q : ZMod 4)^2 = 1 ∧
      normRow A i * p = A.det * q := by
  let r (i : Fin 2) := normRow A i / A.det
  let z := (A 0 0 * A 1 0 + A 0 1 * A 1 1) / A.det
  have he : r 0 * r 1 = 1 + z^2 := by
    unfold r z normRow
    field_simp
    rw [det_fin_two]
    ring
  have ex : ∃ i, ((r i).num : ZMod 4)^2 = 1 := by
    rcases row_parity _ _ _ he with hx | hy
    · exact ⟨0,hx⟩
    · exact ⟨1,hy⟩
  obtain ⟨i, hi⟩ := ex
  refine ⟨i, (r i).den, (r i).num, hi, ?_⟩
  have hd := (r i).den_nz
  have hi' : normRow A i / A.det = ((r i).num : ℚ) / (r i).den := (r i).num_div_den.symm
  exact (div_eq_div_iff h (Nat.cast_ne_zero.mpr hd)).mp hi' |>.trans (mul_comm _ _)

private theorem dk : K.det = 9 := by decide +kernel

private theorem entry (A B C D : Mat) (i j k l : Fin 2) :
    act A B C D K (i,j) (k,l) = (A*C) i k * (B*D) j l +
      2 * ((A*J*C) i k * (B*J*D) j l) := by
  simp only [act, K, Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul,
    Matrix.mul_one, ← mul_kronecker_mul, Matrix.add_apply, kronecker_apply,
    Matrix.smul_apply, smul_eq_mul]

private theorem pair_det (A C : Mat) (i : Fin 2) :
    (A*C) i 0 * (A*J*C) i 1 - (A*C) i 1 * (A*J*C) i 0 =
      -normRow A i * C.det := by
  have h : J 0 0 = 0 ∧ J 0 1 = -1 ∧ J 1 0 = 1 ∧ J 1 1 = 0 := by decide +kernel
  simp only [normRow, det_fin_two, Matrix.mul_apply, Fin.sum_univ_two,
    h.1, h.2.1, h.2.2.1, h.2.2.2]
  ring

private def minor {R : Type} [CommRing R] (V : Crossing (Fin 2) R) (i j : Fin 2) : R :=
  V (i,j) (0,0) * V (i,j) (1,1) - V (i,j) (0,1) * V (i,j) (1,0)

private theorem minor_act (A B C D : Mat) (i j : Fin 2) :
    minor (act A B C D K) i j = 2 * normRow A i * normRow B j * C.det * D.det := by
  simp only [minor, entry]
  calc
    _ = 2 * ((A*C) i 0 * (A*J*C) i 1 - (A*C) i 1 * (A*J*C) i 0) *
         ((B*D) j 0 * (B*J*D) j 1 - (B*D) j 1 * (B*J*D) j 0) := by ring
    _ = _ := by rw [pair_det, pair_det]; ring

private theorem det_act (A B C D : Mat) :
    (act A B C D K).det = 9 * (A.det * B.det * C.det * D.det)^2 := by
  simp only [act, det_mul, dk, det_kronecker, Fintype.card_fin]
  ring

private theorem minor_mod (U : Crossing (Fin 2) ℤ)
    (hu : U.map (Int.castRingHom (ZMod 4)) = 1) (i j : Fin 2) :
    (4 : ℤ) ∣ minor U i j := by
  have hone : ∀ a b : Fin 2, minor (1 : Crossing (Fin 2) (ZMod 4)) a b = 0 := by decide
  have h : Int.castRingHom (ZMod 4) (minor U i j) = 0 := by
    rw [← hone i j, ← hu]
    simp only [minor, map_sub, map_mul, Matrix.map_apply]
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ 4).mp h

/-- The single binary tensor has no lift modulo four by rational maps,
even allowing maps that are singular. -/
theorem single_impossible (A B C D : Matrix (Fin 2) (Fin 2) ℚ)
    (U : Crossing (Fin 2) ℤ) (hu : U.map (Int.castRingHom (ZMod 4)) = 1)
    (he : U.map (Int.castRingHom ℚ) = act A B C D K) : False := by
  have hmod : (U.det : ZMod 4) = 1 := by
    change Int.castRingHom (ZMod 4) U.det = _
    rw [RingHom.map_det, RingHom.mapMatrix_apply, hu, det_one]
  have hd : (U.det : ℚ) = 9 * (A.det * B.det * C.det * D.det)^2 := by
    change Int.castRingHom ℚ U.det = _
    rw [RingHom.map_det, RingHom.mapMatrix_apply, he, det_act]
  have hn : (U.det : ℚ) ≠ 0 := by
    intro hz
    have hz' : U.det = 0 := by exact_mod_cast hz
    rw [hz', Int.cast_zero] at hmod
    exact (show (0 : ZMod 4) ≠ 1 by decide) hmod
  have ha : A.det ≠ 0 := by
    intro hz
    apply hn
    simp [hd, hz]
  have hb : B.det ≠ 0 := by
    intro hz
    apply hn
    simp [hd, hz]
  obtain ⟨i,p,q,hq,hai⟩ := choose_row A ha
  obtain ⟨j,r,s,hs,hbj⟩ := choose_row B hb
  obtain ⟨t,ht⟩ := minor_mod U hu i j
  have hm : ((minor U i j : ℤ) : ℚ) = 2 * normRow A i * normRow B j * C.det * D.det := by
    rw [← minor_act, ← he]
    simp only [minor, Int.cast_sub, Int.cast_mul, Int.coe_castRingHom, Matrix.map_apply]
  have hk : 4 * (t : ℚ) * p * r = 2 * (A.det * B.det * C.det * D.det) * q * s := by
    rw [ht, Int.cast_mul, Int.cast_ofNat] at hm
    calc
      _ = 2 * (normRow A i * p) * (normRow B j * r) * C.det * D.det := by rw [hm]; ring
      _ = _ := by rw [hai, hbj]; ring
  have hz : (4 : ℤ) * (9 * (t * p * r)^2) = U.det * q^2 * s^2 := by
    suffices (4 : ℚ) * (9 * ((t : ℚ) * p * r)^2) = (U.det : ℚ) * q^2 * s^2 by
      exact_mod_cast this
    apply mul_left_cancel₀ (show (4 : ℚ) ≠ 0 by decide)
    calc
      _ = 9 * (4 * (t : ℚ) * p * r)^2 := by ring
      _ = _ := by rw [hk, hd]; ring
  have hf := congrArg (Int.castRingHom (ZMod 4)) hz
  simp only [map_mul, map_pow, Int.coe_castRingHom, Int.cast_ofNat, hmod, hq, hs] at hf
  rw [show (4 : ZMod 4) = 0 by decide, zero_mul, one_mul, one_mul] at hf
  exact (show (0 : ZMod 4) ≠ 1 by decide) hf

/-- Activation under invertible rational changes of basis on the four legs. -/
theorem activation :
    (¬ ∃ U : Crossing (Fin 2) ℤ, U.map (Int.castRingHom (ZMod 4)) = 1 ∧
      orbit K (U.map (Int.castRingHom ℚ))) ∧
    (∃ W : Crossing Pair ℤ, W.map (Int.castRingHom (ZMod 4)) = 1 ∧
      orbit Kgroup (W.map (Int.castRingHom ℚ))) := by
  refine ⟨?_, witness, witness_mod, witness_orbit⟩
  rintro ⟨U, hu, A, B, C, D, _, _, _, _, he⟩
  exact single_impossible A B C D U hu he.symm

#print axioms single_impossible
#print axioms activation

end Detector.Activation
