import Mathlib.Data.Matrix.Kronecker
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Rat.Cast.Order

/-!
Coupled matrix powers indexed by a finite family of permutations.
The resulting polynomial detector intertwines independent maps on
the four legs, with no invertibility hypotheses on the maps.
-/
namespace Detector
open Finset Matrix
open scoped Kronecker
set_option autoImplicit false

variable {I J G R : Type*} [CommRing R]

def detector [Fintype J] [Fintype G] (σ : G → Equiv.Perm J)
    (K : Matrix (I × I) (I × I) R) :
    Matrix ((J → I) × (J → I)) ((J → I) × (J → I)) R :=
  Matrix.of fun a c =>
    ∑ g, ∏ j, K (a.1 j, a.2 (σ g j)) (c.1 j, c.2 (σ g j))

theorem detector_apply [Fintype J] [Fintype G] (σ : G → Equiv.Perm J)
    (K : Matrix (I × I) (I × I) R) (a b c d : J → I) :
    detector σ K (a,b) (c,d) =
      ∑ g, ∏ j, K (a j, b (σ g j)) (c j, d (σ g j)) := rfl

def act [Fintype I] (A B C D : Matrix I I R) (K : Matrix (I × I) (I × I) R) :
    Matrix (I × I) (I × I) R :=
  (A ⊗ₖ B) * K * (C ⊗ₖ D)

/-- Matrix power with one factor for each position of a word. -/
def wordPower (J : Type*) [Fintype J] (A : Matrix I I R) : Matrix (J → I) (J → I) R :=
  Matrix.of fun a c => ∏ j, A (a j) (c j)

/-- A pair of words determines a word of pairs even when the second
word is read in a different order. -/
private def pairEquiv (τ : Equiv.Perm J) : ((J → I) × (J → I)) ≃ (J → I × I) where
  toFun a j := (a.1 j, a.2 (τ j))
  invFun b := (fun j => (b j).1, fun j => (b (τ.symm j)).2)
  left_inv := by intro a; simp
  right_inv := by intro b; simp

variable [Fintype J]

private def sector (τ : Equiv.Perm J) (K : Matrix (I × I) (I × I) R) :
    Matrix ((J → I) × (J → I)) ((J → I) × (J → I)) R :=
  (wordPower J K).submatrix (pairEquiv τ) (pairEquiv τ)

private theorem detector_sum [Fintype G] (σ : G → Equiv.Perm J)
    (K : Matrix (I × I) (I × I) R) :
    detector σ K = ∑ g, sector (σ g) K := by
  ext a c
  rw [Matrix.sum_apply]
  rfl

/-- The permutation drops out on a product of two independent maps. -/
private theorem sector_kron (τ : Equiv.Perm J) (A B : Matrix I I R) :
    sector τ (A ⊗ₖ B) = wordPower J A ⊗ₖ wordPower J B := by
  ext ⟨a,b⟩ ⟨c,d⟩
  change (∏ j, A (a j) (c j) * B (b (τ j)) (d (τ j))) =
    (∏ j, A (a j) (c j)) * ∏ j, B (b j) (d j)
  rw [prod_mul_distrib, Equiv.prod_comp τ (fun j => B (b j) (d j))]

/-- The detector commutes with changing the coefficient ring. -/
theorem detector_map [Fintype G] {S : Type*} [CommRing S] (f : R →+* S)
    (σ : G → Equiv.Perm J) (K : Matrix (I × I) (I × I) R) :
    (detector σ K).map f = detector σ (K.map f) := by
  ext a c
  simp only [detector, of_apply, Matrix.map_apply, map_sum, map_prod]

section Products
variable [Fintype I] [DecidableEq J]

theorem wordPower_mul (A B : Matrix I I R) :
    wordPower J (A * B) = wordPower J A * wordPower J B := by
  ext a c
  simp only [wordPower, of_apply, Matrix.mul_apply]
  rw [Fintype.prod_sum (κ := fun _ : J => I)]
  apply sum_congr rfl
  intro b _
  rw [prod_mul_distrib]

private theorem sector_mul (τ : Equiv.Perm J) (K L : Matrix (I × I) (I × I) R) :
    sector τ (K * L) = sector τ K * sector τ L := by
  unfold sector
  rw [wordPower_mul, submatrix_mul_equiv]

/-- The same four lifted maps work for every summand of the detector. -/
theorem detector_act [Fintype G] (σ : G → Equiv.Perm J)
    (A B C D : Matrix I I R) (K : Matrix (I × I) (I × I) R) :
    detector σ (act A B C D K) =
      (wordPower J A ⊗ₖ wordPower J B) * detector σ K *
        (wordPower J C ⊗ₖ wordPower J D) := by
  rw [detector_sum, detector_sum, Matrix.mul_sum, Matrix.sum_mul]
  apply sum_congr rfl
  intro g _
  rw [act, sector_mul, sector_mul, sector_kron, sector_kron]

end Products

variable [DecidableEq I]

theorem wordPower_one :
    wordPower J (1 : Matrix I I R) = 1 := by
  ext a c
  simp only [wordPower, of_apply, Matrix.one_apply, prod_ite_zero, prod_const_one,
    mem_univ, forall_const]
  have h : (∀ j, a j = c j) ↔ a = c := funext_iff.symm
  simp only [h]

private theorem sector_one (τ : Equiv.Perm J) :
    sector τ (1 : Matrix (I × I) (I × I) R) = 1 := by
  rw [sector, wordPower_one, submatrix_one_equiv]

variable [Fintype G]

/-- Each permutation contributes one identity matrix. -/
theorem detector_one (σ : G → Equiv.Perm J) :
    detector σ (1 : Matrix (I × I) (I × I) R) =
      (Fintype.card G : R) • (1 : Matrix ((J → I) × (J → I)) ((J → I) × (J → I)) R) := by
  rw [detector_sum]
  simp only [sector_one, sum_const, card_univ, Nat.cast_smul_eq_nsmul]

variable [Fintype I] [DecidableEq J]

/-- Vanishing is preserved even by singular local maps. -/
theorem det_zero_preserved (σ : G → Equiv.Perm J)
    (A B C D : Matrix I I R) (K : Matrix (I × I) (I × I) R)
    (h : (detector σ K).det = 0) :
    (detector σ (act A B C D K)).det = 0 := by
  rw [detector_act, det_mul, det_mul, h, mul_zero, zero_mul]

theorem det_detector_one (σ : G → Equiv.Perm J) :
    (detector σ (1 : Matrix (I × I) (I × I) R)).det =
      (Fintype.card G : R) ^ Fintype.card ((J → I) × (J → I)) := by
  rw [detector_one, det_smul, det_one, mul_one]

theorem det_detector_map {S : Type*} [CommRing S] (f : R →+* S)
    (σ : G → Equiv.Perm J) (K : Matrix (I × I) (I × I) R) :
    f (detector σ K).det = (detector σ (K.map f)).det := by
  rw [f.map_det, ← detector_map]
  rfl

theorem det_reduces_to_one {S : Type*} [CommRing S] (f : R →+* S)
    (σ : G → Equiv.Perm J) (K : Matrix (I × I) (I × I) R)
    (h : K.map f = 1) :
    f (detector σ K).det =
      (Fintype.card G : S) ^ Fintype.card ((J → I) × (J → I)) := by
  rw [det_detector_map, h, det_detector_one]

/-- Rational vanishing descends to the integral detector. -/
theorem det_int_zero (σ : G → Equiv.Perm J) (K : Matrix (I × I) (I × I) ℤ)
    (hdet : (detector σ (K.map (Int.castRingHom ℚ))).det = 0) :
    (detector σ K).det = 0 := by
  rw [← det_detector_map] at hdet
  exact (Int.cast_eq_zero (α := ℚ)).mp hdet

/-- The exact exponent is the dimension of the detector. No primality
or squarefreeness of the modulus is required. -/
theorem dvd_card_pow (σ : G → Equiv.Perm J) (K : Matrix (I × I) (I × I) ℤ) (d : ℕ)
    (hmod : K.map (Int.castRingHom (ZMod d)) = 1)
    (hdet : (detector σ (K.map (Int.castRingHom ℚ))).det = 0) :
    d ∣ Fintype.card G ^ Fintype.card ((J → I) × (J → I)) := by
  have he := det_reduces_to_one (Int.castRingHom (ZMod d)) σ K hmod
  rw [det_int_zero σ K hdet, map_zero, ← Nat.cast_pow] at he
  exact (ZMod.natCast_zmod_eq_zero_iff_dvd _ _).mp he.symm

/-- A singular detector obstructs integral outputs of arbitrary rational
local maps whenever the claimed modulus fails the power divisibility test. -/
theorem dvd_card_pow_of_act (σ : G → Equiv.Perm J)
    (A B C D : Matrix I I ℚ) (K : Matrix (I × I) (I × I) ℚ)
    (U : Matrix (I × I) (I × I) ℤ) (d : ℕ)
    (hdet : (detector σ K).det = 0)
    (hact : U.map (Int.castRingHom ℚ) = act A B C D K)
    (hmod : U.map (Int.castRingHom (ZMod d)) = 1) :
    d ∣ Fintype.card G ^ Fintype.card ((J → I) × (J → I)) :=
  dvd_card_pow σ U d hmod (hact.symm ▸ det_zero_preserved σ A B C D K hdet)

variable {J' G' : Type*} [Fintype J'] [DecidableEq J'] [Fintype G']

/-- The two families of permutations may have different copy sets. -/
theorem coprime_families (σ : G → Equiv.Perm J) (τ : G' → Equiv.Perm J')
    (hc : Nat.Coprime (Fintype.card G) (Fintype.card G'))
    (K : Matrix (I × I) (I × I) ℤ) (d : ℕ)
    (hmod : K.map (Int.castRingHom (ZMod d)) = 1)
    (hσ : (detector σ (K.map (Int.castRingHom ℚ))).det = 0)
    (hτ : (detector τ (K.map (Int.castRingHom ℚ))).det = 0) :
    d = 1 := by
  have hg := Nat.dvd_gcd (dvd_card_pow σ K d hmod hσ) (dvd_card_pow τ K d hmod hτ)
  rw [(hc.pow _ _).gcd_eq_one] at hg
  exact Nat.eq_one_of_dvd_one hg

/-- Combining detectors with two and three summands rules out every
nontrivial modulus for any integral output of the indicated local maps. -/
theorem two_three (σ : G → Equiv.Perm J) (τ : G' → Equiv.Perm J')
    (h₂ : Fintype.card G = 2) (h₃ : Fintype.card G' = 3)
    (A B C D : Matrix I I ℚ) (K : Matrix (I × I) (I × I) ℚ)
    (U : Matrix (I × I) (I × I) ℤ) (d : ℕ)
    (hσ : (detector σ K).det = 0) (hτ : (detector τ K).det = 0)
    (hact : U.map (Int.castRingHom ℚ) = act A B C D K)
    (hmod : U.map (Int.castRingHom (ZMod d)) = 1) :
    d = 1 := by
  have hc : Nat.Coprime (Fintype.card G) (Fintype.card G') := by rw [h₂, h₃]; decide
  apply coprime_families σ τ hc U d hmod
  · rw [hact]
    exact det_zero_preserved σ A B C D K hσ
  · rw [hact]
    exact det_zero_preserved τ A B C D K hτ

#print axioms detector_act
#print axioms detector_one
#print axioms detector_map
#print axioms det_zero_preserved
#print axioms det_reduces_to_one
#print axioms dvd_card_pow
#print axioms dvd_card_pow_of_act
#print axioms two_three

end Detector
