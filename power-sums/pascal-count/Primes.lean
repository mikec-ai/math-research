import Mathlib.Algebra.BigOperators.Associated
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.Ring

/-! A finite bound for the primes forced into the difference of two blocks.
A,B,C and U,V,W split the X and Y products respectively at c and b. -/
namespace PascalCount
open Finset

theorem unmatched {A B C U V W P : ℕ} {s : Finset ℕ}
    (h : U*V*W + A*B*C = A*V*W + A*B*W)
    (hpos : A < U)
    (primes : ∀ p ∈ s, Nat.Prime p ∧ P ≤ p ∧ p ∣ A*B ∧ ¬ p ∣ U*V*W) :
    P^s.card ≤ U-A := by
  have hh : (U-A)*(V*W) = A*B*(W-C) := by
    rw [Nat.sub_mul, Nat.mul_sub, ← mul_assoc, ← mul_assoc]
    omega
  have hd : ∀ p ∈ s, p ∣ U-A := by
    intro p hp
    obtain ⟨hprime,_,hx,hy⟩ := primes p hp
    have hm : p ∣ (U-A)*(V*W) := by rw [hh]; exact dvd_mul_of_dvd_left hx _
    apply (hprime.dvd_mul.mp hm).resolve_right
    intro hvw
    exact hy (by rw [mul_assoc]; exact dvd_mul_of_dvd_right hvw _)
  have hp := prod_primes_dvd (U-A) (s := s)
    (fun p hmem => (primes p hmem).1.prime) hd
  calc
    _ = ∏ _p ∈ s, P := by simp
    _ ≤ ∏ p ∈ s, p := prod_le_prod' (fun p hmem => (primes p hmem).2.1)
    _ ≤ _ := Nat.le_of_dvd (Nat.sub_pos_of_lt hpos) hp

#print axioms unmatched
end PascalCount
