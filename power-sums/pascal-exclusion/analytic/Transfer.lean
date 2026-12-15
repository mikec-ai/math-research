import Reweight
import Statement

/-! A single one-sided test estimate suffices, with absolute constants
C = 8000 and L = 1024 in the prime rectangle assertion. -/
namespace PascalCount.PrimeAudit
noncomputable section

private theorem count_profile {ℓ d Z t : ℕ} {F : ℝ → ℝ} (hd : 2000 ≤ d)
    (hZ : 8000*(t+d) ≤ Z) (hl : 0 < ℓ) (hl' : ℓ ≤ d)
    (hf : Profile Z t d ℓ (scale d t) F)
    (hs : (∫ x in (scale d t:ℝ)..(2*scale d t : ℝ), F (Z/x) / Real.log x) ≤
      (∑ p ∈ primes (scale d t), F ((Z:ℝ)/p)) + ℓ/(1024*((Nat.log 2 d:ℝ)+1))) :
    ∃ s : Finset ℕ, ℓ ≤ 1024*(Nat.log 2 d+1)*s.card ∧ ∀ p ∈ s, primeHit Z t d ℓ p := by
  apply extract (by omega) hl' hf
  let g := (Nat.log 2 d:ℝ)+1
  have hg : 0 < g := by unfold g; positivity
  have h := (main_bound hd hZ hl hl' hf).trans
    (mul_le_mul_of_nonneg_left hs (show 0 ≤ 512*g by positivity))
  have hclear : 512*g*((ℓ:ℝ)/(1024*g)) = ℓ/2 := by field_simp; ring
  unfold g at *
  rw [mul_add,hclear] at h
  linarith

theorem rectangles (h : SmoothEstimate) : PrimeRectangles := by
  intro w hw
  obtain ⟨d₀, h₀⟩ := h w hw
  refine ⟨8000,1024,max 2000 d₀,by decide,?_⟩
  intro Z t d ℓ hd hz hw' hl hl'
  have hd' := (le_max_left _ _).trans hd
  have hp : 0 < ℓ := by
    by_contra! h
    rw [show ℓ=0 by omega,zero_mul] at hl
    omega
  obtain ⟨F,hf,hs⟩ := h₀ Z t d ℓ ((le_max_right _ _).trans hd) (by omega) (by omega) hw' hl hl'
  exact count_profile hd' hz hp hl' hf hs

theorem sparse (h : SmoothEstimate) (k : ℕ) (hk : 0 < k) :
    ∃ N₀ : ℕ, ∀ N ≥ N₀, (counterexamples N).card^k ≤ N :=
  few_counterexamples (rectangles h) k hk

#print axioms rectangles
#print axioms sparse
end
end PascalCount.PrimeAudit
