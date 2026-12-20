import Detector
import PowerSlice
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-! A determinant obstruction for every positive power of the binary
edge-pairing tensor. The four signed columns are written directly in
Eto's original coordinates. -/

namespace Detector
open Finset PowerSlice
set_option autoImplicit false

/-- Identity and one three-cycle on the second index of each crossed pair. -/
def binaryCycle (g : Fin 2) : Equiv.Perm (Fin 3) :=
  if g = 0 then Equiv.refl _ else finRotate 3

/-- Rows carry (a,b) and columns carry (a',b'). -/
def binaryK (n : ℕ) : Matrix (Word n 2 × Word n 2) (Word n 2 × Word n 2) ℚ :=
  Matrix.of fun x y => power x.1 y.1 x.2 y.2

private abbrev Bits := Fin 3 → Fin 2
private abbrev State := Bits × Bits

private def term (g : Fin 2) (x y : State) : ℚ :=
  ∏ j, W (x.1 j) (y.1 j) (x.2 (binaryCycle g j)) (y.2 (binaryCycle g j))

private def pairSum (x y : State) := term 0 x y + term 1 x y

/- The four columns with coefficients +1, −1, +1, −1, and a column
on which both summands agree, to be used at all later letters. -/
private def c₁ : State := (![0,1,1], ![0,0,0])
private def c₂ : State := (![1,1,1], ![1,0,0])
private def c₃ : State := (![1,1,1], ![0,0,1])
private def c₄ : State := (![1,0,1], ![0,0,0])
private def pad : State := (![1,1,1], ![0,0,0])

private theorem first :
    ∀ x, pairSum x c₁ + pairSum x c₃ = pairSum x c₂ + pairSum x c₄ := by
  decide +kernel

private theorem later : ∀ x, term 0 x pad = term 1 x pad := by
  decide +kernel

private abbrev States (n : ℕ) := (Fin 3 → Word n 2) × (Fin 3 → Word n 2)

private def embed (n : ℕ) (y : State) : States (n + 1) :=
  (fun j => Fin.cons (y.1 j) (fun _ => pad.1 j),
   fun j => Fin.cons (y.2 j) (fun _ => pad.2 j))

private def atLetter {n : ℕ} (x : States n) (i : Fin n) : State :=
  (fun j => x.1 j i, fun j => x.2 j i)

private theorem embed_inj (n : ℕ) : Function.Injective (embed n) := by
  have h : ∀ x, atLetter (embed n x) 0 = x := by
    intro x
    simp [atLetter, embed]
  intro x y he
  exact (h x).symm.trans ((congrArg (fun z => atLetter z 0) he).trans (h y))

private theorem factor {n : ℕ} (x : States (n + 1)) (y : State) (g : Fin 2) :
    (∏ j, binaryK (n + 1) (x.1 j, x.2 (binaryCycle g j))
        ((embed n y).1 j, (embed n y).2 (binaryCycle g j))) =
      term g (atLetter x 0) y * ∏ i : Fin n, term g (atLetter x i.succ) pad := by
  simp only [binaryK, Matrix.of_apply, power]
  rw [prod_comm, Fin.prod_univ_succ]
  simp only [term, atLetter, embed, Fin.cons_zero, Fin.cons_succ]

private theorem padded {n : ℕ} (x : States (n + 1)) (y : State) :
    detector binaryCycle (binaryK (n + 1)) x (embed n y) =
      pairSum (atLetter x 0) y * ∏ i : Fin n, term 1 (atLetter x i.succ) pad := by
  simp only [detector, Matrix.of_apply, Fin.sum_univ_two, factor, later, pairSum, add_mul]

theorem singular_of_four {I : Type} [Fintype I] [DecidableEq I]
    (M : Matrix I I ℚ) (a b c d : I) (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (h : ∀ x, M x a + M x c = M x b + M x d) : M.det = 0 := by
  by_contra hdet
  have hinj := Matrix.mulVec_injective_of_isUnit
    ((Matrix.isUnit_iff_isUnit_det M).mpr (isUnit_iff_ne_zero.mpr hdet))
  have he : M.mulVec (Pi.single a 1 + Pi.single c 1) =
      M.mulVec (Pi.single b 1 + Pi.single d 1) := by
    rw [Matrix.mulVec_add, Matrix.mulVec_add, Matrix.mulVec_single_one,
      Matrix.mulVec_single_one, Matrix.mulVec_single_one, Matrix.mulVec_single_one]
    exact funext h
  have hz := congrFun (hinj he) a
  simp [Pi.single_apply, hab, hac, had] at hz

/-- The detector is singular on every positive grouped tensor power of W₂. -/
theorem binary_singular (n : ℕ) :
    (detector binaryCycle (binaryK (n + 1))).det = 0 := by
  apply singular_of_four _ (embed n c₁) (embed n c₂) (embed n c₃) (embed n c₄)
  · exact (embed_inj n).ne (by decide)
  · exact (embed_inj n).ne (by decide)
  · exact (embed_inj n).ne (by decide)
  · intro x
    simp only [padded, ← add_mul, first]

#print axioms binary_singular
end Detector
