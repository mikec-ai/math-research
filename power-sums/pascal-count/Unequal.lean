import Diagonal

/-! All unequal endpoint gaps, including the small-height range. -/
namespace PascalCount
open Finset

/-- A height cutoff is unnecessary. At distances beyond the polynomial
cutoff every unequal hit has the first gap larger than the second. -/
theorem count_unequal {S : Finset Hit} {N D : ℕ} (hD : 0 < D)
    (hv : ∀ p ∈ S, Valid N D p.1 p.2)
    (hne : ∀ p ∈ S, p.1.2.1 + p.1.2.2 ≠ p.1.1) :
    S.card ≤ (D+1)^3 * ((40000*D^14+1)*D +
      (Nat.log 2 N + 1) * (40001*D^13)) := by
  let M := 40000*D^14
  let small := S.filter (fun p => distance p ≤ M)
  let large := S.filter (fun p => M < distance p)
  have split : S = small ∪ large := by
    ext p
    simp only [small,large,mem_union,mem_filter]
    exact ⟨fun hp => (le_or_gt (distance p) M).imp (And.intro hp) (And.intro hp),
      fun h => h.elim And.left And.left⟩
  have hs := count_diagonals (S := small) (M := M)
    (fun p h => hv p (mem_filter.mp h).1) (fun p h => (mem_filter.mp h).2)
  have hl : ∀ p ∈ large, Valid N D p.1 p.2 :=
    fun p h => hv p (mem_filter.mp h).1
  have ha : ∀ p ∈ large, p.1.2.1 + p.1.2.2 < p.1.1 := by
    intro p hp
    rcases lt_or_gt_of_ne (hne p (mem_filter.mp hp).1) with h|h
    · exact h
    obtain ⟨_,hcb,hb,hd,_,he⟩ := hl p hp
    have hu : distance p ≤ 4*p.1.1^2 :=
      near_diagonal hcb hb h (n := p.2.1) (j := p.2.2) he
    have hs' : 4*p.1.1^2 ≤ M := Nat.mul_le_mul (by decide : 4 ≤ 40000)
      ((Nat.pow_le_pow_left hd 2).trans (Nat.pow_le_pow_right hD (by decide)))
    exact (not_le_of_gt (mem_filter.mp hp).2 (hu.trans hs')).elim
  have hy : ∀ p ∈ large, 40000*p.1.1^14 < height p.1 p.2 := by
    intro p hp
    have hm : 40000*p.1.1^14 ≤ M :=
      Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (hl p hp).2.2.2.1 _)
    have hh : distance p ≤ height p.1 p.2 := Nat.sub_le _ _
    exact (hm.trans_lt (mem_filter.mp hp).2).trans_le hh
  rw [split, Nat.mul_add ((D+1)^3), ← mul_assoc ((D+1)^3), ← mul_assoc ((D+1)^3) (Nat.log 2 N + 1)]
  exact (card_union_le _ _).trans (Nat.add_le_add hs (count_large hD hl ha hy))

#print axioms count_unequal
end PascalCount
