import Mathlib.Tactic.Ring
import Mathlib.Algebra.Group.Basic

/-! Algebraic parts of the digit obstruction. These lemmas do not assert the
distribution of multipliers or the asymptotic bounds. -/

namespace DigitSupports

theorem cube_shape (u v F G q i j : ℤ)
    (h : 12 * F * G = q^2 * (u^6 - v^6)) :
    let A := u * (F*i^2 + G*j^2)
    let B := v * (F*i^2 - G*j^2)
    let x := q*u*v^3*i*j
    let y := q*v*u^3*i*j
    (A+x)^3 + (B-y)^3 = (A-x)^3 + (B+y)^3 := by
  dsimp only
  apply sub_eq_zero.mp
  calc
    _ = 2*q*u^3*v^3*i^3*j^3 * (12*F*G - q^2 * (u^6-v^6)) := by ring
    _ = 0 := by rw [h, sub_self, mul_zero]

theorem params (u v F G q : ℤ)
    (f : 3*F = u^4 + u^2*v^2 + v^4)
    (g : 4*G = q^2*(u^2-v^2)) :
    12 * F * G = q^2 * (u^6 - v^6) := by
  calc
    _ = (3*F)*(4*G) := by ring
    _ = _ := by rw [f, g]; ring

theorem square_shape (u v i j : ℤ) :
    (u*i+v*j)^2 + (v*i-u*j)^2 = (u*i-v*j)^2 + (v*i+u*j)^2 := by
  ring

-- In a quotient group, common suffixes drop out even when the labels
-- do not commute. The two comparisons can have different suffixes.
theorem cancel_compare {G : Type} [Group G] (p q a b c d y z : G)
    (h : (p*a*y)*(q*b*y)⁻¹ = (p*c*z)*(q*d*z)⁻¹) :
    a*b⁻¹ = c*d⁻¹ := by
  have cancel (l r s t w : G) : (l*r*w)*(s*t*w)⁻¹ = l*(r*t⁻¹)*s⁻¹ := by
    simp [mul_inv_rev, mul_assoc]
  rw [cancel, cancel] at h
  exact mul_left_cancel (mul_right_cancel h)

theorem chain {G : Type} [Group G] (f : ℤ → G) (q : ℕ)
    (zero : f 0 = 1) (shift : ∀ x, f (q * x) = f x)
    (x : ℤ)
    (step : ∀ u : ℕ, u < q →
      f (q*x + u) * (f u)⁻¹ = f (q*x + (↑u+1)) * (f (↑u+1))⁻¹) :
    f (x+1) = f x * f 1 := by
  have h : ∀ u : ℕ, u ≤ q → f (q*x + u) * (f u)⁻¹ = f x := by
    intro u
    induction u with
    | zero => intro _; simp [zero, shift]
    | succ u ih =>
      intro h
      rw [Nat.cast_succ, ← step u h]
      exact ih (Nat.le_of_succ_le h)
  have eq := h q (le_refl q)
  rw [show (q : ℤ)*x + ↑q = ↑q*(x+1) by ring, shift,
    show (q : ℤ) = ↑q*(1 : ℤ) by ring, shift] at eq
  exact mul_inv_eq_iff_eq_mul.mp eq

#print axioms cube_shape
#print axioms params
#print axioms square_shape
#print axioms cancel_compare
#print axioms chain
end DigitSupports
