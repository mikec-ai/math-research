import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! Algebra used in the A394957 locality argument. No asymptotic claim here. -/
namespace PascalLocality

open Matrix

-- The reciprocal column comes first. Moving it to the end would add (-1)^k.
def reciprocal {k : ℕ} (v : Fin (k+1) → ℚ) (m s j : ℚ) :
    Matrix (Fin (k+1)) (Fin (k+1)) ℚ :=
  Matrix.of fun i => Fin.cons (α := fun _ => ℚ)
    (j / (m + s * v i)) (fun h : Fin k => v i ^ h.val)

def change (k : ℕ) (m s j : ℚ) : Matrix (Fin (k+1)) (Fin (k+1)) ℚ :=
  Matrix.of fun i => Fin.cons (α := fun _ => ℚ)
    (if i = 0 then j else 0) (fun h : Fin k =>
      (if i = h.castSucc then m else 0) + (if i = h.succ then s else 0))

theorem change_det (k : ℕ) (m s j : ℚ) :
    (change k m s j).det = j * s^k := by
  have tri : (change k m s j).BlockTriangular id := by
    intro i h
    change h < i → _
    cases h using Fin.cases with
    | zero =>
      intro h
      simp [change, ne_of_gt h]
    | succ h =>
      intro hi
      have gt : h.castSucc < i := lt_trans (Fin.castSucc_lt_succ h) hi
      simp [change, ne_of_gt hi, ne_of_gt gt]
  rw [Matrix.det_of_upperTriangular tri, Fin.prod_univ_succ]
  have diag (h : Fin k) : change k m s j h.succ h.succ = s := by
    simp [change, ne_of_gt (Fin.castSucc_lt_succ h)]
  simp [diag, show change k m s j 0 0 = j by simp [change]]

theorem reciprocal_det {k : ℕ} (v : Fin (k+1) → ℚ) (m s j : ℚ)
    (den : ∀ i, m + s * v i ≠ 0) :
    (∏ i, (m + s * v i)) * (reciprocal v m s j).det =
      (Matrix.vandermonde v).det * (j * s^k) := by
  have eq : Matrix.of (fun i h => (m + s * v i) * reciprocal v m s j i h) =
      Matrix.vandermonde v * change k m s j := by
    ext i h
    cases h using Fin.cases with
    | zero =>
      simp [reciprocal, change, Matrix.mul_apply, Matrix.vandermonde_apply,
        mul_div_cancel₀ _ (den i), mul_ite]
    | succ h =>
      simp [reciprocal, change, Matrix.mul_apply, Matrix.vandermonde_apply,
        mul_add, Finset.sum_add_distrib, mul_ite, pow_succ]
      ring
  rw [← Matrix.det_mul_column (fun i => m + s * v i), eq, Matrix.det_mul, change_det]

-- X splits after c and b into x,u,v. Y has the corresponding pieces y,w,z.
theorem outer_divisibility (x u v y w z : ℕ)
    (h : y*w*z + x*u*v = x*w*z + x*u*z) :
    x ∣ y*w*z ∧ z ∣ x*u*v := by
  constructor
  · have rhs : x ∣ y*w*z + x*u*v := by
      rw [h]; exact dvd_add (dvd_mul_of_dvd_left (dvd_mul_right x w) z)
        (dvd_mul_of_dvd_left (dvd_mul_right x u) z)
    exact (Nat.dvd_add_iff_left (dvd_mul_of_dvd_left (dvd_mul_right x u) v)).mpr rhs
  · have rhs : z ∣ y*w*z + x*u*v := by
      rw [h]; exact dvd_add (dvd_mul_left z _) (dvd_mul_left z _)
    exact (Nat.dvd_add_iff_right (dvd_mul_left z (y*w))).mpr rhs

theorem middle_identity (x u v y w z : ℤ)
    (h : y*w*z + x*u*v = x*w*z + x*u*z) :
    w*z*(y-x) = x*u*(z-v) := by
  linarith only [h]

-- Low orders of the balanced expansion. Put u = z² - m.
def K (m z : ℤ) : ℕ → ℤ
  | 0 => 1
  | 1 => z
  | r+2 => z * K m z (r+1) - (r+1 : ℤ) * (m-r) * K m z r

theorem fourth (m z : ℤ) :
    let u := z^2 - m
    K m z 4 = -2*m^2 + (2-4*u)*m + u^2 + 8*u := by
  simp [K]
  ring

theorem sixth (m z : ℤ) :
    let u := z^2 - m
    K m z 6 = 16*m^3+(18*u-80)*m^2+(-12*u^2-130*u+64)*m+
      u^3+40*u^2+184*u := by
  simp [K]
  ring

theorem balanced_term (a b : ℚ) :
    let p := fun x : ℚ => (x-1)*(x-2)/6
    let q := fun x : ℚ => (x-1)*(x-2)*(x-3)*(x-4)/120
    let A := p a + p b
    let B := q a + q b + p a * p b
    90*(A^2+A-2*B) = (a^2-1)*(a^2-4)+(b^2-1)*(b^2-4) := by
  dsimp only
  ring

#print axioms reciprocal_det
#print axioms outer_divisibility
#print axioms middle_identity
#print axioms fourth
#print axioms sixth
#print axioms balanced_term
end PascalLocality
