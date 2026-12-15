import Mathlib.Data.Finset.Card
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! A short real strip contains lattice points on a rational line of controlled slope.
Coordinates are (X,Y). The slope is change in X divided by change in Y. -/
namespace PascalCount
abbrev Point := ℤ × ℤ

structure Strip (s : Finset Point) (ρ w E L : ℝ) : Prop where
  error_nonneg : 0 ≤ E
  lower : 2*E < ρ
  upper : 2*E < 1-ρ
  narrow : 4*E*L < 1
  close : ∀ p ∈ s, |(p.1 : ℝ) - ρ*p.2 - w| ≤ E
  short : ∀ p ∈ s, ∀ q ∈ s, |((p.2 - q.2 : ℤ) : ℝ)| ≤ L

namespace Strip
variable {s : Finset Point} {ρ w E L : ℝ} (H : Strip s ρ w E L)
include H

lemma diff {p q : Point} (hp : p ∈ s) (hq : q ∈ s) :
    |((p.1-q.1 : ℤ) : ℝ) - ρ * ((p.2-q.2 : ℤ) : ℝ)| ≤ 2*E := by
  push_cast
  rw [show (p.1 : ℝ)-q.1-ρ*(p.2-q.2) =
    (p.1-ρ*p.2-w)-(q.1-ρ*q.2-w) by ring, two_mul]
  exact (abs_sub _ _).trans (add_le_add (H.close p hp) (H.close q hq))

lemma det {p q r : Point} (hp : p ∈ s) (hq : q ∈ s) (hr : r ∈ s) :
    (p.1-q.1)*(r.2-q.2) = (r.1-q.1)*(p.2-q.2) := by
  let a := p.1-q.1
  let b := p.2-q.2
  let c := r.1-q.1
  let d := r.2-q.2
  have h : |((a*d-c*b : ℤ) : ℝ)| < 1 := by
    push_cast
    rw [show (a : ℝ)*d-c*b = (a-ρ*b)*d-(c-ρ*d)*b by ring]
    refine lt_of_le_of_lt (abs_sub _ _) ?_
    rw [abs_mul, abs_mul]
    have h₁ := mul_le_mul (H.diff hp hq) (H.short r hr q hq)
      (abs_nonneg _) (by linarith [H.error_nonneg])
    have h₂ := mul_le_mul (H.diff hr hq) (H.short p hp q hq)
      (abs_nonneg _) (by linarith [H.error_nonneg])
    exact lt_of_le_of_lt (add_le_add h₁ h₂) (by linarith [H.narrow])
  have hz : |a*d-c*b| < (1 : ℤ) := by exact_mod_cast h
  have h' := abs_lt.mp hz
  change a*d = c*b
  omega

lemma same {p q : Point} (hp : p ∈ s) (hq : q ∈ s) (he : p.2 = q.2) : p=q := by
  have h := H.diff hp hq
  rw [he, sub_self, Int.cast_zero, mul_zero, sub_zero] at h
  have h₁ : |((p.1-q.1 : ℤ) : ℝ)| < 1 := lt_of_le_of_lt h (by linarith [H.upper,H.lower])
  have h₂ : |p.1-q.1| < (1 : ℤ) := by exact_mod_cast h₁
  have h₃ := abs_lt.mp h₂
  exact Prod.ext (by omega) he

lemma between {p q : Point} (hp : p ∈ s) (hq : q ∈ s) (he : q.2 < p.2) :
    0 < p.1-q.1 ∧ p.1-q.1 < p.2-q.2 := by
  have hb : (1 : ℝ) ≤ ((p.2-q.2 : ℤ) : ℝ) := by
    exact_mod_cast (show 1 ≤ p.2 - q.2 by omega)
  have h := abs_le.mp (H.diff hp hq)
  have h₁ := mul_le_mul_of_nonneg_left hb (show 0 ≤ ρ by linarith [H.lower,H.error_nonneg])
  have h₂ := mul_le_mul_of_nonneg_left hb (show 0 ≤ 1-ρ by linarith [H.upper,H.error_nonneg])
  constructor
  · exact_mod_cast (show (0:ℝ) < ((p.1-q.1 : ℤ) : ℝ) by linarith [H.lower])
  · exact_mod_cast (show ((p.1-q.1 : ℤ) : ℝ) < ((p.2-q.2 : ℤ) : ℝ) by linarith [H.upper])

lemma line (hs : 1 < s.card) :
    ∃ v u : ℚ, 0 < v ∧ v < 1 ∧ ∀ r ∈ s, (r.1 : ℚ) = v*r.2+u := by
  obtain ⟨m,hm,n,hn,hmn⟩ := Finset.one_lt_card.mp hs
  obtain ⟨p,hp,q,hq,hy⟩ : ∃ p ∈ s, ∃ q ∈ s, q.2 < p.2 := by
    rcases lt_trichotomy m.2 n.2 with h|h|h
    · exact ⟨n,hn,m,hm,h⟩
    · exact (hmn (H.same hm hn h)).elim
    · exact ⟨m,hm,n,hn,h⟩
  have hb : (0:ℚ) < (p.2 : ℚ) - q.2 := sub_pos.mpr (by exact_mod_cast hy)
  obtain ⟨h₁,h₂⟩ := H.between hp hq hy
  let v : ℚ := ((p.1:ℚ)-q.1)/((p.2:ℚ)-q.2)
  refine ⟨v, q.1-v*q.2, div_pos (by exact_mod_cast h₁) hb,
    (div_lt_one hb).mpr (by exact_mod_cast h₂), ?_⟩
  intro r hr
  have h : ((p.1:ℚ)-q.1)*(r.2-q.2) = ((r.1:ℚ)-q.1)*(p.2-q.2) := by
    exact_mod_cast H.det hp hq hr
  change (r.1:ℚ) = _
  dsimp [v]
  field_simp [ne_of_gt hb]
  linarith
end Strip
end PascalCount
