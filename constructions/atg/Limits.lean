import Crossed
import Closure
import Divisor

/-! An obstruction for arbitrary four-leg maps, including limits of
invertible maps. Only the output is assumed integral. -/
namespace Detector
set_option autoImplicit false
open PowerSlice

variable {I : Type} [Fintype I] [DecidableEq I]

/-- Include both local maps (with no invertibility requirement) and
rational points of the Zariski closure of the four-leg orbit. -/
def allowed (K V : Crossing I ℚ) : Prop :=
  inClosure K V ∨ ∃ A B C D : Matrix I I ℚ, V = act A B C D K

def lifts (K : Crossing I ℚ) (d : ℕ) : Prop :=
  ∃ U : Crossing I ℤ, U.map (Int.castRingHom (ZMod d)) = 1 ∧
    allowed K (U.map (Int.castRingHom ℚ))

theorem obstruction {G J : Type} [Fintype J] [DecidableEq J] [Fintype G]
    {K : Crossing I ℚ} {d : ℕ} (hd : 0 < d)
    (σ : G → Equiv.Perm J) (hz : (detector σ K).det = 0) (h : lifts K d) :
    d ∣ Fintype.card G := by
  obtain ⟨U, hu, hc⟩ := h
  apply dvd_card _ hd σ U _ hu
  apply det_int_zero
  rcases hc with hcl | ⟨A,B,C,D,he⟩
  · exact closure_zero σ hz hcl
  · rw [he]
    exact det_zero_preserved σ A B C D K hz

/-- A reusable test requiring only two columns of the original matrix. -/
theorem no_common_lift (K : Crossing I ℚ)
    (z p q : I) (hpq : p ≠ q)
    (u : I → ℚ) (f : I → I → ℚ)
    (hs : ∀ x, x = p ∨ x = q → ∀ a b,
      K (a,b) (x,z) = u a * f x b)
    {d : ℕ} (hd : 1 < d) : ¬ lifts K d := by
  intro h
  have h₂ := obstruction (by omega) _ (common_column K z p q hpq u f hs (1 : Fin 2) (by decide)) h
  have h₃ := obstruction (by omega) _ (common_column K z p q hpq u f hs (1 : Fin 3) (by decide)) h
  rw [Fintype.card_fin] at h₂ h₃
  have := Nat.le_of_dvd (by decide : 0 < Nat.gcd 2 3) (Nat.dvd_gcd h₂ h₃)
  norm_num at this
  omega

theorem large_exclusion {n m d : ℕ} (hn : 1 ≤ n) (hm : 3 ≤ m) (hd : 1 < d) :
    ¬ lifts (pairing n m) d := by
  intro h
  have h₂ := obstruction (by omega) _ (powers hn hm (1 : Fin 2) (by decide)) h
  have h₃ := obstruction (by omega) _ (powers hn hm (1 : Fin 3) (by decide)) h
  rw [Fintype.card_fin] at h₂ h₃
  have := Nat.le_of_dvd (by decide : 0 < Nat.gcd 2 3) (Nat.dvd_gcd h₂ h₃)
  norm_num at this
  omega

theorem binary_only {n d : ℕ} (hn : 1 ≤ n) (hd : 1 < d)
    (h : lifts (pairing n 2) d) : d = 2 := by
  cases n with
  | zero => omega
  | succ n =>
    have hc := obstruction (by omega) binaryCycle (binary_singular n) h
    rw [Fintype.card_fin] at hc
    have := Nat.le_of_dvd (by decide : 0 < 2) hc
    omega

/-- Four-column relations can be searched without expanding determinants. -/
theorem relation {K : Crossing I ℚ} {d : ℕ} (hd : 0 < d) (hdiv : ¬ d ∣ 2)
    (a b c e : (Fin 3 → I) × (Fin 3 → I)) (hab : a ≠ b) (hac : a ≠ c) (hae : a ≠ e)
    (h : ∀ x, (detector binaryCycle K) x a + (detector binaryCycle K) x c =
      (detector binaryCycle K) x b + (detector binaryCycle K) x e) : ¬ lifts K d := by
  intro hl
  have hz := singular_of_four (detector binaryCycle K) a b c e hab hac hae h
  apply hdiv
  simpa using obstruction hd binaryCycle hz hl

#print axioms relation
#print axioms obstruction
#print axioms no_common_lift
#print axioms large_exclusion
#print axioms binary_only

end Detector
