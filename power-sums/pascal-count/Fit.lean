import Count
import Mathlib.Tactic.Positivity

/-! Exact constants for the analytic-to-finite interface in the draft. -/
namespace PascalCount

/-- For a fixed shape, one slope and one intercept work for every height. -/
def Fit (S : Finset Hit) : Prop :=
  ∀ a : Shape, ∃ ρ w : ℝ, ∀ z : ℕ × ℕ, (a,z) ∈ S →
    1 ≤ ρ * (a.1:ℝ)^2 ∧ 1 ≤ (1-ρ) * (a.1:ℝ)^2 ∧
    40000 * (a.1:ℝ)^14 < (height a z : ℝ) ∧
    |(z.2 : ℝ) - ρ*(height a z : ℝ) - w| * (height a z : ℝ) ≤
      10000 * (a.1:ℝ)^12

private lemma margin {T d r : ℝ} (ht : 0 < T) (hr : 1 ≤ r*d^2)
    (hy : 40000*d^14 < 2*T) : 2*(10000*d^12/T) < r := by
  rw [← mul_div_assoc, div_lt_iff₀ ht]
  apply lt_of_mul_lt_mul_right _ (sq_nonneg d)
  have hm := mul_le_mul_of_nonneg_left hr ht.le
  linarith

lemma fit_approximated {S : Finset Hit} {N D : ℕ}
    (hv : ∀ p ∈ S, Valid N D p.1 p.2) (hD : 0 < D) (hf : Fit S) :
    Approximated (40001*D^12) S := by
  intro a k
  by_cases ha : ∃ z : ℕ × ℕ, (a,z) ∈ S ∧ Nat.log 2 (height a z) = k
  · obtain ⟨z,hz,hk⟩ := ha
    obtain ⟨ρ,w,h⟩ := hf a
    obtain ⟨hl,hu,hy,_⟩ := h z hz
    have valid : Valid N D a z := hv (a,z) hz
    obtain ⟨_,_,hb,hd,_,_⟩ := valid
    have ht : (0:ℝ) < 2^k := by positivity
    have ht' := (dyadic (show height a z ≠ 0 by unfold height; omega) hk).2
    refine ⟨ρ,w,10000*(a.1:ℝ)^12/2^k, by positivity, margin ht hl (hy.trans ht'),
      margin ht hu (hy.trans ht'), ?_, ?_⟩
    · rw [mul_assoc, div_mul_cancel₀ _ ht.ne']
      push_cast
      have hpow : (a.1:ℝ)^12 ≤ (D:ℝ)^12 := by
        exact_mod_cast Nat.pow_le_pow_left hd 12
      linarith [show 0 < (D:ℝ)^12 by positivity]
    · intro v hmem he
      have ht'' := (dyadic (show height a v ≠ 0 by unfold height; omega) he).1
      exact (le_div_iff₀ ht).mpr
        ((mul_le_mul_of_nonneg_left ht'' (abs_nonneg _)).trans (h v hmem).2.2.2)
  · refine ⟨1/2,0,0,le_rfl,by norm_num,by norm_num,?_,?_⟩
    · simp only [mul_zero, zero_mul]
      positivity
    · exact fun z hz hk => (ha ⟨z,hz,hk⟩).elim

/-- Uniform bound on a finite set of *actual* collisions, conditional on Fit.
The estimate is independent of the number of points used to specify a line. -/
theorem count_of_fit {S : Finset Hit} {N D : ℕ} (hD : 0 < D)
    (hv : ∀ p ∈ S, Valid N D p.1 p.2) (hf : Fit S) :
    S.card ≤ (D+1)^3 * (Nat.log 2 N + 1) * (40001*D^13) := by
  have h := count (by positivity) hv (fit_approximated hv hD hf)
  convert h using 1
  ring

#print axioms count_of_fit
end PascalCount
