import Families

/-! A two-sided bound for the row count in the original formulation. -/
namespace PascalCount
open Finset
open scoped Classical
noncomputable section

def rowsThrough (N : ℕ) := (range (N+1)).filter fun n => (sumset n).card < (n/2+2).choose 2
def families (K : ℕ) := (Icc 4 K ×ˢ Icc 2 4 : Finset (ℕ × ℕ))
def row (p : ℕ × ℕ) := p.1^2-p.2

lemma family_size (K : ℕ) : ((families K).image row).card = (K+1-4)*3 := by
  have sep {i j u v : ℕ} (hi : 4 ≤ i) (hv : v ≤ 4) (hij : i < j) :
      i^2-u < j^2-v := by
    have h : i^2+4 < j^2 := by nlinarith
    omega
  have hi : Set.InjOn row (families K) := by
    rintro ⟨i,u⟩ hu ⟨j,v⟩ hv he
    simp only [families,mem_coe,mem_product,mem_Icc,row] at hu hv he
    rcases lt_trichotomy i j with h|h|h
    · exact ((sep hu.1.1 hv.2.2 h).ne he).elim
    · have h₁ : 4 ≤ i^2 := by nlinarith [hu.1.1]
      subst j
      exact Prod.ext rfl (show u=v by omega)
    · exact ((sep hv.1.1 hu.2.2 h).ne he.symm).elim
  rw [card_image_of_injOn hi, families, card_product, Nat.card_Icc, Nat.card_Icc]

theorem lower (N : ℕ) : 3*N.sqrt ≤ (rowsThrough N).card + 9 := by
  have hs : (families N.sqrt).image row ⊆ rowsThrough N := by
    intro n hn
    obtain ⟨⟨k,d⟩,h,rfl⟩ := mem_image.mp hn
    simp only [families,mem_product,mem_Icc] at h
    have hk : k^2 ≤ N := by rw [sq]; exact Nat.le_sqrt.mp h.1.2
    exact mem_filter.mpr ⟨mem_range.mpr (by unfold row; dsimp; omega),
      square_family h.1.1 h.2.1 h.2.2⟩
  have hh := card_le_card hs
  rw [family_size] at hh
  omega

private lemma cover {N n : ℕ} (hn : n ≤ N) (hs : Standard n) :
    n ∈ ({6,7} : Finset ℕ) ∪ (families (N.sqrt+1)).image row := by
  rw [mem_union]
  rcases hs with rfl|rfl|⟨k,hk,he⟩
  · exact Or.inl (by simp)
  · exact Or.inl (by simp)
  have hk' : k ≤ N.sqrt+1 := by
    have hh : k^2 ≤ N+4 := by omega
    cases k with
    | zero => omega
    | succ j =>
      have h : j*j ≤ N := by nlinarith
      have := Nat.le_sqrt.mpr h
      omega
  right
  refine mem_image.mpr ⟨(k,k^2-n),?_,?_⟩
  · simp only [families,mem_product,mem_Icc]
    omega
  · simp only [row]
    omega

theorem upper {N D : ℕ} (hD : 0 < D) (hspan : SpanBound N D) :
    (rowsThrough N).card ≤ 3*N.sqrt+2+limit N D := by
  let U := (rowsThrough N).filter fun n => ¬ Standard n
  let A := ({6,7} : Finset ℕ) ∪ (families (N.sqrt+1)).image row
  have hs : rowsThrough N ⊆ A ∪ U := by
    intro n hn
    have hle := mem_range.mp (mem_filter.mp hn).1
    rw [mem_union]
    by_cases h : Standard n
    · exact Or.inl (cover (by omega) h)
    · exact Or.inr (mem_filter.mpr ⟨hn,h⟩)
  have hu : U.card ≤ limit N D := by
    apply count_rows hD hspan
    intro n hn
    obtain ⟨hh,h⟩ := mem_filter.mp hn
    obtain ⟨h₁,h₂⟩ := mem_filter.mp hh
    exact ⟨Nat.le_of_lt_succ (mem_range.mp h₁),h,h₂⟩
  have ha : A.card ≤ 3*N.sqrt+2 := by
    apply (card_union_le _ _).trans
    rw [family_size]
    have he : ({6,7} : Finset ℕ).card = 2 := by decide
    omega
  exact (card_le_card hs).trans ((card_union_le _ _).trans (Nat.add_le_add ha hu))

/-- All other mathematical inputs are discharged. The sole additional
hypothesis for the upper error bound is the stated finite span bound. -/
theorem total {N D : ℕ} (hD : 0 < D) (hspan : SpanBound N D) :
    3*N.sqrt ≤ (rowsThrough N).card+9 ∧
    (rowsThrough N).card ≤ 3*N.sqrt+2+limit N D :=
  ⟨lower N, upper hD hspan⟩

#print axioms total
end
end PascalCount
