import Extract
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts

/-! The integral in the prime estimate, with its logarithmic weight. -/
namespace PascalCount.PrimeAudit
noncomputable section
open MeasureTheory Set intervalIntegral

private lemma change_variable {Z P : ℝ} {F : ℝ → ℝ} (hp : 1 < P)
    (hf : Continuous F) :
    (∫ x in P..(2*P), F (Z/x)*(Z/x^2)) =
       ∫ u in (Z/P/2)..(Z/P), F u := by
  have hn : ∀ x ∈ uIcc P (2*P), x ≠ 0 := by
    rw [uIcc_of_le (by linarith : P ≤ 2*P)]
    exact fun x hx => ne_of_gt (by linarith [hx.1])
  have hd : ∀ x ∈ uIcc P (2*P), HasDerivAt (fun t => Z/t) (-(Z/x^2)) x := by
    intro x hx
    have h := (hasDerivAt_const x Z).div (hasDerivAt_id' x) (hn x hx)
    simpa [neg_div] using h
  have hc : ContinuousOn (fun t => Z/t^2) (uIcc P (2*P)) :=
    continuousOn_const.div (continuousOn_id.pow 2) (fun x h => pow_ne_zero _ (hn x h))
  have he := integral_comp_mul_deriv (a := P) (b := 2*P) (f := fun t => Z/t)
    (f' := fun x => -(Z/x^2)) hd hc.neg hf
  simp only [Function.comp_apply, mul_neg, intervalIntegral.integral_neg,
    show Z/(2*P) = Z/P/2 by rw [div_div, mul_comm P]] at he
  rw [integral_symm (Z/P) (Z/P/2),← he,neg_neg]

private lemma weigh {Z P g : ℝ} {F : ℝ → ℝ} (hp : 1 < P)
    (hz : 0 < Z) (hf : Continuous F) (hf' : ∀ x, 0 ≤ F x)
    (hlog : Real.log (2*P) ≤ 2*g) :
    P^2*(∫ u in (Z/P/2)..(Z/P), F u) ≤
      Z*(2*g)*(∫ x in P..(2*P), F (Z/x) / Real.log x) := by
  have hp' : P ≤ 2*P := by linarith
  have hh : ∀ x ∈ uIcc P (2*P), 1 < x := by
    rw [uIcc_of_le hp']
    exact fun x hx => hp.trans_le hx.1
  have hn : ∀ x ∈ uIcc P (2*P), x ≠ 0 := fun x hx => ne_of_gt (by linarith [hh x hx])
  have hc : ContinuousOn (fun t => F (Z/t)) (uIcc P (2*P)) :=
    hf.comp_continuousOn (continuousOn_const.div continuousOn_id hn)
  have h₁ : ContinuousOn (fun t => Z/t^2) (uIcc P (2*P)) :=
    continuousOn_const.div (continuousOn_id.pow 2) (fun x h => pow_ne_zero _ (hn x h))
  have h₂ : ContinuousOn (fun t => F (Z/t) / Real.log t) (uIcc P (2*P)) :=
    hc.div (continuousOn_id.log hn) (fun x hx => (Real.log_pos (hh x hx)).ne')
  rw [← change_variable hp hf,← intervalIntegral.integral_const_mul,
    ← intervalIntegral.integral_const_mul]
  apply integral_mono_on hp' (continuousOn_const.mul (hc.mul h₁)).intervalIntegrable
    (continuousOn_const.mul h₂).intervalIntegrable
  intro x hx
  have hpos : 0 < x := by linarith [hx.1]
  have hlog' := Real.log_pos (hp.trans_le hx.1)
  have hm := (Real.log_le_log hpos hx.2).trans hlog
  have hf₀ := hf' (Z/x)
  calc
    _ ≤ x^2 * (F (Z/x)*(Z/x^2)) :=
      mul_le_mul_of_nonneg_right (by nlinarith [hx.1]) (by positivity)
    _ = Z * Real.log x * (F (Z/x) / Real.log x) := by field_simp; ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hm hz.le) (by positivity)

private lemma log_bound {d t : ℕ} (hd : 2000 ≤ d) :
    Real.log (2*(scale d t : ℝ)) ≤ 2*((Nat.log 2 d:ℝ)+1) := by
  obtain ⟨hl,hu⟩ := scale_bounds (d:=d) (t:=t)
  have hp : 0 < scale d t := by omega
  have h₂ : 2*scale d t ≤ d^2 := by nlinarith
  have h₃ := Nat.lt_pow_succ_log_self (by decide : 1 < 2) d
  have h₄ := h₂.trans (Nat.pow_le_pow_left h₃.le 2)
  have h₅ : 2*(scale d t : ℝ) ≤ ((2:ℝ)^(Nat.log 2 d).succ)^2 := by exact_mod_cast h₄
  apply (Real.log_le_log (by positivity) h₅).trans
  rw [Real.log_pow,Real.log_pow]
  push_cast
  have hlog := Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ) < 2)
  nlinarith [mul_le_mul_of_nonneg_left hlog (show 0 ≤ (Nat.log 2 d:ℝ) by positivity)]

theorem main_bound {ℓ d Z t : ℕ} {F : ℝ → ℝ} (hd : 2000 ≤ d)
    (hZ : 8000*(t+d) ≤ Z) (hl : 0 < ℓ) (hl' : ℓ ≤ d)
    (hf : Profile Z t d ℓ (scale d t) F) :
    (ℓ:ℝ) ≤ 512*((Nat.log 2 d:ℝ)+1) *
      (∫ x in (scale d t:ℝ)..(2*scale d t : ℝ), F (Z/x) / Real.log x) := by
  let P : ℝ := scale d t
  let g : ℝ := (Nat.log 2 d:ℝ)+1
  obtain ⟨hs,hs'⟩ := scale_bounds (d:=d) (t:=t)
  have hp : 1 < P := by unfold P; exact_mod_cast (show 1 < scale d t by omega)
  have hp' : 0 < P := by linarith
  have hz : 0 < (Z:ℝ) := by exact_mod_cast (show 0 < Z by omega)
  have hδ : (ℓ:ℝ)/(2*P) ≤ 1 := by
    rw [div_le_iff₀ (by positivity),one_mul]
    unfold P
    exact_mod_cast (show ℓ ≤ 2*scale d t by omega)
  have hu : 8 ≤ (Z:ℝ)/P := by
    rw [le_div_iff₀ hp']
    unfold P
    exact_mod_cast (show 8*scale d t ≤ Z by omega)
  have ht : ¬t < 100*d → 32 ≤ (Z:ℝ)/t ∧ 10*((Z:ℝ)/t) ≤ Z/P := by
    intro ht'
    have htpos : 0 < (t:ℝ) := by exact_mod_cast (show 0 < t by omega)
    constructor
    · rw [le_div_iff₀ htpos]
      exact_mod_cast (show 32*t ≤ Z by omega)
    · have hτ : 10*P ≤ t := by
        unfold P scale
        rw [if_neg ht']
        exact_mod_cast (show 10*(10*d) ≤ t by omega)
      rw [← mul_div_assoc,div_le_div_iff₀ htpos hp']
      nlinarith [mul_le_mul_of_nonneg_left hτ hz.le]
  have hm := mass hf.continuous hf.nonnegative (by positivity) hδ hu ht hf.plateau
  have hw := weigh (Z:=(Z:ℝ)) (P:=P) (g:=g) hp hz hf.continuous hf.nonnegative (log_bound hd)
  have hi := (mul_le_mul_of_nonneg_left hm (sq_nonneg P)).trans hw
  rw [show P^2*(Z/P*(ℓ/(2*P))/128) = Z*ℓ/256 by field_simp; ring] at hi
  apply le_of_mul_le_mul_left _ hz
  change (Z:ℝ)*ℓ ≤ Z*(512*g*(∫ x in P..(2*P), F (Z/x) / Real.log x))
  linarith only [hi]

#print axioms main_bound
end
end PascalCount.PrimeAudit
