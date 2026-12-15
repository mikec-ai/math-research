import Mathlib.Algebra.GeomSum
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! A real zero away from both ends, with an explicit inverse estimate.
The two sums have separated exponents. Comparing them under scaling avoids
differentiating a quotient, even when the exponent ranges vary. -/
namespace PascalCount
open Finset
noncomputable section

def headSum (c : ℕ) (x : ℝ) := ∑ i ∈ range c, x^i
def tailSum (a b : ℕ) (x : ℝ) := ∑ i ∈ range a, x^(b+i)
def leading (d b c : ℕ) (x : ℝ) := x^d + 1 - x^b - x^c

lemma split_leading {d b : ℕ} (hb : b ≤ d) (c : ℕ) (x : ℝ) :
    leading d b c x = (1-x)*(headSum c x - tailSum (d-b) b x) := by
  have e : (1-x) * tailSum (d-b) b x = x^b - x^d := by
    simp only [tailSum, pow_add, ← mul_sum]
    rw [← mul_assoc, mul_comm (1-x), mul_assoc, mul_neg_geom_sum, mul_sub,
      mul_one, ← pow_add, Nat.add_sub_of_le hb]
  rw [mul_sub, e, headSum, mul_neg_geom_sum, leading]
  ring

lemma head_one {c : ℕ} (hc : 0 < c) {x : ℝ} (hx : 0 ≤ x) : 1 ≤ headSum c x := by
  have h : range 1 ⊆ range c := range_mono hc
  simpa [headSum] using sum_le_sum_of_subset_of_nonneg (f := fun i => x^i) h
    (fun i _ _ => pow_nonneg hx i)

lemma head_upper (c : ℕ) {x : ℝ} (hx : 0 ≤ x) (hu : x ≤ 1) : headSum c x ≤ c := by
  simpa [headSum] using sum_le_sum (s := range c)
    (fun (i : ℕ) _ => pow_le_one₀ hx hu (n := i))

structure Direction (d b c : ℕ) (r : ℝ) : Prop where
  pos : 0 < r
  lt : r < 1
  root : tailSum (d-b) b r = headSum c r
  left : 1 ≤ r * (d:ℝ)^2
  right : 1 ≤ (1-r) * (d:ℝ)^2

theorem direction {d b c : ℕ} (hc : 0 < c) (hcb : c ≤ b) (ha : b+c < d) :
    ∃ r, Direction d b c r := by
  let f := fun x : ℝ => tailSum (d-b) b x - headSum c x
  have hf : Continuous f := by
    exact Continuous.sub
      (continuous_finset_sum _ (fun i _ => continuous_id.pow (b+i)))
      (continuous_finset_sum _ (fun i _ => continuous_id.pow i))
  have hf₀ : f 0 < 0 := by
    have hz : tailSum (d-b) b 0 = 0 :=
      sum_eq_zero fun i _ => zero_pow (by omega : b+i ≠ 0)
    dsimp only [f]
    linarith [head_one hc (le_refl (0:ℝ))]
  have hf₁ : 0 < f 1 := by
    simp only [f, tailSum, headSum, one_pow, sum_const, card_range, nsmul_eq_mul,
      mul_one, sub_pos]
    exact_mod_cast (show c < d-b by omega)
  obtain ⟨r,⟨hr,hr'⟩,he⟩ := intermediate_value_Icc (show (0:ℝ) ≤ 1 by norm_num)
    hf.continuousOn (show (0:ℝ) ∈ Set.Icc (f 0) (f 1) from ⟨hf₀.le,hf₁.le⟩)
  have heq : tailSum (d-b) b r = headSum c r := sub_eq_zero.mp he
  have hlt : r < 1 := hr'.lt_of_ne (by intro h; rw [h] at he; linarith)
  have hd : (1:ℝ) ≤ d := by exact_mod_cast (show 1 ≤ d by omega)
  have hpos : 0 < r := hr.lt_of_ne (by intro h; rw [← h] at he; linarith)
  have had : ((d-b:ℕ):ℝ) ≤ d := by exact_mod_cast Nat.sub_le d b
  refine ⟨r,hpos,hlt,heq,?_,?_⟩
  · have h : tailSum (d-b) b r ≤ ((d-b:ℕ):ℝ)*r := by
      simpa [tailSum] using sum_le_sum (s := range (d-b)) fun i _ =>
        pow_le_pow_of_le_one hr hr' (show 1 ≤ b+i by omega)
    rw [heq] at h
    exact (head_one hc hr).trans (h.trans (by
      rw [mul_comm]
      exact mul_le_mul_of_nonneg_left (had.trans (by nlinarith)) hr))
  · have h : ((d-b:ℕ):ℝ) * (1-(d:ℝ)*(1-r)) ≤ tailSum (d-b) b r := by
      have hlow : 1-(d:ℝ)*(1-r) ≤ r^d := by
        have h := one_add_mul_le_pow (show -2 ≤ r-1 by linarith) d
        rw [show 1+(r-1)=r by ring] at h
        linarith
      simpa only [tailSum, sum_const, card_range, nsmul_eq_mul] using sum_le_sum (s := range (d-b)) fun i hi =>
        hlow.trans (pow_le_pow_of_le_one hr hr' (show b+i ≤ d by
          have := mem_range.mp hi
          omega))
    rw [heq] at h
    have hs : (c:ℝ)+1 ≤ ((d-b:ℕ):ℝ) := by exact_mod_cast (show c+1 ≤ d-b by omega)
    have hmul := mul_le_mul_of_nonneg_right had
      (mul_nonneg (Nat.cast_nonneg (α:=ℝ) d) (sub_nonneg.mpr hr'))
    linarith [head_upper c hr hr']

lemma Direction.zero {d b c : ℕ} {r : ℝ} (H : Direction d b c r) (hb : b ≤ d) :
    leading d b c r = 0 := by rw [split_leading hb, H.root, sub_self, mul_zero]

/-- A global inverse bound on the unit interval. -/
lemma Direction.separation {d b c : ℕ} {r x : ℝ} (H : Direction d b c r)
    (hc : 0 < c) (hcb : c ≤ b) (hb : b ≤ d) (hx : 0 ≤ x) (hx' : x ≤ 1) :
    (1-x)*|x-r| ≤ |leading d b c x| := by
  let t := x/r
  have ht : 0 ≤ t := div_nonneg hx H.pos.le
  have htr : t*r = x := div_mul_cancel₀ x H.pos.ne'
  have hh := head_one hc hx
  have h₁ : |x-r| ≤ |headSum c x - tailSum (d-b) b x| := by
    rcases le_total t 1 with h|h
    · have ht₁ : tailSum (d-b) b x ≤ t^c*tailSum (d-b) b r := by
        unfold tailSum
        rw [mul_sum]
        refine sum_le_sum fun i _ => ?_
        rw [← htr, mul_pow]
        exact mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one ht h (by omega))
          (pow_nonneg H.pos.le _)
      have ht₂ : t^c * headSum c r ≤ t * headSum c x := by
        unfold headSum
        rw [mul_sum, mul_sum]
        refine sum_le_sum fun i hi => ?_
        rw [← htr, mul_pow, ← mul_assoc, ← pow_succ']
        exact mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one ht h (mem_range.mp hi))
          (pow_nonneg H.pos.le _)
      rw [H.root] at ht₁
      have hr := H.lt.le.trans hh
      have he := mul_le_mul_of_nonneg_left hr (sub_nonneg.mpr h)
      rw [abs_of_nonpos (show x-r ≤ 0 by
        nlinarith [mul_nonneg (sub_nonneg.mpr h) H.pos.le])]
      exact le_trans (by linarith) (le_abs_self (headSum c x - tailSum (d-b) b x))
    · have ht₁ : t^c * tailSum (d-b) b r ≤ tailSum (d-b) b x := by
        unfold tailSum
        rw [mul_sum]
        refine sum_le_sum fun i _ => ?_
        rw [← htr, mul_pow]
        exact mul_le_mul_of_nonneg_right (pow_le_pow_right₀ h (by omega))
          (pow_nonneg H.pos.le _)
      have ht₂ : t * headSum c x ≤ t^c * headSum c r := by
        unfold headSum
        rw [mul_sum, mul_sum]
        refine sum_le_sum fun i hi => ?_
        rw [← htr, mul_pow, ← mul_assoc, ← pow_succ']
        exact mul_le_mul_of_nonneg_right (pow_le_pow_right₀ h (mem_range.mp hi))
          (pow_nonneg H.pos.le _)
      rw [H.root] at ht₁
      have hr := H.lt.le.trans hh
      have he := mul_le_mul_of_nonneg_left hr (sub_nonneg.mpr h)
      rw [abs_of_nonneg (show 0 ≤ x-r by
        nlinarith [mul_nonneg (sub_nonneg.mpr h) H.pos.le])]
      exact le_trans (by linarith) (neg_le_abs (headSum c x - tailSum (d-b) b x))
  rw [split_leading hb, abs_mul, abs_of_nonneg (sub_nonneg.mpr hx')]
  exact mul_le_mul_of_nonneg_left h₁ (sub_nonneg.mpr hx')

#print axioms direction
#print axioms Direction.separation
end
end PascalCount
