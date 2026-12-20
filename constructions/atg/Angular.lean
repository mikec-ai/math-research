import Mathlib.Analysis.SpecialFunctions.Integrals
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Scalar geometry behind the two-cut comparison. The real variables s and b
are the larger and smaller projected half-lengths in one octant. -/
namespace TwoCuts
set_option autoImplicit false
open Real Set
open scoped Interval

/-- Offset length for one mixed pair of cuts. -/
noncomputable def overlap (s b : ℝ) :=
  max 0 (min (-b) (b - 1) - max (-s) (-b - 1))

theorem offset (s b : ℝ) (hs : s ≤ 1) (hb : 0 ≤ b) (hsb : b ≤ s)
    (h : 1 ≤ s+b) :
    overlap s b = if b ≤ 1/2 then s+b-1 else s-b := by
  unfold overlap
  rw [max_eq_left (show -b - 1 ≤ -s by linarith)]
  split
  · rw [min_eq_right (by linarith), max_eq_right (by linarith)]
    ring
  · rw [min_eq_left (by linarith), max_eq_right (by linarith)]
    ring

/-- The old expression strictly overcounts after the switch. -/
theorem rejects_old : overlap (4/5) (3/5) < 4/5 + 3/5 - 1 := by
  rw [offset] <;> norm_num

noncomputable def octant : ℝ := 1 + √2 - √3 - π / 6

/-- Endpoints of the two antiderivatives at zero, π/6 and π/4. -/
theorem endpoints :
    ((sin (π/6) - cos (π/6) - π/6) - (sin 0 - cos 0 - 0)) +
    ((sin (π/4) + cos (π/4)) - (sin (π/6) + cos (π/6))) = octant := by
  rw [sin_zero, cos_zero, sin_pi_div_four, cos_pi_div_four,
    sin_pi_div_six, cos_pi_div_six]
  unfold octant
  ring

theorem octant_pos : 0 < octant := by
  have h2 : (141:ℝ)/100 < √2 := by
    nlinarith [sqrt_nonneg 2, sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
  have h3 : √3 < (174:ℝ)/100 := by
    nlinarith [sq_sqrt (by norm_num : (0:ℝ) ≤ 3)]
  unfold octant
  linarith [pi_le_four]


private theorem on_octant {x : ℝ} (hx : 0 ≤ x) (hy : x ≤ π/4) :
    overlap (cos x) (sin x) =
    if sin x ≤ 1/2 then cos x + sin x - 1 else cos x - sin x := by
  have hp := pi_pos
  have hb := sin_nonneg_of_nonneg_of_le_pi hx (by linarith)
  have hs : sin x ≤ cos x := by
    rw [← sin_pi_div_two_sub x]
    exact sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) (by linarith)
  have h : 1 ≤ cos x + sin x := by
    nlinarith [sin_sq_add_cos_sq x, mul_nonneg hb (hb.trans hs)]
  exact offset _ _ (cos_le_one x) hb hs h

/-- Integrate the actual overlap, including the switch of active endpoints. -/
theorem integral_overlap :
    (∫ x in (0:ℝ)..π/4, overlap (cos x) (sin x)) = octant := by
  have hp := pi_pos
  have hf : Continuous (fun x => overlap (cos x) (sin x)) :=
    continuous_const.max (((continuous_sin.neg).min
      (continuous_sin.sub continuous_const)).sub (continuous_cos.neg.max
      (continuous_sin.neg.sub continuous_const)))
  have ha : EqOn (fun x => overlap (cos x) (sin x))
      (fun x => cos x + sin x - 1) [[0, π/6]] := by
    rw [uIcc_of_le (by linarith)]
    intro x hx
    obtain ⟨hx, hy⟩ := hx
    have ht : sin x ≤ sin (π/6) :=
      sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) hy
    rw [sin_pi_div_six] at ht
    exact (on_octant hx (by linarith)).trans (if_pos ht)
  have hb : EqOn (fun x => overlap (cos x) (sin x))
      (fun x => cos x - sin x) [[π/6, π/4]] := by
    rw [uIcc_of_le (by linarith)]
    intro x hx
    obtain ⟨hx, hy⟩ := hx
    have ht : sin (π/6) ≤ sin x :=
      sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) hx
    rw [sin_pi_div_six] at ht
    change overlap (cos x) (sin x) = cos x - sin x
    rw [on_octant (by linarith) hy]
    split <;> linarith
  rw [← intervalIntegral.integral_add_adjacent_intervals
      (hf.intervalIntegrable 0 (π/6)) (hf.intervalIntegrable (π/6) (π/4)),
      intervalIntegral.integral_congr ha, intervalIntegral.integral_congr hb]
  rw [intervalIntegral.integral_sub
      ((continuous_cos.add continuous_sin).intervalIntegrable _ _)
      (continuous_const.intervalIntegrable _ _),
      intervalIntegral.integral_add (continuous_cos.intervalIntegrable _ _)
      (continuous_sin.intervalIntegrable _ _),
      intervalIntegral.integral_sub (continuous_cos.intervalIntegrable _ _)
      (continuous_sin.intervalIntegrable _ _), integral_cos, integral_sin,
      intervalIntegral.integral_const, integral_cos, integral_sin, smul_eq_mul]
  rw [← endpoints]
  ring

#print axioms integral_overlap
#print axioms offset
#print axioms rejects_old
#print axioms endpoints
#print axioms octant_pos
end TwoCuts
