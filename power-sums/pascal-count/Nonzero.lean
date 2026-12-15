import Mathlib.Data.Complex.Basic
import Mathlib.Data.Real.Sqrt
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-! If a balanced collision polynomial vanishes along a whole parabola,
testing X=0 forces deviation zero. Testing X=2 then forces b≤2. -/
namespace PascalCount.Curve
open Finset
noncomputable section

def ff (x : ℂ) (h : ℕ) := ∏ i ∈ range h, (x - i)
def equality (b c : ℕ) (x y : ℂ) : Prop :=
  ff x (b+c) + ff y (b+c) = ff x b * ff y c + ff x c * ff y b

lemma ff_nat {n k : ℕ} (h : n < k) : ff (n:ℂ) k = 0 :=
  prod_eq_zero (mem_range.mpr h) (by simp)

lemma ff_int {x : ℂ} {k : ℕ} (h : ff x k = 0) : ∃ n : ℕ, x = n := by
  obtain ⟨i,_,he⟩ := prod_eq_zero_iff.mp h
  exact ⟨i,sub_eq_zero.mp he⟩

lemma ff_add (x : ℂ) (b c : ℕ) : ff x (b+c) = ff x b * ff (x-b) c := by
  unfold ff
  rw [prod_range_add]
  congr 1
  exact prod_congr rfl fun i _ => by push_cast; ring

lemma at_zero {b c : ℕ} (hb : 0 < b) (hc : 0 < c) {y : ℂ}
    (he : equality b c 0 y) : ∃ n : ℕ, y = n := by
  have h₀ (k : ℕ) (hk : 0 < k) : ff 0 k = 0 := by simpa using ff_nat hk
  rw [equality,h₀ _ (by omega),h₀ b hb,h₀ c hc] at he
  exact ff_int (k := b+c) (by simpa using he)

lemma at_two {b c : ℕ} (hb : 3 ≤ b) (hc : 0 < c) {y : ℂ}
    (he : equality b c 2 y) : ∃ n : ℤ, y = n := by
  have h₂ (k : ℕ) (hk : 2 < k) : ff 2 k = 0 := by simpa using ff_nat hk
  rw [equality,h₂ _ (by omega),h₂ b hb,zero_add,zero_mul,zero_add,
    ff_add y b c] at he
  by_cases hy : ff y b = 0
  · obtain ⟨n,hn⟩ := ff_int hy
    exact ⟨n, by simpa using hn⟩
  rw [mul_comm (ff 2 c)] at he
  have h := mul_left_cancel₀ hy he
  rcases lt_trichotomy c 2 with h₁|h₁|h₁
  · have h' : c = 1 := by omega
    rw [h'] at h
    simp [ff] at h
    exact ⟨(b:ℤ)+2,by push_cast; linear_combination h⟩
  · rw [h₁] at h
    have hh (z : ℂ) : ff z 2 = z*(z-1) := by norm_num [ff, prod_range_succ]
    rw [hh,hh] at h
    have hz : (y-b-2)*(y-b+1) = 0 := by linear_combination h
    rcases mul_eq_zero.mp hz with hz|hz
    · exact ⟨(b:ℤ)+2,by push_cast; linear_combination hz⟩
    · exact ⟨(b:ℤ)-1,by push_cast; linear_combination hz⟩
  · rw [h₂ _ h₁] at h
    obtain ⟨n,hn⟩ := ff_int h
    exact ⟨(n:ℤ)+b,by push_cast; linear_combination hn⟩

private lemma square (x : ℝ) : ∃ z : ℂ, z^2 = x := by
  rcases le_total 0 x with h|h
  · exact ⟨(Real.sqrt x:ℂ),by rw [← Complex.ofReal_pow,Real.sq_sqrt h]⟩
  · exact ⟨Complex.I * (Real.sqrt (-x):ℂ),by
      rw [mul_pow,Complex.I_sq,← Complex.ofReal_pow,Real.sq_sqrt (by linarith)]
      simp⟩

lemma quadratic (u : ℤ) : ∃ z : ℂ, z^2-z = u := by
  obtain ⟨s,hs⟩ := square (1+4*(u:ℝ))
  push_cast at hs
  refine ⟨(1+s)/2,?_⟩
  linear_combination hs/4

private lemma not_four (n : ℤ) : n^2 - n ≠ 4 := by
  intro h
  rcases le_or_gt n (-2) with h₁|h₁
  · nlinarith
  rcases le_or_gt 3 n with h₂|h₂
  · nlinarith
  nlinarith [mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ n+1 by omega) (show n-2 ≤ 0 by omega)]

theorem obstruction {b c : ℕ} (hb : 3 ≤ b) (hc : 0 < c) (u : ℤ)
    (h : ∀ x z : ℂ, z^2-z = (u:ℂ)+2*x → equality b c x (x+z)) : False := by
  obtain ⟨z,hz⟩ := quadratic u
  have hn {v : ℂ} (hv : v^2-v = u) : ∃ n : ℕ, v = n := by
    have he := h 0 v (by simpa using hv)
    rw [zero_add] at he
    exact at_zero (by omega) hc he
  obtain ⟨i,hi⟩ := hn hz
  obtain ⟨j,hj⟩ := hn (v := 1-z) (by linear_combination hz)
  have hij : i + j = 1 := by
    exact_mod_cast (show (i:ℂ)+j=1 by linear_combination -hi - hj)
  have hu : (u:ℂ) = 0 := by
    rcases (show i = 0 ∨ i = 1 by omega) with h₀|h₀ <;>
      rw [hi,h₀] at hz <;> norm_num at hz <;> simp [← hz]
  obtain ⟨w,hw⟩ := quadratic 4
  norm_num at hw
  obtain ⟨n,hn'⟩ := at_two hb hc (h 2 w (by rw [hu, hw]; norm_num))
  apply not_four (n-2)
  have ht : ((n:ℂ)-2)^2-((n:ℂ)-2) = 4 := by
    rw [show (n:ℂ)-2 = w by linear_combination -hn']
    exact hw
  exact_mod_cast ht

#print axioms obstruction
end
end PascalCount.Curve
