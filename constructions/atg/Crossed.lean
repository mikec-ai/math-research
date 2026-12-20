import Detector
import PowerSlice
import Mathlib.Algebra.Group.Fin.Basic
import Mathlib.Tactic.Abel

/-! A cyclic sum gives repeated columns when a crossing acts as a swap
on two basis vectors with one common second letter. -/

namespace Detector
open Matrix
set_option autoImplicit false

variable {I J : Type} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
  [AddCommGroup J]

/-- Vary one of two crossed letters in a single replica.
Moving that replica just permutes the terms of the cyclic sum. -/
theorem common_column (K : Matrix (I × I) (I × I) ℚ)
    (z p q : I) (hpq : p ≠ q)
    (u : I → ℚ) (f : I → I → ℚ)
    (hs : ∀ x, x = p ∨ x = q → ∀ a b,
      K (a,b) (x,z) = u a * f x b)
    (t : J) (ht : t ≠ 0) :
    (detector (fun g : J => Equiv.addRight g) K).det = 0 := by
  let v : J → I := fun j => if j = 0 then p else q
  let v' : J → I := fun j => v (j + t)
  let w : J → I := fun _ => z
  have hdiff : (v,w) ≠ (v',w) := by
    intro e
    have h := congrFun (congrArg Prod.fst e) 0
    simp [v, v', ht, hpq] at h
  have hv (j : J) : v j = p ∨ v j = q := by
    simp only [v]
    split <;> simp
  apply det_zero_of_column_eq hdiff
  rintro ⟨a,b⟩
  rw [detector_apply, detector_apply]
  apply Fintype.sum_equiv (Equiv.addRight t)
  intro g
  have h1 (j : J) : K (a j,b (Equiv.addRight g j)) (v j,w (Equiv.addRight g j)) =
      u (a j) * f (v j) (b (j+g)) := hs _ (hv j) _ _
  have h2 (j : J) : K (a j,b (Equiv.addRight (Equiv.addRight t g) j))
      (v' j,w (Equiv.addRight (Equiv.addRight t g) j)) =
      u (a j) * f (v (j+t)) (b (j+(g+t))) := hs _ (hv (j+t)) _ _
  simp only [h1, h2, Finset.prod_mul_distrib]
  congr 1
  apply Fintype.prod_equiv (Equiv.subRight t)
  intro j
  change f (v j) (b (j+g)) = f (v (j-t+t)) (b (j-t+(g+t)))
  rw [sub_add_cancel, show j-t+(g+t) = j+g by abel]

theorem crossed (K : Matrix (I × I) (I × I) ℚ)
    (z p q : I) (hpq : p ≠ q)
    (hs : ∀ x, x = p ∨ x = q → ∀ a b,
      K (a,b) (x,z) = if a = z ∧ b = x then 1 else 0)
    (t : J) (ht : t ≠ 0) :
    (detector (fun g : J => Equiv.addRight g) K).det = 0 := by
  refine common_column K z p q hpq (fun a => if a = z then 1 else 0)
    (fun x b => if b = x then 1 else 0) ?_ t ht
  intro x hx a b
  rw [hs _ hx]
  by_cases h : a = z <;> simp [h]

open PowerSlice
def pairing (n m : ℕ) : Matrix (Word n m × Word n m) (Word n m × Word n m) ℚ :=
  of fun a b => power a.1 b.1 a.2 b.2

theorem powers {n m : ℕ} (hn : 1 ≤ n) (hm : 3 ≤ m)
    (t : J) (ht : t ≠ 0) :
    (detector (fun g : J => Equiv.addRight g) (pairing n m)).det = 0 := by
  let z : Word n m := fun _ => ⟨2, by omega⟩
  let p : Word n m := fun _ => ⟨0, by omega⟩
  let q : Word n m := fun _ => ⟨1, by omega⟩
  have hpq : p ≠ q := fun e => absurd (congrArg Fin.val (congrFun e ⟨0, hn⟩)) (by change (0 : ℕ) ≠ 1; decide)
  refine crossed _ z p q hpq ?_ t ht
  intro x hx a b
  have hnz (i : Fin n) : x i ≠ z i := by
    rcases hx with rfl | rfl <;> intro h <;> have := congrArg Fin.val h <;> simp [p,q,z] at this
  simp only [pairing, of_apply, power, W, hnz, and_false, if_false, zero_add,
    Fintype.prod_ite_zero, Finset.prod_const_one, forall_and, ← funext_iff, eq_comm (a := x)]

#print axioms common_column
#print axioms crossed
#print axioms powers

end Detector
