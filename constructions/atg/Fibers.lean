import Mathlib.Data.Real.Sqrt
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Card

/-!
Finite part of the two-cut comparison. No tensor, entropy or integration theorem
is assumed or checked here. The inputs are the natural degrees of active rows.
-/
namespace TwoCuts
open Finset
set_option autoImplicit false

variable {ι : Type*}

/-- Twice the cleared deficit in Cauchy-Schwarz. -/
theorem dispersion (s : Finset ι) (v : ι → ℝ) :
    ∑ i ∈ s, ∑ j ∈ s, (v i - v j)^2 =
      2 * ((s.card : ℝ) * ∑ i ∈ s, (v i)^2 - (∑ i ∈ s, v i)^2) := by
  simp_rw [sub_sq, sum_add_distrib, sum_sub_distrib, sum_const,
    nsmul_eq_mul, ← mul_sum, ← sum_mul, ← mul_sum]
  ring

noncomputable def deficit (s : Finset ι) (d : ι → ℕ) : ℝ :=
  (s.card : ℝ) * (∑ i ∈ s, (d i : ℝ)) - (∑ i ∈ s, Real.sqrt (d i))^2

theorem regular (s : Finset ι) (d : ι → ℕ) :
    deficit s d = 0 ↔ ∀ i ∈ s, ∀ j ∈ s, d i = d j := by
  have h := dispersion s (fun i => Real.sqrt (d i))
  simp only [Real.sq_sqrt (Nat.cast_nonneg _)] at h
  change _ = 2 * deficit s d at h
  have e : deficit s d = 0 ↔
      ∑ i ∈ s, ∑ j ∈ s, (Real.sqrt (d i) - Real.sqrt (d j))^2 = 0 := by
    rw [h, mul_eq_zero]
    simp
  rw [e, sum_eq_zero_iff_of_nonneg (fun i _ => sum_nonneg (fun j _ => sq_nonneg _))]
  refine forall_congr' (fun i => forall_congr' (fun _ => ?_))
  rw [sum_eq_zero_iff_of_nonneg (fun j _ => sq_nonneg _)]
  refine forall_congr' (fun j => forall_congr' (fun _ => ?_))
  rw [sq_eq_zero_iff, sub_eq_zero]
  constructor
  · intro he
    have he' := congrArg (fun r : ℝ => r^2) he
    simpa only [Real.sq_sqrt (Nat.cast_nonneg _), Nat.cast_inj] using he'
  · intro he
    rw [he]

variable {α β : Type*} [DecidableEq β]

def mult (a : Finset α) (f : α → β) (s : β) := (a.filter fun i => f i = s).card

theorem collision_test (a : Finset α) (f : α → β)
    (anchor : ∃ s ∈ a.image f, mult a f s = 1) :
    deficit (a.image f) (mult a f) = 0 ↔ Set.InjOn f ↑a := by
  rw [regular]
  rcases anchor with ⟨s, hs, one⟩
  constructor
  · intro he x hx y hy hxy
    obtain ⟨z, hz⟩ := card_eq_one.mp ((he (f x) (mem_image_of_mem f hx) s hs).trans one :
      (a.filter fun i => f i = f x).card = 1)
    have hz' (t : α) (ht : t ∈ a) (h : f t = f x) : t = z := by
      have hmem : t ∈ a.filter (fun i => f i = f x) := mem_filter.mpr ⟨ht, h⟩
      rwa [hz, mem_singleton] at hmem
    exact (hz' x hx rfl).trans (hz' y hy hxy.symm).symm
  · intro hi
    have allOne (b : β) (hb : b ∈ a.image f) : mult a f b = 1 := by
      obtain ⟨x, hx, rfl⟩ := mem_image.mp hb
      apply card_eq_one.mpr
      refine ⟨x, ?_⟩
      ext y
      rw [mem_filter, mem_singleton]
      exact ⟨fun h => hi h.1 hx h.2, fun h => by subst y; exact ⟨hx, rfl⟩⟩
    exact fun i hi' j hj => (allOne i hi').trans (allOne j hj).symm

/-- Natural coordinate sums of bits. This does not reduce modulo two. -/
def total {n : ℕ} (p : (Fin n → Fin 2) × (Fin n → Fin 2)) (i : Fin n) : ℕ :=
  (p.1 i).val + (p.2 i).val

theorem binary_test {n : ℕ} (pairs : Finset ((Fin n → Fin 2) × (Fin n → Fin 2)))
    (x : Fin n → Fin 2) (hx : (x,x) ∈ pairs) :
    deficit (pairs.image total) (mult pairs total) = 0 ↔ Set.InjOn (total (n := n)) ↑pairs := by
  apply collision_test
  refine ⟨total (x,x), mem_image_of_mem total hx, card_eq_one.mpr ⟨(x,x), ?_⟩⟩
  ext p
  rw [mem_filter, mem_singleton]
  constructor
  · intro h
    have coord (i : Fin n) := congrFun h.2 i
    simp only [total] at coord
    apply Prod.ext
    · funext i
      apply Fin.ext
      change (p.1 i).val = (x i).val
      have hh := coord i
      omega
    · funext i
      apply Fin.ext
      change (p.2 i).val = (x i).val
      have hh := coord i
      omega
  · intro h
    subst p
    exact ⟨hx, rfl⟩

#print axioms regular
#print axioms collision_test
#print axioms binary_test
end TwoCuts
