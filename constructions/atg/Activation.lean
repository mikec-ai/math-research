import Limits
import Mathlib.Tactic.Ring

/-! An integral lift modulo four of a grouped binary tensor square.
The four local changes of basis are invertible over the rationals. -/

namespace Detector.Activation
open Matrix
open scoped Kronecker
set_option autoImplicit false

abbrev Pair := Fin 2 × Fin 2

private def rot (i j : Fin 2) : ℤ :=
  if i = j then 0 else if i = 0 then -1 else 1

def J : Matrix (Fin 2) (Fin 2) ℚ := Matrix.of fun i j => (rot i j : ℚ)

def K : Crossing (Fin 2) ℚ := 1 + (2 : ℚ) • (J ⊗ₖ J)

/-- Two copies, regrouped by their four legs. -/
def grouped (T : Crossing (Fin 2) ℚ) : Crossing Pair ℚ :=
  Matrix.of fun ab cd =>
    T (ab.1.1, ab.2.1) (cd.1.1, cd.2.1) *
    T (ab.1.2, ab.2.2) (cd.1.2, cd.2.2)

def Kgroup := grouped K

private def sign (b : Fin 2) : ℤ := if b = 0 then 1 else -1

/-- Block b has columns v = e₀₀ + sign(b) e₁₁ and (J ⊗ I)v. -/
def P : Matrix Pair Pair ℚ :=
  Matrix.of fun i j =>
    if i.2 = 0 then (if i.1 = j.2 then 1 else 0)
    else (if i.1 = j.2 then 0 else (sign j.1 : ℚ) * sign j.2)

def Q : Matrix Pair Pair ℚ := (1 / 2 : ℚ) • Pᵀ

private def J₁ : Matrix Pair Pair ℚ := J ⊗ₖ 1
private def J₂ : Matrix Pair Pair ℚ := (1 : Matrix (Fin 2) (Fin 2) ℚ) ⊗ₖ J
private def J₁₂ : Matrix Pair Pair ℚ := J ⊗ₖ J

private def L : Matrix Pair Pair ℤ :=
  Matrix.of fun i j => if i.1 = j.1 then rot i.2 j.2 else 0
private def M : Matrix Pair Pair ℤ :=
  Matrix.of fun i j => -sign i.1 * L i j
private def S : Matrix Pair Pair ℤ :=
  Matrix.of fun i j => if i = j then sign i.1 else 0

private theorem qp : Q * P = 1 := by
  have h : ∀ i j : Pair, (Q * P) i j =
      (1 : Matrix Pair Pair ℚ) i j := by decide +kernel
  exact Matrix.ext h

private theorem pq : P * Q = 1 := by
  have h : ∀ i j : Pair, (P * Q) i j =
      (1 : Matrix Pair Pair ℚ) i j := by decide +kernel
  exact Matrix.ext h

private theorem first : Q * J₁ * P = L.map (Int.castRingHom ℚ) := by
  have h : ∀ i j : Pair, (Q * J₁ * P) i j =
      (L.map (Int.castRingHom ℚ)) i j := by decide +kernel
  exact Matrix.ext h

private theorem second : Q * J₂ * P = M.map (Int.castRingHom ℚ) := by
  have h : ∀ i j : Pair, (Q * J₂ * P) i j =
      (M.map (Int.castRingHom ℚ)) i j := by decide +kernel
  exact Matrix.ext h

private theorem both : Q * J₁₂ * P = S.map (Int.castRingHom ℚ) := by
  have h : ∀ i j : Pair, (Q * J₁₂ * P) i j =
      (S.map (Int.castRingHom ℚ)) i j := by decide +kernel
  exact Matrix.ext h

/-- In the new basis the middle two terms add or cancel blockwise. -/
def witness : Crossing Pair ℤ :=
  1 + (2 : ℤ) • (L ⊗ₖ L) + (2 : ℤ) • (M ⊗ₖ M) + (4 : ℤ) • (S ⊗ₖ S)

theorem witness_mod : witness.map (Int.castRingHom (ZMod 4)) = 1 := by
  have h : ∀ a b c d : Pair, (witness.map (Int.castRingHom (ZMod 4))) (a,b) (c,d) =
      (1 : Crossing Pair (ZMod 4)) (a,b) (c,d) := by decide +kernel
  ext ⟨a,b⟩ ⟨c,d⟩
  exact h a b c d

private theorem expand : Kgroup =
    1 + (2 : ℚ) • (J₁ ⊗ₖ J₁) + (2 : ℚ) • (J₂ ⊗ₖ J₂) + (4 : ℚ) • (J₁₂ ⊗ₖ J₁₂) := by
  ext ⟨⟨a,b⟩,⟨c,d⟩⟩ ⟨⟨e,f⟩,⟨g,h⟩⟩
  simp only [Kgroup, grouped, K, J₁, J₂, J₁₂, of_apply, Matrix.add_apply,
    Matrix.smul_apply, smul_eq_mul, ← one_kronecker_one, kronecker_apply]
  ring

private theorem transform : act Q Q P P Kgroup = witness.map (Int.castRingHom ℚ) := by
  rw [act, expand]
  simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul,
    Matrix.mul_one, ← mul_kronecker_mul, qp, one_kronecker_one, first, second, both]
  ext a b
  simp only [witness, Matrix.map_apply, Matrix.add_apply, Matrix.smul_apply,
    kronecker_apply, smul_eq_mul, Matrix.one_apply]
  simp

theorem witness_orbit : orbit Kgroup (witness.map (Int.castRingHom ℚ)) := by
  have hu : IsUnit P := ⟨⟨P, Q, pq, qp⟩, rfl⟩
  have hv : IsUnit Q := ⟨⟨Q, P, qp, pq⟩, rfl⟩
  exact ⟨Q, Q, P, P, hv, hv, hu, hu, transform⟩

theorem positive : lifts Kgroup 4 :=
  ⟨witness, witness_mod, Or.inl (orbit_in_closure witness_orbit)⟩

#print axioms witness_mod
#print axioms witness_orbit
#print axioms positive

end Detector.Activation
