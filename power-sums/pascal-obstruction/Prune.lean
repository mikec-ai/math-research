import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Real.Archimedean
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Linarith

/-! A finite version of the weighted graph argument in distribution.md. -/
namespace PascalTransport
open Finset

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

/-- A large rectangle of weight with both marginal bounds one has large
subsets on both sides with every incident weight at least one tenth.
Here Δ is the total loss, including all deletions before pruning. -/
theorem prune (w : ι → κ → ℝ) (hn : ∀ i j, 0 ≤ w i j)
    (hr : ∀ i, ∑ j, w i j ≤ 1) (hc : ∀ j, ∑ i, w i j ≤ 1)
    (d m Δ : ℝ) (hm : d ≤ 3*m)
    (hsize : (Fintype.card ι : ℝ) + Fintype.card κ ≤ d+m)
    (hweight : m-Δ ≤ ∑ i, ∑ j, w i j) :
    ∃ (s : Finset ι) (t : Finset κ),
      d - 5*Δ ≤ 4*(s.card : ℝ) ∧ d - 5*Δ ≤ 4*(t.card : ℝ) ∧
      (∀ i ∈ s, 1/10 ≤ ∑ j ∈ t, w i j) ∧
      (∀ j ∈ t, 1/10 ≤ ∑ i ∈ s, w i j) := by
  classical
  let f : Finset ι × Finset κ → ℝ := fun z =>
    10*(∑ i ∈ z.1, ∑ j ∈ z.2, w i j) - z.1.card - z.2.card
  obtain ⟨⟨s,t⟩, -, h⟩ := univ.exists_max_image f univ_nonempty
  have hmax (u : Finset ι) (v : Finset κ) :
      10*(∑ i ∈ u, ∑ j ∈ v, w i j) - u.card - v.card ≤
      10*(∑ i ∈ s, ∑ j ∈ t, w i j) - s.card - t.card :=
    h (u,v) (mem_univ _)
  have hfull := hmax univ univ
  simp only [card_univ] at hfull
  have left : (∑ i ∈ s, ∑ j ∈ t, w i j) ≤ (s.card : ℝ) := by
    have h' := sum_le_card_nsmul s (fun i => ∑ j ∈ t, w i j) 1 (fun i _ =>
      (sum_le_sum_of_subset_of_nonneg (subset_univ t) (fun j _ _ => hn i j)).trans (hr i))
    simpa using h'
  have right : (∑ i ∈ s, ∑ j ∈ t, w i j) ≤ (t.card : ℝ) := by
    rw [sum_comm]
    have h' := sum_le_card_nsmul t (fun j => ∑ i ∈ s, w i j) 1 (fun j _ =>
      (sum_le_sum_of_subset_of_nonneg (subset_univ s) (fun i _ _ => hn i j)).trans (hc j))
    simpa using h'
  refine ⟨s,t, by linarith, by linarith, ?_, ?_⟩
  · intro i hi
    have he : ((s.erase i).card : ℝ) + 1 = s.card := by
      exact_mod_cast card_erase_add_one hi
    linarith only [he, hmax (s.erase i) t, s.add_sum_erase (fun k => ∑ j ∈ t, w k j) hi]
  · intro j hj
    have he : ((t.erase j).card : ℝ) + 1 = t.card := by
      exact_mod_cast card_erase_add_one hj
    have h' := hmax s (t.erase j)
    rw [sum_comm, sum_comm (s := s)] at h'
    linarith only [he, h', t.add_sum_erase (fun k => ∑ i ∈ s, w i k) hj]

#print axioms prune
end PascalTransport
