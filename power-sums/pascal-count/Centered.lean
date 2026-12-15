import Parity
import Asymmetric

/-! Recenter the balanced equation at X+Y. A coarse bound on
(Y-X)^2-(X+Y) suffices for counting, with no need to decide its sign. -/
namespace PascalCount
namespace Pair
noncomputable section
open Finset

def sign (h i : ℕ) : ℝ := if i < h then -1 else 1
def losses (q : ℝ) (h i : ℕ) : ℝ := offset h i * q
def average (q t : ℝ) (d h : ℕ) : ℝ :=
  (chain (sign h) (losses q h) t d + chain (sign h) (losses q h) (-t) d)/2
def loss (d h : ℕ) (q : ℝ) := ∑ i ∈ range d, losses q h i

lemma sign_sum {d h : ℕ} (hh : h ≤ d) :
    ∑ i ∈ range d, sign h i = (d:ℝ)-2*h := by
  conv_lhs => rw [← Nat.add_sub_of_le hh, sum_range_add]
  have h₁ : ∑ i ∈ range h, sign h i = ∑ _i ∈ range h, (-1:ℝ) :=
    sum_congr rfl fun i hi => by simp [sign, mem_range.mp hi]
  rw [h₁]
  simp [sign,Nat.cast_sub hh]
  ring

lemma loss_diff {d b : ℕ} (hb : b ≤ d) (q : ℝ) :
    loss d d q - loss d b q = (b:ℝ)*(d-b)*q := by
  rw [loss,loss, ← sum_sub_distrib]
  have he : ∑ i ∈ range d, (losses q d i - losses q b i) =
      ∑ i ∈ range d, (if i < b then 0 else (b:ℝ)*q) := by
    refine sum_congr rfl (fun i hi => ?_)
    unfold losses offset
    rw [if_pos (mem_range.mp hi)]
    split
    · simp
    · rename_i h
      rw [Nat.cast_sub (le_of_not_gt h)]
      ring
  rw [he]
  conv_lhs => rw [← Nat.add_sub_of_le hb, sum_range_add]
  rw [sum_eq_zero (fun i hi => if_pos (mem_range.mp hi))]
  simp [Nat.cast_sub hb]
  ring

lemma factor_prod {n k : ℕ} {s q : ℝ} (h : s = (n:ℝ)*q) :
    (∏ i ∈ range k, (s-i*q)) = ((falling n k : ℚ) : ℝ)*q^k := by
  simp only [falling,Rat.cast_prod,Rat.cast_sub,Rat.cast_natCast]
  have hh : (∏ _i ∈ range k, q) = q^k := by simp
  rw [← hh, ← prod_mul_distrib]
  exact prod_congr rfl (fun i _ => by rw [h]; ring)

lemma chain_eval {d h X Y : ℕ} (hh : h ≤ d) {t q : ℝ}
    (hx : 1-t = (X:ℝ)*q) (hy : 1+t = (Y:ℝ)*q) :
    chain (sign h) (losses q h) t d =
      ((falling X h * falling Y (d-h) : ℚ):ℝ)*q^d := by
  have he : chain (sign h) (losses q h) t d =
      (∏ i ∈ range h, (1-t-i*q)) * ∏ i ∈ range (d-h), (1+t-i*q) := by
    unfold chain
    conv_lhs => rw [← Nat.add_sub_of_le hh,prod_range_add]
    congr 1
    · exact prod_congr rfl fun i hi => by
        simp [sign,losses,offset,mem_range.mp hi]; ring
    · exact prod_congr rfl fun i _ => by simp [sign,losses,offset]; ring
  rw [he, factor_prod hx, factor_prod hy, Rat.cast_mul,
    mul_mul_mul_comm, ← pow_add, Nat.add_sub_of_le hh]

lemma averages_equal {d b c X Y : ℕ} (hbc : b+c=d)
    {t q : ℝ} (hx : 1-t = (X:ℝ)*q) (hy : 1+t = (Y:ℝ)*q)
    (he : equation d b c X Y) :
    average q t d d = average q t d b := by
  have hx' : 1-(-t) = (Y:ℝ)*q := by linarith
  have hy' : 1+(-t) = (X:ℝ)*q := by linarith
  have h₀ (z : ℚ) : falling z 0 = 1 := by simp [falling]
  have hb : b ≤ d := by omega
  rw [average,average,chain_eval le_rfl hx hy,chain_eval le_rfl hx' hy',
    chain_eval hb hx hy,chain_eval hb hx' hy',Nat.sub_self,h₀,h₀,mul_one,mul_one,
    ← add_mul,← add_mul,← Rat.cast_add,← Rat.cast_add]
  rw [equation] at he
  rw [he,show d-b=c by omega,show d-c=b by omega,mul_comm (falling (Y:ℚ) b)]

lemma approx {d h : ℕ} {q t R : ℝ} (hh : h ≤ d) (hq : 0 ≤ q)
    (ht : 0 ≤ t) (ht' : t^2 ≤ R) (hd : (d:ℝ)*q ≤ R)
    (hs : 4*(d:ℝ)^2*R ≤ 1) (hR : R ≤ 1) :
    |average q t d h - 1 + loss d h q - (((d:ℝ)-2*h)^2-d)/2*t^2| ≤
      10*(d:ℝ)^4*R^2 := by
  have hbound : ∀ i < d, (sign h i)^2 = 1 ∧ 0 ≤ losses q h i ∧ losses q h i ≤ R := by
    intro i hi
    obtain ⟨ho,h₁,h₂⟩ := offset_bounds (mem_range.mpr hi) h
    refine ⟨?_,mul_nonneg ho hq,(mul_le_mul_of_nonneg_right (h₁.trans h₂) hq).trans hd⟩
    unfold sign
    split <;> norm_num
  have h₁ := (estimate _ _ _ ht ht' hs hR hbound).quad
  rw [sign_sum hh] at h₁
  exact h₁

lemma residual {d b c : ℕ} (hbc : b+c=d) (hb : 0 < b) (hc : 0 < c)
    {q t R : ℝ} (hq : 0 ≤ q) (ht : 0 ≤ t) (ht' : t^2 ≤ R) (hd : (d:ℝ)*q ≤ R)
    (hs : 4*(d:ℝ)^2*R ≤ 1) (hR : R ≤ 1)
    (he : average q t d d = average q t d b) :
    |2*t^2-q| ≤ 20*(d:ℝ)^4*R^2 := by
  have hbd : b ≤ d := by omega
  have hd' := abs_le.mp (approx le_rfl hq ht ht' hd hs hR)
  have hb' := abs_le.mp (approx hbd hq ht ht' hd hs hR)
  have hL := loss_diff hbd q
  have hcoef : 1 ≤ (b:ℝ) * (d-b) := by
    have h₁ : (1:ℝ) ≤ b := by exact_mod_cast hb
    have h₂ : (b:ℝ)+1 ≤ d := by exact_mod_cast (show b+1 ≤ d by omega)
    nlinarith
  have hmid : |(b:ℝ)*(d-b)*(2*t^2-q)| ≤ 20*(d:ℝ)^4*R^2 :=
    abs_le.mpr ⟨by linarith, by linarith⟩
  rw [abs_mul,abs_of_pos (by linarith : (0:ℝ) < b*(d-b))] at hmid
  exact (le_mul_of_one_le_left (abs_nonneg _) hcoef).trans hmid

#print axioms residual
end
end Pair
end PascalCount
