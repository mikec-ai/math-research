import Section
import Mathlib.Data.Nat.Factorial.BigOperators
import Mathlib.Data.Nat.Choose.Basic

/-! The actual binomial equation implies the polynomial equation used in Section. -/
namespace PascalCount
open Nat

lemma falling_nat {h x : ℕ} (hx : h ≤ x) :
    falling x h = (x.descFactorial h : ℚ) := by
  rw [falling, descFactorial_eq_prod_range, Nat.cast_prod]
  exact Finset.prod_congr rfl (fun k hk =>
    (Nat.cast_sub ((Finset.mem_range.mp hk).le.trans hx)).symm)

private lemma clear_term {j n d h : ℕ} (hd : d ≤ j) (hj : j ≤ n) (hh : h ≤ d) :
    n.choose (j-h) * (j.factorial * (n-j+d).factorial) =
    n.factorial * (j.descFactorial h * (n-j+d).descFactorial (d-h)) := by
  have h₁ := factorial_mul_descFactorial (hh.trans hd)
  have h₂ := factorial_mul_descFactorial (show d-h ≤ n-j+d by omega)
  rw [show n-j+d-(d-h) = n-(j-h) by omega] at h₂
  calc
    _ = n.choose (j-h) * (((j-h).factorial * j.descFactorial h) *
          ((n-(j-h)).factorial * (n-j+d).descFactorial (d-h))) := by rw [h₁,h₂]
    _ = (n.choose (j-h) * (j-h).factorial * (n-(j-h)).factorial) *
          (j.descFactorial h * (n-j+d).descFactorial (d-h)) := by ring
    _ = _ := by rw [choose_mul_factorial_mul_factorial (by omega)]

def Collision (d b c : ℕ) (z : ℕ × ℕ) : Prop :=
  d ≤ z.2 ∧ 2*z.2 ≤ z.1 ∧
  z.1.choose (z.2-d) + z.1.choose z.2 =
    z.1.choose (z.2-b) + z.1.choose (z.2-c)

def point (d : ℕ) (z : ℕ × ℕ) : Point :=
  ((z.2 : ℤ), ((z.1-z.2+d : ℕ) : ℤ))

theorem to_equation {n j d b c : ℕ} (hb : b < d) (hc : c < d)
    (h : Collision d b c (n,j)) :
    equation d b c (point d (n,j)).1 (point d (n,j)).2 := by
  obtain ⟨hd,hj,he⟩ := h
  dsimp only at hd hj he
  have hj' : j ≤ n := by omega
  have ht := congrArg (fun t => t * (j.factorial * (n-j+d).factorial)) he
  dsimp only at ht
  have h₀ := clear_term hd hj' (Nat.zero_le d)
  simp only [Nat.sub_zero, descFactorial_zero, one_mul] at h₀
  rw [add_mul, add_mul, clear_term hd hj' le_rfl, h₀, clear_term hd hj' hb.le,
    clear_term hd hj' hc.le, Nat.sub_self, descFactorial_zero, mul_one,
    ← mul_add, ← mul_add] at ht
  have heq := Nat.eq_of_mul_eq_mul_left (factorial_pos n) ht
  simp only [point, equation, Int.cast_natCast]
  rw [falling_nat hd, falling_nat (show d ≤ n-j+d by omega),
    falling_nat (hb.le.trans hd), falling_nat (show d-b ≤ n-j+d by omega),
    falling_nat (hc.le.trans hd), falling_nat (show d-c ≤ n-j+d by omega)]
  exact_mod_cast heq

#print axioms to_equation
end PascalCount
