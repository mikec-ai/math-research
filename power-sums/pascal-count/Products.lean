import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! Finite-product estimate for the normalized collision polynomial. -/
namespace PascalCount
open Finset

def linear (s : Finset ℕ) (x a : ℕ → ℝ) :=
  ∑ i ∈ s, (x i - a i) * ∏ j ∈ s.erase i, a j

lemma linear_insert {k : ℕ} {s : Finset ℕ} (hk : k ∉ s) (x a : ℕ → ℝ) :
    linear (insert k s) x a =
      (x k - a k)*(∏ i ∈ s, a i) + a k * linear s x a := by
  rw [linear, sum_insert hk, erase_insert hk, linear, mul_sum]
  congr 1
  apply sum_congr rfl
  intro i hi
  have hki : k ≠ i := fun h => hk (h ▸ hi)
  rw [erase_insert_of_ne hki, prod_insert (by simp [hk])]
  ring

/-- Explicit first and second order bounds with no differentiability hypotheses.
All factors at both endpoints have modulus at most one. -/
theorem product_bounds_sharp (s : Finset ℕ) (x a : ℕ → ℝ) {R : ℝ} (hR : 0 ≤ R)
    (h : ∀ i ∈ s, |x i| ≤ 1 ∧ |a i| ≤ 1 ∧ |x i-a i| ≤ R) :
    |(∏ i ∈ s, a i)| ≤ 1 ∧
    |(∏ i ∈ s, x i) - ∏ i ∈ s, a i| ≤ s.card*R ∧
    |(∏ i ∈ s, x i) - (∏ i ∈ s, a i) - linear s x a| ≤ (s.card*R)^2 / 2 := by
  induction s using Finset.induction_on with
  | empty => simp [linear]
  | @insert i s hi ih =>
    obtain ⟨hx,ha,hr⟩ := h i (mem_insert_self _ _)
    obtain ⟨h₀,h₁,h₂⟩ := ih fun j hj => h _ (mem_insert_of_mem hj)
    rw [prod_insert hi, prod_insert hi, linear_insert hi, card_insert_of_not_mem hi, Nat.cast_add,
      Nat.cast_one]
    let X := ∏ j ∈ s, x j
    let A := ∏ j ∈ s, a j
    refine ⟨?_,?_,?_⟩
    · rw [abs_mul]
      exact (mul_le_mul ha h₀ (abs_nonneg _) zero_le_one).trans_eq (one_mul 1)
    · rw [show x i * X - a i * A = x i*(X-A) + (x i-a i)*A by ring]
      refine le_trans (abs_add_le _ _) ?_
      rw [abs_mul, abs_mul]
      refine (add_le_add (mul_le_mul hx h₁ (abs_nonneg _) zero_le_one)
        (mul_le_mul hr h₀ (abs_nonneg _) hR)).trans_eq ?_
      ring
    · rw [show x i * X - a i * A - ((x i - a i)*A + a i*linear s x a) =
        a i*(X-A-linear s x a) + (x i-a i)*(X-A) by ring]
      refine le_trans (abs_add_le _ _) ?_
      rw [abs_mul, abs_mul]
      refine (add_le_add (mul_le_mul ha h₂ (abs_nonneg _) zero_le_one)
        (mul_le_mul hr h₁ (abs_nonneg _) hR)).trans ?_
      nlinarith [sq_nonneg R]

theorem product_bounds (s : Finset ℕ) (x a : ℕ → ℝ) {R : ℝ} (hR : 0 ≤ R)
    (h : ∀ i ∈ s, |x i| ≤ 1 ∧ |a i| ≤ 1 ∧ |x i-a i| ≤ R) :
    |(∏ i ∈ s, a i)| ≤ 1 ∧
    |(∏ i ∈ s, x i) - ∏ i ∈ s, a i| ≤ s.card*R ∧
    |(∏ i ∈ s, x i) - (∏ i ∈ s, a i) - linear s x a| ≤ (s.card*R)^2 := by
  obtain ⟨hu,hl,hr⟩ := product_bounds_sharp s x a hR h
  exact ⟨hu, hl, hr.trans (by linarith [sq_nonneg ((s.card:ℝ)*R)])⟩

#print axioms product_bounds_sharp
#print axioms product_bounds
end PascalCount
