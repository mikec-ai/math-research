import Residues

/-! The exact row predicate in statements/oeis-a394957.lean, split into
the known direction and the possible counterexamples to the converse. -/
namespace PascalCount
open Finset
open scoped Classical
noncomputable section

/-- The filtered product and image agree by definition with the indexed statement. -/
theorem sumset_eq (n : ℕ) : sumset n =
    (((range (n / 2 + 1)) ×ˢ (range (n / 2 + 1))).filter fun ij => ij.1 ≤ ij.2).image
      (fun ij => n.choose ij.1 + n.choose ij.2) := rfl

def listed (n : ℕ) : Prop :=
  n = 6 ∨ n = 7 ∨ n = 19 ∨ n = 52 ∨
    ∃ d : ℕ, 4 ≤ d ∧ (n + 4 = d ^ 2 ∨ n + 3 = d ^ 2 ∨ n + 2 = d ^ 2)

private lemma sporadic {n : ℕ} (h : n = 6 ∨ n = 7 ∨ n = 19 ∨ n = 52) : defective n := by
  rcases h with rfl|rfl|rfl|rfl
  · apply hit_defective (d:=3) (b:=2) (c:=1) (j:=3) (by decide) (by decide) (by decide)
    exact ⟨by decide,by decide,by decide⟩
  · apply hit_defective (d:=2) (b:=1) (c:=1) (j:=3) (by decide) (by decide) (by decide)
    exact ⟨by decide,by decide,by decide⟩
  · apply hit_defective (d:=3) (b:=1) (c:=1) (j:=7) (by decide) (by decide) (by decide)
    refine ⟨by decide,by decide,?_⟩
    dsimp only
    rw [Nat.choose_eq_factorial_div_factorial (by decide),
      Nat.choose_eq_factorial_div_factorial (by decide),
      Nat.choose_eq_factorial_div_factorial (by decide)]
    decide
  · apply hit_defective (d:=5) (b:=2) (c:=1) (j:=21) (by decide) (by decide) (by decide)
    refine ⟨by decide,by decide,?_⟩
    dsimp only
    rw [Nat.choose_eq_factorial_div_factorial (by decide),
      Nat.choose_eq_factorial_div_factorial (by decide),
      Nat.choose_eq_factorial_div_factorial (by decide),
      Nat.choose_eq_factorial_div_factorial (by decide)]
    decide

theorem listed_defective {n : ℕ} (hn : listed n) :
    (sumset n).card < (n / 2 + 2).choose 2 := by
  by_cases h : n = 6 ∨ n = 7 ∨ n = 19 ∨ n = 52
  · exact sporadic h
  obtain ⟨k,hk,he⟩ : ∃ d : ℕ, 4 ≤ d ∧ (n+4=d^2 ∨ n+3=d^2 ∨ n+2=d^2) := by
    rcases hn with hh|hh|hh|hh|hh
    · exact (h (.inl hh)).elim
    · exact (h (.inr (.inl hh))).elim
    · exact (h (.inr (.inr (.inl hh)))).elim
    · exact (h (.inr (.inr (.inr hh)))).elim
    · exact hh
  have hf := square_family (d:=k^2-n) hk (by omega) (by omega)
  rwa [show k^2-(k^2-n)=n by omega] at hf

def counterexamples (N : ℕ) :=
  (range (N+1)).filter fun n => ¬ ((sumset n).card < (n/2+2).choose 2 ↔ listed n)

theorem few_counterexamples (hp : PrimeRectangles) (k : ℕ) (hk : 0 < k) :
    ∃ N₀ : ℕ, ∀ N ≥ N₀, (counterexamples N).card^k ≤ N := by
  obtain ⟨N₀,h⟩ := eventual_span (prime_windows hp) k hk
  refine ⟨N₀,fun N hN => ?_⟩
  obtain ⟨D,hd,hspan,hlim⟩ := h N hN
  have hc : (counterexamples N).card ≤ limit N D := by
    apply count_rows hd hspan
    intro n hn
    obtain ⟨h₁,h₂⟩ := mem_filter.mp hn
    have hout : ¬ listed n := fun hl => h₂ ⟨fun _ => hl,listed_defective⟩
    refine ⟨Nat.le_of_lt_succ (mem_range.mp h₁),?_,?_⟩
    · rintro (hh|hh|hh)
      · exact hout (.inl hh)
      · exact hout (.inr (.inl hh))
      · exact hout (.inr (.inr (.inr (.inr hh))))
    · by_contra he
      exact h₂ ⟨fun h => (he h).elim,listed_defective⟩
  exact (Nat.pow_le_pow_left (by omega) k).trans hlim

#print axioms listed_defective
#print axioms few_counterexamples
end
end PascalCount
