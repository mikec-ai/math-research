import Mathlib.Data.Real.Archimedean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Archimedean.Basic

/-! Scalar steps of the shared-label construction. The placement, interpolation
and tensor price rules are mathematical inputs in the accompanying text. -/
namespace SharedIndex
set_option autoImplicit false

/-- Local powers at two marked endpoints and at an auxiliary point.
The coefficient filter turns their sum into a square. -/
theorem square (h g u v : ℤ) (filter_eq : g - h + u - v = 0) :
    (-h^2 + 2*h*u) + (-2*h*v) + g^2 = (g-h)^2 := by
  have hg : g = h + v - u := by omega
  rw [hg]
  ring

theorem select (h g u v : ℤ) (filter_eq : g - h + u - v = 0) :
    (-h^2 + 2*h*u) + (-2*h*v) + g^2 = 0 ↔ g = h ∧ u = v := by
  rw [square h g u v filter_eq, sq_eq_zero_iff]
  omega

/-- Any fixed loss disappears under amplification. -/
theorem amplify (a b c : ℝ) (bound : ∀ k : ℕ, 0 < k → k * a ≤ k * b + c) :
    a ≤ b := by
  by_contra! h
  obtain ⟨k, hk⟩ := exists_nat_gt (c / (a - b))
  have hpos : 0 < a - b := by linarith
  have hgt : c / (a - b) < (↑(k + 1 : ℕ) : ℝ) := by
    rw [Nat.cast_add, Nat.cast_one]
    linarith
  linarith [(div_lt_iff₀ hpos).mp hgt, bound (k+1) (Nat.succ_pos _)]

/-- Pointwise rational weight change at the meeting site, including zeros. -/
theorem reweight (c d : ℚ) (support : c = 0 → d = 0) :
    c * (d / c) = d := by
  by_cases h : c = 0
  · simp [h, support h]
  · rw [mul_comm, div_mul_cancel₀ _ h]

#print axioms select
#print axioms amplify
#print axioms reweight
end SharedIndex
