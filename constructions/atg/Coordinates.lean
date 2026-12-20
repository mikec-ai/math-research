import Contraction

/-!
# Two-coordinate certificates

The first two legs are kept. The last two are contracted independently. A true
mask bit sends a coordinate to the left factor of the summand and a false bit
sends it to the right. The unused argument of either factor is set to zero.
-/

open Matrix
open scoped Matrix

namespace Contraction
set_option autoImplicit false

variable {m n k s : ℕ} (H : Fin m → Fin m → Fin m → Fin m → ℚ)

/-- No integral matrix congruent to `T` is the prescribed kind of contraction.
The two kept-leg maps and the covectors are arbitrary over the rationals. -/
def coordImpossible (T : Matrix (Fin n) (Fin n) ℤ) (d : ℕ) : Prop :=
  ∀ (U : Matrix (Fin n) (Fin n) ℤ) (C E : Matrix (Fin n) (Fin m) ℚ)
    (v w : Fin m → ℚ),
    rational U = C * (Matrix.of fun x y => ∑ a, ∑ b, H x y a b * (v a * w b)) * Eᵀ →
    reduce d U = reduce d T → False

/-- The two nested sums agree with contraction indexed by an assignment on `Fin 2`. -/
private theorem coord_contract (v w : Fin m → ℚ) :
    (Matrix.of fun x y => ∑ a, ∑ b, H x y a b * (v a * w b)) =
      contract (D := fun _ : Fin 2 => Fin m) (fun x y z => H x y (z 0) (z 1)) ![v, w] := by
  ext x y
  simp only [contract, Matrix.of_apply, evaluate, Fin.prod_univ_two]
  rw [← Fintype.sum_prod_type']
  exact (Fintype.sum_equiv (finTwoArrowEquiv (Fin m)) _ _ fun _ => rfl).symm

variable [NeZero m] (mask : Fin k → Fin 2 → Bool)
    (f g : Fin k → Fin m → Fin m → Fin m → ℚ)
    (hv : ∀ x y a b, H x y a b =
      ∑ t, f t x (if mask t 0 then a else 0) (if mask t 1 then b else 0) *
        g t y (if mask t 0 then 0 else a) (if mask t 1 then 0 else b))

include hv in
/-- Verify the coordinate split and transfer a minor from the given residue matrix
to any integral lift of it. -/
theorem coord_no (T U : Matrix (Fin n) (Fin n) ℤ) (C E : Matrix (Fin n) (Fin m) ℚ)
    (v w : Fin m → ℚ)
    (hu : rational U = C * (Matrix.of fun x y => ∑ a, ∑ b, H x y a b * (v a * w b)) * Eᵀ)
    (d : ℕ) (hd : reduce d U = reduce d T) (rows cols : Fin s → Fin n)
    (hk : k < s) (hdet : ((reduce d T).submatrix rows cols).det ≠ 0) : False := by
  let S : Fin k → Set (Fin 2) := fun t => {i | mask t i}
  let F (t : Fin k) (x : Fin m) (z : S t → Fin m) :=
    f t x (if h : mask t 0 then z ⟨0, h⟩ else 0)
      (if h : mask t 1 then z ⟨1, h⟩ else 0)
  let G (t : Fin k) (y : Fin m) (z : {i // i ∉ S t} → Fin m) :=
    g t y (if h : mask t 0 then 0 else z ⟨0, h⟩)
      (if h : mask t 1 then 0 else z ⟨1, h⟩)
  have hsplit : Split (D := fun _ : Fin 2 => Fin m)
      (fun x y z => H x y (z 0) (z 1)) S F G := by
    intro x y z
    simpa only [F, G, dite_eq_ite] using hv x y (z 0) (z 1)
  rw [coord_contract] at hu
  rw [← hd] at hdet
  exact local_minor_obstruction _ _ S F G hsplit C E U hu d rows cols
    (by simpa only [Fintype.card_fin] using hk) hdet

include hv in
/-- A certificate consists only of the decomposition and one oversized modular minor. -/
theorem coord_certificate (T : Matrix (Fin n) (Fin n) ℤ) (d : ℕ)
    (rows cols : Fin s → Fin n) (hk : k < s)
    (hdet : ((reduce d T).submatrix rows cols).det ≠ 0) : coordImpossible H T d :=
  fun U C E v w hu hd =>
    coord_no H mask f g hv T U C E v w hu d hd rows cols hk hdet

end Contraction

#print axioms Contraction.coord_no
#print axioms Contraction.coord_certificate
