import Mathlib.Tactic.IntervalCases
import CountBalanced
import Unequal

/-! A bound over all shapes and heights. The span cutoff D is arbitrary. -/
namespace PascalCount
open Finset

def Standard (n : ℕ) : Prop :=
  n = 6 ∨ n = 7 ∨ ∃ k : ℕ, 4 ≤ k ∧
    (n+4 = k^2 ∨ n+3 = k^2 ∨ n+2 = k^2)

def limit (N D : ℕ) : ℕ :=
  (D+1)^3 * ((40000*D^14+1)*D + (Nat.log 2 N+1)*(40001*D^13))
  + (D+1)^3 * (512*D^8+1) * (D*2)

private lemma square_eq {x y : ℕ} {b c : ℕ} (hx : b+c ≤ x) (hy : x ≤ y)
    (hc : 0 < c) (hcb : c ≤ b) (hb : b ≤ 2)
    (he : equation (b+c) b c x y) : (y-x)^2 = x+y := by
  have hm : (4:ℚ) ≤ (x:ℚ)+y := by exact_mod_cast (show 4 ≤ x+y by omega)
  have h₂ : (x:ℚ)+y-2 ≠ 0 := by linarith
  have h₃ : (x:ℚ)+y-3 ≠ 0 := by linarith
  have hr : ((y:ℚ)-x)^2-((x:ℚ)+y)=0 := by
    rcases (show (b=1 ∧ c=1) ∨ (b=2 ∧ c=1) ∨ (b=2 ∧ c=2) by omega)
      with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · norm_num [equation,falling,prod_range_succ] at he
      linear_combination he
    · apply (mul_eq_zero.mp (show ((x:ℚ)+y-2)*(((y:ℚ)-x)^2-((x:ℚ)+y))=0 from ?_)).resolve_left h₂
      norm_num [equation,falling,prod_range_succ] at he
      linear_combination he
    · apply (mul_eq_zero.mp (show ((x:ℚ)+y-3)*((x:ℚ)+y-2)*(((y:ℚ)-x)^2-((x:ℚ)+y))=0 from ?_)).resolve_left
        (mul_ne_zero h₃ h₂)
      norm_num [equation,falling,prod_range_succ] at he
      linear_combination he
  have he' := sub_eq_zero.mp hr
  rw [← Nat.cast_sub hy] at he'
  exact_mod_cast he'

theorem standard_shape {d b c n j : ℕ} (hbc : b+c=d) (hc : 0 < c) (hcb : c ≤ b)
    (hb : b ≤ 2) (h : Collision d b c (n,j)) : Standard n := by
  subst d
  have he := to_equation (show b < b+c by omega) (show c < b+c by omega) h
  simp only [point,Int.cast_natCast] at he
  obtain ⟨hj,hn,_⟩ := h
  dsimp only at hj hn
  have hs := square_eq hj (y:=n-j+(b+c)) (by omega) hc hcb hb he
  let k := n-j+(b+c)-j
  have hk : k^2 = n + (b+c) := hs.trans (by omega)
  by_cases h₄ : 4 ≤ k
  · exact Or.inr (Or.inr ⟨k,h₄,by omega⟩)
  · have h₃ : k ≤ 3 := by omega
    unfold Standard
    interval_cases k <;> norm_num at hk <;> omega

/-- In particular this counts the sporadic rows 19 and 52, rather than
assuming anything about which sporadic rows occur. -/
theorem count_nonstandard {S : Finset Hit} {N D : ℕ} (hD : 0 < D)
    (hv : ∀ p ∈ S, Valid N D p.1 p.2)
    (hoff : ∀ p ∈ S, ¬ Standard p.2.1) :
    S.card ≤ limit N D := by
  let U := S.filter (fun p => p.1.2.1+p.1.2.2 ≠ p.1.1)
  let B := S.filter (fun p => p.1.2.1+p.1.2.2 = p.1.1)
  have split : S = U ∪ B := by
    ext p
    simp only [U,B,mem_union,mem_filter]
    exact ⟨fun hp => (ne_or_eq _ _).imp (And.intro hp) (And.intro hp),
      fun h => h.elim And.left And.left⟩
  have hu := count_unequal (S:=U) hD (fun p hp => hv p (mem_filter.mp hp).1)
    (fun _ hp => (mem_filter.mp hp).2)
  have hb : ∀ p ∈ B, p.1.2.1+p.1.2.2 = p.1.1 ∧ 3 ≤ p.1.2.1 := by
    intro p hp
    obtain ⟨hs,he⟩ := mem_filter.mp hp
    refine ⟨he,?_⟩
    obtain ⟨hc,hcb,_,_,_,h⟩ := hv p hs
    by_contra hl
    exact hoff p hs (standard_shape he hc hcb (by omega) (n:=p.2.1) (j:=p.2.2) h)
  rw [split]
  exact (card_union_le _ _).trans (Nat.add_le_add hu (count_balanced
    (fun p hp => hv p (mem_filter.mp hp).1) hb))

#print axioms count_nonstandard
end PascalCount
