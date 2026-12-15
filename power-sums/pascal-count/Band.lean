import Pascal
import Mathlib.Data.Real.Archimedean

/-! Partition a dyadic band by floor, apply the strip theorem, and pull it
back to Pascal collisions with the original row and index as coordinates. -/
namespace PascalCount
open Finset

private lemma width {x y T L : ℝ} (hL : 0 < L) (hx : T ≤ x) (hy : T ≤ y)
    (he : ⌊(x-T)/L⌋₊ = ⌊(y-T)/L⌋₊) : |x-y| ≤ L := by
  have ax := Nat.floor_le (div_nonneg (sub_nonneg.mpr hx) hL.le)
  have bx := Nat.lt_floor_add_one ((x-T)/L)
  have ay := Nat.floor_le (div_nonneg (sub_nonneg.mpr hy) hL.le)
  have by' := Nat.lt_floor_add_one ((y-T)/L)
  rw [he] at ax bx
  have h₁ : (x-T)/L - (y-T)/L < 1 := by linarith
  have h₂ : (y-T)/L - (x-T)/L < 1 := by linarith
  rw [← sub_div, div_lt_iff₀ hL] at h₁ h₂
  exact abs_le.mpr ⟨by linarith, by linarith⟩

theorem card_band {s : Finset Point} {ρ w E T : ℝ} {d b c K : ℕ}
    (hb : b < d) (hc : c < d) (hT : 0 < T) (hK : 0 < K)
    (he : 0 ≤ E) (hl : 2*E < ρ) (hu : 2*E < 1-ρ) (hw : 4*E*T < K)
    (band : ∀ p ∈ s, T ≤ (p.2 : ℝ) ∧ (p.2 : ℝ) < 2*T)
    (close : ∀ p ∈ s, |(p.1 : ℝ) - ρ*p.2 - w| ≤ E)
    (h : ∀ p ∈ s, equation d b c p.1 p.2) : s.card ≤ K*d := by
  have hk : (0:ℝ) < K := by exact_mod_cast hK
  let L := T/K
  have hL : 0 < L := div_pos hT hk
  have hkL : (K:ℝ)*L = T := mul_div_cancel₀ T hk.ne'
  let f (p : Point) := ⌊((p.2:ℝ)-T)/L⌋₊
  have hf : s.toSet.MapsTo f (range K) := by
    intro p hp
    apply mem_range.mpr
    apply (Nat.floor_lt' hK.ne').mpr
    rw [div_lt_iff₀ hL, hkL]
    linarith [(band p hp).2]
  rw [card_eq_sum_card_fiberwise hf]
  calc
    _ ≤ ∑ _i ∈ range K, d := by
      refine sum_le_sum fun i _ => card_strip hb hc (ρ := ρ) (w := w) (E := E) (L := L) ?_
        (fun p hp => h p (mem_filter.mp hp).1)
      refine ⟨he, hl, hu, ?_, fun p hp => close p (mem_filter.mp hp).1, ?_⟩
      · dsimp only [L]
        rw [← mul_div_assoc, div_lt_iff₀ hk, one_mul]
        exact hw
      · intro p hp q hq
        obtain ⟨hp,hi⟩ := mem_filter.mp hp
        obtain ⟨hq,hj⟩ := mem_filter.mp hq
        rw [Int.cast_sub]
        exact width hL (band p hp).1 (band q hq).1 (hi.trans hj.symm)
    _ = _ := by simp

/-- Each element of s is a pair (n,j) indexing a genuine collision with fixed
gaps d, b, c. No primality, integrality of the slope or root count is assumed. -/
theorem card_collisions {s : Finset (ℕ × ℕ)} {ρ w E T : ℝ} {d b c K : ℕ}
    (hb : b < d) (hc : c < d) (hT : 0 < T) (hK : 0 < K)
    (he : 0 ≤ E) (hl : 2*E < ρ) (hu : 2*E < 1-ρ) (hw : 4*E*T < K)
    (band : ∀ z ∈ s, T ≤ ((z.1-z.2+d : ℕ) : ℝ) ∧ ((z.1-z.2+d : ℕ) : ℝ) < 2*T)
    (close : ∀ z ∈ s, |(z.2 : ℝ) - ρ*((z.1-z.2+d : ℕ) : ℝ) - w| ≤ E)
    (h : ∀ z ∈ s, Collision d b c z) : s.card ≤ K*d := by
  have hi : Set.InjOn (point d) s := by
    rintro ⟨m,i⟩ hm ⟨n,j⟩ hn hh
    have h₁ := (h _ hm).2.1
    have h₂ := (h _ hn).2.1
    simp only [point, Prod.mk.injEq, Nat.cast_inj] at hh
    dsimp only at h₁ h₂
    exact Prod.ext (show m=n by omega) hh.1
  rw [← card_image_of_injOn hi]
  apply card_band hb hc hT hK he hl hu hw
  · intro p hp
    obtain ⟨z,hz,rfl⟩ := mem_image.mp hp
    simpa only [point, Int.cast_natCast] using band z hz
  · intro p hp
    obtain ⟨z,hz,rfl⟩ := mem_image.mp hp
    simpa only [point, Int.cast_natCast] using close z hz
  · intro p hp
    obtain ⟨⟨n,j⟩,hz,rfl⟩ := mem_image.mp hp
    exact to_equation hb hc (h _ hz)

#print axioms card_collisions
end PascalCount
