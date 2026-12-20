import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Data.Real.Archimedean
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-! Exact scalar limit in the one-diagonal argument. The price comparisons
and the conditioned change of basis are separate geometric inputs. -/
namespace SquareReach
set_option autoImplicit false

/-- The cost of shifting a distant endpoint by one transverse unit is small. -/
theorem movement (t : ℝ) (ht : 0 < t) :
    2 * Real.sqrt (t^2 + 1) ≤ 2 * t + 1 / t := by
  have hv := Real.sq_sqrt (show 0 ≤ t^2 + 1 by positivity)
  have hs : t ≤ Real.sqrt (t^2 + 1) := by
    nlinarith [Real.sqrt_nonneg (t^2 + 1)]
  rw [← sub_le_iff_le_add', le_div_iff₀ ht]
  nlinarith [sq_nonneg (Real.sqrt (t^2 + 1) - t)]

/-- h and v are the two logarithmic alphabet sizes. The hypotheses are the
central wire bound and the family obtained by moving the horizontal legs. -/
theorem exact_price (p h v : ℝ) (hh : 0 ≤ h) (upper : p ≤ 2*h + 2*v)
    (lower : ∀ t : ℝ, 0 < t →
       2*(t+1)*h + 2*v ≤ p + 2*Real.sqrt (t^2 + 1)*h) :
    p = 2*h + 2*v := by
  apply le_antisymm upper
  by_contra! small
  have hgap : 0 < 2*h + 2*v - p := by linarith
  obtain ⟨t, ht⟩ := exists_gt (max 0 (h / (2*h + 2*v - p)))
  obtain ⟨hp, he⟩ := max_lt_iff.mp ht
  have he' : h/t < 2*h + 2*v - p := by
    rw [div_lt_iff₀ hp]
    rw [mul_comm]
    exact (div_lt_iff₀ hgap).mp he
  have hc := mul_le_mul_of_nonneg_right (movement t hp) hh
  rw [add_mul, div_mul_eq_mul_div, one_mul] at hc
  nlinarith [lower t hp]

#print axioms movement
#print axioms exact_price
end SquareReach
