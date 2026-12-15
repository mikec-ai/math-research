import Band
import Mathlib.Data.Nat.Log

/-! A uniform aggregation lemma. The outstanding analytic input is stated
explicitly in Approximated. All sets counted here consist of genuine
binomial collisions, not solutions of a relaxed congruence. -/
namespace PascalCount
open Finset

abbrev Shape := ℕ × ℕ × ℕ
abbrev Hit := Shape × (ℕ × ℕ)

def Valid (N D : ℕ) (a : Shape) (z : ℕ × ℕ) : Prop :=
  1 ≤ a.2.2 ∧ a.2.2 ≤ a.2.1 ∧ a.2.1 < a.1 ∧ a.1 ≤ D ∧ z.1 ≤ N ∧
  Collision a.1 a.2.1 a.2.2 z

def height (a : Shape) (z : ℕ × ℕ) : ℕ := z.1-z.2+a.1

def tag (p : Hit) := (p.1, Nat.log 2 (height p.1 p.2))

def Approximated (K : ℕ) (S : Finset Hit) : Prop :=
  ∀ (a : Shape) (k : ℕ), ∃ ρ w E : ℝ,
    0 ≤ E ∧ 2*E < ρ ∧ 2*E < 1-ρ ∧ 4*E*2^k < K ∧
    ∀ z : ℕ × ℕ, (a,z) ∈ S → Nat.log 2 (height a z) = k →
      |(z.2 : ℝ) - ρ*(height a z : ℝ) - w| ≤ E

lemma dyadic {n k : ℕ} (hn : n ≠ 0) (hk : Nat.log 2 n = k) :
    (2 : ℝ)^k ≤ n ∧ (n : ℝ) < 2*2^k := by
  subst k
  have h := Nat.lt_pow_succ_log_self (show 1 < 2 by decide) n
  rw [pow_succ, mul_comm] at h
  exact_mod_cast And.intro (Nat.pow_log_le_self 2 hn) h

private lemma one_class {S : Finset Hit} {K N D : ℕ} (hK : 0 < K)
    (hv : ∀ p ∈ S, Valid N D p.1 p.2) (hs : Approximated K S)
    (a : Shape) (k : ℕ) :
    (S.filter (fun p => tag p = (a,k))).card ≤ K*D := by
  let U := S.filter (fun p => tag p = (a,k))
  let s := U.image Prod.snd
  have hu : ∀ p ∈ U, p.1 = a ∧ Nat.log 2 (height a p.2) = k := by
    intro p hp
    have he : tag p = (a,k) := (mem_filter.mp hp).2
    obtain ⟨ha,hk⟩ := Prod.mk.inj he
    exact ⟨ha, ha ▸ hk⟩
  have hi : Set.InjOn Prod.snd (U : Set Hit) := by
    intro p hp q hq he
    exact Prod.ext ((hu p hp).1.trans (hu q hq).1.symm) he
  have hz : ∀ z ∈ s, (a,z) ∈ S ∧ Nat.log 2 (height a z) = k := by
    intro z hz
    obtain ⟨p,hp,rfl⟩ := mem_image.mp hz
    refine ⟨?_,(hu p hp).2⟩
    rw [← (hu p hp).1]
    exact (mem_filter.mp hp).1
  have valid : ∀ z ∈ s, Valid N D a z := fun z h => hv (a,z) (hz z h).1
  change U.card ≤ _
  rw [← card_image_of_injOn hi]
  change s.card ≤ _
  rcases s.eq_empty_or_nonempty with hempty|⟨z₀,h₀⟩
  · simp [hempty]
  obtain ⟨_,hcb,hb,hd,_,_⟩ := valid z₀ h₀
  obtain ⟨ρ,w,E,he,hl,hu',hw,hclose⟩ := hs a k
  refine (card_collisions (w := w) hb (hcb.trans_lt hb) (pow_pos (by norm_num : (0:ℝ) < 2) k)
    hK he hl hu' hw ?_ ?_ ?_).trans (Nat.mul_le_mul_left K hd)
  · intro z h
    apply dyadic _ (hz z h).2
    unfold height
    omega
  · intro z h
    exact hclose z (hz z h).1 (hz z h).2
  · intro z h
    exact (valid z h).2.2.2.2.2

/-- The shape, band and lattice-point counts together. A proof of Approximated
is required for the input set. Tiny rows and standard families can be removed
before applying this theorem. -/
theorem count {S : Finset Hit} {K N D : ℕ} (hK : 0 < K)
    (hv : ∀ p ∈ S, Valid N D p.1 p.2) (hs : Approximated K S) :
    S.card ≤ (D+1)^3 * (Nat.log 2 N + 1) * (K*D) := by
  let r := range (D+1)
  let groups := (r ×ˢ r ×ˢ r) ×ˢ range (Nat.log 2 N + 1)
  have hg : S.toSet.MapsTo tag groups := by
    intro p hp
    obtain ⟨_,hcb,hb,hd,hn,hj,_⟩ := hv p hp
    have hy : height p.1 p.2 ≤ N := by unfold height; omega
    have hk := Nat.log_mono_right (b := 2) hy
    simp only [groups,r,tag,mem_coe,mem_product,mem_range]
    exact ⟨⟨by omega,by omega,by omega⟩, by omega⟩
  rw [card_eq_sum_card_fiberwise hg]
  calc
    _ ≤ ∑ _i ∈ groups, K*D := sum_le_sum (fun i _ => one_class hK hv hs i.1 i.2)
    _ = _ := by simp only [sum_const, smul_eq_mul, groups, r, card_product, card_range]; ring

#print axioms count
end PascalCount
