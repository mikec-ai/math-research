import Detector
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Data.Rat.Cast.Order

/-! A polynomial obstruction for the actual four-leg orbit and its Zariski
closure. Rows are (a,b), columns (a',b'). Right factors are arbitrary,
so their transposes also range through all local maps. -/
namespace Detector
open Matrix MvPolynomial
set_option autoImplicit false

variable {I J G : Type} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
  [Fintype G]

abbrev Crossing (I : Type) (R : Type) := Matrix (I × I) (I × I) R
abbrev Coordinates (I : Type) := (I × I) × (I × I)

def orbit (K U : Crossing I ℚ) : Prop :=
  ∃ A B C D : Matrix I I ℚ, IsUnit A ∧ IsUnit B ∧ IsUnit C ∧ IsUnit D ∧
    act A B C D K = U

def valueAt (U : Crossing I ℚ) : MvPolynomial (Coordinates I) ℚ →+* ℚ :=
  eval fun i => U i.1 i.2

/-- Rational points satisfying every rational polynomial equation of the orbit. -/
def inClosure (K U : Crossing I ℚ) : Prop :=
  ∀ p : MvPolynomial (Coordinates I) ℚ,
    (∀ V, orbit K V → valueAt V p = 0) → valueAt U p = 0

theorem orbit_in_closure {K U : Crossing I ℚ} (h : orbit K U) : inClosure K U :=
  fun _ hv => hv U h

noncomputable def equation (I : Type) [Fintype I] [DecidableEq I] (σ : G → Equiv.Perm J) :
    MvPolynomial (Coordinates I) ℚ :=
  (detector σ (of fun a b => X (a,b) : Crossing I (MvPolynomial (Coordinates I) ℚ))).det

theorem evaluate (σ : G → Equiv.Perm J) (U : Crossing I ℚ) :
    valueAt U (equation I σ) = (detector σ U).det := by
  unfold equation
  rw [det_detector_map]
  have he : (of fun a b => X (a,b) : Crossing I (MvPolynomial (Coordinates I) ℚ)).map
      (valueAt U) = U := by
    ext a b
    exact eval_X (a,b)
  rw [he]

theorem closure_zero (σ : G → Equiv.Perm J) {K U : Crossing I ℚ}
    (h : (detector σ K).det = 0) (hu : inClosure K U) :
    (detector σ U).det = 0 := by
  rw [← evaluate]
  apply hu
  rintro V ⟨A,B,C,D,_,_,_,_,rfl⟩
  rw [evaluate]
  exact det_zero_preserved σ A B C D K h

#print axioms evaluate
#print axioms closure_zero

end Detector
