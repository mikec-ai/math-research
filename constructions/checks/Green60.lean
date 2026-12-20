import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Pointwise.Finset.Basic
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
A reduction of Green 60 to a bound for a specific family of genus-two curves.
The bound is a hypothesis. This file does not import a uniform Mordell proof.
-/
set_option autoImplicit false
namespace SquareExpansion
open Finset
open scoped Pointwise

/-- We count the distinct squared abscissas of rational affine points.
A uniform bound on the number of points suffices. -/
def SexticBound (C : ℕ) : Prop :=
  ∀ u v w : ℕ, 0 < u → 0 < v → 0 < w → u ≠ v → u ≠ w → v ≠ w →
    ∀ S : Finset ℕ, (∀ a ∈ S, ∃ x y : ℚ, (a : ℚ) = x ^ 2 ∧
      y ^ 2 = (u - x ^ 2) * (v - x ^ 2) * (w - x ^ 2)) → S.card ≤ C

/-- At a zero of the sextic over any characteristic-zero field, the
explicit derivative -2x times the sum of pairwise products is nonzero. -/
def Simple (u v w : ℕ) : Prop :=
  ∀ (F : Type) [Field F] [CharZero F] (x : F),
    ((u : F) - x^2) * (v - x^2) * (w - x^2) = 0 →
    -2 * x * ((v - x^2) * (w - x^2) + (u - x^2) * (w - x^2) +
      (u - x^2) * (v - x^2)) ≠ 0

theorem simpleRoots {u v w : ℕ} (hu : 0 < u) (hv : 0 < v) (hw : 0 < w)
    (huv : u ≠ v) (huw : u ≠ w) (hvw : v ≠ w) : Simple u v w := by
  intro F _ _ x hz
  have uv : (u : F) ≠ v := Nat.cast_injective.ne huv
  have uw : (u : F) ≠ w := Nat.cast_injective.ne huw
  have vw : (v : F) ≠ w := Nat.cast_injective.ne hvw
  have hx : x ≠ 0 := by
    intro h
    rw [h, zero_pow (by decide : 2 ≠ 0), sub_zero, sub_zero, sub_zero] at hz
    exact (mul_ne_zero (mul_ne_zero (Nat.cast_ne_zero.mpr hu.ne')
      (Nat.cast_ne_zero.mpr hv.ne')) (Nat.cast_ne_zero.mpr hw.ne')) hz
  apply mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr two_ne_zero) hx)
  simp only [mul_eq_zero, sub_eq_zero] at hz
  rcases hz with (h|h)|h
  · rw [← h]
    simpa using mul_ne_zero (sub_ne_zero.mpr uv.symm) (sub_ne_zero.mpr uw.symm)
  · rw [← h]
    simpa using mul_ne_zero (sub_ne_zero.mpr uv) (sub_ne_zero.mpr vw.symm)
  · rw [← h]
    simpa using mul_ne_zero (sub_ne_zero.mpr uw) (sub_ne_zero.mpr vw)

/-- The precise external geometry needed. Only a cardinal bound on finite
subsets of the rational affine locus is used. -/
def UniformAffine (C : ℕ) : Prop :=
  ∀ u v w : ℕ, Simple u v w → ∀ P : Finset (ℚ × ℚ),
    (∀ p ∈ P, p.2 ^ 2 = (u - p.1 ^ 2) * (v - p.1 ^ 2) * (w - p.1 ^ 2)) →
    P.card ≤ C

theorem project {C : ℕ} (h : UniformAffine C) : SexticBound C := by
  intro u v w hu hv hw huv huw hvw S hs
  have witness : ∀ a : {z // z ∈ S}, ∃ p : ℚ × ℚ,
      (a.val : ℚ) = p.1 ^ 2 ∧ p.2 ^ 2 =
        (u - p.1 ^ 2) * (v - p.1 ^ 2) * (w - p.1 ^ 2) := by
    intro a
    obtain ⟨x,y,hx,hy⟩ := hs a.val a.property
    exact ⟨(x,y),hx,hy⟩
  let f := fun a => Classical.choose (witness a)
  have hf := fun a => Classical.choose_spec (witness a)
  have hi : Function.Injective f := by
    intro a b e
    apply Subtype.ext
    apply (Nat.cast_injective (R := ℚ))
    exact (hf a).1.trans ((congrArg (fun p : ℚ × ℚ => p.1 ^ 2) e).trans (hf b).1.symm)
  have hd := h u v w (simpleRoots hu hv hw huv huw hvw) (S.attach.image f)
  rw [card_image_of_injective _ hi, card_attach] at hd
  apply hd
  intro p hp
  obtain ⟨a,_,rfl⟩ := mem_image.mp hp
  exact (hf a).2

abbrev Quad := ℕ × ℕ × ℕ × ℕ

def sums (q : Quad) : ℕ × ℕ × ℕ :=
  (q.1 + q.2.1, q.1 + q.2.2.1, q.1 + q.2.2.2)

theorem fiber {C : ℕ} (hc : SexticBound C) (D : Finset Quad)
    (good : ∀ a b c d : ℕ, (a,b,c,d) ∈ D →
      IsSquare a ∧ IsSquare b ∧ IsSquare c ∧ IsSquare d ∧
      0 < b ∧ 0 < c ∧ 0 < d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d)
    (t : ℕ × ℕ × ℕ) : (D.filter fun q => sums q = t).card ≤ C := by
  let E := D.filter fun q => sums q = t
  by_cases he : E.Nonempty
  · obtain ⟨⟨a,b,c,d⟩,hab⟩ := he
    obtain ⟨hm, rfl⟩ := mem_filter.mp hab
    obtain ⟨_,_,_,_,hb,hc',hd,hbc,hbd,hcd⟩ := good a b c d hm
    have hi : Set.InjOn Prod.fst (↑E : Set Quad) := by
      rintro ⟨i,j,k,l⟩ hij ⟨i',j',k',l'⟩ hij' hi
      have h := (mem_filter.mp hij).2.trans (mem_filter.mp hij').2.symm
      simp only [sums, Prod.mk.injEq] at h
      simp only [Prod.mk.injEq]
      change i = i' at hi
      exact ⟨hi, by omega, by omega, by omega⟩
    change E.card ≤ C
    rw [← card_image_iff.mpr hi]
    apply hc (a+b) (a+c) (a+d) (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega)
    intro z hz
    obtain ⟨⟨i,j,k,l⟩,hq,rfl⟩ := mem_image.mp hz
    obtain ⟨hm',hs⟩ := mem_filter.mp hq
    simp only [sums, Prod.mk.injEq] at hs
    obtain ⟨⟨x,hx⟩,⟨p,hp⟩,⟨q,hq'⟩,⟨r,hr⟩,_⟩ := good i j k l hm'
    refine ⟨x, (p : ℚ) * q * r, ?_, ?_⟩
    · change (i : ℚ) = _
      rw [hx]
      push_cast
      ring
    · rw [← hs.1, ← hs.2.1, ← hs.2.2, hx, hp, hq', hr]
      push_cast
      ring
  · have hz := not_nonempty_iff_eq_empty.mp he
    change E.card ≤ C
    simp [hz]

/-- The summands may be two different sets of squares. -/
theorem count {C : ℕ} (hc : SexticBound C) {A B : Finset ℕ}
    (ha : ∀ a ∈ A, IsSquare a) (hb : ∀ b ∈ B, IsSquare b) :
    A.card * ((B.card - 1) / 3) ^ 3 ≤ C * (A + B).card ^ 3 := by
  let m := (B.card - 1) / 3
  let P := B \ {0}
  have hP : 3*m ≤ P.card := by
    have h := le_card_sdiff ({0} : Finset ℕ) B
    rw [card_singleton] at h
    dsimp [m,P]
    omega
  obtain ⟨X,hX,cX⟩ := exists_subset_card_eq (show m ≤ P.card by omega)
  have h1 := le_card_sdiff X P
  obtain ⟨Y,hY,cY⟩ := exists_subset_card_eq (show m ≤ (P \ X).card by omega)
  have h2 := le_card_sdiff Y (P \ X)
  obtain ⟨Z,hZ,cZ⟩ := exists_subset_card_eq (show m ≤ ((P \ X) \ Y).card by omega)
  let D := A ×ˢ X ×ˢ Y ×ˢ Z
  let T := (A + B) ×ˢ (A + B) ×ˢ (A + B)
  have step : ∀ a b c d : ℕ, (a,b,c,d) ∈ D →
      a ∈ A ∧ b ∈ B ∧ c ∈ B ∧ d ∈ B ∧
      0 < b ∧ 0 < c ∧ 0 < d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d := by
    intro a b c d h
    simp only [D,mem_product] at h
    obtain ⟨ha',hx,hy,hz⟩ := h
    have h₁ := hX hx
    have h₂ := hY hy
    have h₃ := hZ hz
    simp only [P,mem_sdiff,mem_singleton] at h₁ h₂ h₃
    exact ⟨ha',h₁.1,h₂.1.1,h₃.1.1.1,by omega,by omega,by omega,
      fun e => h₂.2 (e ▸ hx), fun e => h₃.1.2 (e ▸ hx), fun e => h₃.2 (e ▸ hy)⟩
  have maps : Set.MapsTo sums (↑D : Set Quad) (↑T : Set (ℕ × ℕ × ℕ)) := by
    rintro ⟨a,b,c,d⟩ h
    obtain ⟨ha',hb',hc',hd',_⟩ := step a b c d h
    exact mem_product.mpr ⟨add_mem_add ha' hb',
      mem_product.mpr ⟨add_mem_add ha' hc',add_mem_add ha' hd'⟩⟩
  have bound : D.card ≤ T.card * C := by
    rw [card_eq_sum_card_fiberwise maps]
    calc
      _ ≤ ∑ _t ∈ T, C := by
        apply sum_le_sum
        intro t _
        apply fiber hc
        intro a b c d h
        obtain ⟨ha',hb',hc',hd',rest⟩ := step a b c d h
        exact ⟨ha a ha',hb b hb',hb c hc',hb d hd',rest⟩
      _ = _ := by simp
  simp only [D,T,card_product,cX,cY,cZ] at bound
  change A.card * m ^ 3 ≤ _
  simpa only [pow_succ,pow_zero,one_mul,mul_one,mul_assoc,mul_comm,mul_left_comm] using bound

theorem growth {A : Finset ℕ} (h : 2 ≤ A.card) :
    3 * A.card ≤ 2 * (A + A).card := by
  have hne : A.Nonempty := card_pos.mp (by omega)
  let l := A.min' hne
  let r := A.max' hne
  have hl : l ∈ A := min'_mem A hne
  have hr : r ∈ A := max'_mem A hne
  let P := A.image (fun x => l + x)
  let Q := (A.erase l).image (fun x => r + x)
  have hd : Disjoint P Q := by
    apply disjoint_left.mpr
    intro z hz hz'
    obtain ⟨a,ha,rfl⟩ := mem_image.mp hz
    obtain ⟨b,hb,he⟩ := mem_image.mp hz'
    obtain ⟨hne',hb'⟩ := mem_erase.mp hb
    have h₁ : a ≤ r := le_max' _ _ ha
    have h₂ : l ≤ b := min'_le _ _ hb'
    omega
  have hs : P ∪ Q ⊆ A + A := by
    intro z hz
    rcases mem_union.mp hz with hp | hq
    · obtain ⟨x,hx,rfl⟩ := mem_image.mp hp
      exact add_mem_add hl hx
    · obtain ⟨x,hx,rfl⟩ := mem_image.mp hq
      exact add_mem_add hr (mem_of_mem_erase hx)
  have bound := card_le_card hs
  rw [card_union_of_disjoint hd] at bound
  have cp : P.card = A.card := card_image_of_injective _ (fun _ _ e => Nat.add_left_cancel e)
  have cq : Q.card = (A.erase l).card :=
    card_image_of_injective _ (fun _ _ e => Nat.add_left_cancel e)
  have := card_erase_add_one hl
  omega

theorem expand {C : ℕ} (hc : SexticBound C) {A : Finset ℕ}
    (ha : ∀ a ∈ A, IsSquare a) (hn : 2 ≤ A.card) :
    A.card ^ 4 ≤ (216 * C + 3) * (A + A).card ^ 3 := by
  have h := count hc ha ha
  by_cases h4 : 4 ≤ A.card
  · have p := Nat.pow_le_pow_left
      (show A.card ≤ 6 * ((A.card - 1) / 3) by omega) 3
    rw [mul_pow] at p
    calc
      _ = A.card * A.card ^ 3 := by ring
      _ ≤ _ := Nat.mul_le_mul_left _ p
      _ = 216 * (A.card * ((A.card - 1) / 3) ^ 3) := by ring
      _ ≤ _ := Nat.mul_le_mul_left 216 h
      _ ≤ _ := by rw [← mul_assoc]; exact Nat.mul_le_mul_right _ (by omega)
  · have hg := growth hn
    calc
      _ = A.card * A.card ^ 3 := by ring
      _ ≤ _ := Nat.mul_le_mul (by omega : A.card ≤ 216*C + 3)
        (Nat.pow_le_pow_left (by omega : A.card ≤ (A+A).card) 3)

theorem absorb {n m : ℕ} (h : 3*n ≤ 2*m) (r : ℕ) :
    (r+2)*n^r ≤ 2*m^r := by
  induction r with
  | zero => simp
  | succ r ih =>
    have hs : (r+1+2)*n ≤ (r+2)*m := by
      have h' : n ≤ m := by omega
      nlinarith [Nat.mul_le_mul_left r h']
    calc
      _ = ((r+1+2)*n) * n^r := by ring
      _ ≤ _ := Nat.mul_le_mul_right _ hs
      _ = ((r+2)*n^r) * m := by ring
      _ ≤ _ := Nat.mul_le_mul_right m ih
      _ = _ := by ring

theorem integerTarget (h : ∃ C, SexticBound C) :
    ∃ k : ℕ, 0 < k ∧ ∀ A : Finset ℕ, (∀ a ∈ A, IsSquare a) → 2 ≤ A.card →
      A.card ^ (k+1) ≤ (A+A).card ^ k := by
  obtain ⟨C,hc⟩ := h
  let K := 216*C + 3
  refine ⟨2*K + 3, by omega, ?_⟩
  intro A ha hn
  have hg := absorb (growth hn) (2*K)
  have hs : K * A.card^(2*K) ≤ (A+A).card^(2*K) := by
    apply Nat.le_of_mul_le_mul_left _ (by decide : 0 < 2)
    rw [← mul_assoc]
    exact le_trans (Nat.mul_le_mul_right _ (by omega : 2*K ≤ 2*K+2)) hg
  calc
    _ = A.card^4 * A.card^(2*K) := by rw [← pow_add]; congr 1; omega
    _ ≤ _ := Nat.mul_le_mul_right _ (expand hc ha hn)
    _ = (K * A.card^(2*K)) * (A+A).card^3 := by unfold K; ring
    _ ≤ _ := Nat.mul_le_mul_right _ hs
    _ = _ := (pow_add _ _ _).symm

/-- Same mathematical conclusion as Formal Conjectures Green60.green_60. -/
theorem green60_of_sextic (h : ∃ C, UniformAffine C) :
    ∃ c > (0 : ℝ), ∀ A : Finset ℕ, (∀ a ∈ A, IsSquare a) → 2 ≤ A.card →
      ((A+A).card : ℝ) ≥ (A.card : ℝ) ^ (1+c) := by
  obtain ⟨C,hc⟩ := h
  obtain ⟨k,hk,hs⟩ := integerTarget ⟨C, project hc⟩
  have hp : 0 < (k : ℝ) := by exact_mod_cast hk
  refine ⟨1 / (k : ℝ), div_pos one_pos hp, ?_⟩
  intro A ha hn
  have h₁ : (0 : ℝ) ≤ A.card := Nat.cast_nonneg _
  have h₂ : (0 : ℝ) ≤ (A+A).card := Nat.cast_nonneg _
  apply (pow_le_pow_iff_left₀ (Real.rpow_nonneg h₁ _) h₂ hk.ne').mp
  rw [← Real.rpow_mul_natCast h₁, add_mul, one_mul, div_mul_cancel₀ _ hp.ne',
    ← Nat.cast_add_one, Real.rpow_natCast]
  exact_mod_cast hs A ha hn

#print axioms green60_of_sextic
end SquareExpansion
