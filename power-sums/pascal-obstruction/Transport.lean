import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Data.Real.Archimedean
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith

/-!
The algebraic and rounding steps of the transport reduction. The user supplies
a feasible real plan and real potentials tight on its support (ordinary LP
duality). No assumption of independence or integrality of the masses is used.
Apply the divisibility statement in ℚ[X,Y]/(F), before integral descent.
-/
namespace PascalTransport
open Finset

variable {ι κ R : Type*} [Fintype ι] [Fintype κ] [CommRing R]

/-- A denominator avoiding the row clears the claimed powers simultaneously.
In particular a collision of several column divisors must be paid for jointly. -/
def RowData (A : ι → R) (B : κ → R) (P : R) (c : ι → κ → ℕ) : Prop :=
  ∀ i, ∃ E, IsCoprime (A i) E ∧ (∏ j, B j ^ c i j) ∣ E * P

theorem divide {A : ι → R} {B : κ → R} {P : R} {c : ι → κ → ℕ}
    (ha : Pairwise (fun i i' => IsCoprime (A i) (A i')))
    (hab : ∏ i, A i = ∏ j, B j)
    (hp : RowData A B P c)
    {u : ι → ℕ} {k : κ → ℕ} (hu : ∀ i j, u i ≤ k j + c i j) :
    (∏ i, A i ^ u i) ∣ P * ∏ j, B j ^ k j := by
  apply Fintype.prod_dvd_of_coprime (fun _ _ h => (ha h).pow)
  intro i
  obtain ⟨E, he, hE⟩ := hp i
  apply he.pow_left.dvd_of_dvd_mul_left
  have h₁ : A i ^ u i ∣ ∏ j, B j ^ u i := by
    rw [prod_pow, ← hab]
    exact pow_dvd_pow_of_dvd (dvd_prod_of_mem A (mem_univ i)) _
  apply h₁.trans
  have h₂ := prod_dvd_prod_of_dvd (s := univ) (fun j => B j ^ u i)
    (fun j => B j ^ (c i j + k j)) (fun j _ => pow_dvd_pow _ (by rw [add_comm]; exact hu i j))
  apply h₂.trans
  simp only [pow_add, prod_mul_distrib, ← mul_assoc]
  exact mul_dvd_mul_right hE _

/-- Real capacities. 'tight' need only be checked on occupied edges. -/
structure Plan (rows : ι → ℝ) (cols : κ → ℝ) (c : ι → κ → ℕ) where
  w : ι → κ → ℝ
  r : ι → ℝ
  s : κ → ℝ
  sn : ∀ j, 0 ≤ s j
  wn : ∀ i j, 0 ≤ w i j
  row : ∀ i, ∑ j, w i j = rows i
  col : ∀ j, ∑ i, w i j = cols j
  bound : ∀ i j, r i ≤ s j + c i j
  tight : ∀ i j, w i j ≠ 0 → r i = s j + c i j

variable {rows : ι → ℝ} {cols : κ → ℝ} {c : ι → κ → ℕ}

def cost (c : ι → κ → ℕ) (w : ι → κ → ℝ) : ℝ :=
  ∑ i, ∑ j, w i j * c i j

private theorem margin (w : ι → κ → ℝ) (hr : ∀ i, ∑ j, w i j = rows i)
    (hc : ∀ j, ∑ i, w i j = cols j) (u : ι → ℕ) (k : κ → ℕ) :
    ∑ i, ∑ j, w i j * ((u i : ℝ) - k j) =
      (∑ i, rows i * u i) - ∑ j, cols j * k j := by
  simp only [mul_sub, sum_sub_distrib]
  congr 1
  · simp_rw [← sum_mul, hr]
  · rw [sum_comm]
    simp_rw [← sum_mul, hc]

/-- A real complementary pair gives a polynomial divisor and a sharp bound
on exactly the same objective, with integer powers throughout. -/
theorem eliminate {A : ι → R} {B : κ → R} {P : R}
    (ha : Pairwise (fun i i' => IsCoprime (A i) (A i')))
    (hab : ∏ i, A i = ∏ j, B j) (hp : RowData A B P c)
    (p : Plan rows cols c) :
    ∃ (u : ι → ℕ) (k : κ → ℕ) (Q : R),
      P * (∏ j, B j ^ k j) = (∏ i, A i ^ u i) * Q ∧
      cost c p.w = (∑ i, rows i * u i) - (∑ j, cols j * k j) ∧
      ∀ w : ι → κ → ℝ, (∀ i j, 0 ≤ w i j) →
        (∀ i, ∑ j, w i j = rows i) → (∀ j, ∑ i, w i j = cols j) →
        cost c p.w ≤ cost c w := by
  let u := fun i => ⌊p.r i⌋₊
  let k := fun j => ⌊p.s j⌋₊
  have hu (i : ι) (j : κ) : u i ≤ k j + c i j := by
    simpa only [Nat.floor_add_natCast (p.sn j)] using Nat.floor_mono (p.bound i j)
  obtain ⟨Q, hQ⟩ := divide ha hab hp hu
  have he : cost c p.w = (∑ i, rows i * u i) - ∑ j, cols j * k j := by
    rw [← margin p.w p.row p.col]
    apply sum_congr rfl
    intro i _
    apply sum_congr rfl
    intro j _
    by_cases h : p.w i j = 0
    · simp [h]
    have h' : u i = k j + c i j := by
      unfold u k
      rw [p.tight i j h, Nat.floor_add_natCast (p.sn j)]
    rw [h', Nat.cast_add, add_sub_cancel_left]
  refine ⟨u, k, Q, hQ, he, ?_⟩
  intro w hn hr hc
  rw [he, ← margin w hr hc]
  apply sum_le_sum
  intro i _
  apply sum_le_sum
  intro j _
  apply mul_le_mul_of_nonneg_left _ (hn i j)
  have h : (u i : ℝ) ≤ (k j : ℝ) + (c i j : ℝ) := by exact_mod_cast hu i j
  linarith

#print axioms divide
#print axioms eliminate
end PascalTransport
