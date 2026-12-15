import Transfer

/-! Absorption of the uniform C³ error in the smoothed prime estimate. -/
namespace PascalCount.PrimeAudit
noncomputable section

/-- Specialization of MRSTT to two fixed bump shapes and reciprocal exponent one.
Here K absorbs the fixed C³ norms and the conversion from natural to binary logs. -/
def LogPowerEstimate : Prop :=
  ∀ w : ℕ, 0 < w → ∃ K d₀ : ℕ, ∀ Z t d ℓ : ℕ, d₀ ≤ d → 0 < Z → t ≤ Z → Z ≤ d^w →
    d ≤ ℓ*(Nat.log 2 d+1)^2 → ℓ ≤ d →
    let P := scale d t
    ∃ F : ℝ → ℝ, Profile Z t d ℓ P F ∧
    |(∑ p ∈ primes P, F ((Z:ℝ)/p)) - (∫ x in (P:ℝ)..(2*P : ℝ), F (Z/x) / Real.log x)|
      * ((Nat.log 2 d:ℝ)+1)^14 ≤ K * (P:ℝ) * (2*P/ℓ)^3

private theorem absorb {K g P ℓ S I : ℝ} (hk : 0 ≤ K) (hp : 0 < P) (hl : 0 < ℓ)
    (hg : 1 ≤ g) (hkg : 8192*1000^4*K ≤ g) (hw : P ≤ 1000*ℓ*g^2)
    (he : |S-I| *g^14 ≤ K*P*(2*P/ℓ)^3) : I ≤ S + ℓ/(1024*g) := by
  have hg' : 0 < g := by linarith
  have hm : 2*P/ℓ ≤ 2000*g^2 := by
    rw [div_le_iff₀ hl]
    linarith
  have hratio := pow_le_pow_left₀ (by positivity) hm 3
  have hK := hkg.trans (le_self_pow₀ hg (by decide : 5 ≠ 0))
  have h₁ : |S-I| *g^14 ≤ ℓ/(1024*g)*g^14 := by
    calc
      _ ≤ K*P*(2*P/ℓ)^3 := he
      _ ≤ K*(1000*ℓ*g^2)*(2000*g^2)^3 :=
        mul_le_mul (mul_le_mul_of_nonneg_left hw hk) hratio (by positivity) (by positivity)
      _ = 8192*1000^4*K * (ℓ*g^8/1024) := by ring
      _ ≤ g^5 * (ℓ*g^8/1024) := mul_le_mul_of_nonneg_right hK (by positivity)
      _ = _ := by field_simp; ring
  have ht := (le_of_mul_le_mul_right h₁ (by positivity : 0 < g^14))
  linarith [neg_le_abs (S-I)]

theorem smoothing (h : LogPowerEstimate) : SmoothEstimate := by
  intro w hw
  obtain ⟨K,d₀,h₀⟩ := h w hw
  let A := 8192*1000^4*K
  refine ⟨max d₀ (2^A),?_⟩
  intro Z t d ℓ hd hZ ht hw' hl hl'
  obtain ⟨F,hF,he⟩ := h₀ Z t d ℓ ((le_max_left _ _).trans hd) hZ ht hw' hl hl'
  refine ⟨F,hF,?_⟩
  have hlarge : 2^A ≤ d := (le_max_right _ _).trans hd
  have hd' := (show 0 < 2^A by positivity).trans_le hlarge
  have hp' : 0 < ℓ := by
    by_contra! hh
    rw [show ℓ=0 by omega,zero_mul] at hl
    omega
  have hlog := Nat.le_log_of_pow_le (by decide : 1 < 2) hlarge
  obtain ⟨hs,hs'⟩ := scale_bounds (d:=d) (t:=t)
  have hp : 0 < (scale d t:ℝ) := by exact_mod_cast (show 0 < scale d t by omega)
  apply absorb (by positivity) hp (by positivity) (by simp) _ _ he
  · exact_mod_cast (show 8192*1000^4*K ≤ Nat.log 2 d+1 from hlog.trans (Nat.le_succ _))
  · have he' := hs'.trans (Nat.mul_le_mul_left 1000 hl)
    rw [← mul_assoc] at he'
    exact_mod_cast he'

theorem rectangles_of_log_power (h : LogPowerEstimate) : PrimeRectangles :=
  rectangles (smoothing h)

theorem sparse_of_log_power (h : LogPowerEstimate) (k : ℕ) (hk : 0 < k) :
    ∃ N₀ : ℕ, ∀ N ≥ N₀, (counterexamples N).card^k ≤ N :=
  sparse (smoothing h) k hk

#print axioms rectangles_of_log_power
#print axioms sparse_of_log_power
end
end PascalCount.PrimeAudit
