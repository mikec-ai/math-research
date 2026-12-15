import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-! The span-three shape of oeis-a394957.R1.H2.R2.H1. -/
namespace PascalShort

def p311 (n t : ℤ) : ℤ :=
  -n^2*t - 7*n^2 + 4*n*t^2 + 18*n*t + 2*n + t^3 + 13*t^2 + 42*t + 24

private lemma no_square {v : ℤ} (h : v^2 = 182374416) : False := by
  have h₁ : v < 13505 := by
    by_contra! he
    nlinarith
  have h₂ : -13505 < v := by
    by_contra! he
    nlinarith
  have h₃ : 0 ≤ (13504-v)*(13504+v) := mul_nonneg (by omega) (by omega)
  nlinarith

/-- Small quotient forced by divisibility at the exceptional fiber t = −7. -/
theorem exclude311 {n t : ℤ} (ht : 1000 < t) (hn : 3*t+2 < n)
    (hh : n < 18*(t+6)) (hp : n % 2 = t % 2) : p311 n t ≠ 0 := by
  intro he
  unfold p311 at he
  let q := n^2 + 10*n - t^2 - 4*n*t - 6*t
  have hq : q*(t+7) = 72*n+24 := by unfold q; linear_combination -he
  have h4 : 4 ∣ q := by
    obtain ⟨a,ha⟩ : ∃ a : ℤ, n=t+2*a := ⟨(n-t)/2,by omega⟩
    refine ⟨a*t+a^2+t+5*a-n*t,?_⟩
    unfold q
    rw [ha]
    ring
  have hl : 0 < q := by
    by_contra! h
    have h' := mul_nonpos_of_nonpos_of_nonneg h (show 0 ≤ t+7 by omega)
    omega
  have hu : q < 1296 := by
    by_contra! h
    have h' := mul_le_mul_of_nonneg_right h (show 0 ≤ t+7 by omega)
    linarith
  have hs : (n-2*t+5)^2 = 5*t^2-14*t+25+q := by unfold q; ring
  have ht2 := mul_nonneg (show 0 ≤ t-1000 by omega) (show 0 ≤ t by omega)
  have hlo : 300 < q := by
    by_contra! h
    have h' := mul_le_mul_of_nonneg_right h (show 0 ≤ t+7 by omega)
    have hh' : 6*(n-2*t+5) ≤ 13*t+203 := by linarith
    have hs' := mul_nonneg (sub_nonneg.mpr hh')
      (show 0 ≤ 13*t+203+6*(n-2*t+5) by omega)
    linarith
  have hhi : q < 308 := by
    by_contra! h
    have h' := mul_le_mul_of_nonneg_right h (show 0 ≤ t+7 by omega)
    have hh' : 41*t+623 ≤ 18*(n-2*t+5) := by linarith
    have hs' := mul_nonneg (sub_nonneg.mpr hh')
      (show 0 ≤ 18*(n-2*t+5)+(41*t+623) by omega)
    linarith
  have heq : q = 304 := by omega
  rw [heq] at hq hs
  have he' : 9*(n-2*t+5) = 20*t+308 := by linarith
  have hs' := congrArg (fun x : ℤ => x^2) he'
  apply no_square (v:=10*t-13454)
  dsimp only at hs'
  linarith only [hs, hs']

theorem short311 {n t : ℕ} (hn : 3*t+2 < n) (hp : n % 2 = t % 2)
    (ht : 1000 < t) (hh : n < 18*(t+6)) : p311 n t ≠ 0 :=
  exclude311 (by omega) (by omega) (by omega) (by omega)

#print axioms short311
end PascalShort
