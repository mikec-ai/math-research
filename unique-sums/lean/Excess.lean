import Energy
import Target241

/-! Exact equivalence for the pinned statement. H1 remains an explicit upstream
hypothesis. On the right side, the sets being tested have only geometric and
size constraints. Triple uniqueness and the signed cap are both absent. -/

namespace OMA.R_Erdos241_erdos_241_R3_H4_R1

open Filter Finset SidonEnergy
open scoped Asymptotics

def CompulsoryExcess : Prop :=
  H1 →
  ∃ ε : ℕ → ℝ, ε =o[Filter.atTop] (fun _ ↦ (1 : ℝ)) ∧ (∀ p, 0 ≤ ε p) ∧
    ∀ᶠ p : ℕ in Filter.atTop, p.Prime →
      ∀ B : Finset ℕ, 0 ∈ B → B ⊆ Finset.Icc 0 (p ^ 3) →
        (∃ d ∈ B, p ^ 3 / 24 < d) →
        2 * (∑ x ∈ B, x) ≤ B.card * p ^ 3 →
        (1 + ε p) * (p : ℝ) < (B.card : ℝ) →
        (4 * B.card - 4) * (shifts B).card < ∑ t ∈ shifts B, Q B t

theorem h2_iff_compulsoryExcess : H2 ↔ CompulsoryExcess := by
  constructor
  · intro h h₁
    obtain ⟨ε, hs, hn, hlarge⟩ := h h₁
    refine ⟨ε, hs, hn, hlarge.mono ?_⟩
    intro p hp hprime B hz hi hw hsum hbig
    by_contra! hle
    have hu := (difference_test_iff B).mp hle
    have cap := (triple_cap_iff (sidon_of_unique hu)).mpr hu
    exact (not_lt_of_ge (hp hprime B hz hi hw hsum hu cap)) hbig
  · intro h h₁
    obtain ⟨ε, hs, hn, hlarge⟩ := h h₁
    refine ⟨ε, hs, hn, hlarge.mono ?_⟩
    intro p hp hprime B hz hi hw hsum hu _
    apply le_of_not_gt
    intro hbig
    exact (not_lt_of_ge ((difference_test_iff B).mpr hu)) (hp hprime B hz hi hw hsum hbig)

#print axioms h2_iff_compulsoryExcess

end OMA.R_Erdos241_erdos_241_R3_H4_R1
