import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.BigOperators.Ring.Finset

/-! A paired product estimate using the even and odd parts together. -/
namespace PascalCount
namespace Pair
noncomputable section
open Finset

structure Estimate (m t R P Q S K : ℝ) : Prop where
  even : |P-1| ≤ 4*m^2*R
  odd : |Q| ≤ 2*m*t
  lin : |Q-S*t| ≤ 6*m^3*R*t
  quad : |P-1+K-(S^2-m)/2*t^2| ≤ 10*m^4*R^2

private lemma factor_bound {a x B : ℝ} (ha : |a| ≤ 1) (hx : |x| ≤ B) :
    |a*x| ≤ B := by
  rw [abs_mul]
  exact (mul_le_mul ha hx (abs_nonneg _) zero_le_one).trans_eq (one_mul _)

private lemma pair_bound {x y X Y : ℝ} (hx : |x| ≤ X) (hy : |y| ≤ Y) :
    |x+y| ≤ X+Y := (abs_add_le x y).trans (add_le_add hx hy)

lemma advance {m t R P Q S K a v : ℝ} (h : Estimate m t R P Q S K)
    (hm : 0 ≤ m) (ht : 0 ≤ t) (ht' : t^2 ≤ R)
    (hs : 4*m^2*R ≤ 1) (ha : a^2 = 1)
    (hv : 0 ≤ v) (hv' : v ≤ R) (hv₁ : v ≤ 1) :
    Estimate (m+1) t R ((1-v)*P+a*t*Q) ((1-v)*Q+a*t*P) (S+a) (K+v) := by
  have hR := hv.trans hv'
  have ha' : |a*t| ≤ t := by
    rw [abs_mul,abs_of_nonneg ht]
    have : |a| = 1 := by nlinarith only [ha,sq_abs a,abs_nonneg a]
    rw [this,one_mul]
  have hv₂ : |1-v| ≤ 1 := abs_le.mpr ⟨by linarith,by linarith⟩
  have hp : |P| ≤ 2 := abs_le.mpr (by
    obtain ⟨h₁,h₂⟩ := abs_le.mp h.even
    constructor <;> linarith)
  have hv₃ : |-v| ≤ R := by rw [abs_neg,abs_of_nonneg hv]; exact hv'
  have hb {B x : ℝ} (hx : |x| ≤ B) : |a*t*x| ≤ t*B := by
    rw [abs_mul]; exact mul_le_mul ha' hx (abs_nonneg x) ht
  have hw {B x : ℝ} (hx : |x| ≤ B) : |-v*x| ≤ R*B := by
    rw [abs_mul]; exact mul_le_mul hv₃ hx (abs_nonneg x) hR
  constructor
  · rw [show (1-v)*P+a*t*Q-1 = (P-1)+(-v*P+a*t*Q) by ring]
    refine (pair_bound h.even (pair_bound (hw hp) (hb h.odd))).trans ?_
    linarith only [mul_le_mul_of_nonneg_left ht' hm,mul_nonneg hm hR,hR]
  · refine (pair_bound (factor_bound hv₂ h.odd) (hb hp)).trans_eq ?_
    ring
  · rw [show (1-v)*Q+a*t*P-(S+a)*t = (Q-S*t)+(-v*Q+a*t*(P-1)) by ring]
    refine (pair_bound h.lin (pair_bound (hw h.odd) (hb h.even))).trans ?_
    linarith only [show 0 ≤ R*t by positivity,show 0 ≤ m*R*t by positivity,
      show 0 ≤ m^2*R*t by positivity]
  · rw [show (1-v)*P+a*t*Q-1+(K+v)-((S+a)^2-(m+1))/2*t^2 =
       (P-1+K-(S^2-m)/2*t^2)+(-v*(P-1)+a*t*(Q-S*t)) by
         rw [add_sq S a,ha]; ring]
    refine (pair_bound h.quad (pair_bound (hw h.even) (hb h.lin))).trans ?_
    linarith only [mul_le_mul_of_nonneg_left ht' (show 0 ≤ m^3*R by positivity),
      show 0 ≤ m^3*R^2 by positivity,show 0 ≤ m^2*R^2 by positivity,
      show 0 ≤ m*R^2 by positivity,sq_nonneg R]

def chain (a v : ℕ → ℝ) (t : ℝ) (m : ℕ) :=
  ∏ i ∈ range m, (1 - v i + a i*t)

theorem estimate (a v : ℕ → ℝ) (m : ℕ) {t R : ℝ} (ht : 0 ≤ t) (ht' : t^2 ≤ R)
    (hs : 4*(m:ℝ)^2*R ≤ 1) (hR : R ≤ 1)
    (h : ∀ i < m, (a i)^2 = 1 ∧ 0 ≤ v i ∧ v i ≤ R) :
    Estimate m t R ((chain a v t m + chain a v (-t) m)/2)
      ((chain a v t m - chain a v (-t) m)/2)
      (∑ i ∈ range m, a i) (∑ i ∈ range m, v i) := by
  induction m with
  | zero => constructor <;> simp [chain]
  | succ m ih =>
    have hm : 4*(m:ℝ)^2*R ≤ 1 := by
      apply le_trans _ hs
      exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (by positivity) (by push_cast; linarith) _) (by norm_num))
        ((sq_nonneg t).trans ht')
    obtain ⟨ha,hv,hv'⟩ := h m (Nat.lt_succ_self m)
    have hstep := advance (ih hm fun i hi => h i (by omega))
      (Nat.cast_nonneg m) ht ht' hm ha hv hv' (hv'.trans hR)
    rw [Nat.cast_succ, sum_range_succ, sum_range_succ]
    simp only [chain,prod_range_succ] at hstep ⊢
    convert hstep using 1 <;> ring

#print axioms estimate
end
end Pair
end PascalCount
