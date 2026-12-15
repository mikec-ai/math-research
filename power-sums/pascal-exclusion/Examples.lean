import Exclusion
import Mathlib.Tactic.NormNum.Prime

/-! Check full rows beyond the earlier 100,000 row search without enumerating their pairs. -/
namespace PascalWidth
open PascalCount

set_option maxHeartbeats 1000000
set_option maxRecDepth 4096

private lemma concrete {n p q l : ℕ} (hp : p.Prime) (hn : n=p-2)
    (hq : q.Prime) (hd : q ∣ n+4) (hl : Nat.log 2 n = l)
    (hs : 25*(n*(l+1)) < q^2 ∧ 54*(n*(l+1))^2 < q^3) :
    (sumset n).card = (n/2+2)*((n/2+2)-1)/2 := by
  rw [← Nat.choose_two_right]
  apply below_prime hp hn hq hd
  right
  unfold scale
  rwa [hl]

theorem example_583235 : (sumset 583235).card = 42520674771 := by
  have hl : Nat.log 2 583235 = 19 :=
    Nat.log_eq_of_pow_le_of_lt_pow (by decide) (by decide)
  exact concrete (n:=583235) (p:=583237) (q:=194413) (by norm_num)
    rfl (by norm_num) (by decide) hl (by decide)

theorem example_100044 : (sumset 100044).card = 1251175276 := by
  have hl : Nat.log 2 100044 < 17 :=
    Nat.log_lt_of_lt_pow (by decide) (by decide)
  have hm : scale 100044 ≤ 100044*17 := Nat.mul_le_mul_left 100044 hl
  have he := twice_prime (p := 50023) (q := 33349) (n := 100044)
    (by norm_num) rfl (by decide) (by norm_num) (.inl (by decide)) (by omega)
  rw [he,Nat.choose_two_right]

#print axioms example_583235
#print axioms example_100044
end PascalWidth
