import Products
import Slope
import Pascal

/-! Normalization and first-order expansion of the four exact products. -/
namespace PascalCount
noncomputable section
open Finset

def base (h : ℕ) (x : ℝ) (i : ℕ) := if i<h then x else 1
def offset (h i : ℕ) : ℝ := if i<h then (i:ℝ) else ((i-h:ℕ):ℝ)
def term (h : ℕ) (x q : ℝ) (i : ℕ) := base h x i - offset h i * q
def block (d : ℕ) (x q : ℝ) (h : ℕ) := ∏ i ∈ range d, term h x q i
def combine (d b c : ℕ) (f : ℕ → ℝ) := f d + f 0 - f b - f c
def G (d b c : ℕ) (x q : ℝ) := combine d b c (block d x q)
def tilt (d : ℕ) (r : ℝ) (h : ℕ) :=
  ∑ i ∈ range d, (if i<h then (1:ℝ) else 0) * ∏ j ∈ (range d).erase i, base h r j
def shift (d : ℕ) (r : ℝ) (h : ℕ) :=
  ∑ i ∈ range d, offset h i * ∏ j ∈ (range d).erase i, base h r j

lemma block_split {h d : ℕ} (hh : h ≤ d) (x q : ℝ) :
    block d x q h = (∏ i ∈ range h, (x-i*q)) * ∏ i ∈ range (d-h), (1-i*q) := by
  unfold block
  conv_lhs => rw [← Nat.add_sub_of_le hh, prod_range_add]
  congr 1
  · exact prod_congr rfl fun i hi => by simp [term, base, offset, mem_range.mp hi]
  · exact prod_congr rfl fun i _ => by simp [term, base, offset]

lemma base_prod {h d : ℕ} (hh : h ≤ d) (r : ℝ) :
    (∏ i ∈ range d, base h r i) = r^h := by
  simpa [block,term] using block_split hh r 0

lemma G_zero {d b c : ℕ} (hb : b ≤ d) (hc : c ≤ d) (x : ℝ) :
    G d b c x 0 = leading d b c x := by
  simp only [G,combine,block,term,mul_zero,sub_zero,base_prod (le_refl d),
    base_prod (Nat.zero_le d),base_prod hb,base_prod hc,leading,pow_zero]

private lemma scale_prod (x y : ℕ) (k : ℕ) :
    (∏ i ∈ range k, ((x:ℝ)/y-i*(1/(y:ℝ)))) =
    ((falling x k : ℚ) : ℝ) / (y:ℝ)^k := by
  simp only [falling, Rat.cast_prod, Rat.cast_sub, Rat.cast_natCast]
  have h : (∏ _i ∈ range k, (y:ℝ)) = (y:ℝ)^k := by simp
  rw [← h, ← prod_div_distrib]
  exact prod_congr rfl (fun i _ => by rw [← mul_div_assoc, mul_one, ← sub_div])

lemma normalized {n j d b c : ℕ} (hb : b < d) (hc : c < d)
    (h : Collision d b c (n,j)) :
    G d b c ((j:ℝ)/((n-j+d:ℕ):ℝ)) (1/((n-j+d:ℕ):ℝ)) = 0 := by
  let y := n-j+d
  have hY : (y:ℝ) ≠ 0 := by exact_mod_cast (show y ≠ 0 by unfold y; omega)
  have hs (k : ℕ) (hk : k ≤ d) :
      block d ((j:ℝ)/y) (1/(y:ℝ)) k =
        (((falling j k * falling y (d-k) : ℚ) : ℝ) / (y:ℝ)^d) := by
    rw [block_split hk, scale_prod]
    have h₂ := scale_prod y y (d-k)
    rw [div_self hY] at h₂
    rw [h₂, div_mul_div_comm, ← pow_add, Nat.add_sub_of_le hk, Rat.cast_mul]
  have he := to_equation hb hc h
  simp only [point, equation, Int.cast_natCast] at he
  change combine d b c (block d ((j:ℝ)/y) (1/(y:ℝ))) = 0
  rw [combine, hs d le_rfl, hs 0 (Nat.zero_le d), hs b hb.le, hs c hc.le,
    ← add_div, ← sub_div, ← sub_div]
  have hf : ∀ z : ℚ, falling z 0 = 1 := by simp [falling]
  rw [Nat.sub_self, Nat.sub_zero, hf, hf, mul_one, one_mul, ← Rat.cast_add,
    ← Rat.cast_sub, ← Rat.cast_sub]
  change falling j d + falling y d = _ at he
  rw [he, add_sub_cancel_left, sub_self, Rat.cast_zero, zero_div]

lemma linear_block (h d : ℕ) (x q r : ℝ) :
    linear (range d) (term h x q) (base h r) =
    tilt d r h * (x-r) - shift d r h * q := by
  unfold tilt shift linear
  rw [sum_mul, sum_mul, ← sum_sub_distrib]
  refine sum_congr rfl fun i _ => ?_
  unfold term base
  split_ifs <;> ring

lemma offset_bounds {i d : ℕ} (hi : i ∈ range d) (h : ℕ) :
    0 ≤ offset h i ∧ offset h i ≤ (i:ℝ) ∧ (i:ℝ) ≤ d := by
  have hi' : (i:ℝ) ≤ d := by exact_mod_cast (mem_range.mp hi).le
  unfold offset
  split
  · exact ⟨by positivity,le_rfl,hi'⟩
  · exact ⟨by positivity,by exact_mod_cast Nat.sub_le i h,hi'⟩

lemma tilt_one {d h : ℕ} (hh : h ≤ d) : tilt d 1 h = h := by
  have he : (range d).filter (fun i => i < h) = range h := by
    ext i
    simp only [mem_filter,mem_range]
    omega
  simp [tilt,base,sum_boole,he]

lemma shift_one (d b c : ℕ) : 0 ≤ combine d b c (shift d 1) := by
  have ub (h : ℕ) : shift d 1 h ≤ ∑ i ∈ range d, (i:ℝ) := by
    simp only [shift,base,ite_self,prod_const_one,mul_one]
    exact sum_le_sum fun i hi => (offset_bounds hi h).2.1
  have hd : shift d 1 d = ∑ i ∈ range d, (i:ℝ) := by
    exact sum_congr rfl fun i hi => by simp [base,offset,mem_range.mp hi]
  have h₀ : shift d 1 0 = ∑ i ∈ range d, (i:ℝ) := by simp [shift,base,offset]
  unfold combine
  linarith [ub b, ub c]

#print axioms normalized
end
end PascalCount
