import Energy
import Mathlib.Data.Int.Interval
import Mathlib.Data.Nat.Sqrt
import Mathlib.Data.Nat.ModEq
import Mathlib.Order.Interval.Finset.Nat

/-!
Short shifts and residue concentration in Erdős 241.
Count both signs of each difference and every translate of an integer window.
The end bins have their actual widths. No asymptotic approximation is needed.
-/

namespace SidonResidue

open Finset SidonEnergy

/-- Ordered pairs of distinct letters with the same residue. -/
def pairs (B : Finset ℕ) (M : ℕ) :=
  B.offDiag.filter (fun p => p.2 % M = p.1 % M)

private def collisions {α β : Type*} [DecidableEq β] (A : Finset α) (f : α → β) :=
  (A ×ˢ A).filter (fun z => f z.1 = f z.2)

private theorem collision_count {α β : Type*} [DecidableEq β] (A : Finset α) (W : Finset β)
    (f : α → β) (hf : ∀ x ∈ A, f x ∈ W) :
    (∑ y ∈ W, (A.filter fun x => f x = y).card ^ 2) = (collisions A f).card := by
  have h := sum_fiberwise_of_maps_to' hf (fun y => (A.filter fun x => f x = y).card)
  simp only [sum_const, nsmul_eq_mul, Nat.cast_id, ← sq] at h
  rw [h, collisions, card_filter, sum_product]
  apply sum_congr rfl
  intro x _
  simp only [card_filter, eq_comm]

private theorem cauchy {α β : Type*} [DecidableEq β] (A : Finset α) (W : Finset β)
    (f : α → β) (hf : ∀ x ∈ A, f x ∈ W) :
    A.card ^ 2 ≤ W.card * (collisions A f).card := by
  let w (y : β) := (A.filter fun x => f x = y).card
  have hsum : (∑ y ∈ W, w y) = A.card :=
    (card_eq_sum_card_fiberwise (f := f) (t := W) (s := A) hf).symm
  have hsq : (∑ y ∈ W, w y ^ 2) = (collisions A f).card := collision_count A W f hf
  simpa only [one_mul, one_pow, sum_const, nsmul_eq_mul, Nat.cast_id, mul_one,
    hsum, hsq] using sum_mul_sq_le_sq_mul_sq W (fun _ => 1) w

/-- A repeated image is either diagonal or has one of two strict index orders. -/
private theorem split_collisions {α β : Type*} [DecidableEq α] [DecidableEq β]
    (A : Finset α) (f : α → β) (i : α → ℕ)
    (sep : ∀ x ∈ A, ∀ y ∈ A, f x = f y → i x = i y → x = y) :
    (collisions A f).card =
      A.card + 2 * ((collisions A f).filter (fun z => i z.1 < i z.2)).card := by
  let C := collisions A f
  let L := C.filter (fun z => i z.1 < i z.2)
  let R := C.filter (fun z => i z.2 < i z.1)
  have swap : R.card = L.card := by
    refine card_bij' (fun z _ => z.swap) (fun z _ => z.swap) ?_ ?_ ?_ ?_
    · rintro ⟨x,y⟩ h
      simp only [R, L, C, collisions, mem_filter, mem_product, Prod.swap_prod_mk] at h ⊢
      exact ⟨⟨h.1.1.symm,h.1.2.symm⟩, h.2⟩
    · rintro ⟨x,y⟩ h
      simp only [R, L, C, collisions, mem_filter, mem_product, Prod.swap_prod_mk] at h ⊢
      exact ⟨⟨h.1.1.symm,h.1.2.symm⟩, h.2⟩
    · intros; rfl
    · intros; rfl
  have decomp : C = A.diag ∪ (L ∪ R) := by
    ext ⟨x,y⟩
    simp only [C, L, R, collisions, mem_filter, mem_product, mem_union, mem_diag]
    constructor
    · rintro ⟨⟨hx,hy⟩,he⟩
      rcases lt_trichotomy (i x) (i y) with h|h|h
      · exact .inr (.inl ⟨⟨⟨hx,hy⟩,he⟩,h⟩)
      · exact .inl ⟨hx,sep x hx y hy he h⟩
      · exact .inr (.inr ⟨⟨⟨hx,hy⟩,he⟩,h⟩)
    · rintro (⟨hx,rfl⟩|⟨h,_⟩|⟨h,_⟩)
      · exact ⟨⟨hx,hx⟩,rfl⟩
      · exact h
      · exact h
  have hd : Disjoint A.diag (L ∪ R) := by
    refine disjoint_left.mpr ?_
    rintro ⟨x,y⟩ hx hy
    have he : x = y := (mem_diag.mp hx).2
    subst y
    simp [L, R] at hy
  have hlr : Disjoint L R := by
    exact disjoint_left.mpr fun _ hl hr => not_lt_of_ge (mem_filter.mp hl).2.le (mem_filter.mp hr).2
  change C.card = A.card + 2 * L.card
  rw [decomp, card_union_of_disjoint hd, diag_card, card_union_of_disjoint hlr, swap, two_mul]

variable {B : Finset ℕ} {M N D : ℕ}

/-- In occupancy notation, the signed mass is precisely Σ nᵣ² − n. -/
theorem pairs_count (B : Finset ℕ) (hM : 0 < M) :
    (pairs B M).card + B.card = ∑ r ∈ range M, (B.filter fun x => x % M = r).card ^ 2 := by
  have hc : collisions B (· % M) = B.diag ∪ pairs B M := by
    ext ⟨x,y⟩
    simp only [collisions, pairs, mem_union, mem_diag, mem_filter, mem_offDiag, mem_product]
    by_cases he : x = y
    · subst x
      simp
    · simp [he, eq_comm (a := y % M), and_assoc]
  have hd : Disjoint B.diag (pairs B M) :=
    disjoint_left.mpr fun _ hx hy =>
      (mem_offDiag.mp (mem_filter.mp hy).1).2.2 (mem_diag.mp hx).2
  rw [collision_count B (range M) (· % M) (fun x _ => mem_range.mpr (Nat.mod_lt x hM)),
    hc, card_union_of_disjoint hd, diag_card, add_comm]

private def loc (M : ℕ) (x : (ℕ × ℕ) × ℕ) : ℤ :=
  ((x.1.1 : ℤ) - x.1.2) / M + x.2

private theorem loc_mul {p : ℕ × ℕ} (hp : p ∈ pairs B M) (i : ℕ) :
    loc M (p,i) * M = (p.1 : ℤ) - p.2 + i * M := by
  have hd : (M : ℤ) ∣ (p.1 : ℤ) - p.2 := Nat.modEq_iff_dvd.mp (mem_filter.mp hp).2
  exact (add_mul _ _ _).trans (congrArg (· + (i : ℤ) * M) (Int.ediv_mul_cancel hd))

private theorem loc_sep (h : Sidon B) :
    ∀ x ∈ pairs B M ×ˢ range D, ∀ y ∈ pairs B M ×ˢ range D,
      loc M x = loc M y → x.2 = y.2 → x = y := by
  rintro ⟨p,i⟩ hx ⟨q,j⟩ hy he hij
  dsimp only at hij
  subst j
  have hp := (mem_product.mp hx).1
  have hq := (mem_product.mp hy).1
  have hid := congrArg (· * (M : ℤ)) he
  dsimp only at hid hp hq
  rw [loc_mul hp, loc_mul hq, add_left_inj] at hid
  exact Prod.ext (h (mem_filter.mp hp).1 (mem_filter.mp hq).1 hid) rfl

private theorem loc_mem (hM : 0 < M) (hB : ∀ a ∈ B, a ≤ N) :
    ∀ x ∈ pairs B M ×ˢ range D,
      loc M x ∈ Ico (-((N / M : ℕ) : ℤ)) (((N / M : ℕ) : ℤ) + D) := by
  rintro ⟨⟨a,b⟩,i⟩ hx
  obtain ⟨hp,hi⟩ := mem_product.mp hx
  obtain ⟨ha,hb,_⟩ := mem_offDiag.mp (mem_filter.mp hp).1
  have hd : (M : ℤ) ∣ (a : ℤ) - b := Nat.modEq_iff_dvd.mp (mem_filter.mp hp).2
  have hu := hB a ha
  have hv := hB b hb
  have hi' := mem_range.mp hi
  have hm := Int.ofNat_pos.mpr hM
  have up := Int.ediv_le_ediv hm (show (a : ℤ) - b ≤ (N : ℤ) by omega)
  have lo := Int.ediv_le_ediv hm (show -((a : ℤ) - b) ≤ (N : ℤ) by omega)
  rw [Int.neg_ediv_of_dvd hd] at lo
  rw [mem_Ico, Int.natCast_ediv]
  dsimp only [loc]
  omega

private theorem count_forward (B : Finset ℕ) (M D : ℕ) :
    ((collisions (pairs B M ×ˢ range D) (loc M)).filter
      (fun z => z.1.2 < z.2.2)).card ≤
      ∑ s ∈ Ico 1 D, (D - s) * Q B (↑(M * s)) := by
  let F := (collisions (pairs B M ×ˢ range D) (loc M)).filter
    (fun z => z.1.2 < z.2.2)
  let gap (z : ((ℕ × ℕ) × ℕ) × (ℕ × ℕ) × ℕ) := z.2.2 - z.1.2
  have hg : Set.MapsTo gap ↑F ↑(Ico 1 D) := by
    intro z hz
    obtain ⟨hc,hlt⟩ := mem_filter.mp hz
    have hj := mem_range.mp (mem_product.mp (mem_product.mp (mem_filter.mp hc).1).2).2
    apply mem_Ico.mpr
    unfold gap
    omega
  rw [card_eq_sum_card_fiberwise hg]
  apply sum_le_sum
  intro s _
  unfold Q
  rw [← card_range (D - s), ← card_product]
  refine card_le_card_of_injOn (fun z =>
    (z.1.2,z.1.1.1,z.2.1.2,z.1.1.2,z.2.1.1)) ?_ ?_
  · rintro ⟨⟨⟨a,b⟩,i⟩,⟨⟨c,d⟩,j⟩⟩ hz
    obtain ⟨hf,hs⟩ := mem_filter.mp hz
    obtain ⟨hc,hlt⟩ := mem_filter.mp hf
    obtain ⟨hpq,he⟩ := mem_filter.mp hc
    obtain ⟨hp,hq⟩ := mem_product.mp hpq
    obtain ⟨hab,_⟩ := mem_product.mp hp
    obtain ⟨hcd,hj⟩ := mem_product.mp hq
    have hj' := mem_range.mp hj
    obtain ⟨ha,hb,_⟩ := mem_offDiag.mp (mem_filter.mp hab).1
    obtain ⟨hc',hd,_⟩ := mem_offDiag.mp (mem_filter.mp hcd).1
    dsimp only [gap] at hs hlt hj'
    refine mem_product.mpr ⟨mem_range.mpr (by dsimp; omega),mem_filter.mpr ⟨?_,?_⟩⟩
    · simp only [mem_product]
      exact ⟨ha,hd,hb,hc'⟩
    · have hid := congrArg (· * (M : ℤ)) he
      dsimp only at hid
      rw [loc_mul hab, loc_mul hcd] at hid
      dsimp only at hid ⊢
      rw [← hs, mul_comm, Nat.cast_mul, Int.natCast_sub hlt.le, sub_mul]
      omega
  · rintro ⟨⟨⟨a,b⟩,i⟩,⟨⟨c,d⟩,j⟩⟩ hx ⟨⟨⟨e,f⟩,k⟩,⟨⟨g,h⟩,l⟩⟩ hy he
    have h₁ := (mem_filter.mp (mem_filter.mp hx).1).2
    have h₂ := (mem_filter.mp (mem_filter.mp hy).1).2
    have h₃ := (mem_filter.mp hx).2
    have h₄ := (mem_filter.mp hy).2
    simp only [Prod.mk.injEq, gap] at he h₁ h₂ h₃ h₄ ⊢
    omega

/-- Signed window bound with no shift cap. The diagonal contributes one row
for each ordered residue pair and each offset. -/
theorem signed_window (h : Sidon B) (hB : ∀ a ∈ B, a ≤ N) (hM : 0 < M) (D : ℕ) :
    ((pairs B M).card * D) ^ 2 ≤
      (2 * (N / M) + D) * ((pairs B M).card * D +
        2 * ∑ s ∈ Ico 1 D, (D - s) * Q B (↑(M * s))) := by
  have hc := cauchy _ _ _ (loc_mem (D := D) hM hB)
  rw [split_collisions _ _ _ (loc_sep h), card_product, card_range, Int.card_Ico,
    show (((N / M : ℕ) : ℤ) + D - -((N / M : ℕ) : ℤ)).toNat =
      2 * (N / M) + D by omega] at hc
  exact hc.trans (Nat.mul_le_mul_left _ (Nat.add_le_add_left (Nat.mul_le_mul_left 2
    (count_forward B M D)) _))

private theorem weights (D : ℕ) :
    2 * (∑ s ∈ Ico 1 D, (D - s)) = D * (D - 1) := by
  have he : (∑ s ∈ Ico 1 D, (D - s)) = ∑ s ∈ Ico 1 D, s := by
    refine sum_bij' (fun s _ => D - s) (fun s _ => D - s) ?_ ?_ ?_ ?_ ?_
    all_goals intro s hs; rw [mem_Ico] at hs
    all_goals simp only [mem_Ico]; omega
  rw [two_mul]
  conv_lhs => rhs; rw [he]
  rw [← sum_add_distrib, mul_comm, ← Nat.card_Ico 1 D]
  exact sum_const_nat (fun s hs => Nat.sub_add_cancel (mem_Ico.mp hs).2.le)

/-- Only the multiples of M strictly below MD need be tested. -/
theorem window_cap (h : Sidon B) (hB : ∀ a ∈ B, a ≤ N) (hM : 0 < M) {C : ℕ}
    (cap : ∀ s ∈ Ico 1 D, Q B (↑(M * s)) ≤ C) :
    ((pairs B M).card * D) ^ 2 ≤
      (2 * (N / M) + D) * ((pairs B M).card * D + D * (D - 1) * C) := by
  refine (signed_window h hB hM D).trans (Nat.mul_le_mul_left _ (Nat.add_le_add_left ?_ _))
  rw [← weights, mul_assoc, sum_mul]
  exact Nat.mul_le_mul_left _ (sum_le_sum fun s hs => Nat.mul_le_mul_left _ (cap s hs))

/-- Indices at which the cap outside the difference set need not apply. -/
def exceptional (B : Finset ℕ) (M D : ℕ) :=
  (Ico 1 D).filter (fun s => ↑(M * s) ∈ shifts B)

/-- The exceptional indices have few close pairs if the shifts have small Q.
One representative of each difference suffices, even without the Sidon condition. -/
theorem exceptional_bound (B : Finset ℕ) (hM : 0 < M) (D : ℕ) :
    (exceptional B M D).card ^ 2 ≤
      (exceptional B M D).card + 2 * ∑ s ∈ Ico 1 D, Q B (↑(M * s)) := by
  let J := exceptional B M D
  have rep (s : ℕ) : ∃ p : ℕ × ℕ, s ∈ J →
      p ∈ B.offDiag ∧ (p.1 : ℤ) - p.2 = ↑(M * s) := by
    by_cases hs : s ∈ J
    · have ht := (mem_filter.mp hs).2
      rw [shifts_eq] at ht
      obtain ⟨p,hp,he⟩ := mem_image.mp ht
      exact ⟨p,fun _ => ⟨hp,he⟩⟩
    · exact ⟨(0,0),fun h => (hs h).elim⟩
  choose p hp using rep
  have hinj : Set.InjOn p ↑J := by
    intro x hx y hy he
    apply Nat.mul_left_cancel hM
    apply Int.ofNat_inj.mp
    rw [← (hp x hx).2, ← (hp y hy).2, he]
  have split : J.card ^ 2 = J.card + 2 * ((J ×ˢ J).filter (fun z => z.1 < z.2)).card := by
    have h := split_collisions J (fun _ => 0) id (by intros; assumption)
    simpa [collisions, sq] using h
  rw [split]
  apply Nat.add_le_add_left
  apply Nat.mul_le_mul_left
  let F := (J ×ˢ J).filter (fun z => z.1 < z.2)
  let gap (z : ℕ × ℕ) := z.2 - z.1
  have hg : Set.MapsTo gap ↑F ↑(Ico 1 D) := by
    intro z hz
    obtain ⟨hc,hlt⟩ := mem_filter.mp hz
    have hj := (mem_Ico.mp (mem_filter.mp (mem_product.mp hc).2).1).2
    apply mem_Ico.mpr
    unfold gap
    omega
  rw [card_eq_sum_card_fiberwise hg]
  apply sum_le_sum
  intro s _
  refine card_le_card_of_injOn (fun z =>
    ((p z.2).1, (p z.1).2, (p z.2).2, (p z.1).1)) ?_ ?_
  · rintro ⟨x,y⟩ hz
    obtain ⟨hf,hs⟩ := mem_filter.mp hz
    obtain ⟨hxy,hlt⟩ := mem_filter.mp hf
    obtain ⟨hx,hy⟩ := mem_product.mp hxy
    obtain ⟨h₁,he₁⟩ := hp x hx
    obtain ⟨h₂,he₂⟩ := hp y hy
    obtain ⟨ha,hb,_⟩ := mem_offDiag.mp h₁
    obtain ⟨hc,hd,_⟩ := mem_offDiag.mp h₂
    apply mem_filter.mpr
    dsimp only [gap] at hs hlt
    simp only [mem_product]
    refine ⟨⟨hc,hb,hd,ha⟩,?_⟩
    rw [← hs, Nat.mul_sub, Int.natCast_sub (Nat.mul_le_mul_left M hlt.le)]
    omega
  · intro z hz w hw he
    have hz' := mem_product.mp (mem_filter.mp (mem_filter.mp hz).1).1
    have hw' := mem_product.mp (mem_filter.mp (mem_filter.mp hw).1).1
    simp only [Prod.mk.injEq] at he
    exact Prod.ext (hinj hz'.1 hw'.1 (Prod.ext he.2.2.2 he.2.1))
      (hinj hz'.2 hw'.2 (Prod.ext he.1 he.2.2.1))

/-- A cap of C off the differences, with an extra E on the differences.
The extra term involves only the exceptional indices. -/
theorem window_two_caps (h : Sidon B) (hB : ∀ a ∈ B, a ≤ N) (hM : 0 < M) {C E : ℕ}
    (cap : ∀ s ∈ Ico 1 D, Q B (↑(M * s)) ≤ C + E)
    (off : ∀ s ∈ Ico 1 D, ↑(M * s) ∉ shifts B → Q B (↑(M * s)) ≤ C) :
    ((pairs B M).card * D) ^ 2 ≤ (2 * (N / M) + D) *
      ((pairs B M).card * D + D * (D - 1) * C + 2 * (exceptional B M D).card * (D * E)) := by
  refine (signed_window h hB hM D).trans (Nat.mul_le_mul_left _ ?_)
  rw [add_assoc, ← weights, mul_assoc 2 _ C, mul_assoc 2 _ (D * E), ← mul_add]
  apply Nat.add_le_add_left
  apply Nat.mul_le_mul_left
  have he : (∑ _s ∈ exceptional B M D, D * E) = (exceptional B M D).card * (D * E) :=
    sum_const_nat (fun _ _ => rfl)
  rw [sum_mul, ← he, exceptional, sum_filter, ← sum_add_distrib]
  apply sum_le_sum
  intro s hs
  split
  · refine (Nat.mul_le_mul_left (D - s) (cap s hs)).trans ?_
    rw [mul_add]
    exact Nat.add_le_add_left (Nat.mul_le_mul_right E (Nat.sub_le D s)) _
  · rename_i hnot
    rw [add_zero]
    exact Nat.mul_le_mul_left _ (off s hs hnot)

/-- Each individual residue class contributes its off-diagonal pairs. -/
theorem class_lower (B : Finset ℕ) (M r : ℕ) :
    let m := (B.filter fun x => x % M = r).card
    m * (m - 1) ≤ (pairs B M).card := by
  dsimp only
  rw [Nat.mul_sub, Nat.mul_one, ← offDiag_card]
  apply card_le_card
  intro p hp
  obtain ⟨hx,hy,hn⟩ := mem_offDiag.mp hp
  obtain ⟨ha,he⟩ := mem_filter.mp hx
  obtain ⟨hb,hf⟩ := mem_filter.mp hy
  exact mem_filter.mpr ⟨mem_offDiag.mpr ⟨ha,hb,hn⟩, hf.trans he.symm⟩

private theorem solve_quadratic {P W C : ℕ} (hD : 0 < D)
    (cap : (P * D) ^ 2 ≤ W * (P * D + D * (D - 1) * C)) :
    P ≤ (W + D - 1) / D + Nat.sqrt (W * C) := by
  let K := (W + D - 1) / D
  have hk : W ≤ D * K := by
    have h₁ := Nat.div_add_mod (W + D - 1) D
    have h₂ := Nat.mod_lt (W + D - 1) hD
    unfold K
    omega
  have bound : P ^ 2 ≤ K * P + W * C := by
    refine Nat.le_of_mul_le_mul_right ?_ (Nat.mul_pos hD hD)
    calc
      _ = (P * D) ^ 2 := by ring
      _ ≤ W * (P * D + D * (D - 1) * C) := cap
      _ ≤ D * K * (P * D) + W * (D * D * C) := by
        rw [mul_add]
        exact Nat.add_le_add (Nat.mul_le_mul_right _ hk) (Nat.mul_le_mul_left _
          (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (Nat.sub_le _ _))))
      _ = _ := by ring
  rcases le_total P K with small|large
  · exact small.trans (Nat.le_add_right _ _)
  obtain ⟨z,hz⟩ := Nat.exists_eq_add_of_le large
  change P ≤ K + _
  rw [hz] at bound ⊢
  apply Nat.add_le_add_left
  exact Nat.le_sqrt'.mpr (by nlinarith [Nat.zero_le (z * K)])

/-- Explicit ceiling and integer square root. Keeping the linear term gives
a rate even if the modulus grows almost as fast as the shift cutoff. -/
theorem pairs_bound (h : Sidon B) (hB : ∀ a ∈ B, a ≤ N) (hM : 0 < M) (hD : 0 < D)
    {C : ℕ} (cap : ∀ s ∈ Ico 1 D, Q B (↑(M * s)) ≤ C) :
    let W := 2 * (N / M) + D
    (pairs B M).card ≤ (W + D - 1) / D + Nat.sqrt (W * C) :=
  solve_quadratic hD (window_cap h hB hM cap)

/-- Control at p = 31. Even the weaker cap 128 fails on a short multiple
for every Sidon set retaining 31 letters in one class modulo 15. -/
theorem obstruction_31 (h : Sidon B) (hB : ∀ a ∈ B, a ≤ 31 ^ 3) {r : ℕ}
    (hr : 31 ≤ (B.filter fun x => x % 15 = r).card) :
    ∃ s ∈ Ico 1 (9 : ℕ), 128 < Q B (↑(15 * s : ℕ)) := by
  by_contra! hn
  have hc := window_cap h hB (by decide : 0 < 15) hn
  have hp : 930 ≤ (pairs B 15).card :=
    (Nat.mul_le_mul hr (Nat.sub_le_sub_right hr 1)).trans (class_lower B 15 r)
  norm_num at hc
  nlinarith

end SidonResidue

#print axioms SidonResidue.pairs_count
#print axioms SidonResidue.signed_window
#print axioms SidonResidue.window_cap
#print axioms SidonResidue.exceptional_bound
#print axioms SidonResidue.window_two_caps
#print axioms SidonResidue.class_lower
#print axioms SidonResidue.pairs_bound
#print axioms SidonResidue.obstruction_31
