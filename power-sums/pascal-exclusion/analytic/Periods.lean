import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! Lower bounds for a continuous weight on nested periodic windows.
No hypothesis on prime distribution enters this file. -/

namespace PascalCount.PrimeAudit
noncomputable section
open MeasureTheory
open intervalIntegral

private lemma complete_units {H : ℝ → ℝ} {A B s : ℝ} (hm : Monotone H)
    (hs : 0 ≤ s) (hab : 2 ≤ B-A)
    (hh : ∀ m : ℤ, A ≤ (m : ℝ) → (m : ℝ)+1 ≤ B → s ≤ H (m+1) - H m) :
    (B-A-2)*s ≤ H B - H A := by
  have ha := Int.le_ceil A
  have ha' := Int.ceil_lt_add_one A
  have hb := Int.floor_le B
  have hb' := Int.lt_floor_add_one B
  have hle : ⌈A⌉ ≤ ⌊B⌋ := Int.cast_le (R := ℝ) |>.mp (by linarith)
  have hstep : ∀ n : ℤ, ⌈A⌉ ≤ n → n ≤ ⌊B⌋ →
      ((n : ℝ) - ⌈A⌉)*s ≤ H n - H ⌈A⌉ := by
    intro n hl
    apply Int.le_induction (m := ⌈A⌉) _ _ n hl
    · simp
    · intro m hl ih
      intro hu
      have h₁ := Int.cast_le (R := ℝ) |>.mpr hu
      have h₂ := ih (by omega)
      push_cast at h₁ ⊢
      have h₃ := hh m (ha.trans (Int.cast_le.mpr hl)) (h₁.trans hb)
      linarith
  have h := mul_le_mul_of_nonneg_right
    (show B-A-2 ≤ (⌊B⌋ : ℝ)-⌈A⌉ by linarith) hs
  exact (h.trans (hstep _ hle le_rfl)).trans (sub_le_sub (hm hb) (hm ha))

def band (δ x : ℝ) : Prop :=
  ∃ m : ℤ, m + δ/4 ≤ x ∧ x ≤ m + 3*δ/4

def gate (τ x : ℝ) : Prop :=
  ∃ k : ℤ, (k+1/4)*τ ≤ x ∧ x ≤ (k+3/8)*τ

private lemma units_band {H : ℝ → ℝ} {A B δ : ℝ} (hm : Monotone H)
    (hδ : 0 < δ) (hδ' : δ ≤ 1) (hab : 4 ≤ B-A)
    (hs : ∀ a b, A ≤ a → a ≤ b → b ≤ B →
      (∀ x ∈ Set.Icc a b, band δ x) → b-a ≤ H b-H a) :
    (B-A)*δ/4 ≤ H B-H A := by
  have hb : (B-A-2)*(δ/2) ≤ H B - H A := by
    apply complete_units hm (by linarith) (by linarith)
    intro m ha hb
    have he := hs (m+δ/4) (m+3*δ/4) (by linarith) (by linarith) (by linarith)
      (fun x hx => ⟨m,hx.1,hx.2⟩)
    linarith [hm (show (m : ℝ) ≤ m+δ/4 by linarith),
      hm (show (m : ℝ)+3*δ/4 ≤ m+1 by linarith)]
  nlinarith [mul_le_mul_of_nonneg_right hab hδ.le]

private lemma units_gate {H : ℝ → ℝ} {U τ δ : ℝ} (hm : Monotone H)
    (hδ : 0 < δ) (hδ' : δ ≤ 1) (ht : 32 ≤ τ) (hu : 10*τ ≤ U)
    (hs : ∀ a b, a ≤ b → (∀ x ∈ Set.Icc a b, band δ x ∧ gate τ x) →
        b-a ≤ H b-H a) :
    U*δ/128 ≤ H U-H (U/2) := by
  have ht' : 0 < τ := by linarith
  have huv : 10 ≤ U/τ := (le_div_iff₀ ht').mpr hu
  let J : ℝ → ℝ := fun x => H (x*τ)
  have hj : Monotone J := fun _ _ h => hm (mul_le_mul_of_nonneg_right h ht'.le)
  have hb : (U/τ-U/τ/2-2)*(τ*δ/32) ≤ J (U/τ)-J (U/τ/2) := by
    apply complete_units hj (by positivity) (by linarith)
    intro k _ _
    let A : ℝ := (k+1/4)*τ
    let B : ℝ := (k+3/8)*τ
    have hdiff : B-A = τ/8 := by unfold A B; ring
    have he : (B-A)*δ/4 ≤ H B-H A := by
      apply units_band hm hδ hδ' (by linarith)
      intro a b ha hab hb hm'
      exact hs a b hab (fun x hx => ⟨hm' x hx, k,ha.trans hx.1,hx.2.trans hb⟩)
    rw [hdiff] at he
    unfold J
    have h₁ : (k : ℝ)*τ ≤ A := by unfold A; linarith
    have h₂ : B ≤ (k+1)*τ := by unfold B; linarith
    linarith [hm h₁,hm h₂]
  unfold J at hb
  rw [div_mul_cancel₀ U ht'.ne',
    show U/τ/2*τ=U/2 by field_simp; ring] at hb
  refine le_trans ?_ hb
  rw [show (U/τ-U/τ/2-2)*(τ*δ/32) = (U/2-2*τ)*δ/32 by field_simp; ring]
  nlinarith [mul_le_mul_of_nonneg_right hu hδ.le]

theorem mass {F : ℝ → ℝ} {U τ δ : ℝ} {small : Prop}
    (hf : Continuous F) (hp : ∀ x, 0 ≤ F x)
    (hδ : 0 < δ) (hδ' : δ ≤ 1) (hu : 8 ≤ U)
    (hlarge : ¬small → 32 ≤ τ ∧ 10*τ ≤ U)
    (hc : ∀ x, band δ x → (small ∨ gate τ x) → 1 ≤ F x) :
    U*δ/128 ≤ ∫ x in (U/2)..U, F x := by
  let H : ℝ → ℝ := fun b => ∫ x in (0:ℝ)..b, F x
  have diff (a b : ℝ) : H b-H a = ∫ x in a..b, F x := by
    unfold H
    rw [← integral_add_adjacent_intervals (hf.intervalIntegrable 0 a)
      (hf.intervalIntegrable a b), add_sub_cancel_left]
  have hm : Monotone H := by
    intro a b hab
    rw [← sub_nonneg,diff]
    exact intervalIntegral.integral_nonneg hab (fun x _ => hp x)
  have inc (a b : ℝ) (hab : a ≤ b) (hc' : ∀ x ∈ Set.Icc a b, 1 ≤ F x) :
      b-a ≤ H b-H a := by
    rw [diff]
    have hh := integral_mono_on (μ := volume) (f := fun _ => (1 : ℝ)) hab
      (continuous_const.intervalIntegrable a b) (hf.intervalIntegrable a b) hc'
    simpa [intervalIntegral.integral_const] using hh
  rw [← diff]
  by_cases h : small
  · have hh : (U-U/2)*δ/4 ≤ H U-H (U/2) := by
      apply units_band hm hδ hδ' (by linarith)
      intro a b _ hab _ h'
      exact inc a b hab (fun x hx => hc x (h' x hx) (.inl h))
    nlinarith [show 0 ≤ U*δ from mul_nonneg (by linarith) hδ.le]
  · obtain ⟨ht,hu'⟩ := hlarge h
    exact units_gate hm hδ hδ' ht hu' (fun a b hab h' =>
      inc a b hab (fun x hx => hc x (h' x hx).1 (.inr (h' x hx).2)))

#print axioms mass
end
end PascalCount.PrimeAudit
