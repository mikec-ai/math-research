import Periods
import Residues
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! Transfer a prime sum against a continuous test profile to residue counts. -/
namespace PascalCount.PrimeAudit
noncomputable section
open Finset

structure Profile (Z t d ℓ P : ℕ) (F : ℝ → ℝ) : Prop where
  continuous : Continuous F
  nonnegative : ∀ x, 0 ≤ F x
  bounded : ∀ x, F x ≤ 1
  plateau : ∀ x, band ((ℓ:ℝ)/(2*P)) x →
    (t < 100*d ∨ gate ((Z:ℝ)/t) x) → 1 ≤ F x
  support : ∀ x, 0 < F x →
    (∃ m : ℤ, m ≤ x ∧ x < m+(ℓ:ℝ)/(2*P)) ∧
    (t < 100*d ∨ ∃ m : ℤ, m ≤ (t:ℝ)/Z*x ∧ (t:ℝ)/Z*x ≤ m+1/2)

def scale (d t : ℕ) := if t < 100*d then 1000*d else 10*d

def primes (P : ℕ) := (Icc P (2*P)).filter Nat.Prime

/-- The single remaining premise is a one-sided smooth prime sum estimate.
The constants and natural numbers bounding the profile support are explicit. -/
def SmoothEstimate : Prop :=
  ∀ w : ℕ, 0 < w → ∃ d₀ : ℕ, ∀ Z t d ℓ : ℕ, d₀ ≤ d → 0 < Z → t ≤ Z → Z ≤ d^w →
    d ≤ ℓ*(Nat.log 2 d+1)^2 → ℓ ≤ d →
    let P := scale d t
    ∃ F : ℝ → ℝ, Profile Z t d ℓ P F ∧
    (∫ x in (P:ℝ)..(2*P : ℝ), F (Z/x) / Real.log x) ≤
      (∑ p ∈ primes P, F ((Z:ℝ)/p)) + ℓ/(1024*((Nat.log 2 d:ℝ)+1))

theorem scale_bounds {d t : ℕ} : 10*d ≤ scale d t ∧ scale d t ≤ 1000*d := by
  unfold scale
  split <;> omega

private lemma floor_mod {n p : ℕ} {m : ℤ} (hp : 0 < p)
    (hl : m ≤ (n:ℝ)/p) (hu : (n:ℝ)/p < m+1) :
    (↑(n%p) : ℝ) = ((n:ℝ)/p-m)*p := by
  have hp' : 0 < (p:ℝ) := by exact_mod_cast hp
  have hr : ((n%p : ℕ):ℝ)+p*((n/p : ℕ):ℝ) = n := by exact_mod_cast Nat.mod_add_div n p
  have hr' : ((n%p : ℕ):ℝ) < p := by exact_mod_cast Nat.mod_lt n hp
  have hm : ((n/p : ℕ) : ℤ) = m := by
    have hf : ⌊(n:ℝ)/p⌋ = ((n/p : ℕ) : ℤ) := by
      rw [Int.floor_eq_iff]
      simp only [Int.cast_natCast]
      rw [le_div_iff₀ hp',div_lt_iff₀ hp']
      constructor <;> nlinarith [show 0 ≤ ((n%p : ℕ):ℝ) by positivity]
    exact hf.symm.trans (Int.floor_eq_iff.mpr ⟨hl,hu⟩)
  rw [← hm,Int.cast_natCast, sub_mul,div_mul_cancel₀ _ hp'.ne']
  linarith

private lemma ok_prime {Z t d ℓ p : ℕ} {F : ℝ → ℝ} (hZ : 0 < Z)
    (hℓ : ℓ ≤ d) (hF : Profile Z t d ℓ (scale d t) F)
    (hm : p ∈ primes (scale d t)) (h : 0 < F ((Z:ℝ)/p)) :
    primeHit Z t d ℓ p := by
  obtain ⟨hp,hprime⟩ := mem_filter.mp hm
  obtain ⟨hl,hu⟩ := mem_Icc.mp hp
  obtain ⟨hs,hs'⟩ := scale_bounds (d:=d) (t:=t)
  obtain ⟨⟨m,hlo,hhi⟩,ht⟩ := hF.support _ h
  have hp' : 0 < (p:ℝ) := by exact_mod_cast hprime.pos
  have hspos : 0 < (scale d t:ℝ) := by exact_mod_cast (show 0 < scale d t by have := hprime.pos; omega)
  have hu' : (p:ℝ) ≤ 2*scale d t := by exact_mod_cast hu
  refine ⟨hprime,hs.trans hl,by omega,?_,?_⟩
  · have hδ : (ℓ:ℝ)/(2*scale d t) ≤ 1 := by
      rw [div_le_iff₀ (by positivity),one_mul]
      exact_mod_cast (show ℓ ≤ 2*scale d t by omega)
    have hh := floor_mod hprime.pos hlo (show (Z:ℝ)/p < m+1 by linarith)
    have h₁ : ((Z:ℝ)/p-m)*p ≤ ((Z:ℝ)/p-m)*(2*scale d t) :=
      mul_le_mul_of_nonneg_left hu' (by linarith)
    have h₂ : ((Z:ℝ)/p-m)*(2*scale d t) < ℓ := by
      rw [← lt_div_iff₀ (by positivity)]
      linarith
    exact_mod_cast (hh.trans_lt (h₁.trans_lt h₂))
  · rcases ht with ht|⟨k,hk,hk'⟩
    · rw [scale,if_pos ht] at hl
      have := Nat.mod_le t p
      omega
    · have hz : 0 < (Z:ℝ) := by exact_mod_cast hZ
      rw [show (t:ℝ)/Z*(Z/p) = t/p by field_simp] at hk hk'
      have hh := floor_mod hprime.pos hk (show (t:ℝ)/p < k+1 by linarith)
      have hle : 2*((t%p : ℕ):ℝ) ≤ p := by
        rw [hh]
        nlinarith [mul_le_mul_of_nonneg_right hk' hp'.le]
      exact_mod_cast hle

theorem extract {Z t d ℓ : ℕ} {F : ℝ → ℝ} (hZ : 0 < Z)
    (hℓ : ℓ ≤ d) (hF : Profile Z t d ℓ (scale d t) F)
    (hs : (ℓ:ℝ) ≤ 1024*((Nat.log 2 d:ℝ)+1)*(∑ p ∈ primes (scale d t), F ((Z:ℝ)/p))) :
    ∃ s : Finset ℕ, ℓ ≤ 1024*(Nat.log 2 d+1)*s.card ∧ ∀ p ∈ s, primeHit Z t d ℓ p := by
  classical
  let A := primes (scale d t)
  let s := A.filter fun p : ℕ => 0 < F ((Z:ℝ)/p)
  refine ⟨s,?_,fun p h => ok_prime hZ hℓ hF (mem_filter.mp h).1 (mem_filter.mp h).2⟩
  have he : (∑ p ∈ s, F ((Z:ℝ)/p)) = ∑ p ∈ A, F ((Z:ℝ)/p) := by
    apply sum_subset (filter_subset _ _)
    intro p hp hh
    exact le_antisymm (le_of_not_gt (fun ht => hh (mem_filter.mpr ⟨hp,ht⟩))) (hF.nonnegative _)
  have hcard : (∑ p ∈ A, F ((Z:ℝ)/p)) ≤ (s.card:ℝ) := by
    rw [← he]
    simpa using sum_le_card_nsmul s (fun p : ℕ => F ((Z:ℝ)/p)) (1:ℝ) (fun p _ => hF.bounded _)
  exact_mod_cast hs.trans (mul_le_mul_of_nonneg_left hcard (by positivity))

#print axioms extract
end
end PascalCount.PrimeAudit
