import Exceptions

/-! Match the row-sum formulation on Left to Ask and Left to Solve.
The diagonal i=j is deliberately included. -/
namespace PascalCount
open Finset

def pairs (m : ℕ) := ((range (m+1)) ×ˢ range (m+1)).filter
  (fun p : ℕ × ℕ => p.1 ≤ p.2)

def value (n : ℕ) (p : ℕ × ℕ) := n.choose p.1 + n.choose p.2
def sumset (n : ℕ) := (pairs (n/2)).image (value n)

lemma pair_mem {i j m : ℕ} : (i,j) ∈ pairs m ↔ i ≤ j ∧ j ≤ m := by
  simp only [pairs,mem_filter,mem_product,mem_range]
  omega

lemma pair_count (m : ℕ) : (pairs m).card = (m+2).choose 2 := by
  have hf : (pairs m).toSet.MapsTo Prod.snd (range (m+1)) := by
    rintro ⟨i,j⟩ h
    exact mem_range.mpr (Nat.lt_succ_of_le (pair_mem.mp h).2)
  rw [card_eq_sum_card_fiberwise hf]
  calc
    _ = ∑ j ∈ range (m+1), (j+1) := by
      apply sum_congr rfl
      intro j hj
      have hj' := mem_range.mp hj
      have he : (pairs m).filter (fun p => p.2 = j) =
          (range (j+1)).image (fun i => (i,j)) := by
        ext ⟨a,b⟩
        simp only [mem_filter,pair_mem,mem_image,mem_range,Prod.mk.injEq]
        constructor
        · rintro ⟨⟨h,_⟩,rfl⟩
          exact ⟨a,by omega,rfl,rfl⟩
        · rintro ⟨i,hi,rfl,rfl⟩
          exact ⟨⟨by omega,by omega⟩,rfl⟩
      rw [he, card_image_of_injective _ (by
        intro i k h
        exact (Prod.mk.inj h).1),card_range]
    _ = _ := by
      clear hf
      induction m with
      | zero => norm_num
      | succ m ih =>
        rw [sum_range_succ,ih,Nat.choose_succ_succ' (m+2) 1,Nat.choose_one_right]
        norm_num [Nat.add_comm]
        omega

lemma strict_half (n : ℕ) {i j : ℕ} (h : i < j) (hj : j ≤ n/2) :
    n.choose i < n.choose j := by
  have step (k : ℕ) (hk : k+1 ≤ n/2) : n.choose k < n.choose (k+1) := by
    apply lt_of_mul_lt_mul_right _ (Nat.zero_le (k+1))
    rw [Nat.choose_succ_right_eq]
    exact Nat.mul_lt_mul_of_pos_left (by omega) (Nat.choose_pos (by omega))
  induction j, h using Nat.le_induction with
  | base => exact step i hj
  | succ k _ ih => exact (ih (by omega)).trans (step k hj)

lemma witness {n : ℕ} (hn : (sumset n).card < (n/2+2).choose 2) :
    ∃ d b c j, 0 < c ∧ c ≤ b ∧ b < d ∧ Collision d b c (n,j) := by
  have hi : ¬ Set.InjOn (value n) (pairs (n/2) : Set (ℕ × ℕ)) := by
    intro h
    rw [sumset,card_image_iff.mpr h,pair_count] at hn
    exact (lt_irrefl _ hn)
  unfold Set.InjOn at hi
  push_neg at hi
  obtain ⟨⟨i,j⟩,h₁,⟨r,s⟩,h₂,he,hne⟩ := hi
  obtain ⟨hij,hj⟩ := pair_mem.mp h₁
  obtain ⟨hrs,hs⟩ := pair_mem.mp h₂
  simp only [value] at he
  have order {a b c d : ℕ} (hb : b ≤ n/2)
      (hcd : c ≤ d) (hd : d ≤ n/2) (hac : a < c)
      (e : n.choose a + n.choose b = n.choose c + n.choose d) : d < b := by
    have hh := strict_half n hac (hcd.trans hd)
    by_contra! h
    rcases h.eq_or_lt with h|h
    · rw [h] at e
      omega
    · have := strict_half n h hd
      omega
  rcases lt_trichotomy i r with h|h|h
  · have hsj := order hj hrs hs h he
    refine ⟨j-i,j-r,j-s,j,by omega,by omega,by omega,by omega,by omega,?_⟩
    dsimp only
    rwa [show j-(j-i)=i by omega,show j-(j-r)=r by omega,show j-(j-s)=s by omega]
  · subst r
    rcases lt_trichotomy j s with h|h|h
    · have := strict_half n h hs
      omega
    · exact (hne (by rw [h])).elim
    · have := strict_half n h hj
      omega
  · have hjs := order hs hij hj h he.symm
    refine ⟨s-r,s-i,s-j,s,by omega,by omega,by omega,by omega,by omega,?_⟩
    dsimp only
    rw [show s-(s-r)=r by omega,show s-(s-i)=i by omega,show s-(s-j)=j by omega]
    exact he.symm

def SpanBound (N D : ℕ) : Prop :=
  ∀ n ≤ N, ¬ Standard n → ∀ d b c j, 0 < c → c ≤ b → b < d →
    Collision d b c (n,j) → d ≤ D

theorem count_rows {N D : ℕ} (hD : 0 < D) (hb : SpanBound N D)
    (rows : Finset ℕ)
    (hr : ∀ n ∈ rows, n ≤ N ∧ ¬Standard n ∧ (sumset n).card < (n/2+2).choose 2) :
    rows.card ≤ limit N D := by
  classical
  have h : ∀ n : ℕ, ∃ p : Hit, p.2.1 = n ∧ (n ∈ rows → Valid N D p.1 p.2) := by
    intro n
    by_cases hn : n ∈ rows
    · obtain ⟨hle,hout,hcount⟩ := hr n hn
      obtain ⟨d,b,c,j,hc,hcb,hbd,hcol⟩ := witness hcount
      exact ⟨((d,b,c),n,j),rfl,fun _ =>
        ⟨hc,hcb,hbd,hb n hle hout d b c j hc hcb hbd hcol,hle,hcol⟩⟩
    · exact ⟨((0,0,0),n,0),rfl,fun h' => (hn h').elim⟩
  choose f hf hv using h
  have hi : Function.Injective f := fun i j e => by rw [← hf i,← hf j,e]
  rw [← card_image_of_injective rows hi]
  apply count_nonstandard hD
  · intro p hp
    obtain ⟨i,hmem,rfl⟩ := mem_image.mp hp
    exact hv i hmem
  · intro p hp
    obtain ⟨i,hmem,rfl⟩ := mem_image.mp hp
    rw [hf]
    exact (hr i hmem).2.1

#print axioms count_rows
end PascalCount
