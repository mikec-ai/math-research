import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Sqrt

/-! Signs and constants used in the square comparison and the deletion bound. -/
namespace TwoCuts
set_option autoImplicit false

/-- The logarithmic factor in the T₀ separation is strictly positive. -/
theorem strict_corner : 0 < Real.log (Real.sqrt 6 / (1 + Real.sqrt 2)) := by
  have h2 := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  have h6 := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 6)
  have h : Real.sqrt 2 < 3/2 := by nlinarith
  apply Real.log_pos
  rw [one_lt_div (by linarith [Real.sqrt_nonneg 2])]
  nlinarith [Real.sqrt_nonneg 6, Real.sqrt_nonneg 2]

/-- Loss per excess representation. Equality occurs at degree two. -/
theorem excess_cost (x : ℝ) (hx : 2 ≤ x) :
    (3 - 2 * Real.sqrt 2) * (x-1) ≤ (Real.sqrt x - 1)^2 := by
  have h0 : (0:ℝ) ≤ x := by linarith
  have h2 := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  have hr : 1 ≤ Real.sqrt 2 := by nlinarith [Real.sqrt_nonneg 2]
  have hv := Real.sqrt_le_sqrt hx
  have hp := mul_nonneg
    (mul_nonneg (sub_nonneg.mpr hr) (sub_nonneg.mpr hv))
    (sub_nonneg.mpr (hr.trans hv))
  calc
    _ ≤ (3 - 2 * Real.sqrt 2) * (x-1) +
        2 * ((Real.sqrt 2 - 1) * (Real.sqrt x - Real.sqrt 2) * (Real.sqrt x - 1)) := by
      linarith
    _ = _ := by
      rw [show x - 1 = (Real.sqrt x)^2 - 1 by rw [Real.sq_sqrt h0]]
      linear_combination (2 - 2 * Real.sqrt x) * h2

#print axioms strict_corner
#print axioms excess_cost
end TwoCuts
